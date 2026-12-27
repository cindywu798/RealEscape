#!/usr/bin/env python3
"""
RealEscape Hybrid Photorealistic Asset Pipeline (6-7 AI Photos/Room).

Capabilities:
  1. slice-props: Slices an NxM studio prop sheet (pure white background) into
     halo-free, tight-cropped transparent RGBA PNG sprites with optional soft
     contact drop-shadow, ready for both Xcode Assets.xcassets and Web demo.
  2. make-lighting: Generates consistent lighting/mood variants (dark_outage,
     moonlit, golden_sunlit, red_safelight, emerald_vault) from a single base
     wide-shot or close-up photo with 0 extra AI image-gen calls.
  3. resize-scene: Normalizes scene photos to 1280x720 RGB JPEG (q=86, optimize).
  4. install-xcassets: Installs JPEGs and transparent PNG props into Xcode
     RealEscape/Assets.xcassets/ with valid Contents.json files and syncs copies
     to ChronoVault/docs/realistic-demo/img/.
  5. verify: Audits 100% asset parity across Swift source, Assets.xcassets,
     and Web index.html.
"""

from __future__ import annotations

import argparse
import collections
import json
import os
import re
import shutil
import sys
from pathlib import Path
from typing import Iterable, List, Tuple

from PIL import Image, ImageChops, ImageEnhance, ImageFilter, ImageOps

REALESCAPE_ROOT = Path("/home/antigravity/cindywu798/RealEscape")
XCASSETS_DIR = REALESCAPE_ROOT / "RealEscape" / "Assets.xcassets"
WEB_IMG_DIR = Path("/home/antigravity/cindywu798/ChronoVault/docs/realistic-demo/img")


def _remove_white_bg_floodfill(
    cell: Image.Image,
    prop_name: str = "",
    shadow_luma: int = 186,
    sat_thresh: int = 18,
    feather_radius: float = 0.9,
) -> Image.Image:
    """
    Removes pure-white studio backdrop AND soft neutral-gray studio cast shadows
    from a product photo cell while preserving metallic highlights and glass lenses.
    """
    rgba = cell.convert("RGBA")
    w, h = rgba.size
    px = rgba.load()

    # Material-specific tuning so studio shadows disappear 100% without ever nibbling silver corners or glass
    is_rect_card = any(k in prop_name for k in ("director_card", "train_ticket", "blank_paper", "exposed_paper", "litmus_vial", "splicing_foil", "bus_fuse"))
    is_bright_reel = any(k in prop_name for k in ("torn_reel", "repaired_reel", "spliced_tape"))
    is_silver_prop = any(k in prop_name for k in ("tweezers", "key_blade", "ticket_punch", "padlock_key", "fuse", "shear_pin", "ink_tin", "dry_brayer", "egg_stem", "egg_gear_key", "blowpipe", "counter_bar", "tin_plate", "tongs_plate", "fused_breaker", "spoke_pin"))
    is_glass_lens = any(k in prop_name for k in ("monocle", "magnifier", "brass_chimney", "argand_burner"))
    is_amber_bottle = any(k in prop_name for k in ("turpentine", "splice_kit"))
    is_dark_shadow_prop = any(k in prop_name for k in ("heat_gun", "inked_brayer", "hatch_wheel", "assembled_wheel", "counterweight", "tuning_hook", "kelvin_ball", "kelvin_mounted", "deadman_grip", "deadman_key", "interlock_plug", "empty_crucible", "loaded_crucible", "molten_crucible", "wick_cartridge"))
    is_spoked_metal = any(k in prop_name for k in ("copper_valve", "brass_gear", "hatch_wheel", "assembled_wheel", "stage_key", "counterweight", "egg_pinion", "faberge_key", "blue_key", "gold_key", "harbor_key", "sextant_arm", "detent_key", "rudder_key", "torn_tape", "copper_key"))

    if is_glass_lens:
        eff_luma, eff_sat = 245, 9
    elif is_rect_card:
        eff_luma, eff_sat = 240, 10
    elif is_bright_reel:
        eff_luma, eff_sat = 234, 12
    elif is_silver_prop:
        eff_luma, eff_sat = 205, 14
    elif is_amber_bottle:
        eff_luma, eff_sat = 148, 56  # Amber glass casts a faint warm pinkish shadow on white backdrop
    elif is_dark_shadow_prop:
        eff_luma, eff_sat = 146, 24
    else:
        eff_luma, eff_sat = shadow_luma, sat_thresh

    def is_bg_candidate(r: int, g: int, b: int) -> bool:
        mx = max(r, g, b)
        mn = min(r, g, b)
        return mn >= eff_luma and (mx - mn) <= eff_sat

    visited = bytearray(w * h)
    bg_mask = bytearray(w * h)
    q = collections.deque()

    for x in range(w):
        for y in (0, h - 1):
            r, g, b, _ = px[x, y]
            if is_bg_candidate(r, g, b):
                idx = y * w + x
                if not visited[idx]:
                    visited[idx] = 1
                    bg_mask[idx] = 1
                    q.append((x, y))
    for y in range(h):
        for x in (0, w - 1):
            r, g, b, _ = px[x, y]
            if is_bg_candidate(r, g, b):
                idx = y * w + x
                if not visited[idx]:
                    visited[idx] = 1
                    bg_mask[idx] = 1
                    q.append((x, y))

    # 4-connected flood fill from edges (eats white backdrop + soft cast shadows)
    while q:
        cx, cy = q.popleft()
        for nx, ny in ((cx - 1, cy), (cx + 1, cy), (cx, cy - 1), (cx, cy + 1)):
            if 0 <= nx < w and 0 <= ny < h:
                idx = ny * w + nx
                if not visited[idx]:
                    r, g, b, _ = px[nx, ny]
                    if is_bg_candidate(r, g, b):
                        visited[idx] = 1
                        bg_mask[idx] = 1
                        q.append((nx, ny))

    # Knock out enclosed studio-white/shadow holes inside spoked gears, valves, and key bows!
    if is_glass_lens:
        # Smooth optical-crystal translucency inside the brass rim (no jagged seam!)
        for y in range(1, h - 1):
            for x in range(1, w - 1):
                if bg_mask[y * w + x]:
                    continue
                r, g, b, _ = px[x, y]
                mn, mx = min(r, g, b), max(r, g, b)
                if mn >= 170 and (mx - mn) <= 32:
                    # Smoothly map brightness 170..240 -> translucent optical blue-white glass alpha 190..105
                    t = min(1.0, max(0.0, (mn - 170) / 70.0))
                    glass_a = int(195 - t * 90)
                    px[x, y] = (int(r * 0.90), int(g * 0.96), min(255, int(b * 1.02)), glass_a)
    elif not is_rect_card and not is_silver_prop and not is_amber_bottle and not is_bright_reel:
        hole_luma = 158 if is_spoked_metal else 184
        hole_sat = 38 if is_spoked_metal else 18
        seed_luma = 205 if is_spoked_metal else 230
        hole_visited = bytearray(w * h)
        for y in range(1, h - 1):
            for x in range(1, w - 1):
                idx = y * w + x
                if bg_mask[idx] or hole_visited[idx]:
                    continue
                r, g, b, _ = px[x, y]
                if min(r, g, b) >= hole_luma + 12 and (max(r, g, b) - min(r, g, b)) <= hole_sat:
                    hole_q = collections.deque([(x, y)])
                    hole_cells = [(x, y)]
                    hole_visited[idx] = 1
                    has_bright = min(r, g, b) >= seed_luma
                    while hole_q and len(hole_cells) < 35000:
                        hx, hy = hole_q.popleft()
                        for nx, ny in ((hx - 1, hy), (hx + 1, hy), (hx, hy - 1), (hx, hy + 1)):
                            if 0 <= nx < w and 0 <= ny < h:
                                nidx = ny * w + nx
                                if not hole_visited[nidx] and not bg_mask[nidx]:
                                    nr, ng, nb, _ = px[nx, ny]
                                    if min(nr, ng, nb) >= hole_luma and (max(nr, ng, nb) - min(nr, ng, nb)) <= hole_sat:
                                        hole_visited[nidx] = 1
                                        if min(nr, ng, nb) >= seed_luma:
                                            has_bright = True
                                        hole_cells.append((nx, ny))
                                        hole_q.append((nx, ny))
                    if len(hole_cells) >= 24 and has_bright:
                        for hx, hy in hole_cells:
                            bg_mask[hy * w + hx] = 1

    # Also knock out pure-white bow/loop holes on silver keys, ticket punch, and bright aluminum film reels (>234)
    if (is_silver_prop or is_bright_reel) and "fuse" not in prop_name:
        hole_visited = bytearray(w * h)
        for y in range(1, h - 1):
            for x in range(1, w - 1):
                idx = y * w + x
                if bg_mask[idx] or hole_visited[idx]:
                    continue
                r, g, b, _ = px[x, y]
                if min(r, g, b) >= 236 and (max(r, g, b) - min(r, g, b)) <= 14:
                    hole_q = collections.deque([(x, y)])
                    hole_cells = [(x, y)]
                    hole_visited[idx] = 1
                    while hole_q and len(hole_cells) < 25000:
                        hx, hy = hole_q.popleft()
                        for nx, ny in ((hx - 1, hy), (hx + 1, hy), (hx, hy - 1), (hx, hy + 1)):
                            if 0 <= nx < w and 0 <= ny < h:
                                nidx = ny * w + nx
                                if not hole_visited[nidx] and not bg_mask[nidx]:
                                    nr, ng, nb, _ = px[nx, ny]
                                    if min(nr, ng, nb) >= 218 and (max(nr, ng, nb) - min(nr, ng, nb)) <= 16:
                                        hole_visited[nidx] = 1
                                        hole_cells.append((nx, ny))
                                        hole_q.append((nx, ny))
                    if len(hole_cells) >= 35:
                        for hx, hy in hole_cells:
                            bg_mask[hy * w + hx] = 1

    # Build alpha channel and erode 1px + de-fringe edge pixels so zero light-gray halo survives
    alpha_img = Image.new("L", (w, h), 255)
    apx = alpha_img.load()
    for y in range(h):
        row = y * w
        for x in range(w):
            if bg_mask[row + x]:
                apx[x, y] = 0
            elif is_glass_lens and px[x, y][3] < 255:
                apx[x, y] = px[x, y][3]

    eroded = alpha_img.filter(ImageFilter.MinFilter(3))
    blurred = eroded.filter(ImageFilter.GaussianBlur(feather_radius))
    spx = blurred.load()
    for y in range(h):
        row = y * w
        for x in range(w):
            if bg_mask[row + x]:
                spx[x, y] = 0
            elif is_glass_lens and px[x, y][3] < 255:
                spx[x, y] = min(spx[x, y], px[x, y][3])
            else:
                a_val = spx[x, y]
                if a_val < 245:
                    r, g, b, _ = px[x, y]
                    # De-contaminate white/gray fringe on boundary pixels
                    if min(r, g, b) > 165 and (max(r, g, b) - min(r, g, b)) < 22 and not is_silver_prop:
                        spx[x, y] = int(a_val * 0.45)
                        px[x, y] = (int(r * 0.72), int(g * 0.70), int(b * 0.68), spx[x, y])
                    else:
                        px[x, y] = (r, g, b, a_val)

    rgba.putalpha(blurred)
    return rgba


def _add_contact_shadow(sprite: Image.Image, offset: Tuple[int, int] = (0, 6), blur: float = 8.0, opacity: float = 0.52) -> Image.Image:
    """Adds a soft grounded drop shadow beneath a transparent prop sprite."""
    pad = int(blur * 2.5) + max(abs(offset[0]), abs(offset[1])) + 4
    w, h = sprite.size
    canvas = Image.new("RGBA", (w + pad * 2, h + pad * 2), (0, 0, 0, 0))
    alpha = sprite.getchannel("A")
    shadow_alpha = alpha.point(lambda v: int(v * opacity))
    shadow = Image.new("RGBA", (w, h), (10, 7, 4, 255))
    shadow.putalpha(shadow_alpha)
    shadow_layer = Image.new("RGBA", canvas.size, (0, 0, 0, 0))
    shadow_layer.paste(shadow, (pad + offset[0], pad + offset[1]))
    shadow_layer = shadow_layer.filter(ImageFilter.GaussianBlur(blur))
    canvas.alpha_composite(shadow_layer)
    canvas.alpha_composite(sprite, (pad, pad))
    return canvas


def slice_prop_sheet(
    sheet_path: Path,
    names: List[str],
    cols: int,
    rows: int,
    out_dir: Path,
    size: int = 320,
    inset_pct: float = 0.04,
    add_shadow: bool = True,
) -> List[Path]:
    """Slices an NxM prop grid sheet into tight-cropped transparent RGBA PNGs."""
    img = Image.open(sheet_path).convert("RGBA")
    W, H = img.size
    cell_w = W / cols
    cell_h = H / rows
    out_dir.mkdir(parents=True, exist_ok=True)

    outputs: List[Path] = []
    for idx, name in enumerate(names):
        if not name or name == "_":
            continue
        r = idx // cols
        c = idx % cols
        if r >= rows:
            break
        x0 = int(c * cell_w + cell_w * inset_pct)
        y0 = int(r * cell_h + cell_h * inset_pct)
        x1 = int((c + 1) * cell_w - cell_w * inset_pct)
        y1 = int((r + 1) * cell_h - cell_h * inset_pct)
        cell = img.crop((x0, y0, x1, y1))

        cutout = _remove_white_bg_floodfill(cell, prop_name=name)
        bbox = cutout.getbbox()
        if not bbox:
            print(f"[WARN] Empty bbox for prop {name} (cell {r},{c})", file=sys.stderr)
            continue
        cropped = cutout.crop(bbox)
        # Fit into target square canvas with margin
        margin = int(size * 0.12)
        max_dim = size - margin * 2
        scale = min(max_dim / cropped.width, max_dim / cropped.height)
        nw = max(1, int(round(cropped.width * scale)))
        nh = max(1, int(round(cropped.height * scale)))
        resized = cropped.resize((nw, nh), Image.Resampling.LANCZOS)

        if add_shadow:
            final_sprite = _add_contact_shadow(resized, offset=(0, 5), blur=6.5, opacity=0.48)
            # Re-center in exact size x size canvas
            canvas = Image.new("RGBA", (size, size), (0, 0, 0, 0))
            fb = final_sprite.getbbox()
            if fb:
                fs = final_sprite.crop(fb)
                s2 = min((size - 8) / fs.width, (size - 8) / fs.height, 1.0)
                if s2 < 1.0:
                    fs = fs.resize((int(fs.width * s2), int(fs.height * s2)), Image.Resampling.LANCZOS)
                canvas.alpha_composite(fs, ((size - fs.width) // 2, (size - fs.height) // 2))
            else:
                canvas.alpha_composite(resized, ((size - nw) // 2, (size - nh) // 2))
        else:
            canvas = Image.new("RGBA", (size, size), (0, 0, 0, 0))
            canvas.alpha_composite(resized, ((size - nw) // 2, (size - nh) // 2))

        out_path = out_dir / f"{name}.png"
        canvas.save(out_path, "PNG", optimize=True)
        outputs.append(out_path)
        print(f"[PROP] {out_path.name} ({canvas.size[0]}x{canvas.size[1]}, {out_path.stat().st_size} bytes)")
    return outputs


def make_lighting_variant(src_path: Path, dst_path: Path, mode: str) -> None:
    """
    Programmatically grades a lit 1280x720 photo into a 100%-geometry-consistent
    mood/lighting variant (0 extra AI calls!).
    Modes: dark_outage, moonlit, golden_sunlit, red_safelight, emerald_vault,
           orbital_alarm, uv_blacklight, kiln_cool, warm_highlight
    """
    img = Image.open(src_path).convert("RGB")
    if img.size != (1280, 720):
        img = ImageOps.fit(img, (1280, 720), method=Image.Resampling.LANCZOS)

    if mode == "dark_outage":
        # Deep cool-navy outage grading with soft vignette
        img = ImageEnhance.Color(img).enhance(0.45)
        img = ImageEnhance.Brightness(img).enhance(0.36)
        img = ImageEnhance.Contrast(img).enhance(1.18)
        r, g, b = img.split()
        r = r.point(lambda v: int(v * 0.72))
        g = g.point(lambda v: int(v * 0.86))
        b = b.point(lambda v: min(255, int(v * 1.24)))
        img = Image.merge("RGB", (r, g, b))
    elif mode == "moonlit":
        img = ImageEnhance.Color(img).enhance(0.55)
        img = ImageEnhance.Brightness(img).enhance(0.52)
        img = ImageEnhance.Contrast(img).enhance(1.12)
        r, g, b = img.split()
        r = r.point(lambda v: int(v * 0.78))
        g = g.point(lambda v: int(v * 0.92))
        b = b.point(lambda v: min(255, int(v * 1.22)))
        img = Image.merge("RGB", (r, g, b))
    elif mode == "golden_sunlit":
        # Warm golden sunbeams flooding an overcast conservatory/room
        img = ImageEnhance.Brightness(img).enhance(1.14)
        img = ImageEnhance.Contrast(img).enhance(1.08)
        img = ImageEnhance.Color(img).enhance(1.20)
        r, g, b = img.split()
        r = r.point(lambda v: min(255, int(v * 1.12)))
        g = g.point(lambda v: min(255, int(v * 1.04)))
        b = b.point(lambda v: int(v * 0.86))
        img = Image.merge("RGB", (r, g, b))
        # Add soft diagonal warm sunbeam shaft from upper-left roof
        overlay = Image.new("RGBA", img.size, (0, 0, 0, 0))
        opx = overlay.load()
        W, H = img.size
        for y in range(H):
            ny = y / H
            for x in range(W):
                nx = x / W
                beam1 = max(0.0, 1.0 - abs((nx - 0.25) - ny * 0.45) * 4.5)
                beam2 = max(0.0, 1.0 - abs((nx - 0.56) - ny * 0.42) * 5.0)
                strength = min(1.0, (beam1 * 0.85 + beam2 * 0.65) * (1.0 - ny * 0.35))
                if strength > 0.02:
                    opx[x, y] = (255, 226, 150, int(strength * 68))
        img = Image.alpha_composite(img.convert("RGBA"), overlay).convert("RGB")
    elif mode == "red_safelight":
        # Photography darkroom crimson safelight
        gray = ImageOps.grayscale(img)
        gray = ImageEnhance.Contrast(gray).enhance(1.15)
        r = gray.point(lambda v: min(255, int(v * 1.10)))
        g = gray.point(lambda v: int(v * 0.16))
        b = gray.point(lambda v: int(v * 0.14))
        img = Image.merge("RGB", (r, g, b))
        img = ImageEnhance.Brightness(img).enhance(0.75)
    elif mode == "orbital_alarm":
        # Orbital space station red-amber cabin alarm lighting from neutral safe shot
        img = ImageEnhance.Brightness(img).enhance(0.72)
        img = ImageEnhance.Contrast(img).enhance(1.18)
        r, g, b = img.split()
        r = r.point(lambda v: min(255, int(v * 1.32 + 22)))
        g = g.point(lambda v: int(v * 0.54))
        b = b.point(lambda v: int(v * 0.48))
        img = Image.merge("RGB", (r, g, b))
    elif mode == "uv_blacklight":
        # Blackout studio under 365nm UV ultraviolet inspection light
        img = ImageEnhance.Color(img).enhance(0.42)
        img = ImageEnhance.Brightness(img).enhance(0.40)
        img = ImageEnhance.Contrast(img).enhance(1.26)
        r, g, b = img.split()
        r = r.point(lambda v: min(255, int(v * 0.78 + 14)))
        g = g.point(lambda v: int(v * 0.52))
        b = b.point(lambda v: min(255, int(v * 1.62 + 34)))
        img = Image.merge("RGB", (r, g, b))
    elif mode == "kiln_cool":
        # Murano glassblowing studio cooled from molten orange glow to crisp teal-amber daylight
        img = ImageEnhance.Color(img).enhance(0.78)
        img = ImageEnhance.Brightness(img).enhance(0.92)
        img = ImageEnhance.Contrast(img).enhance(1.06)
        r, g, b = img.split()
        r = r.point(lambda v: int(v * 0.74))
        g = g.point(lambda v: min(255, int(v * 0.96)))
        b = b.point(lambda v: min(255, int(v * 1.24 + 10)))
        img = Image.merge("RGB", (r, g, b))
    elif mode == "warm_highlight":
        # Subtle warm illuminated focal shift when a cabinet/lamp/mechanism activates
        img = ImageEnhance.Brightness(img).enhance(1.08)
        img = ImageEnhance.Contrast(img).enhance(1.06)
        img = ImageEnhance.Color(img).enhance(1.12)
        r, g, b = img.split()
        r = r.point(lambda v: min(255, int(v * 1.07)))
        g = g.point(lambda v: min(255, int(v * 1.02)))
        b = b.point(lambda v: int(v * 0.92))
        img = Image.merge("RGB", (r, g, b))
    elif mode == "emerald_vault":
        # Subtle green active-security glow shift
        img = ImageEnhance.Brightness(img).enhance(1.05)
        r, g, b = img.split()
        g = g.point(lambda v: min(255, int(v * 1.08)))
        img = Image.merge("RGB", (r, g, b))
    else:
        raise ValueError(f"Unknown lighting mode: {mode}")

    dst_path.parent.mkdir(parents=True, exist_ok=True)
    img.save(dst_path, "JPEG", quality=86, optimize=True)
    print(f"[LIGHTING] {src_path.name} -> {dst_path.name} ({mode}, {dst_path.stat().st_size} bytes)")


def install_asset_to_xcassets(src_file: Path, asset_name: str, is_png: bool = False) -> None:
    """Installs a single JPEG or transparent PNG into RealEscape/Assets.xcassets/."""
    ext = "png" if is_png else "jpg"
    imgset = XCASSETS_DIR / f"{asset_name}.imageset"
    imgset.mkdir(parents=True, exist_ok=True)
    dst_file = imgset / f"{asset_name}.{ext}"

    if is_png:
        shutil.copy2(src_file, dst_file)
    else:
        im = Image.open(src_file).convert("RGB")
        if im.size != (1280, 720):
            im = ImageOps.fit(im, (1280, 720), method=Image.Resampling.LANCZOS)
        im.save(dst_file, "JPEG", quality=86, optimize=True)

    contents = {
        "images": [
            {
                "filename": f"{asset_name}.{ext}",
                "idiom": "universal",
            }
        ],
        "info": {
            "author": "xcode",
            "version": 1,
        },
    }
    (imgset / "Contents.json").write_text(json.dumps(contents, indent=2) + "\n")


def install_directory(src_dir: Path, is_props: bool = False) -> int:
    """Installs all JPGs (scenes) or PNGs (props) from src_dir to Xcode + Web."""
    count = 0
    if is_props:
        web_target = WEB_IMG_DIR / "props"
        web_target.mkdir(parents=True, exist_ok=True)
        for p in sorted(src_dir.glob("*.png")):
            install_asset_to_xcassets(p, p.stem, is_png=True)
            shutil.copy2(p, web_target / p.name)
            count += 1
    else:
        WEB_IMG_DIR.mkdir(parents=True, exist_ok=True)
        for p in sorted(src_dir.glob("*.jpg")):
            install_asset_to_xcassets(p, p.stem, is_png=False)
            # Also save normalized 1280x720 to Web dir
            im = Image.open(p).convert("RGB")
            if im.size != (1280, 720):
                im = ImageOps.fit(im, (1280, 720), method=Image.Resampling.LANCZOS)
            im.save(WEB_IMG_DIR / p.name, "JPEG", quality=86, optimize=True)
            count += 1
    print(f"[INSTALL] Installed {count} {'props' if is_props else 'scenes'} from {src_dir}")
    return count


def verify_all_assets() -> int:
    """Checks that every image/prop referenced across ALL Swift & Web wave files exists on disk."""
    engine_dir = REALESCAPE_ROOT / "RealEscape" / "Engine"
    store_files = sorted(engine_dir.glob("RealEscapeStore*.swift"))
    store_swift = "\n".join(p.read_text() for p in store_files)
    models_swift = (REALESCAPE_ROOT / "RealEscape" / "Models" / "GameModels.swift").read_text()

    web_root = WEB_IMG_DIR.parent
    web_files = [web_root / "index.html"] + sorted(web_root.glob("wave*.js"))
    web_src = "\n".join(p.read_text() for p in web_files if p.exists())

    xcassets_names = {p.stem for p in XCASSETS_DIR.glob("*.imageset")}
    web_scene_names = {p.stem for p in WEB_IMG_DIR.glob("*.jpg")}
    web_prop_names = {p.stem for p in (WEB_IMG_DIR / "props").glob("*.png")} if (WEB_IMG_DIR / "props").exists() else set()

    # Extract scene refs strictly from photo return/preview expressions across ALL Swift store files + GameModels
    photo_chunks = []
    for p in store_files:
        txt = p.read_text()
        for m in re.finditer(r"var currentPhotoName[A-Za-z0-9]*: String\?? \{(.+?)(?:// MARK:|\n    var |\n    func |\Z)", txt, re.S):
            photo_chunks.append(m.group(1))
    m_prev = re.search(r"var previewImage: String \{(.+?)\n    \}", models_swift, re.S)
    if m_prev:
        photo_chunks.append(m_prev.group(1))
    photo_block = "\n".join(photo_chunks)

    swift_scene_refs = set(re.findall(r'(?:return|\?|:)\s*"((?:re|r\d+)_[a-z0-9_]+)"', photo_block))
    swift_prop_refs = set(re.findall(r'"(prop_[a-z0-9_]+)"', store_swift + "\n" + models_swift))

    # Extract scene & prop refs from Web HTML + wave*.js
    web_scene_refs = set(re.findall(r'((?:re|r\d+)_[a-z0-9_]+)\.jpg', web_src))
    for m in re.finditer(r"ROOM_IMAGES\s*[:=]\s*\{(.+?)\n\s*\}", web_src, re.S):
        web_scene_refs.update(re.findall(r"'((?:re|r\d+)_[a-z0-9_]+)'", m.group(1)))
    web_prop_refs = set(re.findall(r'(prop_[a-z0-9_]+)(?:\.png|[\'"])', web_src))

    missing_xc_scenes = sorted(swift_scene_refs - xcassets_names)
    missing_xc_props = sorted(swift_prop_refs - xcassets_names)
    missing_web_scenes = sorted(web_scene_refs - web_scene_names)
    missing_web_props = sorted(web_prop_refs - web_prop_names)

    print(f"Swift scenes referenced: {len(swift_scene_refs)} | Missing in Assets.xcassets: {len(missing_xc_scenes)}")
    print(f"Swift props referenced:  {len(swift_prop_refs)} | Missing in Assets.xcassets: {len(missing_xc_props)}")
    print(f"Web scenes referenced:   {len(web_scene_refs)} | Missing in web img/:       {len(missing_web_scenes)}")
    print(f"Web props referenced:    {len(web_prop_refs)} | Missing in web img/props/: {len(missing_web_props)}")

    errors = 0
    for label, lst in [
        ("MISSING XC SCENES", missing_xc_scenes),
        ("MISSING XC PROPS", missing_xc_props),
        ("MISSING WEB SCENES", missing_web_scenes),
        ("MISSING WEB PROPS", missing_web_props),
    ]:
        if lst:
            print(f"  !! {label} ({len(lst)}): {lst[:20]}{' ...' if len(lst) > 20 else ''}")
            errors += len(lst)

    if errors == 0:
        print("✅ 100% ASSET PARITY VERIFIED (0 missing scenes, 0 missing props)!")
    return 0 if errors == 0 else 1


def main() -> int:
    parser = argparse.ArgumentParser(description="RealEscape Hybrid Asset Pipeline")
    sub = parser.add_subparsers(dest="cmd", required=True)

    p_slice = sub.add_parser("slice-props", help="Slice white-bg prop sheet into transparent PNGs")
    p_slice.add_argument("sheet", type=Path)
    p_slice.add_argument("--names", required=True, help="Comma-separated prop names in row-major order")
    p_slice.add_argument("--cols", type=int, default=4)
    p_slice.add_argument("--rows", type=int, default=4)
    p_slice.add_argument("--out", type=Path, required=True)
    p_slice.add_argument("--size", type=int, default=320)
    p_slice.add_argument("--no-shadow", action="store_true")

    p_light = sub.add_parser("make-lighting", help="Generate consistent lighting variant from base photo")
    p_light.add_argument("src", type=Path)
    p_light.add_argument("dst", type=Path)
    p_light.add_argument("--mode", required=True, choices=["dark_outage", "moonlit", "golden_sunlit", "red_safelight", "emerald_vault", "orbital_alarm", "uv_blacklight", "kiln_cool", "warm_highlight"])

    p_inst = sub.add_parser("install-dir", help="Install scenes or props to Assets.xcassets and Web")
    p_inst.add_argument("src_dir", type=Path)
    p_inst.add_argument("--props", action="store_true")

    sub.add_parser("verify", help="Verify 100% asset parity across Swift, xcassets, and Web")

    args = parser.parse_args()
    if args.cmd == "slice-props":
        names = [n.strip() for n in args.names.split(",")]
        slice_prop_sheet(args.sheet, names, args.cols, args.rows, args.out, size=args.size, add_shadow=not args.no_shadow)
        return 0
    if args.cmd == "make-lighting":
        make_lighting_variant(args.src, args.dst, args.mode)
        return 0
    if args.cmd == "install-dir":
        install_directory(args.src_dir, is_props=args.props)
        return 0
    if args.cmd == "verify":
        return verify_all_assets()
    return 1


if __name__ == "__main__":
    sys.exit(main())
