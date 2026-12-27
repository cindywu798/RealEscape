import SwiftUI
import UIKit

// MARK: - Wave 5 (Rooms 39–48 · Act 5 Ancient Sanctuaries + Act 6 Cold War & Cryptanalysis) Interactive Puzzle Modals
extension StageOverlaysView {

    // MARK: - Shared Wave 5 Palette & Controls
    private var w5Brass: Color { Color(red: 0.90, green: 0.72, blue: 0.41) }
    private var w5Gold: Color { Color(red: 0.96, green: 0.82, blue: 0.44) }
    private var w5Turquoise: Color { Color(red: 0.22, green: 0.78, blue: 0.76) }
    private var w5Cobalt: Color { Color(red: 0.25, green: 0.50, blue: 0.94) }
    private var w5Crimson: Color { Color(red: 0.84, green: 0.25, blue: 0.26) }
    private var w5Sandstone: Color { Color(red: 0.88, green: 0.56, blue: 0.40) }
    private var w5Olive: Color { Color(red: 0.56, green: 0.70, blue: 0.44) }
    private var w5BlueprintBg: Color { Color(red: 0.05, green: 0.11, blue: 0.17) }
    private var w5BlueprintLine: Color { Color(red: 0.36, green: 0.74, blue: 0.94) }
    private var w5ParchmentGrad: LinearGradient {
        LinearGradient(
            colors: [Color(red: 0.96, green: 0.92, blue: 0.82), Color(red: 0.88, green: 0.81, blue: 0.68)],
            startPoint: .topLeading,
            endPoint: .bottomTrailing
        )
    }

    private func w5StepBtn(_ title: String, action: @escaping () -> Void) -> some View {
        Button(action: action) {
            Text(title)
                .font(.system(size: 11.5, weight: .bold, design: .monospaced))
                .foregroundColor(.white)
                .frame(maxWidth: .infinity)
                .padding(.vertical, 7)
                .background(Color.white.opacity(0.11))
                .overlay(RoundedRectangle(cornerRadius: 7).stroke(w5Brass.opacity(0.32), lineWidth: 1))
                .clipShape(RoundedRectangle(cornerRadius: 7))
        }
    }

    private func w5WarnBanner(_ en: String, _ zh: String) -> some View {
        Text("⚠️ \(store.L(en, zh))")
            .font(.system(size: 10.5, weight: .bold))
            .foregroundColor(Color(red: 1.0, green: 0.72, blue: 0.36))
            .multilineTextAlignment(.center)
            .frame(maxWidth: .infinity)
            .padding(.horizontal, 10)
            .padding(.vertical, 7)
            .background(Color.orange.opacity(0.14))
            .overlay(RoundedRectangle(cornerRadius: 8).stroke(Color.orange.opacity(0.45), lineWidth: 1))
            .clipShape(RoundedRectangle(cornerRadius: 8))
    }

    private func w5CombineCard(
        title: String,
        baseAsset: String,
        combinedAsset: String,
        baseSymbol: String,
        combinedSymbol: String,
        isCombined: Bool,
        holdingCompanion: Bool,
        stampLine: String?,
        statusReadyEN: String,
        statusReadyZH: String,
        statusPendingEN: String,
        statusPendingZH: String,
        hintHoldingEN: String,
        hintHoldingZH: String,
        hintNeedEN: String,
        hintNeedZH: String,
        buttonEN: String,
        buttonZH: String,
        onCombine: @escaping () -> Void
    ) -> some View {
        let asset = isCombined ? combinedAsset : baseAsset
        let sym = isCombined ? combinedSymbol : baseSymbol
        return modalCard(title: title, maxWidth: 405) {
            ZStack {
                RoundedRectangle(cornerRadius: 14)
                    .fill(
                        LinearGradient(
                            colors: [Color(red: 0.16, green: 0.13, blue: 0.10), Color(red: 0.09, green: 0.08, blue: 0.07)],
                            startPoint: .topLeading,
                            endPoint: .bottomTrailing
                        )
                    )
                    .overlay(
                        RoundedRectangle(cornerRadius: 14)
                            .stroke(
                                isCombined
                                    ? Color.green.opacity(0.75)
                                    : (holdingCompanion ? w5Gold : w5Brass.opacity(0.35)),
                                lineWidth: holdingCompanion && !isCombined ? 2.2 : 1.3
                            )
                    )

                VStack(spacing: 8) {
                    if let stamp = stampLine, !stamp.isEmpty {
                        Text(stamp)
                            .font(.system(size: 9.5, weight: .black, design: .monospaced))
                            .tracking(0.8)
                            .foregroundColor(w5Gold)
                            .padding(.horizontal, 9)
                            .padding(.vertical, 3)
                            .background(Color.black.opacity(0.45))
                            .overlay(Capsule().stroke(w5Brass.opacity(0.5), lineWidth: 1))
                            .clipShape(Capsule())
                    }

                    if UIImage(named: asset) != nil {
                        Image(asset)
                            .resizable()
                            .aspectRatio(contentMode: .fit)
                            .frame(width: 108, height: 108)
                    } else {
                        Image(systemName: sym)
                            .font(.system(size: 52))
                            .foregroundColor(isCombined ? .green : w5Gold)
                            .frame(height: 92)
                    }

                    Text(isCombined ? store.L(statusReadyEN, statusReadyZH) : store.L(statusPendingEN, statusPendingZH))
                        .font(.system(size: 11.5, weight: .bold))
                        .foregroundColor(isCombined ? .green : .white.opacity(0.82))
                        .multilineTextAlignment(.center)
                }
                .padding(14)
            }
            .frame(minHeight: 174)
            .onTapGesture { onCombine() }

            Text(
                isCombined
                    ? store.L("Assembly complete and secured in your toolbox.", "装配完成，已收妥至右侧工具箱。")
                    : (holdingCompanion ? store.L(hintHoldingEN, hintHoldingZH) : store.L(hintNeedEN, hintNeedZH))
            )
            .font(.system(size: 12, weight: holdingCompanion && !isCombined ? .bold : .regular))
            .foregroundColor(holdingCompanion && !isCombined ? w5Gold : .white.opacity(0.74))
            .multilineTextAlignment(.center)

            HStack(spacing: 10) {
                if !isCombined {
                    primaryButton(store.L(buttonEN, buttonZH)) { onCombine() }
                }
                secondaryButton(store.L("Close", "关闭")) { store.closeOverlay() }
            }
        }
    }

    private func w5CardinalLabel(_ deg: Int) -> String {
        switch ((deg % 360) + 360) % 360 {
        case 0: return "N"
        case 90: return "E"
        case 180: return "S"
        case 270: return "W"
        default: return "\(deg)°"
        }
    }

    // =========================================================================
    // MARK: - ROOM 39: THE ZELLIGE COURTYARD HAMMAM (3 Modals)
    // =========================================================================

    // MARK: - W5.1 Room 39: Eight-Fold Dihedral Zellige Khatam Rosette Wall
    var r39ZelligeWallModal: some View {
        let tilesPlaced = store.flags.contains("r39_tiles_placed")
        let s1 = store.r39Sectors.count > 0 ? store.r39Sectors[0] : 0
        let s3 = store.r39Sectors.count > 1 ? store.r39Sectors[1] : 0
        let s4 = store.r39Sectors.count > 2 ? store.r39Sectors[2] : 0
        let s6 = store.r39Sectors.count > 3 ? store.r39Sectors[3] : 0
        let solved = (s1 == 1 && s3 == 1 && s4 == 2 && s6 == 2)

        // All 8 radial sectors S0..S7 at 45° intervals; editIdx != nil marks the 4 empty recesses
        let rosetteSpecs: [(name: String, deg: Int, kind: Int, editIdx: Int?)] = [
            ("S0", 0, 2, nil),
            ("S1", 45, s1, 0),
            ("S2", 90, 2, nil),
            ("S3", 135, s3, 1),
            ("S4", 180, s4, 2),
            ("S5", 225, 1, nil),
            ("S6", 270, s6, 3),
            ("S7", 315, 1, nil)
        ]

        let editMeta: [(code: String, deg: Int, idx: Int, val: Int)] = [
            ("S1", 45, 0, s1),
            ("S3", 135, 1, s3),
            ("S4", 180, 2, s4),
            ("S6", 270, 3, s6)
        ]

        return modalCard(title: "✦ \(store.L("Fez Khatam Zellige Rosette", "非斯八角泽利吉星花壁龛"))", maxWidth: 465) {
            if !tilesPlaced {
                w5WarnBanner(
                    "Four mortar recesses are bare — collect the three basin tiles and the fourth kite tile beside the brazier first.",
                    "四处灰浆槽仍空置 — 请先在水池边缘与火盆旁收集齐全部四枚釉面马赛克砖。"
                )
            }

            // 8-Fold Dihedral Star Rosette Diagram
            ZStack {
                RoundedRectangle(cornerRadius: 12)
                    .fill(
                        RadialGradient(
                            colors: [Color(red: 0.14, green: 0.16, blue: 0.22), Color(red: 0.07, green: 0.08, blue: 0.11)],
                            center: .center,
                            startRadius: 12,
                            endRadius: 120
                        )
                    )
                    .overlay(RoundedRectangle(cornerRadius: 12).stroke(solved ? Color.green : w5Brass.opacity(0.55), lineWidth: 1.5))

                ZStack {
                    // Outer Moroccan Plaster Ring & 45° Symmetry Axes
                    Circle()
                        .stroke(w5Brass.opacity(0.32), style: StrokeStyle(lineWidth: 1.2, dash: [4, 4]))
                        .frame(width: 176, height: 176)

                    ForEach(0..<4, id: \.self) { axis in
                        Rectangle()
                            .fill(w5Brass.opacity(0.18))
                            .frame(width: 1, height: 184)
                            .rotationEffect(.degrees(Double(axis) * 45.0))
                    }

                    // Central 8-Pointed Khatam Star Medallion
                    W5StarPolygon(points: 8, innerRatio: 0.48)
                        .fill(solved ? w5Gold : w5Brass.opacity(0.75))
                        .frame(width: 44, height: 44)
                        .shadow(color: solved ? w5Gold.opacity(0.6) : .clear, radius: 8)
                    Text("D8")
                        .font(.system(size: 10, weight: .black, design: .monospaced))
                        .foregroundColor(.black)

                    // 8 Radial Tile Sectors
                    ForEach(rosetteSpecs, id: \.name) { sec in
                        let rad = Double(sec.deg - 90) * .pi / 180.0
                        let rx = CGFloat(cos(rad)) * 70.0
                        let ry = CGFloat(sin(rad)) * 70.0

                        if let idx = sec.editIdx {
                            Button { store.r39CycleSector(idx) } label: {
                                w5ZelligeSectorNode(name: sec.name, deg: sec.deg, kind: sec.kind, isEditable: true)
                            }
                            .offset(x: rx, y: ry)
                        } else {
                            w5ZelligeSectorNode(name: sec.name, deg: sec.deg, kind: sec.kind, isEditable: false)
                                .offset(x: rx, y: ry)
                        }
                    }
                }
                .frame(width: 214, height: 214)
            }
            .frame(height: 218)

            // 4 Interactive Mortar Recess Tile Cyclers
            HStack(spacing: 7) {
                ForEach(editMeta, id: \.idx) { m in
                    let tileText: String = {
                        switch m.val {
                        case 1: return store.L("Turquoise", "绿松石菱")
                        case 2: return store.L("Cobalt Kite", "钴蓝风筝")
                        default: return store.L("Empty", "空槽")
                        }
                    }()
                    let tint: Color = m.val == 1 ? w5Turquoise : (m.val == 2 ? w5Cobalt : Color.white.opacity(0.55))

                    Button { store.r39CycleSector(m.idx) } label: {
                        VStack(spacing: 4) {
                            Text("\(m.code) · \(m.deg)°")
                                .font(.system(size: 10.5, weight: .black, design: .monospaced))
                                .foregroundColor(w5Gold)
                            Text(tileText)
                                .font(.system(size: 10, weight: .heavy))
                                .foregroundColor(m.val == 0 ? .white.opacity(0.65) : .white)
                                .lineLimit(1)
                                .minimumScaleFactor(0.8)
                        }
                        .frame(maxWidth: .infinity)
                        .padding(.vertical, 8)
                        .background(m.val == 0 ? Color.white.opacity(0.06) : tint.opacity(0.32))
                        .overlay(RoundedRectangle(cornerRadius: 8).stroke(tint, lineWidth: m.val == 0 ? 1 : 1.6))
                        .clipShape(RoundedRectangle(cornerRadius: 8))
                    }
                }
            }

            Text(store.L("Tap recesses S1, S3, S4, or S6 to cycle glazed tiles and restore 8-fold radial symmetry.", "点击空槽 S1、S3、S4 或 S6 切换釉面砖型，复原八重径向对称星花。"))
                .font(.system(size: 11))
                .foregroundColor(.white.opacity(0.74))
                .multilineTextAlignment(.center)

            secondaryButton(store.L("Close", "关闭")) { store.closeOverlay() }
        }
    }

    private func w5ZelligeSectorNode(name: String, deg: Int, kind: Int, isEditable: Bool) -> some View {
        let strokeCol: Color = kind == 1 ? w5Turquoise : (kind == 2 ? w5Gold : (isEditable ? Color.orange.opacity(0.8) : Color.white.opacity(0.3)))
        return VStack(spacing: 1) {
            ZStack {
                if kind == 1 {
                    W5LozengeShape()
                        .fill(w5Turquoise)
                        .overlay(W5LozengeShape().stroke(Color.white.opacity(0.8), lineWidth: 1))
                        .frame(width: 18, height: 22)
                        .rotationEffect(.degrees(Double(deg)))
                } else if kind == 2 {
                    W5KiteShape()
                        .fill(LinearGradient(colors: [w5Cobalt, w5Gold], startPoint: .top, endPoint: .bottom))
                        .overlay(W5KiteShape().stroke(w5Gold, lineWidth: 1))
                        .frame(width: 18, height: 22)
                        .rotationEffect(.degrees(Double(deg)))
                } else {
                    Circle()
                        .stroke(Color.orange.opacity(0.85), style: StrokeStyle(lineWidth: 1.5, dash: [3, 2]))
                        .frame(width: 20, height: 20)
                    Text("?")
                        .font(.system(size: 10, weight: .black, design: .monospaced))
                        .foregroundColor(.orange)
                }
            }
            Text("\(name)")
                .font(.system(size: 8, weight: .black, design: .monospaced))
                .foregroundColor(isEditable ? w5Gold : .white.opacity(0.82))
        }
        .frame(width: 38, height: 38)
        .background(isEditable ? Color.black.opacity(0.55) : Color.white.opacity(0.08))
        .overlay(RoundedRectangle(cornerRadius: 8).stroke(strokeCol, lineWidth: isEditable ? 1.5 : 1))
        .clipShape(RoundedRectangle(cornerRadius: 8))
    }

    // MARK: - W5.2 Room 39: Hammered Copper Ewer + Hot-Water Bronze Dipper Combine
    var inspectCopperEwerModal: some View {
        let isFilled = store.flags.contains("r39_ewer_filled") || store.inv.contains("steamingEwer")
        let holdingCompanion = store.selectedItem == "bronzeDipper" || store.selectedItem == "copperEwer"

        return w5CombineCard(
            title: "🫖 \(store.L("Hammered Copper Ewer", "锤纹紫铜细口水壶"))",
            baseAsset: "prop_copper_ewer",
            combinedAsset: "prop_steaming_ewer",
            baseSymbol: "drop.triangle",
            combinedSymbol: "humidity.fill",
            isCombined: isFilled,
            holdingCompanion: holdingCompanion,
            stampLine: store.L("FEZ HAMMAM · THERMAL SPRING POURER", "非斯蒸汽浴室 · 滚烫热泉水壶"),
            statusReadyEN: "FILLED WITH BOILING SPRING WATER — READY FOR BASALT BRAZIER",
            statusReadyZH: "已注满滚烫热泉水 — 可倾倒至玄武岩火盆激起蒸汽",
            statusPendingEN: "Empty long-spouted Fez copper ewer — needs boiling thermal spring water",
            statusPendingZH: "空的非斯细口紫铜壶 — 需盛入滚烫温泉水方能蒸发成雾",
            hintHoldingEN: "✋ Holding Hot-Water Bronze Dipper — tap above to decant boiling water into the ewer!",
            hintHoldingZH: "✋ 已拿起热泉青铜水瓢 — 点击上方紫铜壶倒入滚烫泉水！",
            hintNeedEN: "Select Hot-Water Bronze Dipper (or Copper Ewer) from the toolbox first, then tap above.",
            hintNeedZH: "请先从右侧工具箱选中「盛满热泉水的青铜水瓢」（或紫铜壶），再点击上方灌装。",
            buttonEN: "Pour Boiling Water",
            buttonZH: "倒入热泉水",
            onCombine: { store.handleAction("r39_combineEwer") }
        )
    }

    // MARK: - W5.3 Room 39: Fogged Silvered Arch Mirror & 4 Cedar Door Polygon Dials
    var r39MirrorCipherModal: some View {
        let reflectedStars = [12, 6, 8, 5]
        let d0 = store.r39DoorDials.count > 0 ? store.r39DoorDials[0] : 5
        let d1 = store.r39DoorDials.count > 1 ? store.r39DoorDials[1] : 5
        let d2 = store.r39DoorDials.count > 2 ? store.r39DoorDials[2] : 5
        let d3 = store.r39DoorDials.count > 3 ? store.r39DoorDials[3] : 5
        let currentDials = [d0, d1, d2, d3]
        let solved = (currentDials == [5, 8, 6, 12])

        return modalCard(title: "🪞 \(store.L("Fogged Mirror & Cedar Star Dials", "雾镜星芒密文与雪松门拨盘"))", maxWidth: 465) {
            // Fogged Silvered Arch Mirror Reflection Strip
            VStack(spacing: 7) {
                HStack {
                    Text(store.L("OPPOSITE SILVERED MIRROR (STEAM-FOGGED)", "对面拱形银镜（蒸汽显影蜡纹）"))
                        .font(.system(size: 9.5, weight: .heavy, design: .monospaced))
                        .foregroundColor(w5Turquoise)
                    Spacer()
                    Text(store.L("L ↔ R REFLECTED", "左右镜像倒置"))
                        .font(.system(size: 9, weight: .black, design: .monospaced))
                        .foregroundColor(w5Gold)
                }

                HStack(spacing: 8) {
                    ForEach(Array(reflectedStars.enumerated()), id: \.offset) { idx, pts in
                        VStack(spacing: 4) {
                            ZStack {
                                Circle()
                                    .fill(Color.white.opacity(0.10))
                                    .overlay(Circle().stroke(Color.white.opacity(0.35), style: StrokeStyle(lineWidth: 1.2, dash: [3, 2])))
                                    .frame(width: 48, height: 48)
                                W5StarPolygon(points: pts, innerRatio: 0.48)
                                    .fill(Color(red: 0.84, green: 0.96, blue: 0.98))
                                    .frame(width: 34, height: 34)
                                    .shadow(color: w5Turquoise.opacity(0.6), radius: 5)
                            }
                            Text("\(pts)-\(store.L("pt", "角"))")
                                .font(.system(size: 10.5, weight: .black, design: .monospaced))
                                .foregroundColor(.white.opacity(0.92))
                            Text("M\(idx + 1)")
                                .font(.system(size: 8.5, weight: .bold, design: .monospaced))
                                .foregroundColor(.white.opacity(0.5))
                        }
                        .frame(maxWidth: .infinity)
                    }
                }
                .padding(.vertical, 8)
                .padding(.horizontal, 6)
                .background(
                    LinearGradient(
                        colors: [Color(red: 0.16, green: 0.22, blue: 0.26), Color(red: 0.10, green: 0.14, blue: 0.18)],
                        startPoint: .topLeading,
                        endPoint: .bottomTrailing
                    )
                )
                .overlay(RoundedRectangle(cornerRadius: 10).stroke(Color.white.opacity(0.28), lineWidth: 1.3))
                .clipShape(RoundedRectangle(cornerRadius: 10))
            }
            .padding(10)
            .background(Color.white.opacity(0.04))
            .clipShape(RoundedRectangle(cornerRadius: 11))

            // 4 Carved Cedar Mashrabiya Door Star-Polygon Dials (Left-to-Right D1..D4)
            VStack(spacing: 6) {
                HStack {
                    Text(store.L("CARVED CEDAR DOOR LOCK DIALS (LEFT → RIGHT)", "雕花雪松格栅门星形锁盘（从左至右）"))
                        .font(.system(size: 9.5, weight: .heavy, design: .monospaced))
                        .foregroundColor(solved ? .green : w5Brass)
                    Spacer()
                    Text(solved ? "✓ \(store.L("UNPINNED", "已脱销"))" : "5 · 6 · 8 · 10 · 12")
                        .font(.system(size: 9, weight: .bold, design: .monospaced))
                        .foregroundColor(solved ? .green : .white.opacity(0.6))
                }

                HStack(spacing: 8) {
                    ForEach(0..<4, id: \.self) { i in
                        let val = currentDials[i]
                        VStack(spacing: 5) {
                            Text("D\(i + 1)")
                                .font(.system(size: 10, weight: .black, design: .monospaced))
                                .foregroundColor(w5Brass)

                            ZStack {
                                RoundedRectangle(cornerRadius: 8)
                                    .fill(Color(red: 0.22, green: 0.14, blue: 0.08))
                                    .overlay(RoundedRectangle(cornerRadius: 8).stroke(solved ? Color.green : w5Gold.opacity(0.65), lineWidth: 1.4))
                                    .frame(height: 54)
                                W5StarPolygon(points: val, innerRatio: 0.48)
                                    .fill(solved ? Color.green : w5Gold)
                                    .frame(width: 34, height: 34)
                                    .animation(.easeOut(duration: 0.16), value: val)
                            }

                            Text("\(val)-\(store.L("pt", "角"))")
                                .font(.system(size: 12, weight: .black, design: .monospaced))
                                .foregroundColor(.white)

                            HStack(spacing: 4) {
                                w5StepBtn("−") { store.r39StepDoorDial(index: i, delta: -1) }
                                w5StepBtn("+") { store.r39StepDoorDial(index: i, delta: 1) }
                            }
                        }
                        .frame(maxWidth: .infinity)
                        .padding(7)
                        .background(Color.white.opacity(0.05))
                        .overlay(RoundedRectangle(cornerRadius: 10).stroke(solved ? Color.green.opacity(0.7) : w5Brass.opacity(0.38), lineWidth: 1.1))
                        .clipShape(RoundedRectangle(cornerRadius: 10))
                    }
                }
            }

            secondaryButton(store.L("Close", "关闭")) { store.closeOverlay() }
        }
    }

    // =========================================================================
    // MARK: - ROOM 40: THE OTTOMAN SPICE VAULT (3 Modals)
    // =========================================================================

    // MARK: - W5.4 Room 40: Four-Spice Aroma-Color Matrix & Brass Censer
    var r40SpiceMatrixModal: some View {
        let urns: [(id: Int, roman: String, hueEN: String, hueZH: String, aromaEN: String, aromaZH: String, swatch: Color)] = [
            (1, "I", "Golden Powder", "金黄粉末", "Earthy · Peppery", "泥土 · 辛香微苦", Color(red: 0.92, green: 0.72, blue: 0.16)),
            (2, "II", "Crimson Threads", "绯红花丝", "Honey · Floral", "蜜香 · 花韵", Color(red: 0.84, green: 0.18, blue: 0.22)),
            (3, "III", "Sage-Green Pods", "鼠尾草绿荚", "Camphor · Citrus", "樟木 · 柑橘清香", Color(red: 0.44, green: 0.68, blue: 0.42)),
            (4, "IV", "Dark Ruby Berries", "深宝石红碎果", "Sharp Lemon-Tart", "锐利柠檬酸涩", Color(red: 0.56, green: 0.10, blue: 0.26))
        ]
        let solved = (store.r40SpiceSeq == [4, 2, 3, 1])

        return modalCard(title: "🌶️ \(store.L("Ottoman Guild Spice Censer", "奥斯曼香料行会四盏铜炉"))", maxWidth: 465) {
            // Illuminated Ottoman Guild Tablet Order Strip
            VStack(spacing: 5) {
                Text("GRAND BAZAAR GUILD TABLET · ISTANBUL 1648")
                    .font(.system(size: 9, weight: .heavy, design: .monospaced))
                    .foregroundColor(Color(red: 0.40, green: 0.24, blue: 0.10))
                Text(store.L("CENSER ORDER: TART-RUBY → FLORAL-CRIMSON → CITRUS-GREEN → EARTHY-GOLD", "香炉投料顺序：酸涩宝石红 → 蜜香绯红 → 柑橘樟绿 → 辛香暖金"))
                    .font(.system(size: 10.5, weight: .black, design: .serif))
                    .foregroundColor(Color(red: 0.22, green: 0.11, blue: 0.06))
                    .multilineTextAlignment(.center)
            }
            .frame(maxWidth: .infinity)
            .padding(10)
            .background(w5ParchmentGrad)
            .overlay(RoundedRectangle(cornerRadius: 10).stroke(w5Brass, lineWidth: 1.8))
            .clipShape(RoundedRectangle(cornerRadius: 10))

            // 4-Cup Brass Censer Tally Slots
            HStack(spacing: 8) {
                ForEach(0..<4, id: \.self) { slot in
                    let hasVal = slot < store.r40SpiceSeq.count
                    let urnVal = hasVal ? store.r40SpiceSeq[slot] : 0
                    let roman = urns.first(where: { $0.id == urnVal })?.roman ?? "—"
                    let swatch = urns.first(where: { $0.id == urnVal })?.swatch ?? Color.white.opacity(0.12)

                    VStack(spacing: 3) {
                        Text("\(store.L("Cup", "炉盏")) \(slot + 1)")
                            .font(.system(size: 9, weight: .bold, design: .monospaced))
                            .foregroundColor(.white.opacity(0.6))
                        HStack(spacing: 4) {
                            Circle()
                                .fill(hasVal ? swatch : Color.white.opacity(0.12))
                                .frame(width: 10, height: 10)
                            Text(hasVal ? "\(store.L("Urn", "瓮")) \(roman)" : "—")
                                .font(.system(size: 12.5, weight: .black, design: .monospaced))
                                .foregroundColor(solved ? .green : (hasVal ? w5Gold : .white.opacity(0.35)))
                        }
                    }
                    .frame(maxWidth: .infinity)
                    .padding(.vertical, 7)
                    .background(Color.white.opacity(0.06))
                    .overlay(RoundedRectangle(cornerRadius: 8).stroke(solved ? Color.green : (hasVal ? w5Gold.opacity(0.75) : Color.white.opacity(0.15)), lineWidth: 1.2))
                    .clipShape(RoundedRectangle(cornerRadius: 8))
                }
            }

            // 4 Unlabeled Copper Spice Urn Buttons (2x2 Grid)
            LazyVGrid(columns: [GridItem(.flexible(), spacing: 8), GridItem(.flexible(), spacing: 8)], spacing: 8) {
                ForEach(urns, id: \.id) { u in
                    let alreadyUsed = store.r40SpiceSeq.contains(u.id)
                    Button { store.r40SpoonUrn(u.id) } label: {
                        HStack(spacing: 10) {
                            ZStack {
                                Circle()
                                    .fill(u.swatch)
                                    .frame(width: 34, height: 34)
                                    .overlay(Circle().stroke(w5Gold, lineWidth: 1.6))
                                Text(u.roman)
                                    .font(.system(size: 13, weight: .black, design: .serif))
                                    .foregroundColor(.white)
                                    .shadow(color: .black.opacity(0.75), radius: 2)
                            }
                            VStack(alignment: .leading, spacing: 2) {
                                Text("\(store.L("Copper Urn", "紫铜瓮")) \(u.roman)")
                                    .font(.system(size: 12, weight: .black))
                                    .foregroundColor(w5Gold)
                                Text(store.L(u.hueEN, u.hueZH))
                                    .font(.system(size: 10, weight: .bold))
                                    .foregroundColor(.white.opacity(0.92))
                                Text(store.L(u.aromaEN, u.aromaZH))
                                    .font(.system(size: 9.5))
                                    .foregroundColor(.white.opacity(0.68))
                            }
                            Spacer(minLength: 0)
                        }
                        .padding(9)
                        .background(alreadyUsed ? u.swatch.opacity(0.24) : Color.white.opacity(0.06))
                        .overlay(RoundedRectangle(cornerRadius: 10).stroke(alreadyUsed ? w5Gold : w5Brass.opacity(0.38), lineWidth: 1.2))
                        .clipShape(RoundedRectangle(cornerRadius: 10))
                    }
                }
            }

            HStack(spacing: 10) {
                secondaryButton(store.L("Empty Censer", "清空香炉")) {
                    store.r40SpiceSeq = []
                    SoundManager.shared.playBrassClick()
                }
                secondaryButton(store.L("Close", "关闭")) { store.closeOverlay() }
            }
        }
    }

    // MARK: - W5.5 Room 40: Ottoman Two-Pan Oka-to-Dirhem Brass Balance Scale
    var r40OttomanScaleModal: some View {
        let bowlIn = store.flags.contains("r40_bowl_in")
        let w145In = store.flags.contains("r40_w145_in")
        let weightVals = [400, 200, 145, 115, 90, 45]

        let rightSum: Int = {
            var total = 0
            for i in 0..<weightVals.count {
                if i < store.r40Weights.count && store.r40Weights[i] {
                    total += weightVals[i]
                }
            }
            return total
        }()
        let leftMass = bowlIn ? 460 : 0
        let diff = rightSum - leftMass
        let tiltDeg = max(-15.0, min(15.0, Double(diff) * 0.045))
        let balanced = bowlIn && (rightSum == 460)

        return modalCard(title: "⚖️ \(store.L("Ottoman Oka-Dirhem Brass Scale", "奥斯曼奥卡—迪拉姆黄铜天平"))", maxWidth: 465) {
            // Imperial Metrology & Tribute Invoice Plaque
            VStack(spacing: 4) {
                Text("IMPERIAL METROLOGY · 1 OKA = 400 DIRHEMS")
                    .font(.system(size: 10, weight: .black, design: .monospaced))
                    .foregroundColor(w5Gold)
                Text(store.L("Palace Tribute Bowl: Sumac 0.25 + Saffron 0.10 + Cardamom 0.35 + Turmeric 0.45 Oka", "御用香料碗配方：漆树果 0.25 + 藏红花 0.10 + 小豆蔻 0.35 + 姜黄 0.45 奥卡"))
                    .font(.system(size: 10, weight: .bold))
                    .foregroundColor(.white.opacity(0.84))
                    .multilineTextAlignment(.center)
            }
            .frame(maxWidth: .infinity)
            .padding(9)
            .background(Color.white.opacity(0.05))
            .overlay(RoundedRectangle(cornerRadius: 9).stroke(w5Brass.opacity(0.5), lineWidth: 1.2))
            .clipShape(RoundedRectangle(cornerRadius: 9))

            if !bowlIn || !w145In {
                w5WarnBanner(
                    !bowlIn
                        ? "Left pan is empty — unlock the spice censer first to seat the Sealed Royal Spice Bowl and 145-Dirhem Weight."
                        : "The 145-Dirhem bell weight slot is empty — place the unlocked 145-Dirhem Weight on the rack.",
                    !bowlIn
                        ? "左侧秤盘为空 — 请先解开香炉抽屉，取回「御用香料碗」与「145迪拉姆砝码」放上天平。"
                        : "145 迪拉姆砝码位空缺 — 请先将解锁获得的「145迪拉姆黄铜砝码」安放就位。"
                )
            }

            // Animated Two-Pan Brass Balance Beam
            ZStack {
                RoundedRectangle(cornerRadius: 11)
                    .fill(Color(red: 0.08, green: 0.07, blue: 0.06))
                    .overlay(RoundedRectangle(cornerRadius: 11).stroke(balanced ? Color.green : w5Brass.opacity(0.45), lineWidth: 1.4))

                VStack(spacing: 0) {
                    // Status Readout
                    HStack {
                        Text(bowlIn ? store.L("LEFT: ROYAL BOWL", "左盘：御用香料碗") : store.L("LEFT: EMPTY", "左盘：空"))
                            .font(.system(size: 9.5, weight: .bold, design: .monospaced))
                            .foregroundColor(bowlIn ? w5Sandstone : .white.opacity(0.45))
                        Spacer()
                        Text(balanced ? "✓ \(store.L("DEAD LEVEL", "精准配平"))" : "\(store.L("RIGHT", "右盘")): \(rightSum) drh")
                            .font(.system(size: 11.5, weight: .black, design: .monospaced))
                            .foregroundColor(balanced ? .green : w5Gold)
                    }
                    .padding(.horizontal, 12)
                    .padding(.top, 8)

                    ZStack {
                        // Central Brass Pillar
                        Rectangle()
                            .fill(LinearGradient(colors: [w5Gold, Color(red: 0.45, green: 0.32, blue: 0.14)], startPoint: .leading, endPoint: .trailing))
                            .frame(width: 8, height: 68)
                            .offset(y: 12)
                        RoundedRectangle(cornerRadius: 4)
                            .fill(w5Brass)
                            .frame(width: 66, height: 8)
                            .offset(y: 44)

                        // Tilting Balance Arm + Hanging Pans
                        ZStack {
                            RoundedRectangle(cornerRadius: 3)
                                .fill(balanced ? Color.green : w5Gold)
                                .frame(width: 248, height: 6)

                            // Center Pointer Needle
                            Rectangle()
                                .fill(balanced ? Color.green : w5Crimson)
                                .frame(width: 2.5, height: 22)
                                .offset(y: -12)

                            // Left Pan (Royal Spice Bowl)
                            VStack(spacing: 0) {
                                Rectangle().fill(w5Brass.opacity(0.65)).frame(width: 1.5, height: 24)
                                Capsule()
                                    .fill(bowlIn ? w5Sandstone : Color.white.opacity(0.25))
                                    .frame(width: 68, height: 12)
                                    .overlay(
                                        Text(bowlIn ? "1.15 Oka" : "—")
                                            .font(.system(size: 8.5, weight: .black, design: .monospaced))
                                            .foregroundColor(.black)
                                    )
                            }
                            .offset(x: -112, y: 18)

                            // Right Pan (Selected Dirhem Weights)
                            VStack(spacing: 0) {
                                Rectangle().fill(w5Brass.opacity(0.65)).frame(width: 1.5, height: 24)
                                Capsule()
                                    .fill(rightSum > 0 ? w5Gold : Color.white.opacity(0.25))
                                    .frame(width: 68, height: 12)
                                    .overlay(
                                        Text("\(rightSum)")
                                            .font(.system(size: 8.5, weight: .black, design: .monospaced))
                                            .foregroundColor(.black)
                                    )
                            }
                            .offset(x: 112, y: 18)
                        }
                        .offset(y: -14)
                        .rotationEffect(.degrees(tiltDeg))
                        .animation(.spring(response: 0.34, dampingFraction: 0.7), value: tiltDeg)
                    }
                    .frame(height: 92)
                }
            }
            .frame(height: 116)

            // 6 Brass Bell Weights Toggle Grid [400, 200, 145, 115, 90, 45]
            LazyVGrid(columns: [GridItem(.flexible(), spacing: 7), GridItem(.flexible(), spacing: 7), GridItem(.flexible(), spacing: 7)], spacing: 7) {
                ForEach(0..<weightVals.count, id: \.self) { i in
                    let w = weightVals[i]
                    let active = i < store.r40Weights.count ? store.r40Weights[i] : false
                    let locked = (i == 2 && !w145In)

                    Button { store.r40ToggleWeight(i) } label: {
                        VStack(spacing: 3) {
                            HStack(spacing: 3) {
                                Image(systemName: locked ? "lock.fill" : "scalemass.fill")
                                    .font(.system(size: 11))
                                Text("\(w)")
                                    .font(.system(size: 14, weight: .black, design: .monospaced))
                            }
                            .foregroundColor(active ? .black : (locked ? .orange : w5Gold))

                            Text(w == 400 ? store.L("1 Oka (400)", "1奥卡 (400)") : (locked ? store.L("Missing", "缺失") : store.L("Dirhems", "迪拉姆")))
                                .font(.system(size: 8.5, weight: .bold))
                                .foregroundColor(active ? .black.opacity(0.8) : (locked ? .orange : .white.opacity(0.62)))
                        }
                        .frame(maxWidth: .infinity)
                        .padding(.vertical, 8)
                        .background(active ? w5Gold : Color.white.opacity(0.06))
                        .overlay(RoundedRectangle(cornerRadius: 9).stroke(locked ? Color.orange.opacity(0.75) : (active ? w5Gold : w5Brass.opacity(0.4)), lineWidth: 1.2))
                        .clipShape(RoundedRectangle(cornerRadius: 9))
                    }
                }
            }

            secondaryButton(store.L("Close", "关闭")) { store.closeOverlay() }
        }
    }

    // MARK: - W5.6 Room 40: Hollow Ottoman Screw-Key Barrel + Threaded Brass Key Bit Combine
    var inspectOttomanKeyModal: some View {
        let isForged = store.flags.contains("r40_key_forged") || store.inv.contains("ottomanPadlockKey")
        let holdingCompanion = store.selectedItem == "ottomanKeyBit" || store.selectedItem == "screwKeyBarrel"

        return w5CombineCard(
            title: "🔑 \(store.L("Ottoman Cylindrical Screw-Key", "奥斯曼圆柱螺旋锁钥匙"))",
            baseAsset: "prop_screw_barrel",
            combinedAsset: "prop_ottoman_key",
            baseSymbol: "cylinder",
            combinedSymbol: "key.fill",
            isCombined: isForged,
            holdingCompanion: holdingCompanion,
            stampLine: store.L("ISTANBUL VAULT · REVERSE-THREAD PADLOCK", "伊斯坦布尔密窖 · 反向内螺纹铜锁"),
            statusReadyEN: "KEY BIT THREADED — OTTOMAN SCREW-KEY READY FOR CHAIN PADLOCK",
            statusReadyZH: "齿端已旋紧 — 奥斯曼圆柱螺旋钥匙组装完毕，可开启铜链锁",
            statusPendingEN: "Hollow brass screw-key barrel — internal reverse-thread sleeve lacks key bit",
            statusPendingZH: "空心黄铜螺旋钥管 — 内部反向螺纹套筒缺少钥匙齿端",
            hintHoldingEN: "✋ Holding Threaded Brass Key Bit — tap above to twist it into the hollow barrel!",
            hintHoldingZH: "✋ 已拿起螺纹黄铜钥匙齿端 — 点击上方钥管旋拧组装！",
            hintNeedEN: "Select Threaded Brass Key Bit (or Screw-Key Barrel) from the toolbox first, then tap above.",
            hintNeedZH: "请先从右侧工具箱选中「螺纹黄铜钥匙齿端」（或空心钥管），再点击上方组装。",
            buttonEN: "Thread Key Bit",
            buttonZH: "旋装钥匙齿端",
            onCombine: { store.handleAction("r40_combineKey") }
        )
    }

    // =========================================================================
    // MARK: - ROOM 41: THE KYOTO URUSHI STUDIO (3 Modals)
    // =========================================================================

    // MARK: - W5.7 Room 41: Silk-Capped Bamboo Tube + Fine Gold Kinpun Combine
    var inspectFunzutsuModal: some View {
        let isLoaded = store.flags.contains("r41_tube_loaded") || store.inv.contains("filledFunzutsu")
        let holdingCompanion = store.selectedItem == "goldPowder" || store.selectedItem == "bambooTube"

        return w5CombineCard(
            title: "🎋 \(store.L("Maki-e Bamboo Funzutsu", "京都莳绘竹制金粉筒"))",
            baseAsset: "prop_bamboo_tube",
            combinedAsset: "prop_funzutsu",
            baseSymbol: "aqi.medium",
            combinedSymbol: "sparkles",
            isCombined: isLoaded,
            holdingCompanion: holdingCompanion,
            stampLine: store.L("EDO KYOTO URUSHI · SILK-MESH DUSTER", "江户京都漆艺 · 丝网洒金粉筒"),
            statusReadyEN: "LOADED WITH FINE GOLD KINPUN — READY TO DUST KATAZOME STENCILS",
            statusReadyZH: "已装填极细纯金粉 — 可在金莳绘漏版上轻敲洒金显影",
            statusPendingEN: "Empty silk-capped bamboo dusting tube — requires Fine Gold Kinpun powder",
            statusPendingZH: "空丝网竹制粉筒 — 尚未装入极细金粉包",
            hintHoldingEN: "✋ Holding Fine Gold Kinpun — tap above to load the bamboo dusting tube!",
            hintHoldingZH: "✋ 已拿起极细金粉包 — 点击上方竹筒装填金粉！",
            hintNeedEN: "Select Packet of Fine Gold Kinpun (or Bamboo Tube) from the toolbox first, then tap above.",
            hintNeedZH: "请先从右侧工具箱选中「极细金粉包」（或丝网竹筒），再点击上方装填。",
            buttonEN: "Load Gold Kinpun",
            buttonZH: "装填极细金粉",
            onCombine: { store.handleAction("r41_combineFunzutsu") }
        )
    }

    // MARK: - W5.8 Room 41: Three-Layer Katazome Mulberry-Paper Maki-e Stencils
    var r41MakieStencilModal: some View {
        let a0 = store.r41Angles.count > 0 ? ((store.r41Angles[0] % 360) + 360) % 360 : 0
        let a1 = store.r41Angles.count > 1 ? ((store.r41Angles[1] % 360) + 360) % 360 : 0
        let a2 = store.r41Angles.count > 2 ? ((store.r41Angles[2] % 360) + 360) % 360 : 0
        let aligned = (a0 == 180 && a1 == 270 && a2 == 90)

        let layers: [(idx: Int, icon: String, en: String, zh: String, deg: Int, tint: Color)] = [
            (0, "🌲", "Layer 1 · Pine", "一层 · 青松", a0, Color(red: 0.44, green: 0.78, blue: 0.50)),
            (1, "🌊", "Layer 2 · Waves", "二层 · 沧浪", a1, w5BlueprintLine),
            (2, "🕊️", "Layer 3 · Cranes", "三层 · 仙鹤", a2, w5Gold)
        ]

        return modalCard(title: "✨ \(store.L("Katazome Maki-e Stencil Rig", "三层金莳绘型染漏版架"))", maxWidth: 465) {
            // Tokonoma Hanging Scroll Cardinal Rule Strip
            VStack(spacing: 3) {
                Text(store.L("TOKONOMA SCROLL COMPOSITION · N 0° · E 90° · S 180° · W 270°", "床之间挂轴方位规制 · 北 0° · 东 90° · 南 180° · 西 270°"))
                    .font(.system(size: 9, weight: .heavy, design: .monospaced))
                    .foregroundColor(w5Brass)
                Text(store.L("Pine rooted South  ·  Waves cresting West  ·  Cranes ascending East", "青松扎根朝南  ·  沧浪涌向西方  ·  丹鹤飞升东方"))
                    .font(.system(size: 11.5, weight: .black, design: .serif))
                    .foregroundColor(w5Gold)
                    .multilineTextAlignment(.center)
            }
            .frame(maxWidth: .infinity)
            .padding(9)
            .background(Color.white.opacity(0.05))
            .overlay(RoundedRectangle(cornerRadius: 9).stroke(w5Brass.opacity(0.48), lineWidth: 1.2))
            .clipShape(RoundedRectangle(cornerRadius: 9))

            // Concentric Rotating 3-Layer Stencil Optical Registration Window
            ZStack {
                RoundedRectangle(cornerRadius: 12)
                    .fill(Color(red: 0.07, green: 0.06, blue: 0.05))
                    .overlay(RoundedRectangle(cornerRadius: 12).stroke(aligned ? w5Gold : w5Brass.opacity(0.45), lineWidth: aligned ? 2 : 1.3))

                // Cardinal Rim Markers
                Group {
                    Text("N").font(.system(size: 9, weight: .black, design: .monospaced)).foregroundColor(.white.opacity(0.55)).offset(y: -86)
                    Text("S").font(.system(size: 9, weight: .black, design: .monospaced)).foregroundColor(.white.opacity(0.55)).offset(y: 86)
                    Text("W").font(.system(size: 9, weight: .black, design: .monospaced)).foregroundColor(.white.opacity(0.55)).offset(x: -96)
                    Text("E").font(.system(size: 9, weight: .black, design: .monospaced)).foregroundColor(.white.opacity(0.55)).offset(x: 96)
                }

                // Ring 1 (Outer): Pine
                w5StencilRing(diameter: 152, deg: a0, icon: "🌲", color: layers[0].tint)
                // Ring 2 (Middle): Waves
                w5StencilRing(diameter: 116, deg: a1, icon: "🌊", color: layers[1].tint)
                // Ring 3 (Inner): Cranes
                w5StencilRing(diameter: 80, deg: a2, icon: "🕊️", color: layers[2].tint)

                // Central Lacquer Prescription Aperture
                VStack(spacing: 1) {
                    Text(aligned ? "74% RH" : "??% RH")
                        .font(.system(size: 11.5, weight: .black, design: .monospaced))
                        .foregroundColor(aligned ? w5Gold : .white.opacity(0.4))
                    Text(aligned ? "24°C" : "??°C")
                        .font(.system(size: 11.5, weight: .black, design: .monospaced))
                        .foregroundColor(aligned ? w5Gold : .white.opacity(0.4))
                }
                .padding(6)
                .background(Color.black.opacity(0.75))
                .overlay(Circle().stroke(aligned ? w5Gold : Color.white.opacity(0.2), lineWidth: 1.2))
                .clipShape(Circle())
            }
            .frame(height: 192)

            // 3 Interactive +90° Rotation Cards
            HStack(spacing: 8) {
                ForEach(layers, id: \.idx) { layer in
                    Button { store.r41RotateStencil(layer.idx) } label: {
                        VStack(spacing: 4) {
                            Text("\(layer.icon) \(store.L(layer.en, layer.zh))")
                                .font(.system(size: 10, weight: .heavy))
                                .foregroundColor(layer.tint)
                                .lineLimit(1)
                                .minimumScaleFactor(0.8)
                            Text("\(layer.deg)° · \(w5CardinalLabel(layer.deg))")
                                .font(.system(size: 15, weight: .black, design: .monospaced))
                                .foregroundColor(.white)
                            Text("↻ +90°")
                                .font(.system(size: 9.5, weight: .bold, design: .monospaced))
                                .foregroundColor(.black)
                                .padding(.horizontal, 8)
                                .padding(.vertical, 3)
                                .background(layer.tint)
                                .clipShape(Capsule())
                        }
                        .frame(maxWidth: .infinity)
                        .padding(.vertical, 8)
                        .background(Color.white.opacity(0.06))
                        .overlay(RoundedRectangle(cornerRadius: 10).stroke(layer.tint.opacity(0.55), lineWidth: 1.2))
                        .clipShape(RoundedRectangle(cornerRadius: 10))
                    }
                }
            }

            secondaryButton(store.L("Close", "关闭")) { store.closeOverlay() }
        }
    }

    private func w5StencilRing(diameter: CGFloat, deg: Int, icon: String, color: Color) -> some View {
        ZStack {
            Circle()
                .stroke(color.opacity(0.55), style: StrokeStyle(lineWidth: 2.2, dash: [6, 3]))
                .frame(width: diameter, height: diameter)
            Text(icon)
                .font(.system(size: 12))
                .padding(3)
                .background(Color.black.opacity(0.75))
                .overlay(Circle().stroke(color, lineWidth: 1.2))
                .clipShape(Circle())
                .offset(y: -diameter / 2)
        }
        .rotationEffect(.degrees(Double(deg)))
        .animation(.spring(response: 0.28, dampingFraction: 0.72), value: deg)
    }

    // MARK: - W5.9 Room 41: Hinoki Muro Coupled Humidity-Temperature Curing Box
    var r41MuroBoxModal: some View {
        let c = store.r41Charcoal
        let w = store.r41WaterTrays
        let liveTemp = 16 + 2 * c
        let liveRH = 45 - c + 11 * w
        let solved = (liveTemp == 24 && liveRH == 74)
        let stencilSolved = (store.r41Angles == [180, 270, 90])

        return modalCard(title: "🪵 \(store.L("Hinoki Muro Curing Cabinet", "桧木荫室漆艺阴干柜"))", maxWidth: 465) {
            // Carved Hinoki Thermodynamic Rule Plaque
            VStack(spacing: 4) {
                HStack {
                    Text(store.L("STUDIO AMBIENT: 16°C · 45% RH", "工坊室温：16°C · 45% RH"))
                        .font(.system(size: 9.5, weight: .black, design: .monospaced))
                        .foregroundColor(w5Brass)
                    Spacer()
                    Text(stencilSolved ? store.L("TARGET: 24°C · 74% RH", "目标：24°C · 74% RH") : store.L("TARGET: SEE MAKI-E", "目标：见金莳绘显影"))
                        .font(.system(size: 9.5, weight: .black, design: .monospaced))
                        .foregroundColor(stencilSolved ? w5Gold : .white.opacity(0.6))
                }
                Text(store.L("Binchotan Charcoal: +2°C, −1% RH   |   Damp Cypress Tray: +11% RH, 0°C", "每根备长炭：+2°C，−1% 湿度   |   每盘润湿桧木水盘：+11% 湿度，0°C"))
                    .font(.system(size: 10, weight: .bold, design: .monospaced))
                    .foregroundColor(.white.opacity(0.84))
                    .multilineTextAlignment(.center)
            }
            .padding(9)
            .background(Color(red: 0.14, green: 0.10, blue: 0.07))
            .overlay(RoundedRectangle(cornerRadius: 9).stroke(solved ? Color.green : w5Brass.opacity(0.55), lineWidth: 1.3))
            .clipShape(RoundedRectangle(cornerRadius: 9))

            // Dual Live Thermometer & Hygrometer Chamber Readout
            HStack(spacing: 10) {
                VStack(spacing: 4) {
                    Text(store.L("CHAMBER TEMP", "荫室温度"))
                        .font(.system(size: 9.5, weight: .heavy, design: .monospaced))
                        .foregroundColor(w5Sandstone)
                    Text("\(liveTemp)°C")
                        .font(.system(size: 26, weight: .black, design: .monospaced))
                        .foregroundColor(liveTemp == 24 ? .green : w5Gold)
                    GeometryReader { geo in
                        let frac = max(0.05, min(1.0, CGFloat(liveTemp - 12) / 20.0))
                        ZStack(alignment: .leading) {
                            RoundedRectangle(cornerRadius: 4).fill(Color.black.opacity(0.5))
                            RoundedRectangle(cornerRadius: 4)
                                .fill(liveTemp == 24 ? Color.green : w5Sandstone)
                                .frame(width: geo.size.width * frac)
                                .animation(.easeOut(duration: 0.18), value: liveTemp)
                        }
                    }
                    .frame(height: 8)
                }
                .frame(maxWidth: .infinity)
                .padding(10)
                .background(Color.white.opacity(0.05))
                .overlay(RoundedRectangle(cornerRadius: 10).stroke(liveTemp == 24 ? Color.green.opacity(0.7) : Color.white.opacity(0.15), lineWidth: 1.2))
                .clipShape(RoundedRectangle(cornerRadius: 10))

                VStack(spacing: 4) {
                    Text(store.L("CHAMBER HUMIDITY", "荫室相对湿度"))
                        .font(.system(size: 9.5, weight: .heavy, design: .monospaced))
                        .foregroundColor(w5BlueprintLine)
                    Text("\(liveRH)% RH")
                        .font(.system(size: 26, weight: .black, design: .monospaced))
                        .foregroundColor(liveRH == 74 ? .green : w5BlueprintLine)
                    GeometryReader { geo in
                        let frac = max(0.05, min(1.0, CGFloat(liveRH) / 115.0))
                        ZStack(alignment: .leading) {
                            RoundedRectangle(cornerRadius: 4).fill(Color.black.opacity(0.5))
                            RoundedRectangle(cornerRadius: 4)
                                .fill(liveRH == 74 ? Color.green : w5BlueprintLine)
                                .frame(width: geo.size.width * frac)
                                .animation(.easeOut(duration: 0.18), value: liveRH)
                        }
                    }
                    .frame(height: 8)
                }
                .frame(maxWidth: .infinity)
                .padding(10)
                .background(Color.white.opacity(0.05))
                .overlay(RoundedRectangle(cornerRadius: 10).stroke(liveRH == 74 ? Color.green.opacity(0.7) : Color.white.opacity(0.15), lineWidth: 1.2))
                .clipShape(RoundedRectangle(cornerRadius: 10))
            }

            // Coupled Charcoal Sticks (0..6) & Dampened Cypress Trays (0..6) Controls
            HStack(spacing: 10) {
                VStack(spacing: 6) {
                    Text("🔥 \(store.L("Binchotan Charcoal", "备长炭棒"))")
                        .font(.system(size: 11, weight: .heavy))
                        .foregroundColor(w5Sandstone)
                    HStack(spacing: 3) {
                        ForEach(0..<6, id: \.self) { idx in
                            RoundedRectangle(cornerRadius: 2)
                                .fill(idx < c ? Color(red: 1.0, green: 0.48, blue: 0.20) : Color.white.opacity(0.14))
                                .frame(width: 14, height: 18)
                        }
                    }
                    Text("\(c) / 6")
                        .font(.system(size: 16, weight: .black, design: .monospaced))
                        .foregroundColor(.white)
                    HStack(spacing: 6) {
                        w5StepBtn("−1") { store.r41StepMuro(charcoalDelta: -1, waterDelta: 0) }
                        w5StepBtn("+1") { store.r41StepMuro(charcoalDelta: 1, waterDelta: 0) }
                    }
                }
                .frame(maxWidth: .infinity)
                .padding(9)
                .background(Color.white.opacity(0.05))
                .overlay(RoundedRectangle(cornerRadius: 10).stroke(w5Sandstone.opacity(0.45), lineWidth: 1.2))
                .clipShape(RoundedRectangle(cornerRadius: 10))

                VStack(spacing: 6) {
                    Text("💧 \(store.L("Cypress Water Trays", "润湿桧木水盘"))")
                        .font(.system(size: 11, weight: .heavy))
                        .foregroundColor(w5BlueprintLine)
                    HStack(spacing: 3) {
                        ForEach(0..<6, id: \.self) { idx in
                            RoundedRectangle(cornerRadius: 2)
                                .fill(idx < w ? w5BlueprintLine : Color.white.opacity(0.14))
                                .frame(width: 14, height: 18)
                        }
                    }
                    Text("\(w) / 6")
                        .font(.system(size: 16, weight: .black, design: .monospaced))
                        .foregroundColor(.white)
                    HStack(spacing: 6) {
                        w5StepBtn("−1") { store.r41StepMuro(charcoalDelta: 0, waterDelta: -1) }
                        w5StepBtn("+1") { store.r41StepMuro(charcoalDelta: 0, waterDelta: 1) }
                    }
                }
                .frame(maxWidth: .infinity)
                .padding(9)
                .background(Color.white.opacity(0.05))
                .overlay(RoundedRectangle(cornerRadius: 10).stroke(w5BlueprintLine.opacity(0.45), lineWidth: 1.2))
                .clipShape(RoundedRectangle(cornerRadius: 10))
            }

            secondaryButton(store.L("Close", "关闭")) { store.closeOverlay() }
        }
    }

    // =========================================================================
    // MARK: - ROOM 42: THE HIMALAYAN MANTRA ARCHIVE (3 Modals)
    // =========================================================================

    // MARK: - W5.10 Room 42: Five-Wheel Cyclic Brass-Chain Mantra Prayer Wheels
    var r42PrayerWheelsModal: some View {
        let states: [Bool] = (0..<5).map { i in
            i < store.r42Wheels.count ? store.r42Wheels[i] : false
        }
        let allOpen = states.allSatisfy { $0 }

        return modalCard(title: "☸️ \(store.L("Gilded Mantra Prayer Wheels", "五重闭环鎏金转经筒"))", maxWidth: 465) {
            // Endless Cyclic Brass Drive-Chain Diagram Banner
            VStack(spacing: 4) {
                HStack {
                    Text(store.L("ENDLESS BRASS DRIVE-CHAIN (CYCLIC MOD 5)", "闭环黄铜联动链条（首尾相连）"))
                        .font(.system(size: 9.5, weight: .black, design: .monospaced))
                        .foregroundColor(w5Gold)
                    Spacer()
                    Text(allOpen ? "✓ 5 / 5 \(store.L("OPEN", "盛开"))" : "\(states.filter { $0 }.count) / 5")
                        .font(.system(size: 10.5, weight: .black, design: .monospaced))
                        .foregroundColor(allOpen ? .green : w5Brass)
                }
                Text(store.L("W5 ⇄ W1 ⇄ W2 ⇄ W3 ⇄ W4 ⇄ W5 · Spinning any wheel flips itself and both cyclic neighbors.", "W5 ⇄ W1 ⇄ W2 ⇄ W3 ⇄ W4 ⇄ W5 · 拨动任一经筒，将同时翻转自身与左右相邻经筒。"))
                    .font(.system(size: 10, weight: .semibold))
                    .foregroundColor(.white.opacity(0.78))
                    .multilineTextAlignment(.center)
            }
            .padding(9)
            .background(Color(red: 0.17, green: 0.08, blue: 0.07))
            .overlay(RoundedRectangle(cornerRadius: 9).stroke(allOpen ? Color.green : w5Gold.opacity(0.5), lineWidth: 1.3))
            .clipShape(RoundedRectangle(cornerRadius: 9))

            // Cyclic Chain Wrap Indicator + 5 Gilded Copper Prayer Wheels
            VStack(spacing: 6) {
                HStack(spacing: 4) {
                    Text("↩ W5")
                        .font(.system(size: 8.5, weight: .black, design: .monospaced))
                        .foregroundColor(w5Brass.opacity(0.8))
                    Rectangle()
                        .fill(w5Brass.opacity(0.45))
                        .frame(height: 2)
                    Text(store.L("TARGET: ALL OPEN LOTUSES", "门楣铭文：五莲齐开"))
                        .font(.system(size: 8.5, weight: .black, design: .monospaced))
                        .foregroundColor(w5Gold)
                    Rectangle()
                        .fill(w5Brass.opacity(0.45))
                        .frame(height: 2)
                    Text("W1 ↪")
                        .font(.system(size: 8.5, weight: .black, design: .monospaced))
                        .foregroundColor(w5Brass.opacity(0.8))
                }

                HStack(spacing: 7) {
                    ForEach(0..<5, id: \.self) { i in
                        let isOpen = states[i]
                        Button { store.r42SpinWheel(i) } label: {
                            VStack(spacing: 6) {
                                Text("W\(i + 1)")
                                    .font(.system(size: 12, weight: .black, design: .monospaced))
                                    .foregroundColor(isOpen ? .black : w5Gold)

                                // Fluted Gilded Prayer Drum Cylinder
                                ZStack {
                                    RoundedRectangle(cornerRadius: 8)
                                        .fill(
                                            LinearGradient(
                                                colors: isOpen
                                                    ? [Color(red: 0.98, green: 0.85, blue: 0.44), Color(red: 0.78, green: 0.58, blue: 0.20)]
                                                    : [Color(red: 0.24, green: 0.14, blue: 0.12), Color(red: 0.12, green: 0.08, blue: 0.08)],
                                                startPoint: .leading,
                                                endPoint: .trailing
                                            )
                                        )
                                        .frame(height: 70)
                                        .overlay(RoundedRectangle(cornerRadius: 8).stroke(isOpen ? Color.white.opacity(0.75) : w5Brass.opacity(0.45), lineWidth: 1.4))

                                    VStack(spacing: 3) {
                                        Text(isOpen ? "🪷" : "🌑")
                                            .font(.system(size: 22))
                                        Text(isOpen ? store.L("OPEN", "开莲") : store.L("BUD", "含苞"))
                                            .font(.system(size: 9, weight: .black, design: .monospaced))
                                            .foregroundColor(isOpen ? .black : .white.opacity(0.62))
                                    }
                                }

                                Text("↻ \(store.L("Spin", "转动"))")
                                    .font(.system(size: 9, weight: .bold))
                                    .foregroundColor(isOpen ? .black.opacity(0.85) : w5Brass)
                            }
                            .frame(maxWidth: .infinity)
                            .padding(.vertical, 8)
                            .padding(.horizontal, 4)
                            .background(isOpen ? w5Gold.opacity(0.92) : Color.white.opacity(0.05))
                            .overlay(RoundedRectangle(cornerRadius: 10).stroke(isOpen ? Color.green : w5Brass.opacity(0.45), lineWidth: 1.3))
                            .clipShape(RoundedRectangle(cornerRadius: 10))
                            .animation(.spring(response: 0.24, dampingFraction: 0.72), value: isOpen)
                        }
                    }
                }
            }

            HStack(spacing: 10) {
                secondaryButton(store.L("Reset Wheels", "重置经筒")) {
                    store.r42Wheels = [false, true, false, false, true]
                    SoundManager.shared.playBrassClick()
                }
                secondaryButton(store.L("Close", "关闭")) { store.closeOverlay() }
            }
        }
    }

    // MARK: - W5.11 Room 42: Peachwood Striker Shaft + Suede Mallet Head Combine
    var inspectSingingMalletModal: some View {
        let isBuilt = store.flags.contains("r42_mallet_built") || store.inv.contains("singingMallet")
        let holdingCompanion = store.selectedItem == "suedeHead" || store.selectedItem == "strikerShaft"

        return w5CombineCard(
            title: "🥁 \(store.L("Singing-Bowl Mallet", "西藏颂钵敲击木槌"))",
            baseAsset: "prop_mallet_shaft",
            combinedAsset: "prop_singing_mallet",
            baseSymbol: "wand.and.rays",
            combinedSymbol: "music.note",
            isCombined: isBuilt,
            holdingCompanion: holdingCompanion,
            stampLine: store.L("SUTRA HALL · TAPERED MORTISE STRIKER", "喜马拉雅藏经阁 · 锥榫颂钵木槌"),
            statusReadyEN: "SUEDE HEAD PEGGED — MALLET READY FOR BRONZE SINGING BOWLS",
            statusReadyZH: "鹿皮锤头已榫合 — 颂钵木槌就绪，可敲击祭坛铜颂钵",
            statusPendingEN: "Carved peachwood striker shaft — tapered end lacks suede-wrapped mallet head",
            statusPendingZH: "雕花桃木敲棒柄 — 锥形榫头缺少鹿皮包头颂钵锤头",
            hintHoldingEN: "✋ Holding Suede-Wrapped Mallet Head — tap above to peg the tapered mortise!",
            hintHoldingZH: "✋ 已拿起鹿皮包头锤头 — 点击上方桃木柄榫接组装！",
            hintNeedEN: "Select Suede-Wrapped Mallet Head (or Striker Shaft) from the toolbox first, then tap above.",
            hintNeedZH: "请先从右侧工具箱选中「鹿皮包头颂钵锤头」（或桃木柄），再点击上方组装。",
            buttonEN: "Assemble Mallet",
            buttonZH: "榫接组装木槌",
            onCombine: { store.handleAction("r42_combineMallet") }
        )
    }

    // MARK: - W5.12 Room 42: Hammered Bronze Tibetan Singing Bowls & Harmonic Ratios
    var r42SingingBowlsModal: some View {
        let malletReady = store.flags.contains("r42_mallet_poised")
        let bowlSpecs: [(hz: Int, width: CGFloat, tone: Color)] = [
            (240, 74, Color(red: 0.78, green: 0.56, blue: 0.24)),
            (300, 68, Color(red: 0.84, green: 0.62, blue: 0.28)),
            (320, 64, Color(red: 0.88, green: 0.68, blue: 0.34)),
            (360, 58, Color(red: 0.92, green: 0.74, blue: 0.40)),
            (480, 52, Color(red: 0.96, green: 0.82, blue: 0.48))
        ]
        let solved = (store.r42BowlSeq == [360, 300, 480, 320])

        return modalCard(title: "🔔 \(store.L("Bronze Singing-Bowl Altar", "喜马拉雅泛音铜颂钵阵"))", maxWidth: 470) {
            // Yak-Leather Harmonic Ratio Scroll Strip
            VStack(spacing: 4) {
                Text("YAK-LEATHER HARMONIC SCROLL · FUNDAMENTAL F₀ = 240 Hz")
                    .font(.system(size: 9, weight: .black, design: .monospaced))
                    .foregroundColor(Color(red: 0.42, green: 0.22, blue: 0.08))
                Text(store.L("Fifth (3:2)  →  Major Third (5:4)  →  Octave (2:1)  →  Fourth (4:3)", "纯五度 (3:2)  →  大三度 (5:4)  →  八度 (2:1)  →  纯四度 (4:3)"))
                    .font(.system(size: 11, weight: .black, design: .serif))
                    .foregroundColor(Color(red: 0.20, green: 0.10, blue: 0.05))
                    .multilineTextAlignment(.center)
            }
            .frame(maxWidth: .infinity)
            .padding(9)
            .background(w5ParchmentGrad)
            .overlay(RoundedRectangle(cornerRadius: 10).stroke(w5Brass, lineWidth: 1.8))
            .clipShape(RoundedRectangle(cornerRadius: 10))

            if !malletReady {
                w5WarnBanner(
                    "No striker poised at the altar — assemble and place the Singing-Bowl Mallet on the bowls first.",
                    "钵沿未备木槌 — 请先在工具箱组装「颂钵敲击木槌」并放置于颂钵祭坛。"
                )
            }

            // 4-Stroke Acoustic Resonance Sequence Slots
            HStack(spacing: 8) {
                ForEach(0..<4, id: \.self) { slot in
                    let hasVal = slot < store.r42BowlSeq.count
                    let val = hasVal ? store.r42BowlSeq[slot] : 0
                    VStack(spacing: 2) {
                        Text("\(store.L("Note", "音阶")) \(slot + 1)")
                            .font(.system(size: 8.5, weight: .bold, design: .monospaced))
                            .foregroundColor(.white.opacity(0.55))
                        Text(hasVal ? "\(val) Hz" : "—")
                            .font(.system(size: 13, weight: .black, design: .monospaced))
                            .foregroundColor(solved ? .green : (hasVal ? w5Gold : .white.opacity(0.35)))
                    }
                    .frame(maxWidth: .infinity)
                    .padding(.vertical, 7)
                    .background(Color.white.opacity(0.06))
                    .overlay(RoundedRectangle(cornerRadius: 8).stroke(solved ? Color.green : (hasVal ? w5Gold.opacity(0.75) : Color.white.opacity(0.15)), lineWidth: 1.2))
                    .clipShape(RoundedRectangle(cornerRadius: 8))
                }
            }

            // 5 Hammered Bronze Singing Bowls on Crimson Cushions
            HStack(alignment: .bottom, spacing: 6) {
                ForEach(bowlSpecs, id: \.hz) { b in
                    let isLast = store.r42BowlSeq.last == b.hz
                    Button { store.r42StrikeBowl(b.hz) } label: {
                        VStack(spacing: 5) {
                            Spacer(minLength: 0)
                            // Hammered Bronze Bowl Silhouette
                            ZStack {
                                UnevenRoundedRectangleFallbackW5(topRadius: 4, bottomRadius: 20)
                                    .fill(
                                        LinearGradient(
                                            colors: [b.tone, Color(red: 0.42, green: 0.28, blue: 0.10)],
                                            startPoint: .top,
                                            endPoint: .bottom
                                        )
                                    )
                                    .frame(width: b.width, height: 34)
                                    .overlay(
                                        UnevenRoundedRectangleFallbackW5(topRadius: 4, bottomRadius: 20)
                                            .stroke(isLast ? Color.white : w5Gold.opacity(0.7), lineWidth: isLast ? 2 : 1.1)
                                    )
                                Text("\(b.hz)")
                                    .font(.system(size: 11.5, weight: .black, design: .monospaced))
                                    .foregroundColor(.black)
                            }
                            // Crimson Silk Cushion
                            Capsule()
                                .fill(w5Crimson)
                                .frame(width: b.width - 8, height: 8)
                            Text("Hz")
                                .font(.system(size: 9, weight: .bold, design: .monospaced))
                                .foregroundColor(isLast ? w5Gold : .white.opacity(0.65))
                        }
                        .frame(maxWidth: .infinity)
                        .frame(height: 82)
                        .padding(.vertical, 6)
                        .background(isLast ? w5Gold.opacity(0.16) : Color.white.opacity(0.04))
                        .overlay(RoundedRectangle(cornerRadius: 10).stroke(isLast ? w5Gold : Color.white.opacity(0.15), lineWidth: 1.1))
                        .clipShape(RoundedRectangle(cornerRadius: 10))
                    }
                }
            }

            HStack(spacing: 10) {
                secondaryButton(store.L("Silence / Reset", "静音重置")) {
                    store.r42BowlSeq = []
                    SoundManager.shared.playBrassClick()
                }
                secondaryButton(store.L("Close", "关闭")) { store.closeOverlay() }
            }
        }
    }

    // =========================================================================
    // MARK: - ROOM 43: THE CAIRO PAPYRUS CHAMBER (3 Modals)
    // =========================================================================

    // MARK: - W5.13 Room 43: Torn Papyrus Shard 4 + Gum-Arabic Archival Brush Combine
    var inspectPapyrusShardModal: some View {
        let isSized = store.flags.contains("r43_shard_sized") || store.inv.contains("mendedShard4")
        let holdingCompanion = store.selectedItem == "sizingBrush" || store.selectedItem == "papyrusShard4"

        return w5CombineCard(
            title: "📜 \(store.L("Torn Papyrus Cartouche Shard 4", "残缺王名圈莎草纸碎片 4"))",
            baseAsset: "prop_papyrus_shard",
            combinedAsset: "prop_mended_shard",
            baseSymbol: "doc.plaintext",
            combinedSymbol: "doc.badge.gearshape.fill",
            isCombined: isSized,
            holdingCompanion: holdingCompanion,
            stampLine: store.L("1922 CAIRO RESTORATION · RECTO/VERSO FIBERS", "1922 开罗古物修复室 · 经纬植物纤维"),
            statusReadyEN: "COATED WITH GUM-ARABIC — READY TO BOND ON GLASS LIGHT TABLE",
            statusReadyZH: "已均匀涂布阿拉伯树胶 — 可贴合至透光玻璃台拼接修复",
            statusPendingEN: "Frayed Middle Kingdom papyrus corner — dry fibers need gum-arabic sizing",
            statusPendingZH: "干裂残缺的中王国时期莎草纸边角 — 需以阿拉伯树胶刷涂胶固纤",
            hintHoldingEN: "✋ Holding Gum-Arabic Archival Brush — tap above to coat the frayed papyrus fibers!",
            hintHoldingZH: "✋ 已拿起阿拉伯树胶修复毛刷 — 点击上方碎片涂胶固纤！",
            hintNeedEN: "Select Gum-Arabic Archival Brush (or Papyrus Shard 4) from the toolbox first, then tap above.",
            hintNeedZH: "请先从右侧工具箱选中「阿拉伯树胶修复毛刷」（或莎草纸碎片4），再点击上方涂胶。",
            buttonEN: "Brush Gum-Arabic",
            buttonZH: "涂布阿拉伯树胶",
            onCombine: { store.handleAction("r43_combineShard") }
        )
    }

    // MARK: - W5.14 Room 43: Backlit Glass Light-Table Papyrus Cartouche Jigsaw
    var r43LightTableModal: some View {
        let shard4In = store.flags.contains("r43_shard4_in")
        let r0 = store.r43Shards.count > 0 ? ((store.r43Shards[0] % 360) + 360) % 360 : 0
        let r1 = store.r43Shards.count > 1 ? ((store.r43Shards[1] % 360) + 360) % 360 : 90
        let r2 = store.r43Shards.count > 2 ? ((store.r43Shards[2] % 360) + 360) % 360 : 180
        let r3 = store.r43Shards.count > 3 ? ((store.r43Shards[3] % 360) + 360) % 360 : 270
        let angles = [r0, r1, r2, r3]
        let restored = shard4In && (r0 == 0 && r1 == 0 && r2 == 0 && r3 == 0)

        let shardGlyphs = ["𓇳", "𓈖", "𓏏", "𓅃"]
        let cornerNames = ["TL", "TR", "BL", "BR"]

        return modalCard(title: "🔦 \(store.L("Archival Papyrus Light Table", "透光玻璃莎草纸修复台"))", maxWidth: 465) {
            if !shard4In {
                w5WarnBanner(
                    "Bottom-right corner Q4 is missing — brush Shard 4 with gum-arabic and place it on the light table first.",
                    "右下角 Q4 残片空缺 — 请先为碎片4涂抹阿拉伯树胶并铺放到透光玻璃台。"
                )
            }

            // 2x2 Illuminated Glass Light-Table Papyrus Jigsaw
            VStack(spacing: 6) {
                HStack {
                    Text(store.L("RECTO FIBERS: HORIZONTAL (═══) · MATCH OVAL CARTOUCHE RING", "正面纤维横向贯通（═══）· 对齐椭圆王名圈边框"))
                        .font(.system(size: 9, weight: .heavy, design: .monospaced))
                        .foregroundColor(restored ? w5Gold : w5Brass)
                    Spacer()
                    Text(restored ? "☀ \(store.L("BACKLIT", "背光显影"))" : store.L("TAP +90°", "点击旋转"))
                        .font(.system(size: 9, weight: .black, design: .monospaced))
                        .foregroundColor(restored ? .green : .white.opacity(0.65))
                }

                LazyVGrid(columns: [GridItem(.flexible(), spacing: 5), GridItem(.flexible(), spacing: 5)], spacing: 5) {
                    ForEach(0..<4, id: \.self) { i in
                        let missing4 = (i == 3 && !shard4In)
                        let ang = angles[i]
                        Button { store.r43RotateShard(i) } label: {
                            ZStack {
                                RoundedRectangle(cornerRadius: 8)
                                    .fill(
                                        missing4
                                            ? LinearGradient(colors: [Color.white.opacity(0.05), Color.white.opacity(0.03)], startPoint: .top, endPoint: .bottom)
                                            : (restored
                                                ? LinearGradient(colors: [Color(red: 0.99, green: 0.88, blue: 0.56), Color(red: 0.90, green: 0.72, blue: 0.36)], startPoint: .topLeading, endPoint: .bottomTrailing)
                                                : w5ParchmentGrad)
                                    )
                                    .overlay(
                                        RoundedRectangle(cornerRadius: 8)
                                            .stroke(
                                                missing4 ? Color.orange.opacity(0.7) : (ang == 0 ? Color.green : w5Brass),
                                                style: StrokeStyle(lineWidth: missing4 ? 1.5 : 1.8, dash: missing4 ? [5, 3] : [])
                                            )
                                    )

                                if missing4 {
                                    VStack(spacing: 3) {
                                        Image(systemName: "lock.doc")
                                            .font(.system(size: 20))
                                            .foregroundColor(.orange)
                                        Text(store.L("Q4 Missing", "缺少 Q4"))
                                            .font(.system(size: 10, weight: .bold))
                                            .foregroundColor(.orange)
                                    }
                                } else {
                                    // Rotating Recto Fiber Grain + Cartouche Corner Arc + Hieroglyph
                                    ZStack {
                                        VStack(spacing: 9) {
                                            ForEach(0..<5, id: \.self) { _ in
                                                Rectangle()
                                                    .fill(Color(red: 0.54, green: 0.38, blue: 0.20).opacity(0.32))
                                                    .frame(height: 1.4)
                                            }
                                        }
                                        .padding(.horizontal, 10)

                                        // Cartouche Oval Corner Bracket
                                        W5CartoucheCornerShape(index: i)
                                            .stroke(Color(red: 0.56, green: 0.26, blue: 0.10), lineWidth: 3)
                                            .padding(10)

                                        Text(shardGlyphs[i])
                                            .font(.system(size: 26))
                                            .foregroundColor(Color(red: 0.24, green: 0.14, blue: 0.06))
                                    }
                                    .rotationEffect(.degrees(Double(ang)))
                                    .animation(.spring(response: 0.25, dampingFraction: 0.74), value: ang)

                                    VStack {
                                        HStack {
                                            Text("Q\(i + 1) · \(cornerNames[i])")
                                                .font(.system(size: 8.5, weight: .black, design: .monospaced))
                                                .foregroundColor(.black.opacity(0.75))
                                                .padding(.horizontal, 5).padding(.vertical, 2)
                                                .background(Color.white.opacity(0.65))
                                                .clipShape(Capsule())
                                            Spacer()
                                            Text("\(ang)°")
                                                .font(.system(size: 9, weight: .black, design: .monospaced))
                                                .foregroundColor(ang == 0 ? Color(red: 0.05, green: 0.45, blue: 0.16) : Color(red: 0.58, green: 0.18, blue: 0.10))
                                                .padding(.horizontal, 5).padding(.vertical, 2)
                                                .background(Color.white.opacity(0.7))
                                                .clipShape(Capsule())
                                        }
                                        Spacer()
                                    }
                                    .padding(6)
                                }
                            }
                            .frame(height: 88)
                        }
                    }
                }
            }
            .padding(10)
            .background(Color(red: 0.07, green: 0.09, blue: 0.08))
            .overlay(RoundedRectangle(cornerRadius: 11).stroke(restored ? w5Gold : Color.white.opacity(0.16), lineWidth: 1.4))
            .clipShape(RoundedRectangle(cornerRadius: 11))

            // Backlit Verso Flood Decree Panel
            VStack(spacing: 4) {
                if restored {
                    Text("✨ \(store.L("BACKLIT VERSO FLOOD DECREE REVEALED", "透光背面泛滥御诏已显影"))")
                        .font(.system(size: 9.5, weight: .black, design: .monospaced))
                        .foregroundColor(w5Gold)
                    Text(store.L("Royal Plenty Flood: 16 Cubits · 3 Palms · 2 Fingers", "丰年洪峰水位：16 肘 · 3 掌 · 2 指"))
                        .font(.system(size: 11.5, weight: .black, design: .monospaced))
                        .foregroundColor(.white)
                    Text(store.L("Low-Water Datum:   9 Cubits · 5 Palms · 3 Fingers", "枯水基准水位：9 肘 · 5 掌 · 3 指"))
                        .font(.system(size: 11.5, weight: .black, design: .monospaced))
                        .foregroundColor(w5BlueprintLine)
                    Text(store.L("Dedication: \"SEALED IN THE WEST UNDER FALCON WINGS\"", "守护铭文：「封存于西方 · 隼翼之下」"))
                        .font(.system(size: 10.5, weight: .bold, design: .serif))
                        .foregroundColor(w5Sandstone)
                } else {
                    Text(store.L("Rotate all 4 quadrants to 0° so horizontal recto fibers and the oval cartouche align to ignite the backlight.", "将四块残片全部旋转至 0°，令正面横向纤维与王名圈椭圆严丝合缝，点亮透光背板。"))
                        .font(.system(size: 11))
                        .foregroundColor(.white.opacity(0.70))
                        .multilineTextAlignment(.center)
                }
            }
            .frame(maxWidth: .infinity)
            .padding(10)
            .background(restored ? Color(red: 0.24, green: 0.16, blue: 0.06) : Color.white.opacity(0.04))
            .overlay(RoundedRectangle(cornerRadius: 9).stroke(restored ? w5Gold : Color.white.opacity(0.14), lineWidth: 1.2))
            .clipShape(RoundedRectangle(cornerRadius: 9))

            secondaryButton(store.L("Close", "关闭")) { store.closeOverlay() }
        }
    }

    private func w5CartoucheCorner(index: Int) -> Path {
        Path { p in
            switch index {
            case 0: // Top-Left corner arc
                p.move(to: CGPoint(x: 6, y: 60))
                p.addQuadCurve(to: CGPoint(x: 78, y: 6), control: CGPoint(x: 6, y: 6))
            case 1: // Top-Right corner arc
                p.move(to: CGPoint(x: 10, y: 6))
                p.addQuadCurve(to: CGPoint(x: 84, y: 60), control: CGPoint(x: 84, y: 6))
            case 2: // Bottom-Left corner arc
                p.move(to: CGPoint(x: 6, y: 4))
                p.addQuadCurve(to: CGPoint(x: 78, y: 58), control: CGPoint(x: 6, y: 58))
            default: // Bottom-Right corner arc
                p.move(to: CGPoint(x: 10, y: 58))
                p.addQuadCurve(to: CGPoint(x: 84, y: 4), control: CGPoint(x: 84, y: 58))
            }
        }
    }

    // MARK: - W5.15 Room 43: Limestone Nilometer Mixed-Radix Depth Column
    var r43NilometerModal: some View {
        let cubits = store.r43Nilometer.count > 0 ? store.r43Nilometer[0] : 0
        let palms = store.r43Nilometer.count > 1 ? store.r43Nilometer[1] : 0
        let fingers = store.r43Nilometer.count > 2 ? store.r43Nilometer[2] : 0
        let totalFingers = cubits * 28 + palms * 4 + fingers
        let solved = (cubits == 6 && palms == 4 && fingers == 3)
        let papyrusRestored = store.flags.contains("r43_shard4_in") && store.r43Shards == [0, 0, 0, 0]

        return modalCard(title: "🏛️ \(store.L("Limestone Nilometer Column", "石灰岩尼罗河水位尺浮雕"))", maxWidth: 465) {
            // Ancient Egyptian Mixed-Radix Metrology Plaque
            VStack(spacing: 4) {
                Text("NILOMETER METROLOGY · 1 ROYAL CUBIT = 7 PALMS · 1 PALM = 4 FINGERS")
                    .font(.system(size: 9, weight: .black, design: .monospaced))
                    .foregroundColor(w5Gold)
                Text(
                    papyrusRestored
                        ? store.L("Inundation Rise = Royal Plenty (16c 3p 2f) − Low-Water Datum (9c 5p 3f)", "汛期涨水差 = 丰年洪峰（16肘 3掌 2指）− 枯水基线（9肘 5掌 3指）")
                        : store.L("Set bronze bars to Inundation Rise (restore papyrus cartouche on Light Table).", "将青铜滑尺调至「汛期涨水差」（请先在透光台拼接莎草纸获取洪峰与基线）。")
                )
                .font(.system(size: 10.5, weight: .bold))
                .foregroundColor(.white.opacity(0.84))
                .multilineTextAlignment(.center)
            }
            .frame(maxWidth: .infinity)
            .padding(9)
            .background(Color(red: 0.16, green: 0.13, blue: 0.09))
            .overlay(RoundedRectangle(cornerRadius: 9).stroke(solved ? Color.green : w5Brass.opacity(0.5), lineWidth: 1.3))
            .clipShape(RoundedRectangle(cornerRadius: 9))

            // Live Nile Water Depth Bar Readout
            VStack(spacing: 5) {
                HStack {
                    Text(store.L("NILOMETER BRONZE DATUM", "水位尺青铜游标读数"))
                        .font(.system(size: 9.5, weight: .heavy, design: .monospaced))
                        .foregroundColor(w5Sandstone)
                    Spacer()
                    Text("\(cubits)c · \(palms)p · \(fingers)f  (\(totalFingers) \(store.L("fingers", "指")))")
                        .font(.system(size: 12, weight: .black, design: .monospaced))
                        .foregroundColor(solved ? .green : w5Gold)
                }
                GeometryReader { geo in
                    let frac = max(0.03, min(1.0, CGFloat(totalFingers) / 476.0))
                    ZStack(alignment: .leading) {
                        RoundedRectangle(cornerRadius: 5).fill(Color.black.opacity(0.5))
                        RoundedRectangle(cornerRadius: 5)
                            .fill(
                                LinearGradient(
                                    colors: solved ? [Color.green, w5Turquoise] : [w5Turquoise, w5Cobalt],
                                    startPoint: .leading,
                                    endPoint: .trailing
                                )
                            )
                            .frame(width: geo.size.width * frac)
                            .animation(.easeOut(duration: 0.18), value: totalFingers)
                    }
                }
                .frame(height: 10)
            }
            .padding(9)
            .background(Color.white.opacity(0.05))
            .clipShape(RoundedRectangle(cornerRadius: 9))

            // 3 Mixed-Radix Sliding Bronze Depth Bars (Cubits 0..16, Palms 0..6, Fingers 0..3)
            HStack(spacing: 8) {
                // Cubits (0..16)
                VStack(spacing: 5) {
                    Text(store.L("CUBITS (0–16)", "皇家肘 (0–16)"))
                        .font(.system(size: 9.5, weight: .heavy, design: .monospaced))
                        .foregroundColor(w5Gold)
                    Text("\(cubits)")
                        .font(.system(size: 26, weight: .black, design: .monospaced))
                        .foregroundColor(.white)
                    HStack(spacing: 4) {
                        w5StepBtn("−4") { store.r43StepNilometer(index: 0, delta: -4) }
                        w5StepBtn("+4") { store.r43StepNilometer(index: 0, delta: 4) }
                    }
                    HStack(spacing: 4) {
                        w5StepBtn("−1") { store.r43StepNilometer(index: 0, delta: -1) }
                        w5StepBtn("+1") { store.r43StepNilometer(index: 0, delta: 1) }
                    }
                }
                .frame(maxWidth: .infinity)
                .padding(8)
                .background(Color.white.opacity(0.05))
                .overlay(RoundedRectangle(cornerRadius: 10).stroke(w5Brass.opacity(0.45), lineWidth: 1.2))
                .clipShape(RoundedRectangle(cornerRadius: 10))

                // Palms (0..6, base 7)
                VStack(spacing: 5) {
                    Text(store.L("PALMS (0–6)", "掌 (0–6)"))
                        .font(.system(size: 9.5, weight: .heavy, design: .monospaced))
                        .foregroundColor(w5Turquoise)
                    Text("\(palms)")
                        .font(.system(size: 26, weight: .black, design: .monospaced))
                        .foregroundColor(.white)
                    Text("1c = 7p")
                        .font(.system(size: 9, weight: .bold, design: .monospaced))
                        .foregroundColor(.white.opacity(0.55))
                    HStack(spacing: 4) {
                        w5StepBtn("−1") { store.r43StepNilometer(index: 1, delta: -1) }
                        w5StepBtn("+1") { store.r43StepNilometer(index: 1, delta: 1) }
                    }
                }
                .frame(maxWidth: .infinity)
                .padding(8)
                .background(Color.white.opacity(0.05))
                .overlay(RoundedRectangle(cornerRadius: 10).stroke(w5Turquoise.opacity(0.45), lineWidth: 1.2))
                .clipShape(RoundedRectangle(cornerRadius: 10))

                // Fingers (0..3, base 4)
                VStack(spacing: 5) {
                    Text(store.L("FINGERS (0–3)", "指 (0–3)"))
                        .font(.system(size: 9.5, weight: .heavy, design: .monospaced))
                        .foregroundColor(w5Sandstone)
                    Text("\(fingers)")
                        .font(.system(size: 26, weight: .black, design: .monospaced))
                        .foregroundColor(.white)
                    Text("1p = 4f")
                        .font(.system(size: 9, weight: .bold, design: .monospaced))
                        .foregroundColor(.white.opacity(0.55))
                    HStack(spacing: 4) {
                        w5StepBtn("−1") { store.r43StepNilometer(index: 2, delta: -1) }
                        w5StepBtn("+1") { store.r43StepNilometer(index: 2, delta: 1) }
                    }
                }
                .frame(maxWidth: .infinity)
                .padding(8)
                .background(Color.white.opacity(0.05))
                .overlay(RoundedRectangle(cornerRadius: 10).stroke(w5Sandstone.opacity(0.45), lineWidth: 1.2))
                .clipShape(RoundedRectangle(cornerRadius: 10))
            }

            secondaryButton(store.L("Close", "关闭")) { store.closeOverlay() }
        }
    }

    // =========================================================================
    // MARK: - ROOM 44: THE NABATAEAN SANDSTONE NICHE (3 Modals)
    // =========================================================================

    // MARK: - W5.16 Room 44: Petra Sun-Slit Equinox & Solstice Altitude Dial
    var r44EquinoxDialModal: some View {
        let rodIn = store.flags.contains("r44_rod_in")
        let sDeg = store.r44SunRings.count > 0 ? store.r44SunRings[0] : 60
        let eDeg = store.r44SunRings.count > 1 ? store.r44SunRings[1] : 60
        let wDeg = store.r44SunRings.count > 2 ? store.r44SunRings[2] : 60
        let solved = rodIn && (sDeg == 83 && eDeg == 60 && wDeg == 37)

        let ringSpecs: [(idx: Int, code: String, en: String, zh: String, deg: Int, tint: Color)] = [
            (0, "S", "Summer", "夏至", sDeg, w5Gold),
            (1, "E", "Equinox", "春秋分", eDeg, Color(red: 0.94, green: 0.96, blue: 1.0)),
            (2, "W", "Winter", "冬至", wDeg, w5Sandstone)
        ]

        return modalCard(title: "☀️ \(store.L("Petra Equinox Altitude Dial", "佩特拉至日太阳高度日晷"))", maxWidth: 465) {
            // Carved Nabataean Astronomical Frieze Plaque
            VStack(spacing: 3) {
                Text("PETRA LATITUDE φ = 30° N   ·   ECLIPTIC TILT ε = 23°")
                    .font(.system(size: 10, weight: .black, design: .monospaced))
                    .foregroundColor(w5Gold)
                Text(store.L("Solar Noon Elevation: Equinox = 90° − φ  ·  Solstices = Equinox ± ε", "正午太阳高度角：春秋分 = 90° − φ  ·  夏至/冬至 = 春秋分 ± ε"))
                    .font(.system(size: 10, weight: .bold))
                    .foregroundColor(.white.opacity(0.84))
                    .multilineTextAlignment(.center)
            }
            .frame(maxWidth: .infinity)
            .padding(9)
            .background(Color(red: 0.22, green: 0.11, blue: 0.09))
            .overlay(RoundedRectangle(cornerRadius: 9).stroke(w5Sandstone.opacity(0.6), lineWidth: 1.3))
            .clipShape(RoundedRectangle(cornerRadius: 9))

            if !rodIn {
                w5WarnBanner(
                    "Altar gnomon socket is empty — collect and seat the Bronze Sundial Gnomon Rod first.",
                    "祭坛日晷插孔为空 — 请先从陶罐壁龛拾取「青铜日晷立表针」插入底座。"
                )
            }

            // Rose-Sandstone Concentric Solar Elevation Protractor
            ZStack {
                RoundedRectangle(cornerRadius: 11)
                    .fill(
                        LinearGradient(
                            colors: [Color(red: 0.19, green: 0.09, blue: 0.08), Color(red: 0.09, green: 0.06, blue: 0.06)],
                            startPoint: .top,
                            endPoint: .bottom
                        )
                    )
                    .overlay(RoundedRectangle(cornerRadius: 11).stroke(solved ? Color.green : w5Sandstone.opacity(0.55), lineWidth: 1.4))

                GeometryReader { geo in
                    let w = geo.size.width
                    let h = geo.size.height
                    let origin = CGPoint(x: 42, y: h - 18)
                    let radius = min(w - 64, h - 28)

                    ZStack {
                        // Horizon Baseline & 90° Zenith Axis
                        Path { p in
                            p.move(to: origin)
                            p.addLine(to: CGPoint(x: w - 18, y: origin.y))
                            p.move(to: origin)
                            p.addLine(to: CGPoint(x: origin.x, y: 12))
                        }
                        .stroke(Color.white.opacity(0.28), style: StrokeStyle(lineWidth: 1.2, dash: [4, 3]))

                        // Quarter-Circle Protractor Arc
                        Path { p in
                            p.addArc(center: origin, radius: radius, startAngle: .degrees(-90), endAngle: .degrees(0), clockwise: false)
                        }
                        .stroke(w5Brass.opacity(0.45), lineWidth: 1.5)

                        // 3 Live Solar Elevation Beams (Summer, Equinox, Winter)
                        ForEach(ringSpecs, id: \.idx) { ring in
                            let rad = Double(ring.deg) * .pi / 180.0
                            let ex = origin.x + CGFloat(cos(rad)) * radius
                            let ey = origin.y - CGFloat(sin(rad)) * radius

                            Path { p in
                                p.move(to: origin)
                                p.addLine(to: CGPoint(x: ex, y: ey))
                            }
                            .stroke(ring.tint.opacity(rodIn ? 0.92 : 0.35), lineWidth: 2.4)

                            Text("\(ring.code) \(ring.deg)°")
                                .font(.system(size: 9, weight: .black, design: .monospaced))
                                .foregroundColor(.black)
                                .padding(.horizontal, 5).padding(.vertical, 2)
                                .background(ring.tint)
                                .clipShape(Capsule())
                                .position(x: min(w - 28, ex + 16), y: max(12, ey))
                        }

                        // Central Bronze Gnomon Pin
                        Circle()
                            .fill(rodIn ? w5Gold : Color.white.opacity(0.25))
                            .frame(width: 12, height: 12)
                            .overlay(Circle().stroke(Color.black, lineWidth: 1.5))
                            .position(origin)
                    }
                }
            }
            .frame(height: 124)

            // 3 Concentric Altitude Ring Steppers (20°..90°)
            HStack(spacing: 8) {
                ForEach(ringSpecs, id: \.idx) { r in
                    VStack(spacing: 5) {
                        Text("\(r.code) · \(store.L(r.en, r.zh))")
                            .font(.system(size: 10, weight: .heavy))
                            .foregroundColor(r.tint)
                        Text("\(r.deg)°")
                            .font(.system(size: 21, weight: .black, design: .monospaced))
                            .foregroundColor(.white)
                        HStack(spacing: 4) {
                            w5StepBtn("−10") { store.r44StepSunRing(index: r.idx, delta: -10) }
                            w5StepBtn("+10") { store.r44StepSunRing(index: r.idx, delta: 10) }
                        }
                        HStack(spacing: 4) {
                            w5StepBtn("−1") { store.r44StepSunRing(index: r.idx, delta: -1) }
                            w5StepBtn("+1") { store.r44StepSunRing(index: r.idx, delta: 1) }
                        }
                    }
                    .frame(maxWidth: .infinity)
                    .padding(8)
                    .background(Color.white.opacity(0.05))
                    .overlay(RoundedRectangle(cornerRadius: 10).stroke(r.tint.opacity(0.45), lineWidth: 1.2))
                    .clipShape(RoundedRectangle(cornerRadius: 10))
                }
            }

            secondaryButton(store.L("Close", "关闭")) { store.closeOverlay() }
        }
    }

    // MARK: - W5.17 Room 44: Porous Terracotta Sluice Plug + Desert Beeswax Combine
    var inspectSluicePlugModal: some View {
        let isWaxed = store.flags.contains("r44_plug_waxed") || store.inv.contains("sealedSluicePlug")
        let holdingCompanion = store.selectedItem == "waxPlug" || store.selectedItem == "sluicePlug"

        return w5CombineCard(
            title: "🏺 \(store.L("Terracotta Sluice Plug", "纳巴泰素烧陶水闸塞"))",
            baseAsset: "prop_terracotta_plug",
            combinedAsset: "prop_sealed_plug",
            baseSymbol: "capsule.portrait",
            combinedSymbol: "drop.circle.fill",
            isCombined: isWaxed,
            holdingCompanion: holdingCompanion,
            stampLine: store.L("PETRA AQUEDUCT · GATE C WATERPROOF SEAL", "佩特拉砂岩引水渠 · C 闸防漏陶塞"),
            statusReadyEN: "COATED IN DESERT BEESWAX — WATERTIGHT FOR GATE C OVERFLOW DRAIN",
            statusReadyZH: "已厚涂荒漠蜂蜡 — 可严密封堵 C 闸裂隙泄水口",
            statusPendingEN: "Porous unglazed terracotta plug — water will seep through without beeswax coat",
            statusPendingZH: "多孔素烧陶塞 — 未涂抹密封蜂蜡，直接塞入仍会漏水",
            hintHoldingEN: "✋ Holding Block of Desert Beeswax — tap above to rub a watertight wax seal!",
            hintHoldingZH: "✋ 已拿起荒漠密封蜂蜡块 — 点击上方陶塞涂蜡防水！",
            hintNeedEN: "Select Block of Desert Beeswax (or Sluice Plug) from the toolbox first, then tap above.",
            hintNeedZH: "请先从右侧工具箱选中「荒漠密封蜂蜡块」（或素烧陶塞），再点击上方涂蜡。",
            buttonEN: "Coat with Beeswax",
            buttonZH: "涂抹密封蜂蜡",
            onCombine: { store.handleAction("r44_combinePlug") }
        )
    }

    // MARK: - W5.18 Room 44: Nabataean 72-Liter Sandstone Aqueduct Cistern Cascade
    var r44CisternCascadeModal: some View {
        let plugIn = store.flags.contains("r44_plug_in")
        let wA = store.r44Weirs.count > 0 ? max(0, min(2, store.r44Weirs[0])) : 1
        let wB = store.r44Weirs.count > 1 ? max(0, min(2, store.r44Weirs[1])) : 1
        let wC = store.r44Weirs.count > 2 ? max(0, min(2, store.r44Weirs[2])) : 1

        let labelsA = ["1:2", "1:1", "2:1"]
        let labelsB = ["1:3", "1:1", "3:1"]
        let labelsC = ["1:2", "1:1", "2:1"]

        let flowL = [24, 36, 48][wA]
        let flowR = 72 - flowL
        let bTo1 = [flowL / 4, flowL / 2, (flowL * 3) / 4][wB]
        let bTo2 = flowL - bTo1
        let cTo2 = [flowR / 3, flowR / 2, (flowR * 2) / 3][wC]
        let cTo3 = flowR - cTo2

        let c1 = bTo1
        let c2 = bTo2 + cTo2
        let c3 = cTo3
        let solved = plugIn && (c1 == 36 && c2 == 20 && c3 == 16)

        let cisterns: [(code: String, cur: Int, target: Int)] = [
            ("C1", c1, 36),
            ("C2", c2, 20),
            ("C3", c3, 16)
        ]

        return modalCard(title: "💧 \(store.L("Nabataean 72L Cistern Cascade", "纳巴泰 72L 分水蓄水池群"))", maxWidth: 465) {
            if !plugIn {
                w5WarnBanner(
                    "Gate C overflow drain is cracked — seal it with the Wax-Sealed Terracotta Plug first!",
                    "右侧 C 闸泄水口开裂漏水 — 请先塞入「涂蜡防水陶质水闸塞」封堵！"
                )
            }

            // Top Spring Inlet -> Weir A
            VStack(spacing: 8) {
                HStack(spacing: 8) {
                    Text("🌊 \(store.L("SPRING INLET: 72 L", "岩泉总入水：72 L"))")
                        .font(.system(size: 10.5, weight: .black, design: .monospaced))
                        .foregroundColor(w5Turquoise)
                    Text("→")
                        .foregroundColor(w5Brass)
                    Button { store.r44CycleWeir(0) } label: {
                        HStack(spacing: 6) {
                            Text(store.L("WEIR A", "主闸 A"))
                                .font(.system(size: 10, weight: .heavy, design: .monospaced))
                                .foregroundColor(w5Sandstone)
                            Text(labelsA[wA])
                                .font(.system(size: 14, weight: .black, design: .monospaced))
                                .foregroundColor(.black)
                                .padding(.horizontal, 8).padding(.vertical, 3)
                                .background(w5Gold)
                                .clipShape(RoundedRectangle(cornerRadius: 6))
                            Text("↻")
                                .font(.system(size: 11, weight: .bold))
                                .foregroundColor(w5Gold)
                        }
                        .padding(.horizontal, 10).padding(.vertical, 6)
                        .background(Color.white.opacity(0.08))
                        .overlay(RoundedRectangle(cornerRadius: 9).stroke(w5Gold.opacity(0.7), lineWidth: 1.3))
                        .clipShape(RoundedRectangle(cornerRadius: 9))
                    }
                }

                // Branch L & Branch R -> Weir B & Weir C
                HStack(spacing: 10) {
                    // Weir B (Branch L -> C1 & C2)
                    Button { store.r44CycleWeir(1) } label: {
                        VStack(spacing: 4) {
                            Text("\(store.L("Branch L", "左支流")): \(flowL) L")
                                .font(.system(size: 9.5, weight: .bold, design: .monospaced))
                                .foregroundColor(w5BlueprintLine)
                            HStack(spacing: 5) {
                                Text(store.L("WEIR B", "左闸 B"))
                                    .font(.system(size: 10.5, weight: .black, design: .monospaced))
                                    .foregroundColor(.white)
                                Text(labelsB[wB])
                                    .font(.system(size: 13.5, weight: .black, design: .monospaced))
                                    .foregroundColor(.black)
                                    .padding(.horizontal, 7).padding(.vertical, 2)
                                    .background(w5Turquoise)
                                    .clipShape(RoundedRectangle(cornerRadius: 5))
                            }
                            Text("C1:\(bTo1)L  |  C2:\(bTo2)L")
                                .font(.system(size: 9.5, weight: .bold, design: .monospaced))
                                .foregroundColor(.white.opacity(0.75))
                        }
                        .frame(maxWidth: .infinity)
                        .padding(8)
                        .background(Color.white.opacity(0.06))
                        .overlay(RoundedRectangle(cornerRadius: 9).stroke(w5Turquoise.opacity(0.55), lineWidth: 1.2))
                        .clipShape(RoundedRectangle(cornerRadius: 9))
                    }

                    // Weir C (Branch R -> C2 & C3)
                    Button { store.r44CycleWeir(2) } label: {
                        VStack(spacing: 4) {
                            Text("\(store.L("Branch R", "右支流")): \(flowR) L")
                                .font(.system(size: 9.5, weight: .bold, design: .monospaced))
                                .foregroundColor(w5BlueprintLine)
                            HStack(spacing: 5) {
                                Text(plugIn ? store.L("WEIR C", "右闸 C") : "⚠️ C")
                                    .font(.system(size: 10.5, weight: .black, design: .monospaced))
                                    .foregroundColor(plugIn ? .white : .orange)
                                Text(labelsC[wC])
                                    .font(.system(size: 13.5, weight: .black, design: .monospaced))
                                    .foregroundColor(.black)
                                    .padding(.horizontal, 7).padding(.vertical, 2)
                                    .background(plugIn ? w5Sandstone : Color.orange)
                                    .clipShape(RoundedRectangle(cornerRadius: 5))
                            }
                            Text("C2:\(cTo2)L  |  C3:\(cTo3)L")
                                .font(.system(size: 9.5, weight: .bold, design: .monospaced))
                                .foregroundColor(.white.opacity(0.75))
                        }
                        .frame(maxWidth: .infinity)
                        .padding(8)
                        .background(Color.white.opacity(0.06))
                        .overlay(RoundedRectangle(cornerRadius: 9).stroke(plugIn ? w5Sandstone.opacity(0.6) : Color.orange, lineWidth: 1.2))
                        .clipShape(RoundedRectangle(cornerRadius: 9))
                    }
                }
            }
            .padding(10)
            .background(Color(red: 0.14, green: 0.08, blue: 0.07))
            .overlay(RoundedRectangle(cornerRadius: 11).stroke(solved ? Color.green : w5Sandstone.opacity(0.45), lineWidth: 1.3))
            .clipShape(RoundedRectangle(cornerRadius: 11))

            // 3 Carved Sandstone Counterweight Float Cisterns (Target 36 / 20 / 16 L)
            HStack(spacing: 8) {
                ForEach(cisterns, id: \.code) { cis in
                    let ok = plugIn && (cis.cur == cis.target)
                    let curFrac = max(0.05, min(1.0, CGFloat(cis.cur) / 48.0))
                    let tgtFrac = max(0.05, min(1.0, CGFloat(cis.target) / 48.0))

                    VStack(spacing: 4) {
                        HStack {
                            Text(cis.code)
                                .font(.system(size: 11.5, weight: .black, design: .monospaced))
                                .foregroundColor(.white)
                            Spacer()
                            Text("\(store.L("Mark", "浮标")) \(cis.target)L")
                                .font(.system(size: 9, weight: .black, design: .monospaced))
                                .foregroundColor(w5Gold)
                        }

                        ZStack(alignment: .bottom) {
                            RoundedRectangle(cornerRadius: 6)
                                .fill(Color.black.opacity(0.55))
                                .frame(height: 68)
                                .overlay(RoundedRectangle(cornerRadius: 6).stroke(ok ? Color.green : Color.white.opacity(0.18), lineWidth: 1.2))

                            RoundedRectangle(cornerRadius: 5)
                                .fill(ok ? Color.green.opacity(0.85) : w5Turquoise.opacity(0.82))
                                .frame(height: 64 * curFrac)
                                .padding(2)
                                .animation(.spring(response: 0.28, dampingFraction: 0.72), value: cis.cur)

                            // Carved Sandstone Float Target Line
                            Rectangle()
                                .fill(w5Gold)
                                .frame(height: 2)
                                .offset(y: -(64 * tgtFrac))
                        }

                        Text(ok ? "✓ \(cis.cur) L" : "\(cis.cur) L")
                            .font(.system(size: 13, weight: .black, design: .monospaced))
                            .foregroundColor(ok ? .green : .white)
                    }
                    .frame(maxWidth: .infinity)
                    .padding(8)
                    .background(Color.white.opacity(0.05))
                    .overlay(RoundedRectangle(cornerRadius: 10).stroke(ok ? Color.green : Color.white.opacity(0.15), lineWidth: 1.2))
                    .clipShape(RoundedRectangle(cornerRadius: 10))
                }
            }

            secondaryButton(store.L("Close", "关闭")) { store.closeOverlay() }
        }
    }

    // =========================================================================
    // MARK: - ROOM 45: THE NASRID GEOMETRIC STUDY (3 Modals)
    // =========================================================================

    // MARK: - W5.19 Room 45: Alicatado 2×3 Shared-Boundary Ceramic Tessellation Dado
    var r45AlicatadoGridModal: some View {
        let stars = store.r45GridCounts.count > 0 ? store.r45GridCounts[0] : 0
        let corners = store.r45GridCounts.count > 1 ? store.r45GridCounts[1] : 0
        let crosses = store.r45GridCounts.count > 2 ? store.r45GridCounts[2] : 0
        let solved = (stars == 6 && corners == 12 && crosses == 17)

        let dials: [(idx: Int, sym: String, en: String, zh: String, val: Int, tint: Color)] = [
            (0, "★", "Gold Stars", "八角金星", stars, w5Gold),
            (1, "■", "Corner Squares", "共享角块", corners, w5Cobalt),
            (2, "✚", "Ivory Crosses", "象牙边十字", crosses, Color(red: 0.96, green: 0.92, blue: 0.80))
        ]

        return modalCard(title: "❖ \(store.L("Alicatado 2×3 Tessellation Dado", "阿尔罕布拉 2×3 拼花瓷砖壁裙"))", maxWidth: 465) {
            // Live Drawn 2x3 Shared-Boundary Nasrid Ceramic Tessellation Lattice
            ZStack {
                RoundedRectangle(cornerRadius: 12)
                    .fill(Color(red: 0.08, green: 0.11, blue: 0.15))
                    .overlay(RoundedRectangle(cornerRadius: 12).stroke(solved ? Color.green : w5Brass.opacity(0.55), lineWidth: 1.5))

                GeometryReader { geo in
                    let padX: CGFloat = 26
                    let padY: CGFloat = 22
                    let cellW = (geo.size.width - padX * 2) / 3.0
                    let cellH = (geo.size.height - padY * 2) / 2.0

                    ZStack {
                        // Subtle Ceramic Mortar Grout Gridlines
                        Path { p in
                            for col in 0...3 {
                                let x = padX + CGFloat(col) * cellW
                                p.move(to: CGPoint(x: x, y: padY))
                                p.addLine(to: CGPoint(x: x, y: padY + 2 * cellH))
                            }
                            for row in 0...2 {
                                let y = padY + CGFloat(row) * cellH
                                p.move(to: CGPoint(x: padX, y: y))
                                p.addLine(to: CGPoint(x: padX + 3 * cellW, y: y))
                            }
                        }
                        .stroke(w5Brass.opacity(0.45), lineWidth: 1.5)

                        // 6 Central 8-Pointed Gold Stars (2x3 cells)
                        ForEach(0..<6, id: \.self) { idx in
                            let r = idx / 3
                            let c = idx % 3
                            let cx = padX + (CGFloat(c) + 0.5) * cellW
                            let cy = padY + (CGFloat(r) + 0.5) * cellH
                            W5StarPolygon(points: 8, innerRatio: 0.46)
                                .fill(w5Gold)
                                .overlay(W5StarPolygon(points: 8, innerRatio: 0.46).stroke(Color(red: 0.45, green: 0.28, blue: 0.06), lineWidth: 1))
                                .frame(width: 30, height: 30)
                                .position(x: cx, y: cy)
                        }

                        // 12 Shared Cobalt Corner Squares ((2+1)x(3+1) lattice vertices)
                        ForEach(0..<12, id: \.self) { idx in
                            let vy = idx / 4
                            let vx = idx % 4
                            let x = padX + CGFloat(vx) * cellW
                            let y = padY + CGFloat(vy) * cellH
                            RoundedRectangle(cornerRadius: 2.5)
                                .fill(w5Cobalt)
                                .overlay(RoundedRectangle(cornerRadius: 2.5).stroke(Color.white.opacity(0.85), lineWidth: 1))
                                .frame(width: 12, height: 12)
                                .rotationEffect(.degrees(45))
                                .position(x: x, y: y)
                        }

                        // 9 Horizontal Edge Ivory Crosses (3 cols x 3 horizontal lines)
                        ForEach(0..<9, id: \.self) { idx in
                            let vy = idx / 3
                            let c = idx % 3
                            let x = padX + (CGFloat(c) + 0.5) * cellW
                            let y = padY + CGFloat(vy) * cellH
                            Text("✚")
                                .font(.system(size: 11, weight: .black))
                                .foregroundColor(Color(red: 0.98, green: 0.94, blue: 0.82))
                                .position(x: x, y: y)
                        }

                        // 8 Vertical Edge Ivory Crosses (4 vertical lines x 2 rows)
                        ForEach(0..<8, id: \.self) { idx in
                            let r = idx / 4
                            let vx = idx % 4
                            let x = padX + CGFloat(vx) * cellW
                            let y = padY + (CGFloat(r) + 0.5) * cellH
                            Text("✚")
                                .font(.system(size: 11, weight: .black))
                                .foregroundColor(Color(red: 0.98, green: 0.94, blue: 0.82))
                                .position(x: x, y: y)
                        }
                    }
                }
            }
            .frame(height: 158)

            Text(store.L("Count distinct tiles across the continuous 2×3 lattice — adjacent medallions share corner squares and boundary crosses.", "统计连续 2×3 瓷砖壁裙上不重复的各类瓷片总数（相邻星花共享角块与边十字）。"))
                .font(.system(size: 10.5, weight: .semibold))
                .foregroundColor(.white.opacity(0.76))
                .multilineTextAlignment(.center)

            // 3 Brass Counter-Dials (0..24)
            HStack(spacing: 8) {
                ForEach(dials, id: \.idx) { d in
                    VStack(spacing: 5) {
                        Text("\(d.sym) \(store.L(d.en, d.zh))")
                            .font(.system(size: 9.5, weight: .heavy))
                            .foregroundColor(d.tint)
                            .lineLimit(1)
                            .minimumScaleFactor(0.8)

                        Text(String(format: "%02d", d.val))
                            .font(.system(size: 24, weight: .black, design: .monospaced))
                            .foregroundColor(solved ? .green : .white)

                        HStack(spacing: 4) {
                            w5StepBtn("−5") { store.r45StepGridCount(index: d.idx, delta: -5) }
                            w5StepBtn("+5") { store.r45StepGridCount(index: d.idx, delta: 5) }
                        }
                        HStack(spacing: 4) {
                            w5StepBtn("−1") { store.r45StepGridCount(index: d.idx, delta: -1) }
                            w5StepBtn("+1") { store.r45StepGridCount(index: d.idx, delta: 1) }
                        }
                    }
                    .frame(maxWidth: .infinity)
                    .padding(8)
                    .background(Color.white.opacity(0.05))
                    .overlay(RoundedRectangle(cornerRadius: 10).stroke(solved ? Color.green : d.tint.opacity(0.45), lineWidth: 1.2))
                    .clipShape(RoundedRectangle(cornerRadius: 10))
                }
            }

            secondaryButton(store.L("Close", "关闭")) { store.closeOverlay() }
        }
    }

    // MARK: - W5.20 Room 45: Eyeleted Brass Channel Pin + Braided Silk Cord Combine
    var inspectChannelPinModal: some View {
        let isBuilt = store.flags.contains("r45_grapple_built") || store.inv.contains("weightedGrapple")
        let holdingCompanion = store.selectedItem == "silkCord" || store.selectedItem == "channelPin"

        return w5CombineCard(
            title: "🪝 \(store.L("Eyeleted Brass Channel Pin", "带孔黄铜水渠钩针"))",
            baseAsset: "prop_channel_pin",
            combinedAsset: "prop_silk_grapple",
            baseSymbol: "pin.fill",
            combinedSymbol: "paperclip",
            isCombined: isBuilt,
            holdingCompanion: holdingCompanion,
            stampLine: store.L("ALHAMBRA MARBLE RILL · DRAIN RETRIEVAL HOOK", "阿尔罕布拉大理石水渠 · 排水口钓钩"),
            statusReadyEN: "SILK CORD KNOTTED — WEIGHTED CHANNEL HOOK READY FOR DRAIN LATTICE",
            statusReadyZH: "真丝绳已系牢 — 配重水渠钓钩就绪，可探入大理石排水栅格",
            statusPendingEN: "Heavy eyeleted brass channel pin — too short to reach beneath marble drain lattice",
            statusPendingZH: "带孔重型黄铜钩针 — 缺少长丝绳系结，无法探入大理石水渠排水格栅",
            hintHoldingEN: "✋ Holding Braided Silk Bookmark Cord — tap above to knot it through the eyelet!",
            hintHoldingZH: "✋ 已拿起编织真丝书签绳 — 点击上方铜针孔系牢成钓钩！",
            hintNeedEN: "Select Braided Silk Bookmark Cord (or Channel Pin) from the toolbox first, then tap above.",
            hintNeedZH: "请先从右侧工具箱选中「编织真丝书签绳」（或黄铜钩针），再点击上方系结。",
            buttonEN: "Knot Silk Grapple",
            buttonZH: "系结真丝钓钩",
            onCombine: { store.handleAction("r45_combineGrapple") }
        )
    }

    // MARK: - W5.21 Room 45: Universal Classical Arabic Abjad Chronogram Fountain Collars
    var r45AbjadFountainModal: some View {
        let abjadTable: [(ar: String, code: String, val: Int)] = [
            ("ا", "Alif", 1), ("ب", "Ba", 2), ("ج", "Jim", 3), ("د", "Dal", 4),
            ("ه", "Ha", 5), ("و", "Waw", 6), ("ز", "Zay", 7), ("ح", "Hha", 8),
            ("ط", "Ta", 9), ("ي", "Ya", 10), ("ك", "Kaf", 20), ("ل", "Lam", 30),
            ("م", "Mim", 40), ("ن", "Nun", 50)
        ]

        let v0 = store.r45AbjadDials.count > 0 ? store.r45AbjadDials[0] : 40
        let v1 = store.r45AbjadDials.count > 1 ? store.r45AbjadDials[1] : 60
        let v2 = store.r45AbjadDials.count > 2 ? store.r45AbjadDials[2] : 80
        let v3 = store.r45AbjadDials.count > 3 ? store.r45AbjadDials[3] : 90
        let solved = (v0 == 47 && v1 == 68 && v2 == 90 && v3 == 93)

        let words: [(idx: Int, ar: String, letters: String, en: String, zh: String, val: Int)] = [
            (0, "مجد", "Mim·Jim·Dal", "Glory", "荣耀", v0),
            (1, "حكم", "Hha·Kaf·Mim", "Wisdom", "智慧", v1),
            (2, "ملك", "Mim·Lam·Kaf", "Kingdom", "王国", v2),
            (3, "نجم", "Nun·Jim·Mim", "Star", "星辰", v3)
        ]

        return modalCard(title: "⛲ \(store.L("Abjad Marble Fountain Collars", "阿布贾德大理石喷泉水闸环"))", maxWidth: 475) {
            // Illuminated Universal Classical Abjad Reference Table (1..50)
            VStack(spacing: 5) {
                HStack {
                    Text("NASRID MANUSCRIPT · CLASSICAL ABJAD NUMERALS")
                        .font(.system(size: 8.5, weight: .black, design: .monospaced))
                        .foregroundColor(Color(red: 0.38, green: 0.22, blue: 0.08))
                    Spacer()
                    Text(solved ? "💧 \(store.L("RILL FLOWING", "清泉奔涌"))" : "1 – 50")
                        .font(.system(size: 9, weight: .black, design: .monospaced))
                        .foregroundColor(solved ? Color(red: 0.04, green: 0.45, blue: 0.22) : Color(red: 0.56, green: 0.24, blue: 0.08))
                }

                LazyVGrid(columns: Array(repeating: GridItem(.flexible(), spacing: 4), count: 7), spacing: 4) {
                    ForEach(abjadTable, id: \.code) { item in
                        VStack(spacing: 1) {
                            Text(item.ar)
                                .font(.system(size: 13, weight: .bold))
                                .foregroundColor(Color(red: 0.14, green: 0.09, blue: 0.05))
                            Text(item.code)
                                .font(.system(size: 7.5, weight: .bold, design: .monospaced))
                                .foregroundColor(Color(red: 0.34, green: 0.22, blue: 0.10))
                            Text("\(item.val)")
                                .font(.system(size: 9.5, weight: .black, design: .monospaced))
                                .foregroundColor(Color(red: 0.62, green: 0.14, blue: 0.10))
                        }
                        .frame(maxWidth: .infinity)
                        .padding(.vertical, 3)
                        .background(Color.black.opacity(0.06))
                        .clipShape(RoundedRectangle(cornerRadius: 5))
                    }
                }
            }
            .padding(9)
            .background(w5ParchmentGrad)
            .overlay(RoundedRectangle(cornerRadius: 10).stroke(w5Brass, lineWidth: 1.8))
            .clipShape(RoundedRectangle(cornerRadius: 10))

            // 4 Brass Sluice Collar Steppers Mapped to the 4 Stucco Frieze Words
            HStack(spacing: 6) {
                ForEach(words, id: \.idx) { w in
                    VStack(spacing: 4) {
                        Text(w.ar)
                            .font(.system(size: 19, weight: .bold))
                            .foregroundColor(w5Gold)
                        Text(w.letters)
                            .font(.system(size: 7.5, weight: .bold, design: .monospaced))
                            .foregroundColor(w5Turquoise)
                            .lineLimit(1)
                            .minimumScaleFactor(0.7)
                        Text(store.L(w.en, w.zh))
                            .font(.system(size: 9, weight: .semibold))
                            .foregroundColor(.white.opacity(0.68))

                        Text("\(w.val)")
                            .font(.system(size: 20, weight: .black, design: .monospaced))
                            .foregroundColor(solved ? .green : .white)

                        HStack(spacing: 3) {
                            w5StepBtn("−10") { store.r45StepAbjad(index: w.idx, delta: -10) }
                            w5StepBtn("+10") { store.r45StepAbjad(index: w.idx, delta: 10) }
                        }
                        HStack(spacing: 3) {
                            w5StepBtn("−1") { store.r45StepAbjad(index: w.idx, delta: -1) }
                            w5StepBtn("+1") { store.r45StepAbjad(index: w.idx, delta: 1) }
                        }
                    }
                    .frame(maxWidth: .infinity)
                    .padding(6)
                    .background(Color.white.opacity(0.05))
                    .overlay(RoundedRectangle(cornerRadius: 10).stroke(solved ? Color.green : w5Brass.opacity(0.45), lineWidth: 1.2))
                    .clipShape(RoundedRectangle(cornerRadius: 10))
                }
            }

            secondaryButton(store.L("Close", "关闭")) { store.closeOverlay() }
        }
    }

    // =========================================================================
    // MARK: - ROOM 46: THE INTIHUATANA OBSERVATORY (3 Modals)
    // =========================================================================

    // MARK: - W5.22 Room 46: Hanging Alpaca-Wool Inca Quipu & Granite Legend Stone
    var r46QuipuReaderModal: some View {
        let cords: [(id: String, en: String, zh: String, tint: Color, h100: Int, t10: Int, o1Kind: String, o1Count: Int, torn: Bool)] = [
            ("c1", "Gold · June", "金·六月至", w5Gold, 0, 6, "L", 6, false),
            ("c2", "White · Eq", "白·二分", Color(red: 0.92, green: 0.94, blue: 0.98), 0, 9, "none", 0, false),
            ("c3", "Crimson · Dec", "朱·十二月", w5Crimson, 1, 1, "L", 4, false),
            ("c4", "Indigo · Torn", "靛·断绳", Color(red: 0.36, green: 0.44, blue: 0.88), 0, 0, "torn", 0, true)
        ]

        return modalCard(title: "🧶 \(store.L("Inca Alpaca-Wool Quipu Reader", "印加羊毛奇普结绳图谱"))", maxWidth: 475) {
            // Carved Granite Quipu Legend Stone Plaque
            VStack(spacing: 3) {
                Text("CARVED GRANITE QUIPU LEGEND · BASE-10 POSITIONAL KNOTS")
                    .font(.system(size: 8.5, weight: .black, design: .monospaced))
                    .foregroundColor(w5Gold)
                Text(store.L("Upper: 100s (Simple S)  ·  Middle: 10s (Simple S)  ·  Lower: 1s (Long 2–9L, Fig-8 ∞ = 1, Blank = 0)", "上段：百位（单结 S） · 中段：十位（单结 S） · 下段：个位（长结 2–9L，8字结 ∞ = 1，无结 = 0）"))
                    .font(.system(size: 9.5, weight: .bold))
                    .foregroundColor(.white.opacity(0.86))
                    .multilineTextAlignment(.center)
                Text(store.L("Top-Loop Summary Cord = Exact Sum of All 4 Pendant Cords", "顶部汇总绳 = 下方四根垂绳数值之总和"))
                    .font(.system(size: 9.5, weight: .black))
                    .foregroundColor(w5Sandstone)
            }
            .frame(maxWidth: .infinity)
            .padding(9)
            .background(Color(red: 0.13, green: 0.12, blue: 0.11))
            .overlay(RoundedRectangle(cornerRadius: 9).stroke(w5Brass.opacity(0.55), lineWidth: 1.3))
            .clipShape(RoundedRectangle(cornerRadius: 9))

            // Top-Loop Summary Cord Banner (4S, 5S, 1 Figure-Eight)
            HStack(spacing: 8) {
                Text("▲ \(store.L("TOP SUMMARY CORD", "顶部汇总绳"))")
                    .font(.system(size: 9.5, weight: .black, design: .monospaced))
                    .foregroundColor(w5Gold)
                Spacer()
                w5QuipuBandPill(band: "100s", tag: "4S", tint: w5Gold)
                w5QuipuBandPill(band: "10s", tag: "5S", tint: w5Gold)
                w5QuipuBandPill(band: "1s", tag: "1∞", tint: w5Turquoise)
            }
            .padding(.horizontal, 10)
            .padding(.vertical, 7)
            .background(Color.white.opacity(0.06))
            .overlay(RoundedRectangle(cornerRadius: 8).stroke(w5Gold.opacity(0.55), lineWidth: 1.2))
            .clipShape(RoundedRectangle(cornerRadius: 8))

            // Primary Braided Header Cord + 4 Hanging Alpaca-Wool Pendant Cords
            VStack(spacing: 0) {
                RoundedRectangle(cornerRadius: 3)
                    .fill(LinearGradient(colors: [w5Brass, Color(red: 0.56, green: 0.42, blue: 0.20)], startPoint: .leading, endPoint: .trailing))
                    .frame(height: 6)

                HStack(alignment: .top, spacing: 7) {
                    ForEach(cords, id: \.id) { cord in
                        VStack(spacing: 6) {
                            Text(store.L(cord.en, cord.zh))
                                .font(.system(size: 9, weight: .black))
                                .foregroundColor(cord.tint)
                                .lineLimit(1)
                                .minimumScaleFactor(0.75)
                                .padding(.top, 5)

                            if cord.torn {
                                VStack(spacing: 6) {
                                    Rectangle()
                                        .fill(cord.tint)
                                        .frame(width: 4, height: 28)
                                    Text("✂️")
                                        .font(.system(size: 18))
                                    Text(store.L("TORN OFF", "已断裂"))
                                        .font(.system(size: 9.5, weight: .black, design: .monospaced))
                                        .foregroundColor(cord.tint)
                                    Text("? · ? · ?")
                                        .font(.system(size: 11, weight: .black, design: .monospaced))
                                        .foregroundColor(.white.opacity(0.6))
                                }
                                .frame(height: 118)
                            } else {
                                ZStack {
                                    Rectangle()
                                        .fill(cord.tint.opacity(0.75))
                                        .frame(width: 3, height: 118)

                                    VStack(spacing: 10) {
                                        w5QuipuKnotBadge(band: "100s", label: cord.h100 > 0 ? "\(cord.h100)S" : "—", filled: cord.h100 > 0, tint: cord.tint)
                                        w5QuipuKnotBadge(band: "10s", label: cord.t10 > 0 ? "\(cord.t10)S" : "—", filled: cord.t10 > 0, tint: cord.tint)
                                        w5QuipuKnotBadge(
                                            band: "1s",
                                            label: cord.o1Kind == "L" ? "\(cord.o1Count)L" : (cord.o1Kind == "E" ? "1∞" : "—"),
                                            filled: cord.o1Count > 0,
                                            tint: cord.tint
                                        )
                                    }
                                }
                                .frame(height: 118)
                            }
                        }
                        .frame(maxWidth: .infinity)
                        .padding(.bottom, 7)
                        .background(Color.white.opacity(0.04))
                        .overlay(RoundedRectangle(cornerRadius: 9).stroke(cord.tint.opacity(0.4), lineWidth: 1.1))
                        .clipShape(RoundedRectangle(cornerRadius: 9))
                    }
                }
                .padding(.top, 6)
            }

            primaryButton(store.L("Put Down Quipu", "放下奇普结绳")) { store.closeOverlay() }
        }
    }

    private func w5QuipuBandPill(band: String, tag: String, tint: Color) -> some View {
        HStack(spacing: 3) {
            Text(band)
                .font(.system(size: 8, weight: .bold, design: .monospaced))
                .foregroundColor(.white.opacity(0.6))
            Text(tag)
                .font(.system(size: 10.5, weight: .black, design: .monospaced))
                .foregroundColor(.black)
                .padding(.horizontal, 5).padding(.vertical, 2)
                .background(tint)
                .clipShape(RoundedRectangle(cornerRadius: 4))
        }
    }

    private func w5QuipuKnotBadge(band: String, label: String, filled: Bool, tint: Color) -> some View {
        HStack(spacing: 3) {
            Text(band)
                .font(.system(size: 7.5, weight: .bold, design: .monospaced))
                .foregroundColor(.white.opacity(0.55))
            Text(label)
                .font(.system(size: 10.5, weight: .black, design: .monospaced))
                .foregroundColor(filled ? .black : .white.opacity(0.4))
                .frame(minWidth: 26)
                .padding(.horizontal, 4).padding(.vertical, 2)
                .background(filled ? tint : Color.black.opacity(0.65))
                .overlay(RoundedRectangle(cornerRadius: 4).stroke(tint.opacity(0.5), lineWidth: 1))
                .clipShape(RoundedRectangle(cornerRadius: 4))
        }
    }

    // MARK: - W5.23 Room 46: Intihuatana Solstice Azimuth Bronze Sight-Vanes
    var r46IntihuatanaModal: some View {
        let mirrorIn = store.flags.contains("r46_mirror_in")
        let azJ = store.r46Azimuths.count > 0 ? store.r46Azimuths[0] : 90
        let azE = store.r46Azimuths.count > 1 ? store.r46Azimuths[1] : 90
        let azD = store.r46Azimuths.count > 2 ? store.r46Azimuths[2] : 90
        let solved = mirrorIn && (azJ == 66 && azE == 90 && azD == 114)

        let vanes: [(idx: Int, code: String, en: String, zh: String, deg: Int, tint: Color)] = [
            (0, "JUN", "June (Gold)", "六月至（金）", azJ, w5Gold),
            (1, "EQX", "Equinox (White)", "二分（白）", azE, Color(red: 0.92, green: 0.95, blue: 1.0)),
            (2, "DEC", "Dec (Crimson)", "十二月（朱）", azD, w5Crimson)
        ]

        return modalCard(title: "🏔️ \(store.L("Intihuatana Azimuth Monolith", "印蒂瓦塔纳拴日石方位棱镜"))", maxWidth: 465) {
            // Carved East Reference Mark Strip
            VStack(spacing: 2) {
                Text("TRAPEZOIDAL WINDOW EAST MARK = 090° · CUSCO HORIZON AZIMUTH")
                    .font(.system(size: 9, weight: .black, design: .monospaced))
                    .foregroundColor(w5Gold)
                Text(store.L("Align the three bronze sight-vanes to the decoded Gold, White, and Crimson quipu sunrise azimuths.", "按奇普金、白、朱三根完整垂绳破译的日出方位角，分别校准三枚青铜瞄准翼。"))
                    .font(.system(size: 10, weight: .semibold))
                    .foregroundColor(.white.opacity(0.80))
                    .multilineTextAlignment(.center)
            }
            .frame(maxWidth: .infinity)
            .padding(8)
            .background(Color.white.opacity(0.05))
            .overlay(RoundedRectangle(cornerRadius: 9).stroke(w5Brass.opacity(0.45), lineWidth: 1.2))
            .clipShape(RoundedRectangle(cornerRadius: 9))

            if !mirrorIn {
                w5WarnBanner(
                    "No dawn beam hitting the monolith — seat the Hammered Inca Gold Sun-Mirror on the trapezoidal solstice window sill first.",
                    "石碑棱镜尚无晨光入射 — 请先将「锤纹印加黄金太阳镜」安放于梯形至日窗台。"
                )
            }

            // Eastern Horizon Semicircle Azimuth Prism Diagram (030° NE to 150° SE)
            ZStack {
                RoundedRectangle(cornerRadius: 11)
                    .fill(Color(red: 0.07, green: 0.08, blue: 0.11))
                    .overlay(RoundedRectangle(cornerRadius: 11).stroke(solved ? Color.green : w5Brass.opacity(0.5), lineWidth: 1.4))

                GeometryReader { geo in
                    let w = geo.size.width
                    let h = geo.size.height
                    let origin = CGPoint(x: 42, y: h * 0.50)
                    let radius = min(w - 86, h * 0.82)

                    ZStack {
                        // Horizon Arc from 030° (-60° from East) to 150° (+60° from East)
                        Path { p in
                            p.addArc(center: origin, radius: radius, startAngle: .degrees(-60), endAngle: .degrees(60), clockwise: false)
                        }
                        .stroke(w5Brass.opacity(0.48), lineWidth: 1.8)

                        // Due East 090° Reference Hairline
                        Path { p in
                            p.move(to: origin)
                            p.addLine(to: CGPoint(x: origin.x + radius + 12, y: origin.y))
                        }
                        .stroke(Color.white.opacity(0.24), style: StrokeStyle(lineWidth: 1, dash: [4, 4]))

                        Text("030° NE").font(.system(size: 8.5, weight: .bold, design: .monospaced)).foregroundColor(.white.opacity(0.55)).position(x: origin.x + radius * 0.55, y: 12)
                        Text("090° E").font(.system(size: 8.5, weight: .black, design: .monospaced)).foregroundColor(w5Gold).position(x: w - 24, y: origin.y)
                        Text("150° SE").font(.system(size: 8.5, weight: .bold, design: .monospaced)).foregroundColor(.white.opacity(0.55)).position(x: origin.x + radius * 0.55, y: h - 12)

                        // 3 Refracted Solar Azimuth Rays
                        ForEach(vanes, id: \.idx) { v in
                            let angleFromEast = Double(v.deg - 90) * .pi / 180.0
                            let ex = origin.x + CGFloat(cos(angleFromEast)) * radius
                            let ey = origin.y + CGFloat(sin(angleFromEast)) * radius

                            Path { p in
                                p.move(to: origin)
                                p.addLine(to: CGPoint(x: ex, y: ey))
                            }
                            .stroke(v.tint.opacity(mirrorIn ? 0.92 : 0.35), lineWidth: 2.6)

                            Text("\(v.code) \(String(format: "%03d°", v.deg))")
                                .font(.system(size: 8.5, weight: .black, design: .monospaced))
                                .foregroundColor(.black)
                                .padding(.horizontal, 5).padding(.vertical, 2)
                                .background(v.tint)
                                .clipShape(Capsule())
                                .position(x: min(w - 36, ex + 24), y: max(14, min(h - 14, ey)))
                        }

                        // Central Carved Granite Intihuatana Prism
                        RoundedRectangle(cornerRadius: 4)
                            .fill(mirrorIn ? w5Gold : Color.gray.opacity(0.5))
                            .frame(width: 18, height: 24)
                            .overlay(RoundedRectangle(cornerRadius: 4).stroke(Color.black, lineWidth: 1.5))
                            .position(origin)
                    }
                }
            }
            .frame(height: 132)

            // 3 Bronze Sight-Vane Stepper Columns (30°..150° step 2)
            HStack(spacing: 8) {
                ForEach(vanes, id: \.idx) { v in
                    VStack(spacing: 5) {
                        Text(store.L(v.en, v.zh))
                            .font(.system(size: 9.5, weight: .heavy))
                            .foregroundColor(v.tint)
                            .lineLimit(1)
                            .minimumScaleFactor(0.78)
                        Text(String(format: "%03d°", v.deg))
                            .font(.system(size: 20, weight: .black, design: .monospaced))
                            .foregroundColor(solved ? .green : .white)
                        HStack(spacing: 4) {
                            w5StepBtn("−12") { store.r46StepAzimuth(index: v.idx, delta: -12) }
                            w5StepBtn("+12") { store.r46StepAzimuth(index: v.idx, delta: 12) }
                        }
                        HStack(spacing: 4) {
                            w5StepBtn("−2") { store.r46StepAzimuth(index: v.idx, delta: -2) }
                            w5StepBtn("+2") { store.r46StepAzimuth(index: v.idx, delta: 2) }
                        }
                    }
                    .frame(maxWidth: .infinity)
                    .padding(7)
                    .background(Color.white.opacity(0.05))
                    .overlay(RoundedRectangle(cornerRadius: 10).stroke(solved ? Color.green : v.tint.opacity(0.45), lineWidth: 1.2))
                    .clipShape(RoundedRectangle(cornerRadius: 10))
                }
            }

            secondaryButton(store.L("Close", "关闭")) { store.closeOverlay() }
        }
    }

    // MARK: - W5.24 Room 46: Cast-Bronze Lock Pin Shank + Carved Puma Ring-Head Combine
    var inspectIncaPinModal: some View {
        let isForged = store.flags.contains("r46_pin_forged") || store.inv.contains("incaBronzePin")
        let holdingCompanion = store.selectedItem == "pumaRingHead" || store.selectedItem == "bronzePinShank"

        return w5CombineCard(
            title: "🐆 \(store.L("Inca Bronze Lock Pin", "印加美洲狮青铜门栓销"))",
            baseAsset: "prop_pin_shank",
            combinedAsset: "prop_inca_pin",
            baseSymbol: "bolt.horizontal",
            combinedSymbol: "key.horizontal.fill",
            isCombined: isForged,
            holdingCompanion: holdingCompanion,
            stampLine: store.L("ANDEAN POLYGONAL GATE · TAPERED TANG PIN", "安第斯花岗岩石门 · 楔锁青铜门栓"),
            statusReadyEN: "PUMA RING-HEAD WEDGE-LOCKED — READY FOR GRANITE MORTISE EYE",
            statusReadyZH: "美洲狮销环已楔紧 — 印加青铜门栓销就绪，可插入花岗岩石门销孔",
            statusPendingEN: "Cast-bronze lock pin shank — tapered upper tang lacks Puma ring-head grip",
            statusPendingZH: "铸铜石门销柱 — 顶部楔形榫缺少美洲狮雕花青铜销环",
            hintHoldingEN: "✋ Holding Carved Puma Bronze Ring-Head — tap above to wedge-lock the tapered tang!",
            hintHoldingZH: "✋ 已拿起美洲狮雕花青铜销环 — 点击上方销柱楔紧装配！",
            hintNeedEN: "Select Carved Puma Bronze Ring-Head (or Bronze Pin Shank) from the toolbox first, then tap above.",
            hintNeedZH: "请先从右侧工具箱选中「美洲狮雕花青铜销环」（或铸铜销柱），再点击上方装配。",
            buttonEN: "Wedge-Lock Puma Pin",
            buttonZH: "楔锁组装门栓销",
            onCombine: { store.handleAction("r46_combinePin") }
        )
    }

    // =========================================================================
    // MARK: - ROOM 47: THE TREMOR LISTENING POST (3 Modals)
    // =========================================================================

    // MARK: - W5.25 Room 47: Smoked-Paper Helicon Seismograph Drum & Arrival Log
    var r47SeismoDrumModal: some View {
        let traces: [(band: String, crestMm: Int, isNoise: Bool)] = [
            ("4 Hz", 9, false),
            ("1 Hz", 6, false),
            ("0.2 Hz", 4, true),
            ("8 Hz", 11, false),
            ("2 Hz", 5, false)
        ]
        let stations: [(name: String, coord: String, pTime: String, sTime: String)] = [
            ("Alpha", "(3, 3)", "03:14:15.0", "03:14:25.0"),
            ("Bravo", "(7, 10)", "03:14:12.0", "03:14:20.0"),
            ("Charlie", "(10, 6)", "03:14:09.0", "03:14:15.0")
        ]

        return modalCard(title: "📈 \(store.L("Helicon Smoked-Drum Seismograph", "熏黑滚筒地震记录仪（游标显微）"))", maxWidth: 475) {
            // USGS Console Calibration Plaque
            VStack(spacing: 3) {
                Text("USGS ALASKA POST 1964 · ZERO-LINE DRIFT = +2 mm")
                    .font(.system(size: 9.5, weight: .black, design: .monospaced))
                    .foregroundColor(w5Gold)
                Text(store.L("TRUE PEAK = CREST − 2 mm · IGNORE NOISE < 0.5 Hz · CABINET ORDER: 1 → 2 → 4 → 8 Hz", "真实振幅 = 峰顶读数 − 2 mm · 忽略 < 0.5 Hz 微震杂波 · 柜锁顺序：1 → 2 → 4 → 8 Hz"))
                    .font(.system(size: 9.5, weight: .bold))
                    .foregroundColor(.white.opacity(0.86))
                    .multilineTextAlignment(.center)
            }
            .frame(maxWidth: .infinity)
            .padding(8)
            .background(Color(red: 0.11, green: 0.14, blue: 0.10))
            .overlay(RoundedRectangle(cornerRadius: 9).stroke(w5Olive.opacity(0.6), lineWidth: 1.2))
            .clipShape(RoundedRectangle(cornerRadius: 9))

            // Smoked-Paper Drum Waveform Traces (Printed Out-of-Order)
            VStack(spacing: 5) {
                HStack {
                    Text(store.L("SMOKED-PAPER DRUM TRACES (VERNIER LOUPE VIEW)", "熏黑记录纸波形轨迹（游标放大镜读数）"))
                        .font(.system(size: 8.5, weight: .black, design: .monospaced))
                        .foregroundColor(w5Olive)
                    Spacer()
                    Text("0 ── +2mm ── 12mm")
                        .font(.system(size: 8.5, weight: .bold, design: .monospaced))
                        .foregroundColor(.white.opacity(0.55))
                }

                VStack(spacing: 4) {
                    ForEach(traces, id: \.band) { tr in
                        let frac = max(0.08, min(1.0, CGFloat(tr.crestMm) / 12.0))
                        HStack(spacing: 8) {
                            Text(tr.band)
                                .font(.system(size: 10.5, weight: .black, design: .monospaced))
                                .foregroundColor(tr.isNoise ? .white.opacity(0.5) : w5Gold)
                                .frame(width: 48, alignment: .leading)

                            GeometryReader { geo in
                                let w = geo.size.width
                                let h = geo.size.height
                                let driftX = w * (2.0 / 12.0)
                                let peakX = w * frac

                                ZStack(alignment: .leading) {
                                    RoundedRectangle(cornerRadius: 3)
                                        .fill(Color(red: 0.05, green: 0.05, blue: 0.06))
                                    // +2mm Zero-Line Drift Hairline
                                    Rectangle()
                                        .fill(Color.red.opacity(0.65))
                                        .frame(width: 1.4, height: h)
                                        .offset(x: driftX)
                                    // Etched White Stylus Peak Trace
                                    Path { p in
                                        p.move(to: CGPoint(x: driftX, y: h * 0.5))
                                        p.addLine(to: CGPoint(x: driftX + (peakX - driftX) * 0.30, y: h * 0.25))
                                        p.addLine(to: CGPoint(x: driftX + (peakX - driftX) * 0.55, y: h * 0.78))
                                        p.addLine(to: CGPoint(x: peakX, y: h * 0.18))
                                        p.addLine(to: CGPoint(x: driftX + (peakX - driftX) * 0.72, y: h * 0.80))
                                        p.addLine(to: CGPoint(x: driftX, y: h * 0.5))
                                    }
                                    .stroke(tr.isNoise ? Color.white.opacity(0.45) : Color(red: 0.86, green: 0.96, blue: 0.90), lineWidth: 1.5)
                                }
                            }
                            .frame(height: 18)

                            Text("\(tr.crestMm) mm")
                                .font(.system(size: 10.5, weight: .black, design: .monospaced))
                                .foregroundColor(tr.isNoise ? .white.opacity(0.5) : .white)
                                .frame(width: 44, alignment: .trailing)
                        }
                        .padding(.horizontal, 8)
                        .padding(.vertical, 3)
                        .background(Color.white.opacity(0.04))
                        .clipShape(RoundedRectangle(cornerRadius: 6))
                    }
                }
            }
            .padding(9)
            .background(Color(red: 0.06, green: 0.07, blue: 0.07))
            .overlay(RoundedRectangle(cornerRadius: 10).stroke(Color.white.opacity(0.16), lineWidth: 1.2))
            .clipShape(RoundedRectangle(cornerRadius: 10))

            // P-Wave & S-Wave Arrival Log + Crustal Velocity Formula
            VStack(spacing: 5) {
                Text("v_P = 6.0 km/s · v_S = 3.6 km/s → d = 9 × (t_S − t_P) km · 1 grid = 18 km")
                    .font(.system(size: 9, weight: .black, design: .monospaced))
                    .foregroundColor(Color(red: 0.48, green: 0.96, blue: 0.68))
                    .multilineTextAlignment(.center)

                VStack(spacing: 4) {
                    ForEach(stations, id: \.name) { st in
                        HStack(spacing: 6) {
                            Text("\(st.name) \(st.coord)")
                                .font(.system(size: 10, weight: .black, design: .monospaced))
                                .foregroundColor(w5Gold)
                                .frame(width: 108, alignment: .leading)
                            Spacer()
                            Text("P \(st.pTime)")
                                .font(.system(size: 9.5, weight: .bold, design: .monospaced))
                                .foregroundColor(w5BlueprintLine)
                            Text("S \(st.sTime)")
                                .font(.system(size: 9.5, weight: .bold, design: .monospaced))
                                .foregroundColor(w5Sandstone)
                        }
                        .padding(.horizontal, 8)
                        .padding(.vertical, 4)
                        .background(Color.white.opacity(0.05))
                        .clipShape(RoundedRectangle(cornerRadius: 5))
                    }
                }
            }
            .padding(9)
            .background(w5BlueprintBg)
            .overlay(RoundedRectangle(cornerRadius: 10).stroke(w5Olive.opacity(0.55), lineWidth: 1.2))
            .clipShape(RoundedRectangle(cornerRadius: 10))

            primaryButton(store.L("Step Back from Drum", "离开记录滚筒")) { store.closeOverlay() }
        }
    }

    // MARK: - W5.26 Room 47: Brass Drafting Dividers + Vernier Scale Loupe Combine
    var inspectDividersW5Modal: some View {
        let isCalibrated = store.flags.contains("r47_dividers_cal") || store.inv.contains("calibratedDividers")
        let holdingCompanion = store.selectedItem == "vernierLoupe" || store.selectedItem == "brassDividers"

        return w5CombineCard(
            title: "📐 \(store.L("Brass Drafting Dividers", "黄铜地震绘图分规"))",
            baseAsset: "prop_brass_caliper",
            combinedAsset: "prop_cal_dividers",
            baseSymbol: "compass.drawing",
            combinedSymbol: "scope",
            isCombined: isCalibrated,
            holdingCompanion: holdingCompanion,
            stampLine: store.L("USGS CARTOGRAPHY · ARC SCALE CLAMP", "USGS 地质测绘 · 游标定距弧夹"),
            statusReadyEN: "VERNIER LOUPE CLAMPED — CALIBRATED DIVIDERS READY FOR FAULT MAP",
            statusReadyZH: "游标放大镜已锁紧 — 游标三角分规就绪，可定位断层震中",
            statusPendingEN: "Unmarked brass drafting dividers — clamp Vernier Scale Loupe onto the arc",
            statusPendingZH: "无刻度黄铜分规 — 需将游标刻度放大镜锁紧于分规圆弧夹具上",
            hintHoldingEN: "✋ Holding Vernier Scale Loupe — tap above to clamp the distance scale onto the dividers!",
            hintHoldingZH: "✋ 已拿起游标刻度放大镜 — 点击上方分规夹紧校准！",
            hintNeedEN: "Select Vernier Scale Loupe (or Brass Dividers) from the toolbox first, then tap above.",
            hintNeedZH: "请先从右侧工具箱选中「游标刻度放大镜」（或黄铜分规），再点击上方校准。",
            buttonEN: "Clamp Vernier Scale",
            buttonZH: "夹装游标刻度镜",
            onCombine: { store.handleAction("r47_combineDividers") }
        )
    }

    // MARK: - W5.27 Room 47: Backlit 10×10 Alaska Regional Fault Triangulation Map
    var r47TriangulationMapModal: some View {
        let dividersIn = store.flags.contains("r47_dividers_in")
        let gx = max(1, min(10, store.r47GridX))
        let gy = max(1, min(10, store.r47GridY))
        let locked = dividersIn && (gx == 7 && gy == 6)

        let stations: [(code: String, sx: Int, sy: Int, tint: Color)] = [
            ("A", 3, 3, w5Gold),
            ("B", 7, 10, w5BlueprintLine),
            ("C", 10, 6, w5Sandstone)
        ]

        let dA = hypot(Double(gx - 3), Double(gy - 3))
        let dB = hypot(Double(gx - 7), Double(gy - 10))
        let dC = hypot(Double(gx - 10), Double(gy - 6))

        return modalCard(title: "🗺️ \(store.L("Regional Fault Triangulation Map", "阿拉斯加断层三角定位图"))", maxWidth: 465) {
            if !dividersIn {
                w5WarnBanner(
                    "Pin rail is bare — combine Brass Dividers + Vernier Loupe and mount Calibrated Dividers onto the map first.",
                    "定位滑轨为空 — 请先组装「游标三角分规」并架设到背光断层图上。"
                )
            }

            // Live Divider Span Distance Telemetry Header
            HStack(spacing: 6) {
                Text("\(store.L("PIN", "震中标")) (\(gx), \(gy))")
                    .font(.system(size: 11.5, weight: .black, design: .monospaced))
                    .foregroundColor(locked ? .green : w5Gold)
                Spacer()
                Text(String(format: "A:%.1fu · B:%.1fu · C:%.1fu", dA, dB, dC))
                    .font(.system(size: 10.5, weight: .bold, design: .monospaced))
                    .foregroundColor(Color(red: 0.48, green: 0.96, blue: 0.68))
            }
            .padding(.horizontal, 10)
            .padding(.vertical, 6)
            .background(Color(red: 0.05, green: 0.13, blue: 0.09))
            .overlay(RoundedRectangle(cornerRadius: 8).stroke(locked ? Color.green : w5Olive.opacity(0.6), lineWidth: 1.2))
            .clipShape(RoundedRectangle(cornerRadius: 8))

            // Backlit Green-Phosphor 10x10 Cartesian Regional Fault Grid (X: 1..10, Y: 1..10)
            ZStack {
                RoundedRectangle(cornerRadius: 11)
                    .fill(Color(red: 0.04, green: 0.10, blue: 0.08))
                    .overlay(RoundedRectangle(cornerRadius: 11).stroke(locked ? Color.green : w5Olive.opacity(0.55), lineWidth: 1.4))

                GeometryReader { geo in
                    let padL: CGFloat = 24
                    let padR: CGFloat = 14
                    let padT: CGFloat = 12
                    let padB: CGFloat = 20
                    let plotW = geo.size.width - padL - padR
                    let plotH = geo.size.height - padT - padB
                    let stepX = plotW / 9.0
                    let stepY = plotH / 9.0

                    let pinPt = CGPoint(
                        x: padL + CGFloat(gx - 1) * stepX,
                        y: padT + CGFloat(10 - gy) * stepY
                    )

                    ZStack {
                        // 10x10 Gridlines
                        Path { p in
                            for i in 0..<10 {
                                let x = padL + CGFloat(i) * stepX
                                p.move(to: CGPoint(x: x, y: padT))
                                p.addLine(to: CGPoint(x: x, y: padT + plotH))
                                let y = padT + CGFloat(i) * stepY
                                p.move(to: CGPoint(x: padL, y: y))
                                p.addLine(to: CGPoint(x: padL + plotW, y: y))
                            }
                        }
                        .stroke(Color.green.opacity(0.18), lineWidth: 1)

                        // Axis Labels X (1..10) & Y (1..10)
                        ForEach(1...10, id: \.self) { n in
                            Text("\(n)")
                                .font(.system(size: 8, weight: .bold, design: .monospaced))
                                .foregroundColor(.white.opacity(0.55))
                                .position(x: padL + CGFloat(n - 1) * stepX, y: geo.size.height - 9)
                            Text("\(n)")
                                .font(.system(size: 8, weight: .bold, design: .monospaced))
                                .foregroundColor(.white.opacity(0.55))
                                .position(x: 11, y: padT + CGFloat(10 - n) * stepY)
                        }

                        // Live Calibrated Divider Legs From Each Station to Current Pin (gx, gy)
                        ForEach(stations, id: \.code) { st in
                            let stPt = CGPoint(
                                x: padL + CGFloat(st.sx - 1) * stepX,
                                y: padT + CGFloat(10 - st.sy) * stepY
                            )
                            Path { p in
                                p.move(to: stPt)
                                p.addLine(to: pinPt)
                            }
                            .stroke(st.tint.opacity(0.65), style: StrokeStyle(lineWidth: 1.5, dash: [4, 3]))

                            ZStack {
                                Circle()
                                    .fill(st.tint)
                                    .frame(width: 18, height: 18)
                                    .overlay(Circle().stroke(Color.black, lineWidth: 1.2))
                                Text(st.code)
                                    .font(.system(size: 9.5, weight: .black, design: .monospaced))
                                    .foregroundColor(.black)
                            }
                            .position(stPt)
                        }

                        // Live Crosshair Pin Marker
                        ZStack {
                            Circle()
                                .stroke(locked ? Color.green : Color.red, lineWidth: 2)
                                .frame(width: 22, height: 22)
                            Circle()
                                .fill(locked ? Color.green : Color.red)
                                .frame(width: 7, height: 7)
                        }
                        .position(pinPt)
                        .animation(.easeOut(duration: 0.14), value: gx * 100 + gy)
                    }
                }
            }
            .frame(height: 196)

            // 4-Way Precision Epicenter Coordinate Steppers (X: 1..10, Y: 1..10)
            HStack(spacing: 10) {
                VStack(spacing: 4) {
                    Text("EASTING (X = \(gx))")
                        .font(.system(size: 9.5, weight: .heavy, design: .monospaced))
                        .foregroundColor(w5Olive)
                    HStack(spacing: 5) {
                        w5StepBtn("← X−1") { store.r47StepEpicenter(dx: -1, dy: 0) }
                        w5StepBtn("X+1 →") { store.r47StepEpicenter(dx: 1, dy: 0) }
                    }
                }
                .frame(maxWidth: .infinity)
                .padding(7)
                .background(Color.white.opacity(0.05))
                .clipShape(RoundedRectangle(cornerRadius: 9))

                VStack(spacing: 4) {
                    Text("NORTHING (Y = \(gy))")
                        .font(.system(size: 9.5, weight: .heavy, design: .monospaced))
                        .foregroundColor(w5Olive)
                    HStack(spacing: 5) {
                        w5StepBtn("↓ Y−1") { store.r47StepEpicenter(dx: 0, dy: -1) }
                        w5StepBtn("Y+1 ↑") { store.r47StepEpicenter(dx: 0, dy: 1) }
                    }
                }
                .frame(maxWidth: .infinity)
                .padding(7)
                .background(Color.white.opacity(0.05))
                .clipShape(RoundedRectangle(cornerRadius: 9))
            }

            secondaryButton(store.L("Close", "关闭")) { store.closeOverlay() }
        }
    }

    // =========================================================================
    // MARK: - ROOM 48: HUT SIX CIPHER ROOM (3 Modals)
    // =========================================================================

    // MARK: - W5.28 Room 48: Steckerbrett Plugboard & Crib-Word Deduction
    var r48PlugboardModal: some View {
        let cableReady = store.flags.contains("r48_cable_ready")
        let rows: [[String]] = [
            ["Q", "W", "E", "R", "T", "Z", "U", "I", "O"],
            ["A", "S", "D", "F", "G", "H", "J", "K"],
            ["P", "Y", "X", "C", "V", "B", "N", "M", "L"]
        ]
        let fixedAM: Set<String> = ["A", "M"]
        let fixedET: Set<String> = ["E", "T"]
        let patchedSet = Set(store.r48PlugPair)
        let solved = cableReady && (patchedSet == Set(["Q", "V"]))
        let p0 = store.r48PlugPair.count > 0 ? store.r48PlugPair[0] : "?"
        let p1 = store.r48PlugPair.count > 1 ? store.r48PlugPair[1] : "?"

        return modalCard(title: "🔌 \(store.L("Hut Six Steckerbrett Plugboard", "六号木屋恩尼格玛插线板"))", maxWidth: 475) {
            // Daily Keysheet & Intercepted Crib Intelligence Strip
            VStack(spacing: 3) {
                Text("BLETCHLEY PARK 1943 · A=0..Z=25 · K₁=(4+11+19) mod 26 = 8, Kᵢ=7+i")
                    .font(.system(size: 8.5, weight: .black, design: .monospaced))
                    .foregroundColor(w5Gold)
                Text("ROTOR CORE: E_K(x) = (25 − x − 2K) mod 26  ·  PLUGS: A↔M, E↔T (+1 MISSING)")
                    .font(.system(size: 8.5, weight: .bold, design: .monospaced))
                    .foregroundColor(w5BlueprintLine)
                Text(store.L("INTERCEPT TAPE: N Q P K — O L H J   |   CRIB (POS 1–4): W A V E", "截获密文纸带：N Q P K — O L H J   |   已知明文（1–4位）：W A V E"))
                    .font(.system(size: 10, weight: .black, design: .monospaced))
                    .foregroundColor(Color(red: 0.48, green: 0.96, blue: 0.68))
            }
            .frame(maxWidth: .infinity)
            .padding(8)
            .background(Color(red: 0.08, green: 0.10, blue: 0.08))
            .overlay(RoundedRectangle(cornerRadius: 9).stroke(w5Olive.opacity(0.6), lineWidth: 1.2))
            .clipShape(RoundedRectangle(cornerRadius: 9))

            if !cableReady {
                w5WarnBanner(
                    "No spare patch cable in hand — collect the Braided Stecker Patch Cable from the desk and ready it at the plugboard first.",
                    "缺少跳线插头 — 请先从木桌拾取「编织插线板跳线」并接入插线板。"
                )
            }

            // Live Braided Patch Cable Connection Indicator
            HStack(spacing: 10) {
                Text(store.L("PATCH CORD", "当前跳线"))
                    .font(.system(size: 9.5, weight: .heavy, design: .monospaced))
                    .foregroundColor(w5Brass)
                Spacer()
                Text(p0)
                    .font(.system(size: 15, weight: .black, design: .monospaced))
                    .foregroundColor(.black)
                    .frame(width: 28, height: 24)
                    .background(p0 == "?" ? Color.white.opacity(0.25) : w5Gold)
                    .clipShape(RoundedRectangle(cornerRadius: 5))
                Text("━━━")
                    .font(.system(size: 12, weight: .black, design: .monospaced))
                    .foregroundColor(solved ? .green : w5Gold)
                Text(p1)
                    .font(.system(size: 15, weight: .black, design: .monospaced))
                    .foregroundColor(.black)
                    .frame(width: 28, height: 24)
                    .background(p1 == "?" ? Color.white.opacity(0.25) : w5Gold)
                    .clipShape(RoundedRectangle(cornerRadius: 5))
                Spacer()
                Text(solved ? "✓ \(store.L("ENERGIZED", "已通电"))" : store.L("PICK 2 SOCKETS", "选择两孔"))
                    .font(.system(size: 9.5, weight: .black, design: .monospaced))
                    .foregroundColor(solved ? .green : .white.opacity(0.65))
            }
            .padding(.horizontal, 10)
            .padding(.vertical, 6)
            .background(Color.white.opacity(0.05))
            .overlay(RoundedRectangle(cornerRadius: 8).stroke(solved ? Color.green : w5Brass.opacity(0.45), lineWidth: 1.2))
            .clipShape(RoundedRectangle(cornerRadius: 8))

            // Authentic 3-Row QWERTZU Steckerbrett Socket Board
            VStack(spacing: 6) {
                ForEach(0..<rows.count, id: \.self) { rIdx in
                    HStack(spacing: 4) {
                        ForEach(rows[rIdx], id: \.self) { ch in
                            let isAM = fixedAM.contains(ch)
                            let isET = fixedET.contains(ch)
                            let isSelected = patchedSet.contains(ch)
                            let bg: Color = isSelected
                                ? w5Gold
                                : (isAM ? Color(red: 0.16, green: 0.48, blue: 0.30) : (isET ? Color(red: 0.14, green: 0.40, blue: 0.56) : Color.white.opacity(0.08)))

                            Button { store.r48TogglePlugLetter(ch) } label: {
                                VStack(spacing: 2) {
                                    Text(ch)
                                        .font(.system(size: 12.5, weight: .black, design: .monospaced))
                                        .foregroundColor(isSelected ? .black : .white)
                                    Circle()
                                        .fill(isSelected ? Color.black : (isAM || isET ? Color.white : Color.black.opacity(0.75)))
                                        .frame(width: 6, height: 6)
                                }
                                .frame(maxWidth: .infinity)
                                .padding(.vertical, 7)
                                .background(bg)
                                .overlay(
                                    RoundedRectangle(cornerRadius: 6)
                                        .stroke(isSelected ? Color.white : (isAM || isET ? Color.white.opacity(0.45) : w5Brass.opacity(0.32)), lineWidth: 1)
                                )
                                .clipShape(RoundedRectangle(cornerRadius: 6))
                            }
                        }
                    }
                }
            }
            .padding(8)
            .background(Color(red: 0.09, green: 0.07, blue: 0.06))
            .overlay(RoundedRectangle(cornerRadius: 10).stroke(w5Brass.opacity(0.4), lineWidth: 1.2))
            .clipShape(RoundedRectangle(cornerRadius: 10))

            HStack(spacing: 10) {
                secondaryButton(store.L("Unplug Cable", "拔出跳线")) {
                    store.r48PlugPair = []
                    SoundManager.shared.playBrassClick()
                }
                secondaryButton(store.L("Close", "关闭")) { store.closeOverlay() }
            }
        }
    }

    // MARK: - W5.29 Room 48: 3-Rotor Stepping Preview & 4-Wheel Bakelite Cipher Box
    var r48EnigmaRotorModal: some View {
        let alphabet = Array("ABCDEFGHIJKLMNOPQRSTUVWXYZ").map { String($0) }
        let pos = max(5, min(8, store.r48RotorPos))
        let stepMeta: [(pos: Int, cipher: String, cIdx: Int, kVal: Int, cConst: Int)] = [
            (5, "O", 14, 12, 1),
            (6, "L", 11, 13, 25),
            (7, "H", 7, 14, 23),
            (8, "J", 9, 15, 21)
        ]
        let curStep = stepMeta.first(where: { $0.pos == pos }) ?? stepMeta[0]
        let qvActive = (Set(store.r48PlugPair) == Set(["Q", "V"]))

        let b0 = store.r48BakeliteLetters.count > 0 ? ((store.r48BakeliteLetters[0] % 26) + 26) % 26 : 0
        let b1 = store.r48BakeliteLetters.count > 1 ? ((store.r48BakeliteLetters[1] % 26) + 26) % 26 : 0
        let b2 = store.r48BakeliteLetters.count > 2 ? ((store.r48BakeliteLetters[2] % 26) + 26) % 26 : 0
        let b3 = store.r48BakeliteLetters.count > 3 ? ((store.r48BakeliteLetters[3] % 26) + 26) % 26 : 0
        let wheelVals = [b0, b1, b2, b3]
        let solved = (wheelVals == [13, 14, 21, 0])

        return modalCard(title: "⚙️ \(store.L("3-Rotor Lampboard & Bakelite Box", "三转子示灯板与电木密码盒"))", maxWidth: 475) {
            // Rotor Position Selector (Pos 5..8: O, L, H, J)
            VStack(spacing: 6) {
                HStack(spacing: 6) {
                    ForEach(stepMeta, id: \.pos) { st in
                        let active = (st.pos == pos)
                        Button {
                            store.r48RotorPos = st.pos
                            SoundManager.shared.playTumblerTick()
                        } label: {
                            Text("P\(st.pos): \(st.cipher)")
                                .font(.system(size: 11, weight: .black, design: .monospaced))
                                .foregroundColor(active ? .black : .white)
                                .frame(maxWidth: .infinity)
                                .padding(.vertical, 6)
                                .background(active ? w5Gold : Color.white.opacity(0.08))
                                .overlay(RoundedRectangle(cornerRadius: 7).stroke(w5Brass.opacity(0.45), lineWidth: 1))
                                .clipShape(RoundedRectangle(cornerRadius: 7))
                        }
                    }
                }

                // Mechanical Rotor Parameters for Selected Position (No Auto-Decryption!)
                HStack(spacing: 8) {
                    VStack(alignment: .leading, spacing: 2) {
                        Text("POS \(curStep.pos) · CIPHER \(curStep.cipher) (\(curStep.cIdx)) · K\(curStep.pos)=\(curStep.kVal) · c=\(curStep.cConst)")
                            .font(.system(size: 9.5, weight: .black, design: .monospaced))
                            .foregroundColor(w5Gold)
                        Text("Plug → (\(curStep.cConst) − x) mod 26 → Plug")
                            .font(.system(size: 9.5, weight: .bold, design: .monospaced))
                            .foregroundColor(w5BlueprintLine)
                    }
                    Spacer()
                    Text(qvActive ? "A↔M · E↔T · Q↔V" : "A↔M · E↔T · ?↔?")
                        .font(.system(size: 9, weight: .black, design: .monospaced))
                        .foregroundColor(qvActive ? .green : .orange)
                }
                .padding(8)
                .background(Color.black.opacity(0.42))
                .clipShape(RoundedRectangle(cornerRadius: 8))

                // Compact A=0..Z=25 Reference Strip (2 rows of 13)
                VStack(spacing: 2) {
                    w5AlphaIndexRow(alphabet: alphabet, start: 0, count: 13)
                    w5AlphaIndexRow(alphabet: alphabet, start: 13, count: 13)
                }
            }
            .padding(9)
            .background(Color(red: 0.11, green: 0.09, blue: 0.07))
            .overlay(RoundedRectangle(cornerRadius: 10).stroke(w5Brass.opacity(0.5), lineWidth: 1.2))
            .clipShape(RoundedRectangle(cornerRadius: 10))

            // 4-Wheel Dark-Brown Bakelite Cipher Box Dial
            VStack(spacing: 6) {
                HStack {
                    Text(store.L("BAKELITE CIPHER BOX (POS 5–8 PLAINTEXT)", "电木密码盒四字转轮（第 5–8 位明文）"))
                        .font(.system(size: 9.5, weight: .heavy, design: .monospaced))
                        .foregroundColor(solved ? .green : w5Brass)
                    Spacer()
                    Text(wheelVals.map { alphabet[$0] }.joined(separator: " "))
                        .font(.system(size: 13, weight: .black, design: .monospaced))
                        .foregroundColor(solved ? .green : w5Gold)
                }

                HStack(spacing: 7) {
                    ForEach(0..<4, id: \.self) { i in
                        let idx = wheelVals[i]
                        VStack(spacing: 4) {
                            Text("W\(i + 1)")
                                .font(.system(size: 9, weight: .black, design: .monospaced))
                                .foregroundColor(w5Brass)

                            HStack(spacing: 3) {
                                w5StepBtn("+5") { store.r48StepBakelite(index: i, delta: 5) }
                                w5StepBtn("▲") { store.r48StepBakelite(index: i, delta: 1) }
                            }

                            VStack(spacing: 0) {
                                Text(alphabet[idx])
                                    .font(.system(size: 24, weight: .black, design: .monospaced))
                                    .foregroundColor(solved ? .green : w5Gold)
                                Text(String(format: "%02d", idx))
                                    .font(.system(size: 8.5, weight: .bold, design: .monospaced))
                                    .foregroundColor(.white.opacity(0.5))
                            }
                            .frame(maxWidth: .infinity)
                            .padding(.vertical, 5)
                            .background(Color(red: 0.16, green: 0.10, blue: 0.07))
                            .overlay(RoundedRectangle(cornerRadius: 7).stroke(solved ? Color.green : w5Brass.opacity(0.55), lineWidth: 1.2))
                            .clipShape(RoundedRectangle(cornerRadius: 7))

                            HStack(spacing: 3) {
                                w5StepBtn("−5") { store.r48StepBakelite(index: i, delta: -5) }
                                w5StepBtn("▼") { store.r48StepBakelite(index: i, delta: -1) }
                            }
                        }
                        .frame(maxWidth: .infinity)
                        .padding(6)
                        .background(Color.white.opacity(0.05))
                        .overlay(RoundedRectangle(cornerRadius: 10).stroke(solved ? Color.green : Color.white.opacity(0.15), lineWidth: 1.1))
                        .clipShape(RoundedRectangle(cornerRadius: 10))
                    }
                }
            }

            secondaryButton(store.L("Close", "关闭")) { store.closeOverlay() }
        }
    }

    private func w5AlphaIndexRow(alphabet: [String], start: Int, count: Int) -> some View {
        HStack(spacing: 2) {
            ForEach(start..<(start + count), id: \.self) { idx in
                VStack(spacing: 0) {
                    Text(alphabet[idx])
                        .font(.system(size: 8.5, weight: .black, design: .monospaced))
                        .foregroundColor(.white.opacity(0.9))
                    Text("\(idx)")
                        .font(.system(size: 7.5, weight: .bold, design: .monospaced))
                        .foregroundColor(w5Gold.opacity(0.78))
                }
                .frame(maxWidth: .infinity)
                .padding(.vertical, 2)
                .background(Color.white.opacity(0.05))
                .clipShape(RoundedRectangle(cornerRadius: 3))
            }
        }
    }

    // MARK: - W5.30 Room 48: Milled Brass Key Shaft + Bakelite Key Grip Bow Combine
    var inspectHutKeyModal: some View {
        let isForged = store.flags.contains("r48_key_forged") || store.inv.contains("hutMasterKey")
        let holdingCompanion = store.selectedItem == "hutKeyBow" || store.selectedItem == "hutKeyShaft"

        return w5CombineCard(
            title: "🔑 \(store.L("Hut Six Master Key Assembly", "六号木屋总钥匙组装"))",
            baseAsset: "prop_key_blade",
            combinedAsset: "prop_cellar_key",
            baseSymbol: "key.viewfinder",
            combinedSymbol: "key.fill",
            isCombined: isForged,
            holdingCompanion: holdingCompanion,
            stampLine: store.L("BLETCHLEY HUT SIX · THREADED BAKELITE COLLAR", "布莱切利六号木屋 · 螺纹电木钥匙柄"),
            statusReadyEN: "BAKELITE BOW SCREWED TIGHT — HUT SIX MASTER KEY READY FOR EXIT DOOR",
            statusReadyZH: "电木握柄已旋紧 — 六号木屋总钥匙组装完毕，可开启灯火管制木门",
            statusPendingEN: "Milled brass mortise key shaft — threaded collar lacks Bakelite key grip bow",
            statusPendingZH: "精铣黄铜插芯钥匙杆 — 螺纹套环缺少电木钥匙握柄",
            hintHoldingEN: "✋ Holding Bakelite Key Grip Bow — tap above to screw the two halves together!",
            hintHoldingZH: "✋ 已拿起电木钥匙握柄 — 点击上方螺纹套环旋紧组装总钥匙！",
            hintNeedEN: "Select Bakelite Key Grip Bow (or Brass Key Shaft) from the toolbox first, then tap above.",
            hintNeedZH: "请先从右侧工具箱选中「电木钥匙握柄」（或黄铜钥匙杆），再点击上方组装。",
            buttonEN: "Screw Together Key",
            buttonZH: "旋紧组装总钥匙",
            onCombine: { store.handleAction("r48_combineHutKey") }
        )
    }
}

// MARK: - Wave 5 File-Private Geometric Shapes (iOS 16+ Safe)

private struct W5StarPolygon: Shape {
    let points: Int
    let innerRatio: CGFloat

    func path(in rect: CGRect) -> Path {
        let count = max(3, points)
        let cx = rect.midX
        let cy = rect.midY
        let outerR = min(rect.width, rect.height) * 0.5
        let innerR = outerR * innerRatio
        var path = Path()
        for i in 0..<(count * 2) {
            let angle = (Double(i) * .pi / Double(count)) - (.pi / 2.0)
            let r = (i % 2 == 0) ? outerR : innerR
            let pt = CGPoint(x: cx + CGFloat(cos(angle)) * r, y: cy + CGFloat(sin(angle)) * r)
            if i == 0 {
                path.move(to: pt)
            } else {
                path.addLine(to: pt)
            }
        }
        path.closeSubpath()
        return path
    }
}

private struct W5KiteShape: Shape {
    func path(in rect: CGRect) -> Path {
        var p = Path()
        p.move(to: CGPoint(x: rect.midX, y: rect.minY))
        p.addLine(to: CGPoint(x: rect.maxX, y: rect.minY + rect.height * 0.36))
        p.addLine(to: CGPoint(x: rect.midX, y: rect.maxY))
        p.addLine(to: CGPoint(x: rect.minX, y: rect.minY + rect.height * 0.36))
        p.closeSubpath()
        return p
    }
}

private struct W5LozengeShape: Shape {
    func path(in rect: CGRect) -> Path {
        var p = Path()
        p.move(to: CGPoint(x: rect.midX, y: rect.minY))
        p.addLine(to: CGPoint(x: rect.maxX, y: rect.midY))
        p.addLine(to: CGPoint(x: rect.midX, y: rect.maxY))
        p.addLine(to: CGPoint(x: rect.minX, y: rect.midY))
        p.closeSubpath()
        return p
    }
}

private struct UnevenRoundedRectangleFallbackW5: Shape {
    let topRadius: CGFloat
    let bottomRadius: CGFloat

    func path(in rect: CGRect) -> Path {
        let tr = min(topRadius, rect.width * 0.5, rect.height * 0.5)
        let br = min(bottomRadius, rect.width * 0.5, rect.height * 0.5)
        var p = Path()
        p.move(to: CGPoint(x: rect.minX + tr, y: rect.minY))
        p.addLine(to: CGPoint(x: rect.maxX - tr, y: rect.minY))
        p.addQuadCurve(to: CGPoint(x: rect.maxX, y: rect.minY + tr), control: CGPoint(x: rect.maxX, y: rect.minY))
        p.addLine(to: CGPoint(x: rect.maxX, y: rect.maxY - br))
        p.addQuadCurve(to: CGPoint(x: rect.maxX - br, y: rect.maxY), control: CGPoint(x: rect.maxX, y: rect.maxY))
        p.addLine(to: CGPoint(x: rect.minX + br, y: rect.maxY))
        p.addQuadCurve(to: CGPoint(x: rect.minX, y: rect.maxY - br), control: CGPoint(x: rect.minX, y: rect.maxY))
        p.addLine(to: CGPoint(x: rect.minX, y: rect.minY + tr))
        p.addQuadCurve(to: CGPoint(x: rect.minX + tr, y: rect.minY), control: CGPoint(x: rect.minX, y: rect.minY))
        p.closeSubpath()
        return p
    }
}

private struct W5CartoucheCornerShape: Shape {
    let index: Int

    func path(in rect: CGRect) -> Path {
        var p = Path()
        let r = min(rect.width, rect.height) * 0.42
        switch index {
        case 0: // Q1 Top-Left cartouche curve
            p.move(to: CGPoint(x: rect.maxX, y: rect.minY))
            p.addLine(to: CGPoint(x: rect.minX + r, y: rect.minY))
            p.addQuadCurve(to: CGPoint(x: rect.minX, y: rect.minY + r), control: CGPoint(x: rect.minX, y: rect.minY))
            p.addLine(to: CGPoint(x: rect.minX, y: rect.maxY))
        case 1: // Q2 Top-Right cartouche curve
            p.move(to: CGPoint(x: rect.minX, y: rect.minY))
            p.addLine(to: CGPoint(x: rect.maxX - r, y: rect.minY))
            p.addQuadCurve(to: CGPoint(x: rect.maxX, y: rect.minY + r), control: CGPoint(x: rect.maxX, y: rect.minY))
            p.addLine(to: CGPoint(x: rect.maxX, y: rect.maxY))
        case 2: // Q3 Bottom-Left cartouche curve
            p.move(to: CGPoint(x: rect.minX, y: rect.minY))
            p.addLine(to: CGPoint(x: rect.minX, y: rect.maxY - r))
            p.addQuadCurve(to: CGPoint(x: rect.minX + r, y: rect.maxY), control: CGPoint(x: rect.minX, y: rect.maxY))
            p.addLine(to: CGPoint(x: rect.maxX, y: rect.maxY))
        default: // Q4 Bottom-Right cartouche curve
            p.move(to: CGPoint(x: rect.maxX, y: rect.minY))
            p.addLine(to: CGPoint(x: rect.maxX, y: rect.maxY - r))
            p.addQuadCurve(to: CGPoint(x: rect.maxX - r, y: rect.maxY), control: CGPoint(x: rect.maxX, y: rect.maxY))
            p.addLine(to: CGPoint(x: rect.minX, y: rect.maxY))
        }
        return p
    }
}
