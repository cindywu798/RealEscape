import SwiftUI
import UIKit

// MARK: - Wave 7 (Rooms 59–68 · Act 7 Luxury Hospitality, Culinary & Artisanal Suites + Act 8 Extreme Expeditions & Subterranean) Interactive Puzzle Modals
extension StageOverlaysView {

    // MARK: - Shared Wave 7 Palette & Controls
    private var w7Brass: Color { Color(red: 0.90, green: 0.72, blue: 0.41) }
    private var w7Gold: Color { Color(red: 0.96, green: 0.82, blue: 0.44) }
    private var w7Phosphor: Color { Color(red: 0.36, green: 0.96, blue: 0.62) }
    private var w7Cyan: Color { Color(red: 0.34, green: 0.82, blue: 0.96) }
    private var w7Amber: Color { Color(red: 0.98, green: 0.68, blue: 0.24) }
    private var w7Crimson: Color { Color(red: 0.88, green: 0.26, blue: 0.28) }
    private var w7Copper: Color { Color(red: 0.85, green: 0.49, blue: 0.28) }
    private var w7Ice: Color { Color(red: 0.56, green: 0.88, blue: 0.99) }
    private var w7Lava: Color { Color(red: 0.98, green: 0.38, blue: 0.16) }
    private var w7Emerald: Color { Color(red: 0.08, green: 0.34, blue: 0.20) }
    private var w7SteelBg: Color { Color(red: 0.06, green: 0.09, blue: 0.12) }

    private var w7ParchmentGrad: LinearGradient {
        LinearGradient(
            colors: [Color(red: 0.96, green: 0.92, blue: 0.82), Color(red: 0.88, green: 0.81, blue: 0.68)],
            startPoint: .topLeading,
            endPoint: .bottomTrailing
        )
    }

    private func w7StepBtn(_ title: String, action: @escaping () -> Void) -> some View {
        Button(action: action) {
            Text(title)
                .font(.system(size: 11, weight: .bold, design: .monospaced))
                .foregroundColor(.white)
                .frame(maxWidth: .infinity)
                .padding(.vertical, 6.5)
                .background(Color.white.opacity(0.11))
                .overlay(RoundedRectangle(cornerRadius: 7).stroke(w7Brass.opacity(0.32), lineWidth: 1))
                .clipShape(RoundedRectangle(cornerRadius: 7))
        }
    }

    private func w7WarnBanner(_ en: String, _ zh: String) -> some View {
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

    private func w7CombineCard(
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
                                    : (holdingCompanion ? w7Gold : w7Brass.opacity(0.35)),
                                lineWidth: holdingCompanion && !isCombined ? 2.2 : 1.3
                            )
                    )

                VStack(spacing: 8) {
                    if let stamp = stampLine, !stamp.isEmpty {
                        Text(stamp)
                            .font(.system(size: 9.5, weight: .black, design: .monospaced))
                            .tracking(0.8)
                            .foregroundColor(w7Gold)
                            .padding(.horizontal, 9)
                            .padding(.vertical, 3)
                            .background(Color.black.opacity(0.45))
                            .overlay(Capsule().stroke(w7Brass.opacity(0.5), lineWidth: 1))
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
                            .foregroundColor(isCombined ? .green : w7Gold)
                            .frame(height: 92)
                    }

                    Text(isCombined ? store.L(statusReadyEN, statusReadyZH) : store.L(statusPendingEN, statusPendingZH))
                        .font(.system(size: 11.5, weight: .bold))
                        .foregroundColor(isCombined ? .green : .white.opacity(0.84))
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
            .foregroundColor(holdingCompanion && !isCombined ? w7Gold : .white.opacity(0.74))
            .multilineTextAlignment(.center)

            HStack(spacing: 10) {
                if !isCombined {
                    primaryButton(store.L(buttonEN, buttonZH)) { onCombine() }
                }
                secondaryButton(store.L("Close", "关闭")) { store.closeOverlay() }
            }
        }
    }

    // =========================================================================
    // MARK: - ROOM 59: LES CRAYERES CHAMPAGNE VAULT (3 Modals)
    // =========================================================================

    // MARK: - W7.1 Room 59: Chalk Wall Disgorgement Ledger & Remuage Schedule
    var r59ChalkLedgerView: some View {
        let rows: [(code: String, year: String, pitchEN: String, pitchZH: String, puntEN: String, puntZH: String)] = [
            ("Row A", "1988", "Start 30° · +15°/wk × 3 wks", "起始 30° · 每周 +15° × 3 周", "1/8 turn (45°)/day × 6 days", "每日顺时针 1/8 圈 (45°) × 6 天"),
            ("Row B", "1990", "Start 25° · +10°/wk × 4 wks", "起始 25° · 每周 +10° × 4 周", "1/4 turn (90°)/day × 5 days", "每日顺时针 1/4 圈 (90°) × 5 天"),
            ("Row C", "1996", "Start 20° · +15°/wk × 4 wks", "起始 20° · 每周 +15° × 4 周", "1/8 turn (45°)/day × 4 days", "每日顺时针 1/8 圈 (45°) × 4 天"),
            ("Row D", "2002", "Start 15° · +10°/wk × 3 wks", "起始 15° · 每周 +10° × 3 周", "1/4 turn (90°)/day × 4 days", "每日顺时针 1/4 圈 (90°) × 4 天")
        ]

        return modalCard(title: "🍾 \(store.L("Chalk Vault Ledger & Remuage Schedule", "白垩岩除渣账册与转瓶排班表"))", maxWidth: 495) {
            ScrollView(.vertical, showsIndicators: false) {
                VStack(spacing: 9) {
                    // Card 1: Chalk Wall Chef de Cave Disgorgement Ledger
                    VStack(alignment: .leading, spacing: 6) {
                        HStack {
                            Text("CHEF DE CAVE · REIMS CRAYÈRES")
                                .font(.system(size: 9.5, weight: .black, design: .monospaced))
                                .foregroundColor(Color(red: 0.44, green: 0.24, blue: 0.10))
                            Spacer()
                            Text(store.L("CASKET LOCK: MMDD", "橡木匣密码：MMDD"))
                                .font(.system(size: 9, weight: .black, design: .monospaced))
                                .foregroundColor(Color(red: 0.56, green: 0.16, blue: 0.12))
                        }

                        Text(store.L(
                            "“Grand Reserve Tirage (bottling): January 25, 2016.\nAged sur lies for exactly 4 years plus 75 days before disgorgement.”",
                            "“珍藏年份装瓶日（Tirage）：2016 年 1 月 25 日。\n带酒泥瓶中陈酿精确 4 年零 75 天后开瓶除渣。”"
                        ))
                        .font(.custom("Georgia", size: 13.5))
                        .lineSpacing(4)
                        .foregroundColor(Color(red: 0.16, green: 0.12, blue: 0.09))
                        .fixedSize(horizontal: false, vertical: true)

                        Divider().background(w7Brass)

                        Text(store.L(
                            "Oak Vintage Casket 4-Digit Lock = exact Disgorgement Month & Day (MMDD). Observe strict Gregorian leap-year rules!",
                            "橡木珍藏匣 4 位数字锁 = 精确除渣日期的「月月日日 (MMDD)」，请注意公历闰年二月天数！"
                        ))
                        .font(.system(size: 10, weight: .bold))
                        .foregroundColor(Color(red: 0.34, green: 0.20, blue: 0.08))
                    }
                    .frame(maxWidth: .infinity, alignment: .leading)
                    .padding(11)
                    .background(w7ParchmentGrad)
                    .overlay(RoundedRectangle(cornerRadius: 10).stroke(w7Brass, lineWidth: 1.5))
                    .clipShape(RoundedRectangle(cornerRadius: 10))

                    // Card 2: Barrel Remuage Riddling Schedule
                    VStack(alignment: .leading, spacing: 6) {
                        HStack {
                            Text(store.L("PUPITRE REMUAGE SCHEDULE", "人字架转瓶排班表（Remuage）"))
                                .font(.system(size: 9.5, weight: .black, design: .monospaced))
                                .foregroundColor(w7Gold)
                            Spacer()
                            Text("12h=0° · 3h=90° · 6h=180° · 9h=270°")
                                .font(.system(size: 8.5, weight: .bold, design: .monospaced))
                                .foregroundColor(w7Cyan)
                        }

                        Text(store.L(
                            "All punt chalk marks start at 12 o'clock (0°) and are rotated strictly CLOCKWISE each day.",
                            "所有瓶底白垩记号均起始于 12 点钟方向（0°），每日严格按顺时针旋转。"
                        ))
                        .font(.system(size: 9.5, weight: .semibold))
                        .foregroundColor(.white.opacity(0.76))

                        ForEach(rows, id: \.code) { row in
                            HStack(spacing: 8) {
                                VStack(spacing: 1) {
                                    Text(row.code)
                                        .font(.system(size: 10.5, weight: .black, design: .monospaced))
                                        .foregroundColor(.black)
                                    Text(row.year)
                                        .font(.system(size: 8.5, weight: .bold, design: .monospaced))
                                        .foregroundColor(.black.opacity(0.75))
                                }
                                .frame(width: 50)
                                .padding(.vertical, 5)
                                .background(w7Gold)
                                .clipShape(RoundedRectangle(cornerRadius: 6))

                                VStack(alignment: .leading, spacing: 2) {
                                    Text(store.L(row.pitchEN, row.pitchZH))
                                        .font(.system(size: 10, weight: .bold, design: .monospaced))
                                        .foregroundColor(.white)
                                    Text(store.L(row.puntEN, row.puntZH))
                                        .font(.system(size: 9.5, weight: .semibold))
                                        .foregroundColor(w7Amber)
                                }
                                Spacer(minLength: 0)
                            }
                            .padding(7)
                            .background(Color.white.opacity(0.05))
                            .overlay(RoundedRectangle(cornerRadius: 8).stroke(w7Brass.opacity(0.32), lineWidth: 1))
                            .clipShape(RoundedRectangle(cornerRadius: 8))
                        }
                    }
                    .frame(maxWidth: .infinity, alignment: .leading)
                    .padding(10)
                    .background(w7SteelBg)
                    .overlay(RoundedRectangle(cornerRadius: 10).stroke(w7Brass.opacity(0.55), lineWidth: 1.3))
                    .clipShape(RoundedRectangle(cornerRadius: 10))
                }
            }
            .frame(maxHeight: 350)

            primaryButton(store.L("Step Back", "合上账册")) { store.closeOverlay() }
        }
    }

    // MARK: - W7.2 Room 59: Oak Pupitre Riddling Rack (4 Bottles: Pitch & Punt Clock)
    var r59PupitreRackView: some View {
        let aligned = store.flags.contains("r59_pupitre_aligned")
        let pitches: [Int] = (0..<4).map { i in i < store.r59Pitch.count ? store.r59Pitch[i] : [30, 25, 20, 15][i] }
        let punts: [Int] = (0..<4).map { i in i < store.r59Punt.count ? store.r59Punt[i] : 12 }
        let specs: [(idx: Int, title: String, hintEN: String, hintZH: String)] = [
            (0, "A · 1988", "30° + 15°×3wk | 45°×6d", "30°+15°×3周 | 45°×6天"),
            (1, "B · 1990", "25° + 10°×4wk | 90°×5d", "25°+10°×4周 | 90°×5天"),
            (2, "C · 1996", "20° + 15°×4wk | 45°×4d", "20°+15°×4周 | 45°×4天"),
            (3, "D · 2002", "15° + 10°×3wk | 90°×4d", "15°+10°×3周 | 90°×4天")
        ]

        return modalCard(title: "🥂 \(store.L("Oak Pupitre Riddling Rack", "橡木人字香槟转瓶架"))", maxWidth: 500) {
            VStack(spacing: 3) {
                Text("PUPITRE SUR POINTE CALIBRATION · PITCH (15°–85°) & CLOCKWISE PUNT (12h/3h/6h/9h)")
                    .font(.system(size: 8.5, weight: .black, design: .monospaced))
                    .foregroundColor(w7Gold)
                    .multilineTextAlignment(.center)
                Text(store.L(
                    "Set each vintage row's final pitch angle and clockwise chalk-mark clock hour per the Barrel Remuage Schedule.",
                    "依照品酒桶转瓶排班表，校准四排年份香槟的最终倾斜角与顺时针瓶底钟点记号。"
                ))
                .font(.system(size: 9.5))
                .foregroundColor(.white.opacity(0.76))
                .multilineTextAlignment(.center)
            }
            .frame(maxWidth: .infinity)
            .padding(8)
            .background(Color(red: 0.14, green: 0.10, blue: 0.06))
            .overlay(RoundedRectangle(cornerRadius: 9).stroke(aligned ? Color.green : w7Brass.opacity(0.55), lineWidth: 1.2))
            .clipShape(RoundedRectangle(cornerRadius: 9))

            ScrollView(.vertical, showsIndicators: false) {
                VStack(spacing: 6) {
                    ForEach(specs, id: \.idx) { s in
                        w7PupitreRow(
                            idx: s.idx,
                            title: s.title,
                            hint: store.L(s.hintEN, s.hintZH),
                            pitch: pitches[s.idx],
                            punt: punts[s.idx],
                            aligned: aligned
                        )
                    }
                }
            }
            .frame(maxHeight: 280)

            HStack(spacing: 10) {
                if !aligned {
                    primaryButton(store.L("Engage Rack Counterweight", "校准转瓶架配重")) { store.r59CommitPupitre() }
                } else {
                    Text("✓ \(store.L("SUR POINTE ALIGNED · HIDDEN MAGNUM REVEALED!", "倒立角度精准对齐 · 隐藏大瓶香槟已现身！"))")
                        .font(.system(size: 10, weight: .black, design: .monospaced))
                        .foregroundColor(w7Phosphor)
                }
                secondaryButton(store.L("Close", "关闭")) { store.closeOverlay() }
            }
        }
    }

    private func w7PupitreRow(idx: Int, title: String, hint: String, pitch: Int, punt: Int, aligned: Bool) -> some View {
        let puntDeg: Double = Double(punt == 12 ? 0 : punt * 30)
        return HStack(spacing: 8) {
            // Row Badge & Schedule Spec
            VStack(alignment: .leading, spacing: 2) {
                Text(title)
                    .font(.system(size: 11, weight: .black, design: .monospaced))
                    .foregroundColor(w7Gold)
                Text(hint)
                    .font(.system(size: 8.5, weight: .bold, design: .monospaced))
                    .foregroundColor(.white.opacity(0.66))
                    .lineLimit(1)
                    .minimumScaleFactor(0.8)
            }
            .frame(width: 126, alignment: .leading)

            // Pitch Readout & Steppers
            VStack(spacing: 4) {
                HStack(spacing: 4) {
                    Text(store.L("PITCH", "倾角"))
                        .font(.system(size: 8, weight: .black, design: .monospaced))
                        .foregroundColor(.white.opacity(0.55))
                    Text("\(pitch)°")
                        .font(.system(size: 14, weight: .black, design: .monospaced))
                        .foregroundColor(aligned ? w7Phosphor : w7Gold)
                }
                HStack(spacing: 3) {
                    w7StepBtn("−10") { store.r59StepPitch(row: idx, delta: -10) }
                    w7StepBtn("−5") { store.r59StepPitch(row: idx, delta: -5) }
                    w7StepBtn("+5") { store.r59StepPitch(row: idx, delta: 5) }
                    w7StepBtn("+10") { store.r59StepPitch(row: idx, delta: 10) }
                }
            }
            .frame(maxWidth: .infinity)

            // Punt Clock Tap Dial
            Button {
                store.r59CyclePunt(row: idx)
            } label: {
                VStack(spacing: 3) {
                    ZStack {
                        Circle()
                            .fill(Color(red: 0.08, green: 0.14, blue: 0.09))
                            .overlay(Circle().stroke(aligned ? Color.green : w7Brass, lineWidth: 1.6))
                            .frame(width: 34, height: 34)
                        Circle()
                            .fill(Color.white)
                            .frame(width: 6, height: 6)
                            .offset(y: -11)
                            .rotationEffect(.degrees(puntDeg))
                        Text("\(punt)h")
                            .font(.system(size: 9, weight: .black, design: .monospaced))
                            .foregroundColor(aligned ? w7Phosphor : w7Gold)
                    }
                    Text(store.L("PUNT", "瓶底"))
                        .font(.system(size: 7.5, weight: .black, design: .monospaced))
                        .foregroundColor(.white.opacity(0.6))
                }
                .padding(.horizontal, 6)
                .padding(.vertical, 4)
                .background(Color.white.opacity(0.06))
                .overlay(RoundedRectangle(cornerRadius: 8).stroke(w7Brass.opacity(0.35), lineWidth: 1))
                .clipShape(RoundedRectangle(cornerRadius: 8))
            }
        }
        .padding(.horizontal, 9)
        .padding(.vertical, 7)
        .background(Color.white.opacity(0.05))
        .overlay(RoundedRectangle(cornerRadius: 10).stroke(aligned ? Color.green.opacity(0.7) : Color.white.opacity(0.14), lineWidth: 1.1))
        .clipShape(RoundedRectangle(cornerRadius: 10))
    }

    // MARK: - W7.3 Room 59: Engraved Champagne Sabre Blade + Napoleon Brass Hilt Combine
    var inspectSabreBladeView: some View {
        let isBuilt = store.flags.contains("r59_sabre_built") || store.inv.contains("champagneSabre")
        let holdingCompanion = store.selectedItem == "brassHilt" || store.selectedItem == "sabreBlade"

        return w7CombineCard(
            title: "⚔️ \(store.L("Engraved Champagne Sabre Blade", "雕花精钢香槟军刀刃"))",
            baseAsset: "prop_sabre_blade",
            combinedAsset: "prop_champagne_sabre",
            baseSymbol: "scissors",
            combinedSymbol: "wand.and.stars",
            isCombined: isBuilt,
            holdingCompanion: holdingCompanion,
            stampLine: store.L("LES CRAYÈRES · NAPOLEONIC SABRAGE BLADE", "兰斯香槟地窖 · 拿破仑仪式开瓶军刀"),
            statusReadyEN: "BRASS HILT LOCKED — CEREMONIAL CHAMPAGNE SABRE READY FOR MAGNUM",
            statusReadyZH: "黄铜护手已锁紧 — 完整仪式香槟军刀就绪，可沿瓶缝劈开大瓶香槟",
            statusPendingEN: "Bare forged steel tang lacks guard & balance — needs Napoleon Brass Sabre Hilt",
            statusPendingZH: "精钢刀茎裸露缺少配重护手 — 需装配拿破仑黄铜刀柄护手",
            hintHoldingEN: "✋ Holding Napoleon Brass Sabre Hilt — tap above to lock the pommel nut!",
            hintHoldingZH: "✋ 已拿起拿破仑黄铜刀柄护手 — 点击上方刀茎旋紧组装军刀！",
            hintNeedEN: "Select Napoleon Brass Sabre Hilt (or Sabre Blade) from the toolbox first, then tap above.",
            hintNeedZH: "请先从右侧工具箱选中「拿破仑黄铜刀柄护手」（或香槟军刀刃），再点击上方装配。",
            buttonEN: "Lock Brass Sabre Hilt",
            buttonZH: "装配黄铜军刀柄",
            onCombine: { store.handleAction("r59_combineSabre") }
        )
    }

    // =========================================================================
    // MARK: - ROOM 60: SALON PRIVE MONTE CARLO (4 Modals)
    // =========================================================================

    // MARK: - W7.4 Room 60: Salon Prive House Rules Plaque (Roulette + Hold'em Rules)
    var r60HouseRulesView: some View {
        let wheelSeq = [0, 32, 15, 19, 4, 21, 2, 25, 17, 34, 6, 27, 13, 36, 11, 30, 8, 23, 10, 5, 24, 16, 33, 1, 20, 14, 31, 9, 22, 18, 29, 7, 28, 12, 35, 3, 26]
        let redSet: Set<Int> = [32, 19, 21, 25, 34, 27, 36, 30, 23, 5, 16, 1, 14, 9, 18, 7, 12, 3]

        return modalCard(title: "📜 \(store.L("Salon Privé House Rules Plaque", "蒙特卡洛贵宾沙龙庄规铭牌"))", maxWidth: 500) {
            ScrollView(.vertical, showsIndicators: false) {
                VStack(spacing: 9) {
                    // Rule 1: European Single-Zero Roulette Opposite-Sector Rule
                    VStack(alignment: .leading, spacing: 6) {
                        HStack {
                            Text("RULE I · EUROPEAN SINGLE-ZERO ROULETTE (37 POCKETS)")
                                .font(.system(size: 9, weight: .black, design: .monospaced))
                                .foregroundColor(w7Gold)
                            Spacer()
                            Text("TOP DIAL (4 DIGITS)")
                                .font(.system(size: 8.5, weight: .black, design: .monospaced))
                                .foregroundColor(w7Amber)
                        }

                        Text(store.L(
                            "Directly opposite any pocket at clockwise index i (0..36) lies the exact 2-pocket sector at indices (i + 18) mod 37 and (i + 19) mod 37.",
                            "在 37 格欧式单零轮盘顺时针序号 i（0..36）正对面，精确对应序号 (i + 18) mod 37 与 (i + 19) mod 37 两格扇区。"
                        ))
                        .font(.system(size: 10.5, weight: .bold))
                        .foregroundColor(.white.opacity(0.9))

                        Text(store.L(
                            "Chip-Tray Top Dial = [Ivory Ball Opposite-Pair Sum][Gold Ball Opposite-Pair Sum].",
                            "筹码盘顶部密码 = [象牙白球对侧两格之和][鎏金球对侧两格之和]（共 4 位数字）。"
                        ))
                        .font(.system(size: 10, weight: .black, design: .monospaced))
                        .foregroundColor(w7Phosphor)

                        // Indexed 37-pocket reference grid
                        LazyVGrid(columns: Array(repeating: GridItem(.flexible(), spacing: 3), count: 8), spacing: 3) {
                            ForEach(0..<wheelSeq.count, id: \.self) { idx in
                                let pocket = wheelSeq[idx]
                                let bg: Color = pocket == 0 ? Color(red: 0.08, green: 0.50, blue: 0.24) : (redSet.contains(pocket) ? Color(red: 0.64, green: 0.14, blue: 0.16) : Color(red: 0.14, green: 0.15, blue: 0.18))
                                VStack(spacing: 0) {
                                    Text("#\(idx)")
                                        .font(.system(size: 7, weight: .bold, design: .monospaced))
                                        .foregroundColor(.white.opacity(0.65))
                                    Text("\(pocket)")
                                        .font(.system(size: 10, weight: .black, design: .monospaced))
                                        .foregroundColor(.white)
                                }
                                .frame(maxWidth: .infinity)
                                .padding(.vertical, 3)
                                .background(bg)
                                .overlay(RoundedRectangle(cornerRadius: 4).stroke(w7Brass.opacity(0.35), lineWidth: 0.8))
                                .clipShape(RoundedRectangle(cornerRadius: 4))
                            }
                        }
                    }
                    .frame(maxWidth: .infinity, alignment: .leading)
                    .padding(10)
                    .background(w7SteelBg)
                    .overlay(RoundedRectangle(cornerRadius: 10).stroke(w7Brass.opacity(0.55), lineWidth: 1.3))
                    .clipShape(RoundedRectangle(cornerRadius: 10))

                    // Rule 2: Texas Hold'em Inner Safe Ranking Rule
                    VStack(alignment: .leading, spacing: 5) {
                        HStack {
                            Text("RULE II · TEXAS HOLD'EM VIP SHOWDOWN")
                                .font(.system(size: 9, weight: .black, design: .monospaced))
                                .foregroundColor(Color(red: 0.45, green: 0.22, blue: 0.08))
                            Spacer()
                            Text("INNER SAFE (4 DIGITS)")
                                .font(.system(size: 8.5, weight: .black, design: .monospaced))
                                .foregroundColor(Color(red: 0.55, green: 0.16, blue: 0.14))
                        }
                        Text(store.L(
                            "Evaluate each VIP player's official best 5-card hand out of 7 cards (5 community + 2 hole). Watch carefully for full-house triplet rank and counterfeited double-paired board tie-breakers!",
                            "按德州扑克正式规则，从 5 张公共牌 + 2 张底牌中选出最强 5 张成牌。切记分辨葫芦三条大小，以及双公对牌面下的两对覆写与踢脚比牌！"
                        ))
                        .font(.custom("Georgia", size: 12.5))
                        .foregroundColor(Color(red: 0.18, green: 0.12, blue: 0.08))
                        .fixedSize(horizontal: false, vertical: true)

                        Text(store.L(
                            "Inner Safe Dial = 4 VIP Seat Numbers ranked strictly from 1st (strongest) → 4th (weakest).",
                            "内层保险柜密码 = 4 位贵宾的座位号，严格按牌力从第 1 名（最强）排至第 4 名（最弱）。"
                        ))
                        .font(.system(size: 10, weight: .black))
                        .foregroundColor(Color(red: 0.44, green: 0.16, blue: 0.08))
                    }
                    .frame(maxWidth: .infinity, alignment: .leading)
                    .padding(10)
                    .background(w7ParchmentGrad)
                    .overlay(RoundedRectangle(cornerRadius: 10).stroke(w7Brass, lineWidth: 1.4))
                    .clipShape(RoundedRectangle(cornerRadius: 10))
                }
            }
            .frame(maxHeight: 350)

            primaryButton(store.L("Step Back", "收起铭牌")) { store.closeOverlay() }
        }
    }

    // MARK: - W7.5 Room 60: European Single-Zero Roulette Wheel Close-Up
    var r60RouletteWheelView: some View {
        let wheelSeq = [0, 32, 15, 19, 4, 21, 2, 25, 17, 34, 6, 27, 13, 36, 11, 30, 8, 23, 10, 5, 24, 16, 33, 1, 20, 14, 31, 9, 22, 18, 29, 7, 28, 12, 35, 3, 26]
        let redSet: Set<Int> = [32, 19, 21, 25, 34, 27, 36, 30, 23, 5, 16, 1, 14, 9, 18, 7, 12, 3]

        return modalCard(title: "🎡 \(store.L("European Single-Zero Roulette Wheel", "欧式单零轮盘近景"))", maxWidth: 495) {
            ScrollView(.vertical, showsIndicators: false) {
                VStack(spacing: 10) {
                    // Visual 37-Pocket Circular Wheel
                    w7RouletteWheelGraphic(wheelSeq: wheelSeq, redSet: redSet)

                    // Resting Ball Callouts
                    HStack(spacing: 8) {
                        HStack(spacing: 6) {
                            Circle()
                                .fill(Color(red: 0.98, green: 0.96, blue: 0.90))
                                .overlay(Circle().stroke(Color.black.opacity(0.35), lineWidth: 1))
                                .frame(width: 14, height: 14)
                            VStack(alignment: .leading, spacing: 1) {
                                Text(store.L("IVORY BALL", "象牙白球"))
                                    .font(.system(size: 8.5, weight: .black, design: .monospaced))
                                    .foregroundColor(.white.opacity(0.65))
                                Text(store.L("Pocket 19 (idx 3)", "19 号格 (序号 3)"))
                                    .font(.system(size: 11, weight: .black, design: .monospaced))
                                    .foregroundColor(.white)
                            }
                        }
                        .frame(maxWidth: .infinity, alignment: .leading)
                        .padding(8)
                        .background(Color.white.opacity(0.06))
                        .overlay(RoundedRectangle(cornerRadius: 8).stroke(Color.white.opacity(0.35), lineWidth: 1))
                        .clipShape(RoundedRectangle(cornerRadius: 8))

                        HStack(spacing: 6) {
                            Circle()
                                .fill(w7Gold)
                                .overlay(Circle().stroke(Color.black.opacity(0.35), lineWidth: 1))
                                .frame(width: 14, height: 14)
                            VStack(alignment: .leading, spacing: 1) {
                                Text(store.L("GOLD BALL", "鎏金金属球"))
                                    .font(.system(size: 8.5, weight: .black, design: .monospaced))
                                    .foregroundColor(w7Gold.opacity(0.8))
                                Text(store.L("Pocket 36 (idx 13)", "36 号格 (序号 13)"))
                                    .font(.system(size: 11, weight: .black, design: .monospaced))
                                    .foregroundColor(w7Gold)
                            }
                        }
                        .frame(maxWidth: .infinity, alignment: .leading)
                        .padding(8)
                        .background(Color(red: 0.16, green: 0.12, blue: 0.05))
                        .overlay(RoundedRectangle(cornerRadius: 8).stroke(w7Gold.opacity(0.65), lineWidth: 1))
                        .clipShape(RoundedRectangle(cornerRadius: 8))
                    }

                    Text(store.L(
                        "Opposite 2-pocket sector for index i: (i + 18) mod 37 and (i + 19) mod 37.\nPodium Top Dial = [Ivory Opposite Sum][Gold Opposite Sum].",
                        "序号 i 正对面两格为 (i + 18) mod 37 与 (i + 19) mod 37。\n荷官台顶锁 4 位密码 = [白球对侧两格之和][金球对侧两格之和]。"
                    ))
                    .font(.system(size: 10, weight: .bold))
                    .foregroundColor(.white.opacity(0.84))
                    .multilineTextAlignment(.center)
                }
            }
            .frame(maxHeight: 350)

            primaryButton(store.L("Step Back from Wheel", "离开轮盘桌")) { store.closeOverlay() }
        }
    }

    private func w7RouletteWheelGraphic(wheelSeq: [Int], redSet: Set<Int>) -> some View {
        let size: CGFloat = 246
        let outerR: CGFloat = 104
        let ballR: CGFloat = 78

        return ZStack {
            Circle()
                .fill(RadialGradient(
                    colors: [Color(red: 0.24, green: 0.13, blue: 0.07), Color(red: 0.10, green: 0.05, blue: 0.03)],
                    center: .center,
                    startRadius: 12,
                    endRadius: 123
                ))
                .overlay(Circle().stroke(w7Brass, lineWidth: 4.5))
                .frame(width: size, height: size)

            Circle()
                .fill(RadialGradient(
                    colors: [Color(red: 0.88, green: 0.72, blue: 0.36), Color(red: 0.42, green: 0.30, blue: 0.12)],
                    center: .center,
                    startRadius: 2,
                    endRadius: 56
                ))
                .overlay(Circle().stroke(w7Gold, lineWidth: 1.5))
                .frame(width: 96, height: 96)

            // Cross brass turret arms
            Rectangle().fill(w7Gold.opacity(0.85)).frame(width: 68, height: 3)
            Rectangle().fill(w7Gold.opacity(0.85)).frame(width: 3, height: 68)
            Circle().fill(Color(red: 0.98, green: 0.88, blue: 0.56)).frame(width: 14, height: 14)

            // 37 Pocket labels around perimeter
            ForEach(0..<wheelSeq.count, id: \.self) { idx in
                let pocket = wheelSeq[idx]
                let deg = Double(idx) * (360.0 / 37.0) - 90.0
                let rad = deg * .pi / 180.0
                let isIvory = idx == 3
                let isGold = idx == 13
                let bg: Color = pocket == 0 ? Color(red: 0.08, green: 0.55, blue: 0.25) : (redSet.contains(pocket) ? Color(red: 0.74, green: 0.14, blue: 0.16) : Color(red: 0.12, green: 0.13, blue: 0.16))

                Text("\(pocket)")
                    .font(.system(size: 7.5, weight: .black, design: .monospaced))
                    .foregroundColor(.white)
                    .frame(width: 16, height: 14)
                    .background(bg)
                    .overlay(
                        RoundedRectangle(cornerRadius: 3)
                            .stroke(isIvory ? Color.white : (isGold ? w7Gold : w7Brass.opacity(0.35)), lineWidth: (isIvory || isGold) ? 1.5 : 0.6)
                    )
                    .clipShape(RoundedRectangle(cornerRadius: 3))
                    .offset(x: CGFloat(cos(rad)) * outerR, y: CGFloat(sin(rad)) * outerR)

                if isIvory || isGold {
                    Circle()
                        .fill(isIvory ? Color(red: 0.98, green: 0.97, blue: 0.90) : w7Gold)
                        .overlay(Circle().stroke(Color.black.opacity(0.6), lineWidth: 1))
                        .frame(width: 11, height: 11)
                        .shadow(color: isIvory ? .white : w7Gold, radius: 4)
                        .offset(x: CGFloat(cos(rad)) * ballR, y: CGFloat(sin(rad)) * ballR)
                }
            }
        }
        .frame(height: size + 4)
    }

    // MARK: - W7.6 Room 60: VIP Texas Hold'em Poker Table (Community + 4 Seats)
    var r60PokerTableView: some View {
        let revealed = store.flags.contains("r60_poker_revealed")

        return modalCard(title: "🃏 \(store.L("VIP Texas Hold'em Table", "贵宾德州扑克赌桌"))", maxWidth: 500) {
            if !revealed {
                w7WarnBanner(
                    "Weighted velvet pot shroud still conceals the emerald baize — assemble the Full-Length Croupier Rake (Brass Rake Head + Mahogany Shaft) and pull the shroud aside!",
                    "加厚天鹅绒台罩仍遮盖着赌桌牌面 — 请先组装「荷官长柄筹码耙」钩住拉环并拉开幕罩！"
                )
            }

            VStack(spacing: 8) {
                Text("SALON PRIVÉ · 5-CARD COMMUNITY BOARD")
                    .font(.system(size: 9, weight: .black, design: .monospaced))
                    .foregroundColor(w7Gold)

                if revealed {
                    HStack(spacing: 6) {
                        w7PlayingCard("K", "♠", isRed: false)
                        w7PlayingCard("K", "♥", isRed: true)
                        w7PlayingCard("10", "♠", isRed: false)
                        w7PlayingCard("10", "♦", isRed: true)
                        w7PlayingCard("6", "♣", isRed: false)
                    }

                    Divider().background(w7Brass.opacity(0.4))

                    LazyVGrid(columns: [GridItem(.flexible(), spacing: 8), GridItem(.flexible(), spacing: 8)], spacing: 8) {
                        w7PokerSeatCard(seat: 4, roleEN: "Magnate", roleZH: "航运大亨", c1: ("K", "♦", true), c2: ("4", "♣", false))
                        w7PokerSeatCard(seat: 9, roleEN: "Countess", roleZH: "伯爵夫人", c1: ("10", "♣", false), c2: ("3", "♥", true))
                        w7PokerSeatCard(seat: 2, roleEN: "Baron", roleZH: "工业男爵", c1: ("Q", "♠", false), c2: ("Q", "♥", true))
                        w7PokerSeatCard(seat: 6, roleEN: "Envoy", roleZH: "外交特使", c1: ("A", "♣", false), c2: ("2", "♦", true))
                    }
                } else {
                    Text(store.L("VELVET SHROUD LOCKED OVER CARDS", "天鹅绒台罩覆盖中"))
                        .font(.system(size: 12, weight: .black, design: .monospaced))
                        .foregroundColor(.white.opacity(0.45))
                        .frame(maxWidth: .infinity)
                        .padding(.vertical, 36)
                }
            }
            .padding(11)
            .background(
                LinearGradient(
                    colors: [w7Emerald, Color(red: 0.04, green: 0.20, blue: 0.12)],
                    startPoint: .top,
                    endPoint: .bottom
                )
            )
            .overlay(RoundedRectangle(cornerRadius: 12).stroke(w7Brass, lineWidth: 2))
            .clipShape(RoundedRectangle(cornerRadius: 12))

            Text(store.L(
                "Inner Safe Dial (4 digits): Rank the 4 VIP Seat Numbers strictly from 1st (strongest best-5 hand) → 4th (weakest).",
                "内层保险柜 4 位密码：按最佳 5 张成牌强度，将四位贵宾座位号从第 1 名（最强）排至第 4 名（最弱）。"
            ))
            .font(.system(size: 10, weight: .bold))
            .foregroundColor(.white.opacity(0.84))
            .multilineTextAlignment(.center)

            primaryButton(store.L("Leave Poker Table", "离开扑克桌")) { store.closeOverlay() }
        }
    }

    private func w7PlayingCard(_ rank: String, _ suit: String, isRed: Bool) -> some View {
        VStack(spacing: 1) {
            Text(rank)
                .font(.system(size: 13, weight: .black, design: .monospaced))
                .foregroundColor(isRed ? Color(red: 0.78, green: 0.10, blue: 0.14) : Color(red: 0.10, green: 0.10, blue: 0.12))
            Text(suit)
                .font(.system(size: 13, weight: .bold))
                .foregroundColor(isRed ? Color(red: 0.78, green: 0.10, blue: 0.14) : Color(red: 0.10, green: 0.10, blue: 0.12))
        }
        .frame(width: 42, height: 54)
        .background(Color(red: 0.98, green: 0.96, blue: 0.92))
        .overlay(RoundedRectangle(cornerRadius: 6).stroke(Color.black.opacity(0.25), lineWidth: 1))
        .clipShape(RoundedRectangle(cornerRadius: 6))
        .shadow(color: .black.opacity(0.35), radius: 3, y: 2)
    }

    private func w7PokerSeatCard(seat: Int, roleEN: String, roleZH: String, c1: (String, String, Bool), c2: (String, String, Bool)) -> some View {
        VStack(spacing: 5) {
            HStack {
                Text("SEAT \(seat)")
                    .font(.system(size: 10, weight: .black, design: .monospaced))
                    .foregroundColor(.black)
                    .padding(.horizontal, 6)
                    .padding(.vertical, 2)
                    .background(w7Gold)
                    .clipShape(Capsule())
                Spacer()
                Text(store.L(roleEN, roleZH))
                    .font(.system(size: 10, weight: .bold))
                    .foregroundColor(.white.opacity(0.88))
            }
            HStack(spacing: 6) {
                w7PlayingCard(c1.0, c1.1, isRed: c1.2)
                w7PlayingCard(c2.0, c2.1, isRed: c2.2)
            }
        }
        .padding(8)
        .background(Color.black.opacity(0.28))
        .overlay(RoundedRectangle(cornerRadius: 9).stroke(w7Brass.opacity(0.45), lineWidth: 1))
        .clipShape(RoundedRectangle(cornerRadius: 9))
    }

    // MARK: - W7.7 Room 60: Brass Croupier Rake Head + Threaded Mahogany Shaft Combine
    var inspectRakeHeadView: some View {
        let isBuilt = store.flags.contains("r60_rake_built") || store.inv.contains("croupierRake")
        let holdingCompanion = store.selectedItem == "mahoganyShaft" || store.selectedItem == "brassCroupierRake"

        return w7CombineCard(
            title: "🎰 \(store.L("Brass Croupier Rake Head", "黄铜荷官筹码耙头"))",
            baseAsset: "prop_rake_head",
            combinedAsset: "prop_croupier_rake",
            baseSymbol: "hammer.fill",
            combinedSymbol: "line.diagonal",
            isCombined: isBuilt,
            holdingCompanion: holdingCompanion,
            stampLine: store.L("MONTE CARLO SALON PRIVÉ · TABLE RAKE", "蒙特卡洛贵宾沙龙 · 长柄筹码耙"),
            statusReadyEN: "MAHOGANY SHAFT THREADED — FULL-LENGTH CROUPIER RAKE READY FOR POKER TABLE",
            statusReadyZH: "红木耙柄已旋紧 — 完整荷官长柄筹码耙就绪，可拉开德州扑克台罩",
            statusPendingEN: "Detached brass rake blade cannot reach across the baize — needs Threaded Mahogany Shaft",
            statusPendingZH: "单独的黄铜耙头够不到赌桌中央拉环 — 需旋接螺纹红木耙柄",
            hintHoldingEN: "✋ Holding Threaded Mahogany Rake Shaft — tap above to screw it into the brass ferrule!",
            hintHoldingZH: "✋ 已拿起螺纹红木耙柄 — 点击上方黄铜套箍旋接组装！",
            hintNeedEN: "Select Threaded Mahogany Rake Shaft (or Brass Rake Head) from the toolbox first, then tap above.",
            hintNeedZH: "请先从右侧工具箱选中「螺纹红木耙柄」（或黄铜筹码耙头），再点击上方装配。",
            buttonEN: "Screw Mahogany Shaft",
            buttonZH: "旋接红木耙柄",
            onCombine: { store.handleAction("r60_combineRake") }
        )
    }

    // =========================================================================
    // MARK: - ROOM 61: THE GRAND CONCIERGE DESK (3 Modals)
    // =========================================================================

    // MARK: - W7.8 Room 61: Grand Hotel Concierge Guest Ledger & Dispatch Rule
    var r61GuestLedgerView: some View {
        let tubeArrived = store.flags.contains("r61_pigeonhole_open")
        let stays: [(id: String, rangeEN: String, rangeZH: String, start: Int, end: Int)] = [
            ("G1", "Jul 2 – Jul 9", "7月2日 – 7月9日", 2, 9),
            ("G2", "Jul 5 – Jul 13", "7月5日 – 7月13日", 5, 13),
            ("G3", "Jul 7 – Jul 11", "7月7日 – 7月11日", 7, 11),
            ("G4", "Jul 8 – Jul 16", "7月8日 – 7月16日", 8, 16),
            ("G5", "Jul 8 – Jul 12", "7月8日 – 7月12日", 8, 12),
            ("G6", "Jul 14 – Jul 19", "7月14日 – 7月19日", 14, 19)
        ]

        return modalCard(title: "📖 \(store.L("Grand Hotel Concierge Ledger", "大酒店首席礼宾登记簿"))", maxWidth: 500) {
            ScrollView(.vertical, showsIndicators: false) {
                VStack(spacing: 9) {
                    // Card 1: Pigeonhole Key-Rack Modulo Formula
                    VStack(alignment: .leading, spacing: 5) {
                        Text("SECTION I · 6×9 VIP KEY-RACK MODULO ROUTING (101–609)")
                            .font(.system(size: 9, weight: .black, design: .monospaced))
                            .foregroundColor(Color(red: 0.45, green: 0.22, blue: 0.08))
                        Text("Floor = (N mod 6) + 1   ·   Unit = (N mod 9) + 1   ·   Room = Floor×100 + Unit")
                            .font(.system(size: 10.5, weight: .black, design: .monospaced))
                            .foregroundColor(Color(red: 0.52, green: 0.14, blue: 0.10))
                        HStack(spacing: 6) {
                            ForEach(["A: N=152", "B: N=205", "C: N=317", "D: N=423"], id: \.self) { tag in
                                Text(tag)
                                    .font(.system(size: 10, weight: .black, design: .monospaced))
                                    .foregroundColor(Color(red: 0.18, green: 0.12, blue: 0.08))
                                    .frame(maxWidth: .infinity)
                                    .padding(.vertical, 4)
                                    .background(Color.black.opacity(0.08))
                                    .clipShape(RoundedRectangle(cornerRadius: 5))
                            }
                        }
                    }
                    .frame(maxWidth: .infinity, alignment: .leading)
                    .padding(10)
                    .background(w7ParchmentGrad)
                    .overlay(RoundedRectangle(cornerRadius: 10).stroke(w7Brass, lineWidth: 1.5))
                    .clipShape(RoundedRectangle(cornerRadius: 10))

                    // Card 2: Penthouse Wing July Stays (Half-Open [S, E))
                    VStack(alignment: .leading, spacing: 6) {
                        HStack {
                            Text(store.L("SECTION II · PENTHOUSE WING JULY STAYS", "第二栏 · 顶层套房七月入住表"))
                                .font(.system(size: 9, weight: .black, design: .monospaced))
                                .foregroundColor(w7Gold)
                            Spacer()
                            Text(store.L("NIGHTS [S .. E−1]", "过夜区间 [S .. E−1]"))
                                .font(.system(size: 8.5, weight: .black, design: .monospaced))
                                .foregroundColor(w7Cyan)
                        }

                        Text(store.L(
                            "Hotel Night Rule: Check-in Day S to Check-out Day E occupies nights S through E − 1 (guest vacates morning of Day E).",
                            "酒店房晚规则：S 日入住、E 日退房，仅占用 S 日至 E−1 日的夜晚（E 日清晨退房不计当晚）。"
                        ))
                        .font(.system(size: 9.5, weight: .semibold))
                        .foregroundColor(.white.opacity(0.78))

                        // Timeline axis header (Jul 2..19)
                        VStack(spacing: 4) {
                            ForEach(stays, id: \.id) { st in
                                HStack(spacing: 6) {
                                    Text(st.id)
                                        .font(.system(size: 10, weight: .black, design: .monospaced))
                                        .foregroundColor(w7Gold)
                                        .frame(width: 24, alignment: .leading)
                                    Text(store.L(st.rangeEN, st.rangeZH))
                                        .font(.system(size: 9.5, weight: .bold, design: .monospaced))
                                        .foregroundColor(.white.opacity(0.9))
                                        .frame(width: 112, alignment: .leading)
                                    // Mini 18-night visual occupancy bar (nights 2..19)
                                    HStack(spacing: 1.5) {
                                        ForEach(2..<19, id: \.self) { day in
                                            let active = day >= st.start && day < st.end
                                            RoundedRectangle(cornerRadius: 2)
                                                .fill(active ? w7Amber : Color.white.opacity(0.08))
                                                .frame(height: 10)
                                        }
                                    }
                                }
                            }
                        }
                    }
                    .frame(maxWidth: .infinity, alignment: .leading)
                    .padding(10)
                    .background(w7SteelBg)
                    .overlay(RoundedRectangle(cornerRadius: 10).stroke(w7Brass.opacity(0.55), lineWidth: 1.2))
                    .clipShape(RoundedRectangle(cornerRadius: 10))

                    // Card 3: Pneumatic Tube Dispatch Slip Formula
                    VStack(alignment: .leading, spacing: 4) {
                        Text(tubeArrived
                             ? "★ \(store.L("PNEUMATIC DISPATCH SLIP (RECEIVED)", "气动传信筒纸条（已送达）"))"
                             : "✉️ \(store.L("PNEUMATIC DISPATCH SLIP (PENDING KEY RACK)", "气动传信筒纸条（待挂齐钥匙）"))")
                            .font(.system(size: 9.5, weight: .black, design: .monospaced))
                            .foregroundColor(tubeArrived ? w7Phosphor : w7Amber)
                        Text(tubeArrived
                             ? store.L(
                                "Dumbwaiter 4-Digit Lock = [Unique Peak Night Day (2 digits)][Max Simultaneous Guests (1 digit)][Total Nights with ≥ 4 Guests (1 digit)].",
                                "传菜升降井 4 位锁密码 = [唯一客流峰值夜日期 (2位)][当晚最大同时住客数 (1位)][住客 ≥ 4 人的总晚数 (1位)]。"
                             )
                             : store.L(
                                "Hang Keys A–D on their modulo room hooks in the 6×9 Pigeonhole Rack to dispatch the pneumatic canister & dumbwaiter formula.",
                                "请先按取模公式将 A–D 四把金钥匙挂上 6×9 信箱架对应房号，以触发气动筒送来传菜梯密码公式。"
                             ))
                            .font(.system(size: 10, weight: .bold))
                            .foregroundColor(.white.opacity(0.88))
                    }
                    .frame(maxWidth: .infinity, alignment: .leading)
                    .padding(9)
                    .background(tubeArrived ? Color(red: 0.06, green: 0.16, blue: 0.10) : Color(red: 0.14, green: 0.10, blue: 0.06))
                    .overlay(RoundedRectangle(cornerRadius: 9).stroke(tubeArrived ? Color.green.opacity(0.7) : w7Amber.opacity(0.5), lineWidth: 1.2))
                    .clipShape(RoundedRectangle(cornerRadius: 9))
                }
            }
            .frame(maxHeight: 350)

            primaryButton(store.L("Close Ledger", "合上登记簿")) { store.closeOverlay() }
        }
    }

    // MARK: - W7.9 Room 61: 6x9 Brass Key Pigeonhole Rack
    var r61PigeonholeRackView: some View {
        let opened = store.flags.contains("r61_pigeonhole_open")
        let slots: [Int] = (0..<4).map { i in i < store.r61KeySlots.count ? store.r61KeySlots[i] : 101 }
        let keys: [(idx: Int, label: String, serial: Int)] = [
            (0, "Key A", 152),
            (1, "Key B", 205),
            (2, "Key C", 317),
            (3, "Key D", 423)
        ]

        return modalCard(title: "🗝️ \(store.L("6×9 Brass Key Pigeonhole Rack", "6×9 黄铜钥匙信箱架"))", maxWidth: 500) {
            Text("Floor = (N mod 6) + 1  ·  Unit = (N mod 9) + 1  ·  Room = Floor×100 + Unit")
                .font(.system(size: 9.5, weight: .black, design: .monospaced))
                .foregroundColor(w7Gold)
                .frame(maxWidth: .infinity)
                .padding(.vertical, 6)
                .background(Color.black.opacity(0.45))
                .overlay(RoundedRectangle(cornerRadius: 8).stroke(w7Brass.opacity(0.45), lineWidth: 1))
                .clipShape(RoundedRectangle(cornerRadius: 8))

            // Compact Visual 6x9 Pigeonhole Matrix showing pinned keys
            w7KeyRackMatrix(slots: slots, opened: opened)

            // 4 Interactive Floor / Unit Steppers
            LazyVGrid(columns: [GridItem(.flexible(), spacing: 7), GridItem(.flexible(), spacing: 7)], spacing: 7) {
                ForEach(keys, id: \.idx) { k in
                    w7KeySlotRow(idx: k.idx, label: k.label, serial: k.serial, room: slots[k.idx], opened: opened)
                }
            }

            HStack(spacing: 10) {
                if !opened {
                    primaryButton(store.L("Hang Keys & Dispatch Tube", "挂齐钥匙触发气动筒")) { store.r61CommitKeys() }
                } else {
                    Text("✓ \(store.L("RACK CIRCUIT CLOSED · CANISTER ARRIVED!", "信箱电路已闭合 · 气动传信筒已送达！"))")
                        .font(.system(size: 10, weight: .black, design: .monospaced))
                        .foregroundColor(w7Phosphor)
                }
                secondaryButton(store.L("Close", "关闭")) { store.closeOverlay() }
            }
        }
    }

    private func w7KeyRackMatrix(slots: [Int], opened: Bool) -> some View {
        let letters = ["A", "B", "C", "D"]
        return VStack(spacing: 2.5) {
            ForEach((1...6).reversed(), id: \.self) { fl in
                HStack(spacing: 2.5) {
                    Text("F\(fl)")
                        .font(.system(size: 8, weight: .black, design: .monospaced))
                        .foregroundColor(w7Brass)
                        .frame(width: 18)
                    ForEach(1...9, id: \.self) { unit in
                        let rm = fl * 100 + unit
                        let tags = (0..<4).compactMap { slots[$0] == rm ? letters[$0] : nil }.joined()
                        let hasKey = !tags.isEmpty
                        Text(hasKey ? tags : "\(rm)")
                            .font(.system(size: hasKey ? 8.5 : 7, weight: .black, design: .monospaced))
                            .foregroundColor(hasKey ? .black : .white.opacity(0.42))
                            .frame(maxWidth: .infinity)
                            .frame(height: 16)
                            .background(hasKey ? (opened ? w7Phosphor : w7Gold) : Color.white.opacity(0.05))
                            .overlay(RoundedRectangle(cornerRadius: 3).stroke(hasKey ? Color.white.opacity(0.6) : w7Brass.opacity(0.2), lineWidth: 0.8))
                            .clipShape(RoundedRectangle(cornerRadius: 3))
                    }
                }
            }
        }
        .padding(7)
        .background(Color(red: 0.14, green: 0.08, blue: 0.05))
        .overlay(RoundedRectangle(cornerRadius: 9).stroke(opened ? Color.green : w7Brass.opacity(0.5), lineWidth: 1.2))
        .clipShape(RoundedRectangle(cornerRadius: 9))
    }

    private func w7KeySlotRow(idx: Int, label: String, serial: Int, room: Int, opened: Bool) -> some View {
        let fl = room / 100
        let unit = room % 100
        return VStack(spacing: 5) {
            HStack {
                Text("\(label) (N=\(serial))")
                    .font(.system(size: 9.5, weight: .black, design: .monospaced))
                    .foregroundColor(w7Gold)
                Spacer()
                Text("\(room)")
                    .font(.system(size: 14, weight: .black, design: .monospaced))
                    .foregroundColor(opened ? w7Phosphor : .white)
            }
            HStack(spacing: 4) {
                w7StepBtn("F−") { store.r61StepFloor(keyIndex: idx, delta: -1) }
                Text("F\(fl)")
                    .font(.system(size: 10, weight: .bold, design: .monospaced))
                    .foregroundColor(w7Amber)
                    .frame(width: 24)
                w7StepBtn("F+") { store.r61StepFloor(keyIndex: idx, delta: 1) }
            }
            HStack(spacing: 4) {
                w7StepBtn("U−") { store.r61StepUnit(keyIndex: idx, delta: -1) }
                Text("0\(unit)")
                    .font(.system(size: 10, weight: .bold, design: .monospaced))
                    .foregroundColor(w7Cyan)
                    .frame(width: 24)
                w7StepBtn("U+") { store.r61StepUnit(keyIndex: idx, delta: 1) }
            }
        }
        .padding(7)
        .background(Color.white.opacity(0.05))
        .overlay(RoundedRectangle(cornerRadius: 9).stroke(opened ? Color.green.opacity(0.65) : w7Brass.opacity(0.35), lineWidth: 1))
        .clipShape(RoundedRectangle(cornerRadius: 9))
    }

    // MARK: - W7.10 Room 61: Dumbwaiter Pulley Shaft + Spoked Brass Pulley Wheel Combine
    var inspectPulleyShaftView: some View {
        let isBuilt = store.flags.contains("r61_crank_built") || store.inv.contains("dumbwaiterCrank")
        let holdingCompanion = store.selectedItem == "brassCrankWheel" || store.selectedItem == "brassCrankShaft"

        return w7CombineCard(
            title: "⚙️ \(store.L("Dumbwaiter Pulley Shaft", "传菜梯滑轮方轴"))",
            baseAsset: "prop_crank_shaft",
            combinedAsset: "prop_dumbwaiter_crank",
            baseSymbol: "line.diagonal",
            combinedSymbol: "gearshape.fill",
            isCombined: isBuilt,
            holdingCompanion: holdingCompanion,
            stampLine: store.L("1928 GRAND HOTEL · SERVICE DUMBWAITER", "1928 传奇大酒店 · 传菜升降井摇柄"),
            statusReadyEN: "PULLEY WHEEL KEYED — DUMBWAITER HOIST CRANK READY FOR ARBOR",
            statusReadyZH: "黄铜辐条手轮已卡紧 — 传菜梯升降摇柄就绪，可装上升降井主轴",
            statusPendingEN: "Square steel hoist shaft cannot be wound by hand — needs Spoked Brass Pulley Wheel",
            statusPendingZH: "光秃的方形钢轴徒手无法拧动升降闸门 — 需装入黄铜辐条手轮",
            hintHoldingEN: "✋ Holding Spoked Brass Pulley Wheel — tap above to key it onto the square arbor!",
            hintHoldingZH: "✋ 已拿起黄铜辐条手轮 — 点击上方方轴键槽组装摇柄！",
            hintNeedEN: "Select Spoked Brass Pulley Wheel (or Pulley Shaft) from the toolbox first, then tap above.",
            hintNeedZH: "请先从右侧工具箱选中「黄铜辐条手轮」（或传菜梯方轴），再点击上方装配。",
            buttonEN: "Mount Pulley Wheel",
            buttonZH: "装配黄铜手轮",
            onCombine: { store.handleAction("r61_combineCrank") }
        )
    }

    // =========================================================================
    // MARK: - ROOM 62: THE HINOKI KAISEKI KITCHEN (3 Modals)
    // =========================================================================

    // MARK: - W7.11 Room 62: Tokonoma Seasonal Shun Calligraphy Scroll
    var r62TokonomaScrollView: some View {
        let clues: [(num: Int, en: String, zh: String)] = [
            (1, "Spring serves Bamboo Shoot, never in Lacquer Box or Oribe Dish.", "春季用竹笋，绝不用漆器重箱或织部烧盘。"),
            (2, "Autumn serves Matsutake on Oribe Dish (#5).", "秋季呈松茸，盛于织部烧盘（#5）。"),
            (3, "Summer uses Bamboo Basket (#7), not for Snow Crab.", "夏季用竹编笼（#7），且绝不盛松叶蟹。"),
            (4, "Winter serves Snow Crab.", "冬季呈松叶蟹。"),
            (5, "Sweetfish is never served in Spring or Winter.", "香鱼绝不在春季或冬季呈现。"),
            (6, "Yakimono (3rd course) is Summer.", "第 3 道「烧物」为夏季之味。"),
            (7, "Gohan (4th course) is neither Spring nor Winter.", "第 4 道「御饭」既非春季亦非冬季。"),
            (8, "Wanmono (2nd course) is Winter in the lidded Lacquer Box (#8).", "第 2 道「椀物」为冬季，盛于带盖漆器重箱（#8）。")
        ]

        return modalCard(title: "🎋 \(store.L("Tokonoma Seasonal Shun Scroll", "床之间怀石旬味挂轴"))", maxWidth: 500) {
            ScrollView(.vertical, showsIndicators: false) {
                VStack(spacing: 9) {
                    // Kaiseki Taxonomy Reference Header
                    VStack(alignment: .leading, spacing: 5) {
                        Text("KYOTO KAISEKI · SHUN (旬) FOUR-FOLD DEDUCTION")
                            .font(.system(size: 9, weight: .black, design: .monospaced))
                            .foregroundColor(w7Gold)

                        Text(store.L(
                            "• Seasons: Spring · Summer · Autumn · Winter",
                            "• 四季：春 · 夏 · 秋 · 冬"
                        ))
                        .font(.system(size: 9.5, weight: .bold))
                        .foregroundColor(.white.opacity(0.9))

                        Text(store.L(
                            "• Ingredients: Bamboo Shoot · Sweetfish · Matsutake · Snow Crab",
                            "• 旬材：竹笋 · 香鱼 · 松茸 · 松叶蟹"
                        ))
                        .font(.system(size: 9.5, weight: .bold))
                        .foregroundColor(.white.opacity(0.9))

                        Text(store.L(
                            "• Vessels (Kiln Nos.): Celadon Bowl #3 · Oribe Dish #5 · Bamboo Basket #7 · Lacquer Box #8",
                            "• 器皿与窑号：青瓷碗 #3 · 织部烧盘 #5 · 竹编笼 #7 · 漆器重箱 #8"
                        ))
                        .font(.system(size: 9.5, weight: .bold))
                        .foregroundColor(w7Amber)

                        Text(store.L(
                            "• Course Order: 1. Sakizuke → 2. Wanmono → 3. Yakimono → 4. Gohan",
                            "• 上菜顺序：1. 先付 → 2. 椀物 → 3. 烧物 → 4. 御饭"
                        ))
                        .font(.system(size: 9.5, weight: .black, design: .monospaced))
                        .foregroundColor(w7Phosphor)
                    }
                    .frame(maxWidth: .infinity, alignment: .leading)
                    .padding(10)
                    .background(w7SteelBg)
                    .overlay(RoundedRectangle(cornerRadius: 10).stroke(w7Brass.opacity(0.55), lineWidth: 1.2))
                    .clipShape(RoundedRectangle(cornerRadius: 10))

                    // Calligraphic Parchment Scroll with 8 Clues
                    VStack(alignment: .leading, spacing: 5) {
                        Text(store.L("TOKONOMA CALLIGRAPHY CLUES", "床之间挂轴铭文线索"))
                            .font(.system(size: 9.5, weight: .black, design: .monospaced))
                            .foregroundColor(Color(red: 0.45, green: 0.22, blue: 0.10))

                        ForEach(clues, id: \.num) { c in
                            HStack(alignment: .top, spacing: 6) {
                                Text("(\(c.num))")
                                    .font(.system(size: 10, weight: .black, design: .monospaced))
                                    .foregroundColor(Color(red: 0.56, green: 0.18, blue: 0.12))
                                    .frame(width: 24, alignment: .leading)
                                Text(store.L(c.en, c.zh))
                                    .font(.custom("Georgia", size: 12))
                                    .foregroundColor(Color(red: 0.16, green: 0.11, blue: 0.08))
                                    .fixedSize(horizontal: false, vertical: true)
                            }
                        }

                        Divider().background(w7Brass)

                        Text(store.L(
                            "Hearth Drawer 4-Digit Lock = Vessel Kiln Numbers in Course Order [1:Sakizuke][2:Wanmono][3:Yakimono][4:Gohan].",
                            "香料灶台 4 位锁密码 = 按怀石上菜顺序 [1:先付][2:椀物][3:烧物][4:御饭] 对应的器皿窑号。"
                        ))
                        .font(.system(size: 10, weight: .black))
                        .foregroundColor(Color(red: 0.46, green: 0.16, blue: 0.08))
                    }
                    .frame(maxWidth: .infinity, alignment: .leading)
                    .padding(11)
                    .background(w7ParchmentGrad)
                    .overlay(RoundedRectangle(cornerRadius: 10).stroke(w7Brass, lineWidth: 1.5))
                    .clipShape(RoundedRectangle(cornerRadius: 10))
                }
            }
            .frame(maxHeight: 350)

            primaryButton(store.L("Bow & Step Back", "收起挂轴")) { store.closeOverlay() }
        }
    }

    // MARK: - W7.12 Room 62: 5x5 Kumiko Himitsu-Bako Sliding-Block Joinery Box
    var r62KumikoBoxView: some View {
        let keyIn = store.flags.contains("r62_kumiko_key_in")
        let opened = store.flags.contains("r62_kumiko_open")
        let fallbackPos: [[Int]] = [[2, 0], [1, 2], [0, 2], [1, 4], [4, 3], [3, 2]]
        let pos: [[Int]] = (0..<6).map { i in
            if i < store.r62KumikoPos.count && store.r62KumikoPos[i].count == 2 {
                return store.r62KumikoPos[i]
            }
            return fallbackPos[i]
        }

        return modalCard(title: "🧩 \(store.L("5×5 Kumiko Himitsu-Bako Box", "5×5 组子细工寄木滑块木盒"))", maxWidth: 500) {
            if !keyIn {
                w7WarnBanner(
                    "Cedar dovetail tracks are pinned shut — combine Dovetail Spline + Alignment Dowel into the Interlocked Joinery Key and seat it in the box first!",
                    "桧木燕尾滑槽被内部暗销卡死 — 请先拼合「榫卯组合木钥」并插入木盒侧槽解锁轨道！"
                )
            }

            Text(store.L(
                "Slide interlocking cedar bars along their grain axis to glide the RED KEY (K) out the Row-2 right exit mortise (2,4). Fixed brass boss at (0,4) cannot move.",
                "沿木纹方向滑动各组子木条，将「赤桧主钥 (K)」滑至第 2 行右侧出口榫眼 (2,4)。右上角 (0,4) 固定黄铜铆钉不可移动。"
            ))
            .font(.system(size: 9.5, weight: .bold))
            .foregroundColor(.white.opacity(0.84))
            .multilineTextAlignment(.center)

            // Crisp 5x5 Visual Cedar Lattice Grid + Controls side-by-side or stacked compactly
            HStack(alignment: .center, spacing: 12) {
                w7KumikoGrid(pos: pos, opened: opened)
                w7KumikoControls(keyIn: keyIn, opened: opened)
            }

            HStack(spacing: 10) {
                if opened {
                    Text("✓ \(store.L("KUMIKO LID OPENED · SHOJI KEY FREED!", "组子木盒已弹开 · 暖帘铜钥已现身！"))")
                        .font(.system(size: 10, weight: .black, design: .monospaced))
                        .foregroundColor(w7Phosphor)
                } else {
                    secondaryButton(store.L("Reset Tracks", "复位木块")) { store.r62ResetKumiko() }
                }
                secondaryButton(store.L("Close", "关闭")) { store.closeOverlay() }
            }
        }
    }

    private func w7KumikoGrid(pos: [[Int]], opened: Bool) -> some View {
        let cell: CGFloat = 38
        let gap: CGFloat = 3
        let step: CGFloat = cell + gap
        let boardSide: CGFloat = cell * 5 + gap * 4

        let meta: [(idx: Int, label: String, isH: Bool, fill: Color, textCol: Color)] = [
            (0, "K", true, Color(red: 0.80, green: 0.16, blue: 0.18), .white),
            (1, "A", false, Color(red: 0.86, green: 0.72, blue: 0.48), .black),
            (2, "B", true, Color(red: 0.66, green: 0.46, blue: 0.26), .white),
            (3, "C", false, Color(red: 0.78, green: 0.60, blue: 0.36), .black),
            (4, "D", true, Color(red: 0.52, green: 0.35, blue: 0.20), .white),
            (5, "E", false, Color(red: 0.90, green: 0.78, blue: 0.56), .black)
        ]

        return HStack(spacing: 4) {
            ZStack(alignment: .topLeading) {
                // 5x5 Recessed Cedar Lattice Cells
                VStack(spacing: gap) {
                    ForEach(0..<5, id: \.self) { r in
                        HStack(spacing: gap) {
                            ForEach(0..<5, id: \.self) { c in
                                let isExitCell = (r == 2 && c == 4)
                                RoundedRectangle(cornerRadius: 5)
                                    .fill(isExitCell ? Color.green.opacity(0.18) : Color(red: 0.12, green: 0.08, blue: 0.05))
                                    .overlay(
                                        RoundedRectangle(cornerRadius: 5)
                                            .stroke(isExitCell ? w7Phosphor.opacity(0.75) : w7Brass.opacity(0.22), lineWidth: isExitCell ? 1.4 : 0.8)
                                    )
                                    .frame(width: cell, height: cell)
                                    .overlay(
                                        Text(isExitCell ? "▶" : "\(r),\(c)")
                                            .font(.system(size: isExitCell ? 12 : 7, weight: .bold, design: .monospaced))
                                            .foregroundColor(isExitCell ? w7Phosphor.opacity(0.75) : .white.opacity(0.2))
                                    )
                            }
                        }
                    }
                }

                // Fixed Brass Corner Boss at (0, 4)
                ZStack {
                    RoundedRectangle(cornerRadius: 5)
                        .fill(Color(red: 0.24, green: 0.17, blue: 0.08))
                        .overlay(RoundedRectangle(cornerRadius: 5).stroke(w7Gold, lineWidth: 1.6))
                    VStack(spacing: 0) {
                        Text("★")
                            .font(.system(size: 11, weight: .black))
                            .foregroundColor(w7Gold)
                        Text("FIX")
                            .font(.system(size: 7.5, weight: .black, design: .monospaced))
                            .foregroundColor(w7Gold)
                    }
                }
                .frame(width: cell, height: cell)
                .offset(x: 4 * step, y: 0)

                // 6 Sliding Cedar Blocks (K, A, B, C, D, E)
                ForEach(meta, id: \.idx) { m in
                    let r = max(0, min(4, pos[m.idx][0]))
                    let c = max(0, min(4, pos[m.idx][1]))
                    let w: CGFloat = m.isH ? (cell * 2 + gap) : cell
                    let h: CGFloat = m.isH ? cell : (cell * 2 + gap)

                    ZStack {
                        RoundedRectangle(cornerRadius: 6)
                            .fill(m.fill)
                            .overlay(
                                RoundedRectangle(cornerRadius: 6)
                                    .stroke(m.idx == 0 ? w7Gold : Color.white.opacity(0.35), lineWidth: m.idx == 0 ? 2 : 1.1)
                            )
                        VStack(spacing: 1) {
                            Text(m.idx == 0 ? "K ▶" : m.label)
                                .font(.system(size: 13, weight: .black, design: .monospaced))
                                .foregroundColor(m.textCol)
                            Text(m.isH ? "↔" : "↕")
                                .font(.system(size: 9, weight: .bold))
                                .foregroundColor(m.textCol.opacity(0.75))
                        }
                    }
                    .frame(width: w, height: h)
                    .offset(x: CGFloat(c) * step, y: CGFloat(r) * step)
                    .animation(.spring(response: 0.22, dampingFraction: 0.78), value: pos)
                }
            }
            .frame(width: boardSide, height: boardSide)
            .padding(7)
            .background(Color(red: 0.22, green: 0.14, blue: 0.08))
            .overlay(RoundedRectangle(cornerRadius: 10).stroke(opened ? Color.green : w7Brass, lineWidth: 2))
            .clipShape(RoundedRectangle(cornerRadius: 10))

            // Row-2 Exit Mortise Arrow Indicator outside right edge
            VStack(spacing: 2) {
                Text("▶")
                    .font(.system(size: 14, weight: .black))
                    .foregroundColor(opened ? w7Phosphor : w7Gold)
                Text(store.L("EXIT", "出口"))
                    .font(.system(size: 7.5, weight: .black, design: .monospaced))
                    .foregroundColor(opened ? w7Phosphor : w7Gold)
            }
            .frame(width: 24)
        }
    }

    private func w7KumikoControls(keyIn: Bool, opened: Bool) -> some View {
        let ctrls: [(idx: Int, label: String, isH: Bool, accent: Color)] = [
            (0, "K (Red)", true, w7Crimson),
            (2, "B (Horiz)", true, w7Amber),
            (4, "D (Horiz)", true, w7Copper),
            (1, "A (Vert)", false, w7Gold),
            (3, "C (Vert)", false, w7Cyan),
            (5, "E (Vert)", false, w7Brass)
        ]

        return VStack(spacing: 5) {
            ForEach(ctrls, id: \.idx) { ct in
                HStack(spacing: 5) {
                    Text(ct.label)
                        .font(.system(size: 9.5, weight: .black, design: .monospaced))
                        .foregroundColor(ct.accent)
                        .frame(width: 62, alignment: .leading)
                    w7StepBtn(ct.isH ? "◀" : "▲") {
                        store.r62SlideKumiko(piece: ct.idx, delta: -1)
                    }
                    w7StepBtn(ct.isH ? "▶" : "▼") {
                        store.r62SlideKumiko(piece: ct.idx, delta: 1)
                    }
                }
                .opacity(keyIn && !opened ? 1.0 : 0.65)
            }
        }
        .frame(maxWidth: .infinity)
    }

    // MARK: - W7.13 Room 62: Dovetail Joinery Spline + Carved Cedar Alignment Dowel Combine
    var inspectJoinerySplineView: some View {
        let isBuilt = store.flags.contains("r62_kumiko_key_built") || store.inv.contains("kumikoSlideKey")
        let holdingCompanion = store.selectedItem == "kumikoPin" || store.selectedItem == "hinokiWedge"

        return w7CombineCard(
            title: "🪵 \(store.L("Dovetail Joinery Spline", "燕尾榫木契"))",
            baseAsset: "prop_hinoki_wedge",
            combinedAsset: "prop_kumiko_key",
            baseSymbol: "cube.fill",
            combinedSymbol: "key.fill",
            isCombined: isBuilt,
            holdingCompanion: holdingCompanion,
            stampLine: store.L("KYOTO HINOKI JOINERY · HIMITSU-BAKO KEY", "京都桧木传统榫卯 · 寄木箱解锁钥"),
            statusReadyEN: "ALIGNMENT DOWEL PINNED — INTERLOCKED CEDAR JOINERY KEY READY",
            statusReadyZH: "定位销已榫接锁紧 — 榫卯组合木钥就绪，可解锁组子机关木盒",
            statusPendingEN: "Dovetail spline mortise pinhole is open — needs Carved Cedar Alignment Dowel",
            statusPendingZH: "燕尾榫木契销孔空置 — 需插入雕花桧木定位销方能顶开木盒暗栓",
            hintHoldingEN: "✋ Holding Carved Cedar Alignment Dowel — tap above to interlock the mortise pin!",
            hintHoldingZH: "✋ 已拿起雕花桧木定位销 — 点击上方榫眼销孔互锁组合！",
            hintNeedEN: "Select Carved Cedar Alignment Dowel (or Dovetail Spline) from the toolbox first, then tap above.",
            hintNeedZH: "请先从右侧工具箱选中「雕花桧木定位销」（或燕尾榫木契），再点击上方装配。",
            buttonEN: "Pin Cedar Dowel",
            buttonZH: "榫接桧木定位销",
            onCombine: { store.handleAction("r62_combineKumiko") }
        )
    }

    // =========================================================================
    // MARK: - ROOM 63: ATELIER D'HORLOGERIE GENEVE (3 Modals)
    // =========================================================================

    // MARK: - W7.14 Room 63: Grand Complication Gregorian Perpetual Calendar
    var r63PerpetualCalView: some View {
        let opened = store.flags.contains("r63_calendar_open")
        let leapLabels = ["L", "1", "2", "3"]
        let monthLabels = ["", "JAN", "FEB", "MAR", "APR", "MAY", "JUN", "JUL", "AUG", "SEP", "OCT", "NOV", "DEC"]
        let weekdayLabels = ["SUN", "MON", "TUE", "WED", "THU", "FRI", "SAT"]

        let leapIdx = max(0, min(3, store.r63CalLeap))
        let monthVal = max(1, min(12, store.r63CalMonth))
        let dayVal = max(1, min(31, store.r63CalDay))
        let wdIdx = max(0, min(6, store.r63CalWeekday))

        return modalCard(title: "⌚ \(store.L("Grand Complication Perpetual Calendar", "日内瓦万年历精密座钟"))", maxWidth: 500) {
            // Geneva Observatory Plaque Clue
            VStack(spacing: 4) {
                Text("OBSERVATOIRE DE GENÈVE · STRICT GREGORIAN PERPETUAL COMPLICATION")
                    .font(.system(size: 8.5, weight: .black, design: .monospaced))
                    .foregroundColor(w7Gold)
                    .multilineTextAlignment(.center)
                Text(store.L(
                    "Calibrate [Leap Cam · Month · Date · Weekday] to the exact date 500 days after Wednesday, February 28, 2024.",
                    "请将四窗口万年历 [闰年凸轮 · 月份 · 日期 · 星期] 精确校准至「2024 年 2 月 28 日（星期三）」之后的第 500 天。"
                ))
                .font(.system(size: 10.5, weight: .bold))
                .foregroundColor(.white.opacity(0.92))
                .multilineTextAlignment(.center)
                Text(store.L(
                    "Leap Cam Index: L = Leap Year · 1 = +1 yr · 2 = +2 yrs · 3 = +3 yrs",
                    "闰年凸轮刻度：L = 闰年 · 1 = 闰后第1年 · 2 = 闰后第2年 · 3 = 闰后第3年"
                ))
                .font(.system(size: 9, weight: .bold, design: .monospaced))
                .foregroundColor(w7Cyan)
            }
            .frame(maxWidth: .infinity)
            .padding(9)
            .background(w7SteelBg)
            .overlay(RoundedRectangle(cornerRadius: 10).stroke(opened ? Color.green : w7Brass.opacity(0.6), lineWidth: 1.3))
            .clipShape(RoundedRectangle(cornerRadius: 10))

            // 4 Guilloche Aperture Windows
            HStack(spacing: 7) {
                // 1. Leap Cam
                VStack(spacing: 5) {
                    Text(store.L("LEAP CAM", "闰年凸轮"))
                        .font(.system(size: 8.5, weight: .black, design: .monospaced))
                        .foregroundColor(w7Gold)
                    Text(leapLabels[leapIdx])
                        .font(.system(size: 24, weight: .black, design: .monospaced))
                        .foregroundColor(opened ? w7Phosphor : w7Gold)
                        .frame(maxWidth: .infinity)
                        .frame(height: 52)
                        .background(Color.black.opacity(0.62))
                        .overlay(RoundedRectangle(cornerRadius: 8).stroke(opened ? Color.green : w7Brass, lineWidth: 1.3))
                        .clipShape(RoundedRectangle(cornerRadius: 8))
                    w7StepBtn(store.L("Cycle", "切换")) { store.r63CycleLeap() }
                }
                .frame(maxWidth: .infinity)
                .padding(7)
                .background(Color.white.opacity(0.05))
                .clipShape(RoundedRectangle(cornerRadius: 10))

                // 2. Month
                VStack(spacing: 5) {
                    Text(store.L("MONTH", "月份"))
                        .font(.system(size: 8.5, weight: .black, design: .monospaced))
                        .foregroundColor(w7Gold)
                    VStack(spacing: 1) {
                        Text(String(format: "%02d", monthVal))
                            .font(.system(size: 20, weight: .black, design: .monospaced))
                            .foregroundColor(opened ? w7Phosphor : .white)
                        Text(monthLabels[monthVal])
                            .font(.system(size: 9, weight: .black, design: .monospaced))
                            .foregroundColor(w7Amber)
                    }
                    .frame(maxWidth: .infinity)
                    .frame(height: 52)
                    .background(Color.black.opacity(0.62))
                    .overlay(RoundedRectangle(cornerRadius: 8).stroke(opened ? Color.green : w7Brass, lineWidth: 1.3))
                    .clipShape(RoundedRectangle(cornerRadius: 8))
                    HStack(spacing: 3) {
                        w7StepBtn("−") { store.r63StepMonth(-1) }
                        w7StepBtn("+") { store.r63StepMonth(1) }
                    }
                }
                .frame(maxWidth: .infinity)
                .padding(7)
                .background(Color.white.opacity(0.05))
                .clipShape(RoundedRectangle(cornerRadius: 10))

                // 3. Date (Day)
                VStack(spacing: 5) {
                    Text(store.L("DATE", "日期"))
                        .font(.system(size: 8.5, weight: .black, design: .monospaced))
                        .foregroundColor(w7Gold)
                    Text(String(format: "%02d", dayVal))
                        .font(.system(size: 24, weight: .black, design: .monospaced))
                        .foregroundColor(opened ? w7Phosphor : .white)
                        .frame(maxWidth: .infinity)
                        .frame(height: 52)
                        .background(Color.black.opacity(0.62))
                        .overlay(RoundedRectangle(cornerRadius: 8).stroke(opened ? Color.green : w7Brass, lineWidth: 1.3))
                        .clipShape(RoundedRectangle(cornerRadius: 8))
                    HStack(spacing: 3) {
                        w7StepBtn("−5") { store.r63StepDay(-5) }
                        w7StepBtn("−1") { store.r63StepDay(-1) }
                        w7StepBtn("+1") { store.r63StepDay(1) }
                        w7StepBtn("+5") { store.r63StepDay(5) }
                    }
                }
                .frame(maxWidth: .infinity)
                .padding(7)
                .background(Color.white.opacity(0.05))
                .clipShape(RoundedRectangle(cornerRadius: 10))

                // 4. Weekday
                VStack(spacing: 5) {
                    Text(store.L("DAY", "星期"))
                        .font(.system(size: 8.5, weight: .black, design: .monospaced))
                        .foregroundColor(w7Gold)
                    Text(weekdayLabels[wdIdx])
                        .font(.system(size: 18, weight: .black, design: .monospaced))
                        .foregroundColor(opened ? w7Phosphor : w7Cyan)
                        .frame(maxWidth: .infinity)
                        .frame(height: 52)
                        .background(Color.black.opacity(0.62))
                        .overlay(RoundedRectangle(cornerRadius: 8).stroke(opened ? Color.green : w7Brass, lineWidth: 1.3))
                        .clipShape(RoundedRectangle(cornerRadius: 8))
                    HStack(spacing: 3) {
                        w7StepBtn("◀") { store.r63StepWeekday(-1) }
                        w7StepBtn("▶") { store.r63StepWeekday(1) }
                    }
                }
                .frame(maxWidth: .infinity)
                .padding(7)
                .background(Color.white.opacity(0.05))
                .clipShape(RoundedRectangle(cornerRadius: 10))
            }

            HStack(spacing: 10) {
                if !opened {
                    primaryButton(store.L("Engage Calendar Cam", "校准万年历凸轮")) { store.r63CommitCalendar() }
                } else {
                    Text("✓ \(store.L("PERPETUAL CAM LOCKED · GRAPHITE KIT RELEASED!", "万年历校准锁定 · 石墨拓印套装已弹出！"))")
                        .font(.system(size: 10, weight: .black, design: .monospaced))
                        .foregroundColor(w7Phosphor)
                }
                secondaryButton(store.L("Close", "关闭")) { store.closeOverlay() }
            }
        }
    }

    // MARK: - W7.15 Room 63: Calibre 63 Flying Tourbillon Microscope Audit
    var r63TourbillonScopeView: some View {
        let stages: [(step: String, titleEN: String, titleZH: String, detailEN: String, detailZH: String, decoyEN: String, decoyZH: String)] = [
            ("1", "Twin Mainspring Barrel Bridge", "双发条盒夹板",
             "2 barrels × 2 arbor ruby jewels + 2 click ruby jewels",
             "2 个发条盒 × 2 枚轴眼红宝石 + 2 枚止逆棘爪红宝石",
             "(+ 3 heat-blued steel screws — ignore)",
             "（另含 3 枚烤蓝钢螺丝 — 不计入）"),
            ("2", "Going Train (Gear Bridge)", "传动轮系夹板",
             "4 gear wheels (Center, Third, Fourth, Escape) × 2 upper/lower bridge ruby jewels each",
             "4 枚传动齿轮（中心/过轮/秒轮/擒纵轮）× 各 2 枚上下夹板红宝石",
             "(+ 2 decorative gold chatons — ignore)",
             "（另含 2 枚装饰性黄金套筒 — 不计入）"),
            ("3", "Swiss Lever Escapement", "瑞士杠杆擒纵机构",
             "2 ruby pallet stones + 2 pallet-fork pivot ruby jewels",
             "2 枚红宝石擒纵叉瓦 + 2 枚叉轴红宝石轴承",
             "(functional friction bearings only)",
             "（均为功能性红宝石轴承）"),
            ("4", "Free-Sprung Balance Assembly", "无卡度摆轮组件",
             "2 hole ruby jewels + 2 cap ruby jewels + 1 ruby impulse roller jewel",
             "2 枚孔眼红宝石 + 2 枚避震托钻红宝石 + 1 枚圆盘冲击红宝石",
             "(full shock-protected balance staff)",
             "（完整防震摆轴红宝石组）")
        ]

        return modalCard(title: "🔬 \(store.L("Calibre 63 Flying Tourbillon Microscope", "63型飞行陀飞轮显微检视镜"))", maxWidth: 500) {
            ScrollView(.vertical, showsIndicators: false) {
                VStack(spacing: 9) {
                    // Geneva Seal Rule Banner
                    VStack(spacing: 4) {
                        Text("POINÇON DE GENÈVE · CALIBRE 63 RUBY BEARING AUDIT")
                            .font(.system(size: 9, weight: .black, design: .monospaced))
                            .foregroundColor(w7Gold)
                        Text(store.L(
                            "Count ONLY functional synthetic ruby bearings (ignore gold chatons & heat-blued screws). Glass Case 4-Digit Code = Energy-Flow Order [1][2][3][4].",
                            "仅统计功能性人造红宝石轴承（忽略黄金套筒与烤蓝钢螺丝）。防弹展柜 4 位密码 = 按机械能量传导顺序 [1][2][3][4] 的红宝石数。"
                        ))
                        .font(.system(size: 10, weight: .bold))
                        .foregroundColor(.white.opacity(0.9))
                        .multilineTextAlignment(.center)
                    }
                    .frame(maxWidth: .infinity)
                    .padding(9)
                    .background(Color(red: 0.14, green: 0.08, blue: 0.10))
                    .overlay(RoundedRectangle(cornerRadius: 9).stroke(w7Crimson.opacity(0.65), lineWidth: 1.2))
                    .clipShape(RoundedRectangle(cornerRadius: 9))

                    // Visual Microscope Reticle Preview
                    ZStack {
                        Circle()
                            .fill(RadialGradient(
                                colors: [Color(red: 0.14, green: 0.14, blue: 0.18), Color(red: 0.04, green: 0.05, blue: 0.08)],
                                center: .center,
                                startRadius: 6,
                                endRadius: 64
                            ))
                            .overlay(Circle().stroke(w7Brass, lineWidth: 3))
                            .frame(width: 124, height: 124)

                        // Stylized Tourbillon Cage Ring + Ruby Dots & Blued Screw Decoys
                        Circle().stroke(w7Gold.opacity(0.6), style: StrokeStyle(lineWidth: 2, dash: [6, 3])).frame(width: 82, height: 82)
                        Circle().stroke(w7Cyan.opacity(0.35), lineWidth: 1).frame(width: 44, height: 44)
                        ForEach(0..<6, id: \.self) { i in
                            let rad = Double(i) * 60.0 * .pi / 180.0
                            Circle()
                                .fill(Color(red: 0.92, green: 0.14, blue: 0.34))
                                .overlay(Circle().stroke(w7Gold, lineWidth: 1))
                                .frame(width: 9, height: 9)
                                .offset(x: CGFloat(cos(rad)) * 34, y: CGFloat(sin(rad)) * 34)
                        }
                        ForEach(0..<3, id: \.self) { i in
                            let rad = (Double(i) * 120.0 + 30.0) * .pi / 180.0
                            Circle()
                                .fill(Color(red: 0.22, green: 0.48, blue: 0.92))
                                .frame(width: 6, height: 6)
                                .offset(x: CGFloat(cos(rad)) * 49, y: CGFloat(sin(rad)) * 49)
                        }
                        Circle()
                            .fill(Color(red: 0.95, green: 0.16, blue: 0.36))
                            .frame(width: 12, height: 12)
                    }
                    .frame(height: 128)

                    // 4 Energy-Flow Sub-Assembly Audit Cards
                    ForEach(stages, id: \.step) { st in
                        HStack(alignment: .top, spacing: 8) {
                            Text(st.step)
                                .font(.system(size: 13, weight: .black, design: .monospaced))
                                .foregroundColor(.white)
                                .frame(width: 24, height: 24)
                                .background(Color(red: 0.78, green: 0.14, blue: 0.28))
                                .clipShape(Circle())

                            VStack(alignment: .leading, spacing: 2) {
                                Text(store.L(st.titleEN, st.titleZH))
                                    .font(.system(size: 10.5, weight: .black))
                                    .foregroundColor(w7Gold)
                                Text(store.L(st.detailEN, st.detailZH))
                                    .font(.system(size: 10, weight: .bold))
                                    .foregroundColor(.white.opacity(0.92))
                                    .fixedSize(horizontal: false, vertical: true)
                                Text(store.L(st.decoyEN, st.decoyZH))
                                    .font(.system(size: 8.5, weight: .semibold, design: .monospaced))
                                    .foregroundColor(w7Cyan.opacity(0.85))
                            }
                            Spacer(minLength: 0)
                        }
                        .padding(8)
                        .background(w7SteelBg)
                        .overlay(RoundedRectangle(cornerRadius: 8).stroke(w7Brass.opacity(0.4), lineWidth: 1))
                        .clipShape(RoundedRectangle(cornerRadius: 8))
                    }
                }
            }
            .frame(maxHeight: 350)

            primaryButton(store.L("Step Back from Eyepiece", "离开显微镜")) { store.closeOverlay() }
        }
    }

    // MARK: - W7.16 Room 63: Smudged Sapphire Watch Crystal + Graphite Powder Kit Combine
    var inspectWatchCrystalView: some View {
        let isLifted = store.flags.contains("r63_print_lifted") || store.inv.contains("liftedPrintFilm")
        let holdingCompanion = store.selectedItem == "graphiteBrush" || store.selectedItem == "smudgedCrystal"

        return w7CombineCard(
            title: "💎 \(store.L("Smudged Sapphire Watch Crystal", "留有指纹的蓝宝石表镜"))",
            baseAsset: "prop_watch_crystal",
            combinedAsset: "prop_lifted_print",
            baseSymbol: "circle.dashed",
            combinedSymbol: "hand.raised.fill",
            isCombined: isLifted,
            holdingCompanion: holdingCompanion,
            stampLine: store.L("GENÈVE VAULT · BIOMETRIC LATENT PRINT", "日内瓦表匠金库 · 生物识别指纹提取"),
            statusReadyEN: "GRAPHITE LIFT COMPLETE — MASTER WATCHMAKER'S PRINT READY FOR SCANNER",
            statusReadyZH: "石墨拓印成功 — 制表大师指纹拓膜就绪，可按压至防弹展柜光学扫描器",
            statusPendingEN: "Faint latent thumbprint visible on sapphire glass — needs Graphite Powder & Lifting Tape Kit",
            statusPendingZH: "蓝宝石表镜残留清晰的制表大师潜伏指纹 — 需用石墨粉刷与拓印胶膜提取",
            hintHoldingEN: "✋ Holding Graphite Powder & Tape Kit — tap above to dust and lift the latent print!",
            hintHoldingZH: "✋ 已拿起石墨粉刷与拓印胶膜 — 点击上方蓝宝石表镜扫粉拓印！",
            hintNeedEN: "Select Graphite Powder & Tape Kit (or Smudged Watch Crystal) from the toolbox first, then tap above.",
            hintNeedZH: "请先从右侧工具箱选中「石墨粉刷与拓印胶膜」（或蓝宝石表镜），再点击上方提取。",
            buttonEN: "Dust & Lift Thumbprint",
            buttonZH: "扫粉拓印指纹",
            onCombine: { store.handleAction("r63_combinePrint") }
        )
    }

    // =========================================================================
    // MARK: - ROOM 64: NO. 14 SAVILE ROW (3 Modals)
    // =========================================================================

    // MARK: - W7.17 Room 64: IWTO Wool Swatch Library & Jacket Optics Card
    var r64WoolSwatchesView: some View {
        let swatches: [(tag: String, nameEN: String, nameZH: String, micron: String, clothColor: Color)] = [
            ("#6", "Glen Plaid", "格伦格纹", "17.75 µm", Color(red: 0.30, green: 0.32, blue: 0.36)),
            ("#2", "Chalkstripe", "粉笔条纹", "15.75 µm", Color(red: 0.14, green: 0.18, blue: 0.28)),
            ("#9", "Herringbone", "人字斜纹", "16.75 µm", Color(red: 0.28, green: 0.24, blue: 0.20)),
            ("#4", "Houndstooth", "千鸟格纹", "14.75 µm", Color(red: 0.22, green: 0.22, blue: 0.24))
        ]

        return modalCard(title: "🧵 \(store.L("Savile Row Swatches & Optics Card", "萨维尔街羊毛面料册与光学卡"))", maxWidth: 500) {
            ScrollView(.vertical, showsIndicators: false) {
                VStack(spacing: 9) {
                    // Card 1: IWTO Super S Grading Standard
                    VStack(alignment: .leading, spacing: 5) {
                        Text("NO. 14 SAVILE ROW · IWTO SUPER S WOOL GRADING")
                            .font(.system(size: 9, weight: .black, design: .monospaced))
                            .foregroundColor(Color(red: 0.44, green: 0.22, blue: 0.08))
                        Text(store.L(
                            "Super 100s = 18.75 µm; every 0.5 µm FINER increases grade by +10s.",
                            "Super 100 支 = 18.75 微米；纤维每细 0.5 微米，支数提升 +10 支。"
                        ))
                        .font(.system(size: 10.5, weight: .bold))
                        .foregroundColor(Color(red: 0.16, green: 0.12, blue: 0.08))
                        Text("Super S = 100 + 20 × (18.75 − µm)")
                            .font(.system(size: 11, weight: .black, design: .monospaced))
                            .foregroundColor(Color(red: 0.52, green: 0.16, blue: 0.10))
                        Text(store.L(
                            "Swatch Cabinet 4-Digit Code = Brass Tag Digits ordered COARSEST → FINEST (Super 120s → 140s → 160s → 180s).",
                            "面料柜 4 位密码 = 将四款羊毛黄铜标牌数字按「由粗到细」（Super 120s → 140s → 160s → 180s）排列。"
                        ))
                        .font(.system(size: 9.5, weight: .bold))
                        .foregroundColor(Color(red: 0.34, green: 0.18, blue: 0.08))
                    }
                    .frame(maxWidth: .infinity, alignment: .leading)
                    .padding(10)
                    .background(w7ParchmentGrad)
                    .overlay(RoundedRectangle(cornerRadius: 10).stroke(w7Brass, lineWidth: 1.5))
                    .clipShape(RoundedRectangle(cornerRadius: 10))

                    // Card 2: 4 Walnut Swatch Drawers (Unsorted)
                    LazyVGrid(columns: [GridItem(.flexible(), spacing: 7), GridItem(.flexible(), spacing: 7)], spacing: 7) {
                        ForEach(swatches, id: \.tag) { sw in
                            HStack(spacing: 8) {
                                Text(sw.tag)
                                    .font(.system(size: 15, weight: .black, design: .monospaced))
                                    .foregroundColor(.black)
                                    .frame(width: 34, height: 34)
                                    .background(w7Gold)
                                    .clipShape(RoundedRectangle(cornerRadius: 7))
                                VStack(alignment: .leading, spacing: 2) {
                                    Text(store.L(sw.nameEN, sw.nameZH))
                                        .font(.system(size: 10.5, weight: .black))
                                        .foregroundColor(.white)
                                    Text(sw.micron)
                                        .font(.system(size: 12, weight: .black, design: .monospaced))
                                        .foregroundColor(w7Cyan)
                                }
                                Spacer(minLength: 0)
                            }
                            .padding(8)
                            .background(sw.clothColor)
                            .overlay(RoundedRectangle(cornerRadius: 9).stroke(w7Brass.opacity(0.6), lineWidth: 1.2))
                            .clipShape(RoundedRectangle(cornerRadius: 9))
                        }
                    }

                    // Card 3: Jacket Lining Triptych Mirror Optics Note
                    VStack(alignment: .leading, spacing: 4) {
                        Text("JACKET LINING NOTE · TRIPTYCH MIRROR OPTICS")
                            .font(.system(size: 9, weight: .black, design: .monospaced))
                            .foregroundColor(w7Gold)
                        Text(store.L(
                            "• Two angled mirrors at interior angle α form N = (360° / α) − 1 virtual reflections. Lock both mirror wings to the unique angle yielding N = 5 reflections.",
                            "• 两面夹角为 α 的平面镜可成 N = (360° / α) − 1 个虚像。请将三面试衣镜双翼锁至精确产生 N = 5 重倒影的夹角。"
                        ))
                        .font(.system(size: 9.5, weight: .bold))
                        .foregroundColor(.white.opacity(0.9))
                        Text(store.L(
                            "• Reflection Parity Cipher: 1× (odd-bounce) 7-segment chalk digits are horizontally MIRROR-REVERSED (5 ↔ 2); 2× (even-bounce) reflections remain un-flipped.",
                            "• 反射奇偶密文：1×（奇数次反射）的七段划粉数字会左右镜像翻转（5 ↔ 2）；2×（偶数次反射）则保持正向不变。"
                        ))
                        .font(.system(size: 9.5, weight: .bold))
                        .foregroundColor(w7Amber)
                    }
                    .frame(maxWidth: .infinity, alignment: .leading)
                    .padding(10)
                    .background(w7SteelBg)
                    .overlay(RoundedRectangle(cornerRadius: 9).stroke(w7Brass.opacity(0.5), lineWidth: 1.2))
                    .clipShape(RoundedRectangle(cornerRadius: 9))
                }
            }
            .frame(maxHeight: 350)

            primaryButton(store.L("Close Swatch Book", "合上面料册")) { store.closeOverlay() }
        }
    }

    // MARK: - W7.18 Room 64: Three-Way Tailor's Triptych Mirror Protractor & Parallax Sightline
    var r64TriptychMirrorView: some View {
        let keyIn = store.flags.contains("r64_mirror_key_in")
        let aligned = store.flags.contains("r64_mirror_aligned")
        let angle = max(30, min(120, store.r64MirrorAngle))
        let refText: String = (360 % angle == 0)
            ? "\(360 / angle - 1)"
            : String(format: "%.1f", (360.0 / Double(angle)) - 1.0)

        let sightline: [(pos: Int, bounce: String, isOdd: Bool, shown: String)] = [
            (1, "1× ODD", true, "5"),
            (2, "2× EVEN", false, "9"),
            (3, "1× ODD", true, "2"),
            (4, "2× EVEN", false, "6")
        ]

        return modalCard(title: "🪞 \(store.L("Three-Way Tailor's Triptych Mirror", "黄铜铰链三面高定试衣镜"))", maxWidth: 495) {
            if !keyIn {
                w7WarnBanner(
                    "Brass protractor hinge is locked flat — assemble the Calibrated Mirror Hinge Key (Locking Pin + Brass Key Handle) and seat it in the hinge first!",
                    "黄铜角度铰链处于平展锁死状态 — 请先拼合「校准试衣镜调角匙」并插入铰链锁孔！"
                )
            }

            // Optics Formula Strip
            Text("N = (360° / α) − 1   ·   TARGET: N = 5 REFLECTIONS   ·   1× ODD FLIPS 5↔2")
                .font(.system(size: 8.5, weight: .black, design: .monospaced))
                .foregroundColor(w7Gold)
                .frame(maxWidth: .infinity)
                .padding(.vertical, 6)
                .background(Color.black.opacity(0.45))
                .overlay(RoundedRectangle(cornerRadius: 8).stroke(w7Brass.opacity(0.45), lineWidth: 1))
                .clipShape(RoundedRectangle(cornerRadius: 8))

            // Top-Down Animated Triptych Mirror Protractor Schematic
            w7MirrorDiagram(angle: angle, refText: refText, aligned: aligned)

            // Angle Steppers
            HStack(spacing: 8) {
                w7StepBtn("−15°") { store.r64StepMirrorAngle(-15) }
                Text("α = \(angle)°")
                    .font(.system(size: 16, weight: .black, design: .monospaced))
                    .foregroundColor(aligned ? w7Phosphor : w7Gold)
                    .frame(width: 96)
                w7StepBtn("+15°") { store.r64StepMirrorAngle(15) }
            }

            // Revealed 60-degree Bounce-Tagged Parallax Sightline
            if aligned {
                VStack(spacing: 6) {
                    Text("★ \(store.L("60° ALIGNED PARALLAX SIGHTLINE (TOP → BOTTOM)", "60° 对齐视差倒影（由上至下）"))")
                        .font(.system(size: 9, weight: .black, design: .monospaced))
                        .foregroundColor(w7Phosphor)
                    HStack(spacing: 7) {
                        ForEach(sightline, id: \.pos) { s in
                            VStack(spacing: 3) {
                                Text("POS \(s.pos)")
                                    .font(.system(size: 8, weight: .black, design: .monospaced))
                                    .foregroundColor(.white.opacity(0.65))
                                Text(s.shown)
                                    .font(.system(size: 26, weight: .black, design: .monospaced))
                                    .foregroundColor(s.isOdd ? w7Amber : w7Cyan)
                                Text(s.bounce)
                                    .font(.system(size: 8, weight: .black, design: .monospaced))
                                    .foregroundColor(.black)
                                    .padding(.horizontal, 6)
                                    .padding(.vertical, 2)
                                    .background(s.isOdd ? w7Amber : w7Cyan)
                                    .clipShape(Capsule())
                            }
                            .frame(maxWidth: .infinity)
                            .padding(.vertical, 7)
                            .background(Color.black.opacity(0.55))
                            .overlay(RoundedRectangle(cornerRadius: 8).stroke(s.isOdd ? w7Amber.opacity(0.75) : w7Cyan.opacity(0.75), lineWidth: 1.3))
                            .clipShape(RoundedRectangle(cornerRadius: 8))
                        }
                    }
                    Text(store.L(
                        "Apply reflection parity (1× odd flips 5 ↔ 2; 2× even stays un-flipped) for the 4-digit Fitting Pedestal code!",
                        "对 1× 奇数次反射做左右镜像翻转（5 ↔ 2）、2× 偶数次保持不变，即得天鹅绒试衣台 4 位密码！"
                    ))
                    .font(.system(size: 9.5, weight: .bold))
                    .foregroundColor(.white.opacity(0.86))
                    .multilineTextAlignment(.center)
                }
                .padding(8)
                .background(Color(red: 0.05, green: 0.14, blue: 0.10))
                .overlay(RoundedRectangle(cornerRadius: 10).stroke(Color.green.opacity(0.75), lineWidth: 1.3))
                .clipShape(RoundedRectangle(cornerRadius: 10))
            }

            HStack(spacing: 10) {
                if !aligned {
                    primaryButton(store.L("Lock Protractor Hinge", "锁定铰链夹角")) { store.r64LockMirror() }
                } else {
                    Text("✓ \(store.L("60° LOCKED · N = 5 REFLECTIONS", "60° 已锁 · N = 5 重虚像"))")
                        .font(.system(size: 10, weight: .black, design: .monospaced))
                        .foregroundColor(w7Phosphor)
                }
                secondaryButton(store.L("Close", "关闭")) { store.closeOverlay() }
            }
        }
    }

    private func w7MirrorDiagram(angle: Int, refText: String, aligned: Bool) -> some View {
        let rad = Double(angle) * .pi / 180.0
        let wingLen: CGFloat = 68

        return ZStack {
            RoundedRectangle(cornerRadius: 10)
                .fill(w7SteelBg)
                .overlay(RoundedRectangle(cornerRadius: 10).stroke(aligned ? Color.green : w7Brass.opacity(0.5), lineWidth: 1.2))

            // Top-down center mirror + pivoting left & right wings
            Path { p in
                let cx: CGFloat = 150
                let cy: CGFloat = 34
                let halfW: CGFloat = 44
                let leftHinge = CGPoint(x: cx - halfW, y: cy)
                let rightHinge = CGPoint(x: cx + halfW, y: cy)

                // Center fixed panel
                p.move(to: leftHinge)
                p.addLine(to: rightHinge)

                // Left wing angled inward by `angle` from horizontal
                let lx = leftHinge.x + wingLen * CGFloat(cos(rad))
                let ly = leftHinge.y + wingLen * CGFloat(sin(rad))
                p.move(to: leftHinge)
                p.addLine(to: CGPoint(x: lx, y: ly))

                // Right wing mirrored symmetrically
                let rx = rightHinge.x - wingLen * CGFloat(cos(rad))
                let ry = rightHinge.y + wingLen * CGFloat(sin(rad))
                p.move(to: rightHinge)
                p.addLine(to: CGPoint(x: rx, y: ry))
            }
            .stroke(aligned ? w7Phosphor : w7Cyan, style: StrokeStyle(lineWidth: 4.5, lineCap: .round))
            .frame(width: 300, height: 112)
            .animation(.spring(response: 0.28, dampingFraction: 0.72), value: angle)

            VStack(spacing: 2) {
                Spacer()
                HStack(spacing: 16) {
                    Text("α = \(angle)°")
                        .font(.system(size: 11, weight: .black, design: .monospaced))
                        .foregroundColor(w7Gold)
                    Text("N = \(refText) \(store.L("reflections", "重倒影"))")
                        .font(.system(size: 11, weight: .black, design: .monospaced))
                        .foregroundColor(aligned ? w7Phosphor : w7Cyan)
                }
                .padding(.bottom, 8)
            }
        }
        .frame(height: 112)
    }

    // MARK: - W7.19 Room 64: Mirror Hinge Locking Pin + Engraved Brass Key Handle Combine
    var inspectHingePinView: some View {
        let isBuilt = store.flags.contains("r64_hinge_key_built") || store.inv.contains("mirrorHingeKey")
        let holdingCompanion = store.selectedItem == "hingeTorqueBow" || store.selectedItem == "brassProtractorPin"

        return w7CombineCard(
            title: "📐 \(store.L("Mirror Hinge Locking Pin", "试衣镜铰链定角销"))",
            baseAsset: "prop_protractor_pin",
            combinedAsset: "prop_mirror_hinge_key",
            baseSymbol: "ruler.fill",
            combinedSymbol: "key.fill",
            isCombined: isBuilt,
            holdingCompanion: holdingCompanion,
            stampLine: store.L("NO. 14 SAVILE ROW · BRASS PROTRACTOR HINGE", "萨维尔街 14 号 · 三面镜角度铰链"),
            statusReadyEN: "TORQUE HANDLE PINNED — CALIBRATED MIRROR HINGE KEY READY",
            statusReadyZH: "黄铜匙柄已铆紧 — 校准试衣镜调角匙就绪，可解锁三面立镜角度铰链",
            statusPendingEN: "Machined brass protractor locking pin lacks grip torque — needs Engraved Brass Key Handle",
            statusPendingZH: "定角销缺少扭力握柄 — 需装配雕花黄铜铰链匙柄方能拧动立镜角度锁",
            hintHoldingEN: "✋ Holding Engraved Brass Key Handle — tap above to pin the torque bow together!",
            hintHoldingZH: "✋ 已拿起雕花黄铜铰链匙柄 — 点击上方定角销装配调角匙！",
            hintNeedEN: "Select Engraved Brass Key Handle (or Locking Pin) from the toolbox first, then tap above.",
            hintNeedZH: "请先从右侧工具箱选中「雕花黄铜铰链匙柄」（或铰链定角销），再点击上方装配。",
            buttonEN: "Assemble Hinge Key",
            buttonZH: "装配试衣镜调角匙",
            onCombine: { store.handleAction("r64_combineHinge") }
        )
    }

    // =========================================================================
    // MARK: - ROOM 65: ANTARCTIC GLACIOLOGY ICE-CORE LAB (3 Modals)
    // =========================================================================

    // MARK: - W7.20 Room 65: Backlit Ice-Core Stratigraphy Trough & Specimen Gauge
    var r65CoreTroughView: some View {
        let mounted = store.flags.contains("r65_loupe_mounted")
        let strata: [(labelEN: String, labelZH: String, range: String, rate: String)] = [
            ("Stratum 1", "第 1 冰层", "0.0 – 24.0 m", "8 cm / yr"),
            ("Stratum 2", "第 2 冰层", "24.0 – 51.5 m", "5 cm / yr"),
            ("Stratum 3", "第 3 冰层", "51.5 – 69.5 m", "3 cm / yr")
        ]

        return modalCard(title: "🧊 \(store.L("Ice-Core Stratigraphy Trough", "南极背光冰芯地层分析槽"))", maxWidth: 500) {
            ScrollView(.vertical, showsIndicators: false) {
                VStack(spacing: 9) {
                    // Card 1: Lab Bench Drill Log Stratigraphy Rates
                    VStack(alignment: .leading, spacing: 5) {
                        HStack {
                            Text("DOME C DRILL LOG · SURFACE DATUM = 1986 CE")
                                .font(.system(size: 9, weight: .black, design: .monospaced))
                                .foregroundColor(w7Ice)
                            Spacer()
                            Text("1 m = 100 cm")
                                .font(.system(size: 8.5, weight: .black, design: .monospaced))
                                .foregroundColor(w7Gold)
                        }

                        ForEach(strata, id: \.range) { st in
                            HStack {
                                Text(store.L(st.labelEN, st.labelZH))
                                    .font(.system(size: 10, weight: .black))
                                    .foregroundColor(w7Gold)
                                    .frame(width: 72, alignment: .leading)
                                Text(st.range)
                                    .font(.system(size: 10, weight: .bold, design: .monospaced))
                                    .foregroundColor(.white.opacity(0.9))
                                Spacer()
                                Text(st.rate)
                                    .font(.system(size: 10.5, weight: .black, design: .monospaced))
                                    .foregroundColor(w7Ice)
                            }
                            .padding(.vertical, 2)
                        }

                        Text(store.L(
                            "Cryo-Archive Locker Code = 4-digit zero-padded CE Year (e.g. 0XXX) of the deepest dark volcanic tephra ash spike.",
                            "低温档案柜 4 位密码 = 最深层火山灰条带对应的 4 位公元年份（不足四位前补 0，如 0XXX）。"
                        ))
                        .font(.system(size: 9.5, weight: .bold))
                        .foregroundColor(w7Amber)
                    }
                    .frame(maxWidth: .infinity, alignment: .leading)
                    .padding(10)
                    .background(w7SteelBg)
                    .overlay(RoundedRectangle(cornerRadius: 10).stroke(w7Ice.opacity(0.55), lineWidth: 1.2))
                    .clipShape(RoundedRectangle(cornerRadius: 10))

                    // Card 2: Backlit Ice-Core Bar (Revealed with Polarizing Core Loupe)
                    if !mounted {
                        w7WarnBanner(
                            "Ice core is frosted and optically diffuse — clamp the Polarizing Core Loupe onto the acrylic rail first to resolve the tephra bands and capsule gauge!",
                            "冰芯表面结霜且散射强烈 — 请先将「偏光冰芯显微镜」卡上导轨，才能看清火山灰深度与胶囊参数！"
                        )
                    } else {
                        VStack(spacing: 8) {
                            HStack {
                                Text("★ \(store.L("POLARIZING LOUPE ACTIVE · TEPHRA BANDS", "偏光显微已就位 · 火山灰暗带"))")
                                    .font(.system(size: 9, weight: .black, design: .monospaced))
                                    .foregroundColor(w7Phosphor)
                                Spacer()
                                Text("0 m → 75 m")
                                    .font(.system(size: 8.5, weight: .bold, design: .monospaced))
                                    .foregroundColor(w7Ice)
                            }

                            // Horizontal Backlit Ice Core Bar with 3 Dark Tephra Ash Bands
                            GeometryReader { geo in
                                let w = geo.size.width
                                ZStack(alignment: .leading) {
                                    RoundedRectangle(cornerRadius: 8)
                                        .fill(LinearGradient(
                                            colors: [Color(red: 0.72, green: 0.92, blue: 1.0), Color(red: 0.34, green: 0.70, blue: 0.94), Color(red: 0.22, green: 0.52, blue: 0.80)],
                                            startPoint: .leading,
                                            endPoint: .trailing
                                        ))
                                        .overlay(RoundedRectangle(cornerRadius: 8).stroke(w7Ice, lineWidth: 1.5))

                                    // Tephra band 1: 24.0 m (24/75)
                                    Rectangle().fill(Color(red: 0.14, green: 0.12, blue: 0.14)).frame(width: 4).offset(x: w * (24.0 / 75.0))
                                    // Tephra band 2: 51.5 m (51.5/75)
                                    Rectangle().fill(Color(red: 0.14, green: 0.12, blue: 0.14)).frame(width: 4).offset(x: w * (51.5 / 75.0))
                                    // Target Tephra band 3: 69.5 m (69.5/75)
                                    Rectangle().fill(w7Crimson).frame(width: 5).offset(x: w * (69.5 / 75.0))
                                }
                            }
                            .frame(height: 36)

                            HStack {
                                Text("24.0 m")
                                    .font(.system(size: 9.5, weight: .black, design: .monospaced))
                                    .foregroundColor(.white.opacity(0.85))
                                Spacer()
                                Text("51.5 m")
                                    .font(.system(size: 9.5, weight: .black, design: .monospaced))
                                    .foregroundColor(.white.opacity(0.85))
                                Spacer()
                                Text("★ 69.5 m (TARGET)")
                                    .font(.system(size: 10, weight: .black, design: .monospaced))
                                    .foregroundColor(w7Gold)
                            }
                        }
                        .padding(10)
                        .background(Color(red: 0.04, green: 0.11, blue: 0.18))
                        .overlay(RoundedRectangle(cornerRadius: 10).stroke(w7Ice.opacity(0.75), lineWidth: 1.3))
                        .clipShape(RoundedRectangle(cornerRadius: 10))

                        // Card 3: Encased Ice Capsule Specimen Gauge + Thermodynamic Constants
                        VStack(alignment: .leading, spacing: 4) {
                            Text("CORE SPECIMEN GAUGE · THERMAL MELTER PLAQUE")
                                .font(.system(size: 9, weight: .black, design: .monospaced))
                                .foregroundColor(w7Amber)
                            Text(store.L(
                                "• Ice Capsule: mass m = 1.5 kg at T₀ = −20 °C · Complete melt at 0 °C in exactly t = 300 s",
                                "• 冰封胶囊样本：质量 m = 1.5 kg，初温 T₀ = −20 °C · 目标在精确 t = 300 s 内完全融化为 0 °C 液态水"
                            ))
                            .font(.system(size: 9.5, weight: .bold))
                            .foregroundColor(.white.opacity(0.92))
                            Text("c_ice = 2100 J/(kg·K)   ·   L_f = 334,000 J/kg")
                                .font(.system(size: 10, weight: .black, design: .monospaced))
                                .foregroundColor(w7Ice)
                            Text("P = (m · c_ice · ΔT + m · L_f) / t   (Watts)")
                                .font(.system(size: 10.5, weight: .black, design: .monospaced))
                                .foregroundColor(w7Phosphor)
                        }
                        .frame(maxWidth: .infinity, alignment: .leading)
                        .padding(10)
                        .background(Color(red: 0.14, green: 0.09, blue: 0.06))
                        .overlay(RoundedRectangle(cornerRadius: 9).stroke(w7Amber.opacity(0.6), lineWidth: 1.2))
                        .clipShape(RoundedRectangle(cornerRadius: 9))
                    }
                }
            }
            .frame(maxHeight: 350)

            primaryButton(store.L("Step Back from Trough", "离开冰芯槽")) { store.closeOverlay() }
        }
    }

    // MARK: - W7.21 Room 65: Thermal Core-Extractor 5-Coil Breaker Bank
    var r65ThermalExtractorView: some View {
        let melted = store.flags.contains("r65_extractor_open")
        let watts = [1200, 600, 320, 160, 80]
        let coils: [Bool] = (0..<5).map { i in i < store.r65Coils.count ? store.r65Coils[i] : false }
        let totalW = zip(watts, coils).reduce(0) { $0 + ($1.1 ? $1.0 : 0) }

        return modalCard(title: "🔥 \(store.L("Thermal Core-Extractor Coils", "热能熔芯台加热线圈组"))", maxWidth: 495) {
            // Thermodynamic Spec Strip
            VStack(spacing: 3) {
                Text("m = 1.5 kg · T₀ = −20 °C → 0 °C (melt) · t = 300 s")
                    .font(.system(size: 9.5, weight: .black, design: .monospaced))
                    .foregroundColor(w7Ice)
                Text("c_ice = 2100 J/(kg·K) · L_f = 334,000 J/kg · P = (m·c·ΔT + m·L_f)/t")
                    .font(.system(size: 9, weight: .bold, design: .monospaced))
                    .foregroundColor(w7Gold)
                Text(store.L(
                    "Engage the exact heater coil combination to deliver target wattage cleanly without tripping the over-wattage thermal breaker.",
                    "合上精确的加热线圈组合输出目标功率；若功率超标将触发过载断路器保护跳闸。"
                ))
                .font(.system(size: 9.5))
                .foregroundColor(.white.opacity(0.78))
                .multilineTextAlignment(.center)
            }
            .frame(maxWidth: .infinity)
            .padding(8)
            .background(w7SteelBg)
            .overlay(RoundedRectangle(cornerRadius: 9).stroke(melted ? Color.green : w7Ice.opacity(0.5), lineWidth: 1.2))
            .clipShape(RoundedRectangle(cornerRadius: 9))

            // Digital Output Meter
            HStack {
                Text(store.L("SELECTED COIL OUTPUT:", "当前选定总功率："))
                    .font(.system(size: 11, weight: .black, design: .monospaced))
                    .foregroundColor(.white.opacity(0.75))
                Spacer()
                Text("\(totalW) W")
                    .font(.system(size: 24, weight: .black, design: .monospaced))
                    .foregroundColor(melted ? w7Phosphor : w7Gold)
            }
            .padding(.horizontal, 14)
            .padding(.vertical, 8)
            .background(Color.black.opacity(0.55))
            .overlay(RoundedRectangle(cornerRadius: 9).stroke(melted ? Color.green : w7Brass.opacity(0.5), lineWidth: 1.2))
            .clipShape(RoundedRectangle(cornerRadius: 9))

            // 5 Heating Coil Breaker Switches
            HStack(spacing: 6) {
                ForEach(0..<5, id: \.self) { idx in
                    let isOn = coils[idx]
                    Button {
                        store.r65ToggleCoil(idx)
                    } label: {
                        VStack(spacing: 7) {
                            Text("\(watts[idx])W")
                                .font(.system(size: 12, weight: .black, design: .monospaced))
                                .foregroundColor(isOn ? w7Amber : .white.opacity(0.85))
                            // Glowing heater filament strip
                            RoundedRectangle(cornerRadius: 4)
                                .fill(isOn ? w7Lava : Color.white.opacity(0.12))
                                .frame(height: 8)
                                .shadow(color: isOn ? w7Lava.opacity(0.8) : .clear, radius: 5)
                            // Toggle rocker
                            RoundedRectangle(cornerRadius: 6)
                                .fill(Color.black.opacity(0.6))
                                .frame(width: 38, height: 48)
                                .overlay(
                                    VStack {
                                        if !isOn { Spacer() }
                                        RoundedRectangle(cornerRadius: 4)
                                            .fill(isOn ? w7Amber : Color.white.opacity(0.32))
                                            .frame(width: 28, height: 20)
                                        if isOn { Spacer() }
                                    }
                                    .padding(4)
                                )
                            Text(isOn ? "ON" : "OFF")
                                .font(.system(size: 9.5, weight: .black, design: .monospaced))
                                .foregroundColor(isOn ? w7Phosphor : .white.opacity(0.45))
                        }
                        .frame(maxWidth: .infinity)
                        .padding(.vertical, 9)
                        .padding(.horizontal, 5)
                        .background(isOn ? Color(red: 0.20, green: 0.11, blue: 0.06) : Color.white.opacity(0.05))
                        .overlay(RoundedRectangle(cornerRadius: 10).stroke(isOn ? w7Amber : Color.white.opacity(0.16), lineWidth: 1.4))
                        .clipShape(RoundedRectangle(cornerRadius: 10))
                    }
                }
            }

            HStack(spacing: 10) {
                if !melted {
                    primaryButton(store.L("Energize Melter Coils", "通电启动熔芯线圈")) { store.r65CommitExtractor() }
                } else {
                    Text("✓ \(store.L("CAPSULE MELTED · DE-ICER LANCE BARREL FREED!", "冰芯胶囊已熔化 · 除冰热枪枪管已释出！"))")
                        .font(.system(size: 10, weight: .black, design: .monospaced))
                        .foregroundColor(w7Phosphor)
                }
                secondaryButton(store.L("Close", "关闭")) { store.closeOverlay() }
            }
        }
    }

    // MARK: - W7.22 Room 65: De-Icer Lance Barrel + Lithium Cryo-Cell Combine
    var inspectLanceBarrelView: some View {
        let isBuilt = store.flags.contains("r65_lance_built") || store.inv.contains("thermalLance")
        let holdingCompanion = store.selectedItem == "cryoCell" || store.selectedItem == "lanceBarrel"

        return w7CombineCard(
            title: "🔥 \(store.L("De-Icer Lance Barrel", "除冰热枪枪管"))",
            baseAsset: "prop_lance_barrel",
            combinedAsset: "prop_thermal_lance",
            baseSymbol: "flame.fill",
            combinedSymbol: "battery.100",
            isCombined: isBuilt,
            holdingCompanion: holdingCompanion,
            stampLine: store.L("DOME C POLAR LAB · SUB-ZERO THERMAL LANCE", "南极冰穹C实验室 · 极地热能除冰枪"),
            statusReadyEN: "CRYO-CELL LOCKED — POWERED THERMAL LANCE READY FOR FROZEN BULKHEAD",
            statusReadyZH: "低温锂电池芯已装妥 — 通电热能除冰枪就绪，可融化气密舱门厚霜",
            statusPendingEN: "Rear battery breech is empty — needs high-discharge Lithium Cryo-Cell",
            statusPendingZH: "除冰枪尾部电池仓为空 — 需装入耐极寒的低温锂电池芯方能供热",
            hintHoldingEN: "✋ Holding Lithium Cryo-Cell — tap above to lock it into the rear battery breech!",
            hintHoldingZH: "✋ 已拿起低温锂电池芯 — 点击上方枪尾电池仓装入通电！",
            hintNeedEN: "Select Lithium Cryo-Cell (or De-Icer Lance Barrel) from the toolbox first, then tap above.",
            hintNeedZH: "请先从右侧工具箱选中「低温锂电池芯」（或除冰热枪枪管），再点击上方装配。",
            buttonEN: "Load Cryo-Cell",
            buttonZH: "装入低温锂电池芯",
            onCombine: { store.handleAction("r65_combineLance") }
        )
    }

    // =========================================================================
    // MARK: - ROOM 66: DEEP-EARTH GEOTHERMAL SHAFT CONTROL (3 Modals)
    // =========================================================================

    // MARK: - W7.23 Room 66: Heat-Exchanger Manifold 5-Bay Thermal Routing
    var r66ManifoldControlView: some View {
        let valveSeated = store.flags.contains("r66_valve_seated")
        let solved = store.flags.contains("r66_manifold_solved")
        let drops = [72, 46, 33, 19, 12]
        let bays: [Bool] = (0..<5).map { i in i < store.r66Bays.count ? store.r66Bays[i] : false }
        let totalDrop = zip(drops, bays).reduce(0) { $0 + ($1.1 ? $1.0 : 0) }
        let returnTemp = 340 - totalDrop

        return modalCard(title: "♨️ \(store.L("Geothermal Heat-Exchanger Manifold", "地热交换管路分流总成"))", maxWidth: 495) {
            if !valveSeated {
                w7WarnBanner(
                    "Bay 1 main bypass stem is seized tight — seat the Brass Valve Key onto the square manifold stem first!",
                    "1 号冷却支路阀杆锈死无法扳动 — 请先将「黄铜阀门扳键」装上汇流阀方轴！"
                )
            }

            // Thermal Inlet / Drop / Return Gauge Bar
            HStack(spacing: 6) {
                w7TempStatBox(label: store.L("BRINE INLET", "热卤水进水"), value: "340 °C", color: w7Lava)
                w7TempStatBox(label: store.L("COIL DROP", "总降温幅度"), value: "−\(totalDrop) °C", color: w7Cyan)
                w7TempStatBox(label: store.L("RETURN TEMP", "当前回水温度"), value: "\(returnTemp) °C", color: solved ? w7Phosphor : w7Gold)
                w7TempStatBox(label: store.L("TARGET SPEC", "涡轮目标回水"), value: "216 °C", color: w7Phosphor)
            }

            Text(store.L(
                "Route brine through the unique subset of independent cooling-coil bays to cool 340 °C brine to exactly 216 °C.",
                "在五组独立铜冷却支路中选定唯一组合，将 340 °C 高温地热卤水精确冷却至 216 °C 涡轮回水标准。"
            ))
            .font(.system(size: 9.5, weight: .bold))
            .foregroundColor(.white.opacity(0.82))
            .multilineTextAlignment(.center)

            // 5 Interactive Cooling-Coil Bay Switches
            HStack(spacing: 6) {
                ForEach(0..<5, id: \.self) { idx in
                    let active = bays[idx]
                    Button {
                        store.r66ToggleBay(idx)
                    } label: {
                        VStack(spacing: 6) {
                            Text("BAY \(idx + 1)")
                                .font(.system(size: 9.5, weight: .black, design: .monospaced))
                                .foregroundColor(active ? w7Gold : .white.opacity(0.65))
                            Text("−\(drops[idx])°C")
                                .font(.system(size: 14, weight: .black, design: .monospaced))
                                .foregroundColor(active ? w7Cyan : .white)
                            RoundedRectangle(cornerRadius: 4)
                                .fill(active ? w7Cyan : Color.white.opacity(0.14))
                                .frame(height: 6)
                            Text(active ? store.L("ROUTED", "导通") : store.L("BYPASS", "旁路"))
                                .font(.system(size: 8.5, weight: .black, design: .monospaced))
                                .foregroundColor(active ? .black : .white.opacity(0.55))
                                .frame(maxWidth: .infinity)
                                .padding(.vertical, 4)
                                .background(active ? w7Copper : Color.white.opacity(0.08))
                                .clipShape(RoundedRectangle(cornerRadius: 5))
                        }
                        .frame(maxWidth: .infinity)
                        .padding(7)
                        .background(active ? Color(red: 0.16, green: 0.11, blue: 0.08) : Color.white.opacity(0.04))
                        .overlay(RoundedRectangle(cornerRadius: 10).stroke(active ? w7Copper : Color.white.opacity(0.15), lineWidth: 1.4))
                        .clipShape(RoundedRectangle(cornerRadius: 10))
                    }
                }
            }

            HStack(spacing: 10) {
                if !solved {
                    primaryButton(store.L("Engage Brine Loop", "启动地热冷却循环")) { store.r66CommitManifold() }
                } else {
                    Text("✓ \(store.L("216 °C STABILIZED · STEAM VENTED · WHEEL RIM FREED!", "回水 216 °C 达标 · 蒸汽排空 · 阀轮外环释出！"))")
                        .font(.system(size: 9.5, weight: .black, design: .monospaced))
                        .foregroundColor(w7Phosphor)
                }
                secondaryButton(store.L("Close", "关闭")) { store.closeOverlay() }
            }
        }
    }

    private func w7TempStatBox(label: String, value: String, color: Color) -> some View {
        VStack(spacing: 2) {
            Text(label)
                .font(.system(size: 7.5, weight: .black, design: .monospaced))
                .foregroundColor(.white.opacity(0.6))
                .lineLimit(1)
                .minimumScaleFactor(0.75)
            Text(value)
                .font(.system(size: 13.5, weight: .black, design: .monospaced))
                .foregroundColor(color)
        }
        .frame(maxWidth: .infinity)
        .padding(.vertical, 6)
        .background(Color.black.opacity(0.5))
        .overlay(RoundedRectangle(cornerRadius: 8).stroke(color.opacity(0.45), lineWidth: 1))
        .clipShape(RoundedRectangle(cornerRadius: 8))
    }

    // MARK: - W7.24 Room 66: Borehole Lithostatic Pressure Telemetry Log
    var r66PressureLogView: some View {
        return modalCard(title: "📊 \(store.L("Borehole Lithostatic Pressure Log", "深地钻孔地层压力遥测日志"))", maxWidth: 495) {
            // Linear Lithostatic Gradient Graph
            VStack(spacing: 6) {
                HStack {
                    Text("LINEAR LITHOSTATIC OVERBURDEN GRADIENT")
                        .font(.system(size: 9, weight: .black, design: .monospaced))
                        .foregroundColor(w7Gold)
                    Spacer()
                    Text("P(z) = P₀ + g · z")
                        .font(.system(size: 9.5, weight: .black, design: .monospaced))
                        .foregroundColor(w7Cyan)
                }

                GeometryReader { geo in
                    let w = geo.size.width
                    let h = geo.size.height
                    let p1 = CGPoint(x: w * 0.24, y: h * 0.70)
                    let p2 = CGPoint(x: w * 0.58, y: h * 0.38)
                    let p3 = CGPoint(x: w * 0.80, y: h * 0.18)

                    ZStack {
                        // Axes
                        Path { p in
                            p.move(to: CGPoint(x: 24, y: 12))
                            p.addLine(to: CGPoint(x: 24, y: h - 22))
                            p.addLine(to: CGPoint(x: w - 12, y: h - 22))
                        }
                        .stroke(Color.white.opacity(0.35), lineWidth: 1.2)

                        // Verified linear segment
                        Path { p in
                            p.move(to: p1)
                            p.addLine(to: p2)
                        }
                        .stroke(w7Phosphor, lineWidth: 2.5)

                        // Extrapolated dashed segment
                        Path { p in
                            p.move(to: p2)
                            p.addLine(to: p3)
                        }
                        .stroke(w7Amber, style: StrokeStyle(lineWidth: 2, dash: [5, 3]))

                        // Plotted Points
                        Circle().fill(w7Phosphor).frame(width: 9, height: 9).position(p1)
                        Text("1.20 km · 388 bar")
                            .font(.system(size: 9, weight: .black, design: .monospaced))
                            .foregroundColor(.white)
                            .position(x: p1.x + 18, y: p1.y + 15)

                        Circle().fill(w7Phosphor).frame(width: 9, height: 9).position(p2)
                        Text("2.70 km · 793 bar")
                            .font(.system(size: 9, weight: .black, design: .monospaced))
                            .foregroundColor(.white)
                            .position(x: p2.x - 24, y: p2.y - 14)

                        Circle().stroke(w7Amber, lineWidth: 2).frame(width: 12, height: 12).position(p3)
                        Text("3.60 km · ? bar")
                            .font(.system(size: 9.5, weight: .black, design: .monospaced))
                            .foregroundColor(w7Amber)
                            .position(x: p3.x - 16, y: p3.y - 15)
                    }
                }
                .frame(height: 145)
                .background(Color.black.opacity(0.45))
                .overlay(RoundedRectangle(cornerRadius: 8).stroke(w7Brass.opacity(0.35), lineWidth: 1))
                .clipShape(RoundedRectangle(cornerRadius: 8))
            }
            .padding(10)
            .background(w7SteelBg)
            .overlay(RoundedRectangle(cornerRadius: 10).stroke(w7Brass.opacity(0.55), lineWidth: 1.2))
            .clipShape(RoundedRectangle(cornerRadius: 10))

            // Station Plaque & Code Rule
            VStack(alignment: .leading, spacing: 4) {
                Text("SHAFT STATION BRASS PLAQUE (ABOVE BLAST DOOR)")
                    .font(.system(size: 9, weight: .black, design: .monospaced))
                    .foregroundColor(w7Gold)
                Text(store.L(
                    "• Calibrated Borehole Readings: Depth 1.20 km = 388 bar · Depth 2.70 km = 793 bar",
                    "• 钻孔实测记录：深 1.20 km = 388 bar · 深 2.70 km = 793 bar（呈严格线性地层压力梯度）"
                ))
                .font(.system(size: 10, weight: .bold))
                .foregroundColor(.white.opacity(0.92))
                Text(store.L(
                    "• Active Bulkhead Station Depth = 3.60 km. Enter the extrapolated 4-digit pressure (bar) into the Telemetry Console to open the armored hub drawer.",
                    "• 当前防爆舱门所在深度 = 3.60 km。请线性外推 3.60 km 处的精确压力值（4 位整数 bar），输入遥测台解锁轮毂抽屉。"
                ))
                .font(.system(size: 10, weight: .bold))
                .foregroundColor(w7Amber)
            }
            .frame(maxWidth: .infinity, alignment: .leading)
            .padding(10)
            .background(Color(red: 0.14, green: 0.10, blue: 0.06))
            .overlay(RoundedRectangle(cornerRadius: 9).stroke(w7Brass.opacity(0.55), lineWidth: 1.2))
            .clipShape(RoundedRectangle(cornerRadius: 9))

            primaryButton(store.L("Close Telemetry Log", "收起遥测日志")) { store.closeOverlay() }
        }
    }

    // MARK: - W7.25 Room 66: Cast-Iron Wheel Rim + Hex Drive Hub Combine
    var inspectWheelRimView: some View {
        let isBuilt = store.flags.contains("r66_wheel_built") || store.inv.contains("blastWheel")
        let holdingCompanion = store.selectedItem == "driveHub" || store.selectedItem == "wheelRim"

        return w7CombineCard(
            title: "⚙️ \(store.L("Cast-Iron Wheel Rim", "铸铁阀轮外环"))",
            baseAsset: "prop_wheel_rim",
            combinedAsset: "prop_assembled_wheel",
            baseSymbol: "circle.dashed",
            combinedSymbol: "gearshape.fill",
            isCombined: isBuilt,
            holdingCompanion: holdingCompanion,
            stampLine: store.L("SHAFT −3.6 KM · ARMORED BLAST-VALVE WHEEL", "−3.6 km 深地竖井 · 防爆阀舱门手轮"),
            statusReadyEN: "HEX DRIVE HUB BOLTED — ASSEMBLED BLAST-VALVE WHEEL READY FOR DOOR",
            statusReadyZH: "六角驱动轮毂已锁紧 — 组装防爆阀手轮就绪，可装上防爆门花键轴",
            statusPendingEN: "Hollow cast-iron wheel rim has no center spline bore — needs Hex Drive Hub",
            statusPendingZH: "铸铁阀轮外环中央空心无法咬合花键轴 — 需装配六角驱动轮毂",
            hintHoldingEN: "✋ Holding Hex Drive Hub — tap above to bolt it into the center bore!",
            hintHoldingZH: "✋ 已拿起六角驱动轮毂 — 点击上方外环中心孔锁紧组装！",
            hintNeedEN: "Select Hex Drive Hub (or Cast-Iron Wheel Rim) from the toolbox first, then tap above.",
            hintNeedZH: "请先从右侧工具箱选中「六角驱动轮毂」（或铸铁阀轮外环），再点击上方装配。",
            buttonEN: "Bolt Hex Drive Hub",
            buttonZH: "装配六角驱动轮毂",
            onCombine: { store.handleAction("r66_combineWheel") }
        )
    }

    // =========================================================================
    // MARK: - ROOM 67: UNDERGROUND SALT-MINE CHAPEL (3 Modals)
    // =========================================================================

    // MARK: - W7.26 Room 67: Halite Crystal Snell Refraction Prism Altar
    var r67HalitePrismView: some View {
        let aligned = store.flags.contains("r67_prism_aligned")
        let angles: [Int] = (0..<3).map { i in i < store.r67PrismAngles.count ? store.r67PrismAngles[i] : [20, 25, 32][i] }
        let sineRef = [
            "sin(24°) = 0.40", "sin(30°) = 0.50", "sin(37°) = 0.60",
            "sin(38.0°) = 0.616", "sin(50.4°) = 0.770", "sin(67.5°) = 0.924"
        ]
        let emitters: [(idx: Int, nameEN: String, nameZH: String, incDeg: String)] = [
            (0, "Prism 1", "棱镜 1", "θ_i = 38.0°"),
            (1, "Prism 2", "棱镜 2", "θ_i = 50.4°"),
            (2, "Prism 3", "棱镜 3", "θ_i = 67.5°")
        ]

        return modalCard(title: "💎 \(store.L("Halite Crystal Snell Prism Altar", "石盐棱镜斯涅耳折射祭坛"))", maxWidth: 500) {
            // Optical Plate & Sine Table
            VStack(spacing: 6) {
                HStack {
                    Text("HALITE (NaCl) · n = 1.54")
                        .font(.system(size: 10, weight: .black, design: .monospaced))
                        .foregroundColor(w7Gold)
                    Spacer()
                    Text("sin(θ_r) = sin(θ_i) / n")
                        .font(.system(size: 10.5, weight: .black, design: .monospaced))
                        .foregroundColor(w7Cyan)
                }

                LazyVGrid(columns: [GridItem(.flexible(), spacing: 5), GridItem(.flexible(), spacing: 5), GridItem(.flexible(), spacing: 5)], spacing: 4) {
                    ForEach(sineRef, id: \.self) { entry in
                        Text(entry)
                            .font(.system(size: 9, weight: .bold, design: .monospaced))
                            .foregroundColor(.white.opacity(0.9))
                            .frame(maxWidth: .infinity)
                            .padding(.vertical, 4)
                            .background(Color.white.opacity(0.06))
                            .clipShape(RoundedRectangle(cornerRadius: 5))
                    }
                }
            }
            .padding(9)
            .background(w7SteelBg)
            .overlay(RoundedRectangle(cornerRadius: 10).stroke(aligned ? Color.green : w7Brass.opacity(0.55), lineWidth: 1.2))
            .clipShape(RoundedRectangle(cornerRadius: 10))

            // 3 Interactive Halite Receiver Mirrors (15..45 deg)
            HStack(spacing: 7) {
                ForEach(emitters, id: \.idx) { em in
                    let deg = angles[em.idx]
                    VStack(spacing: 5) {
                        Text(store.L(em.nameEN, em.nameZH))
                            .font(.system(size: 10, weight: .black))
                            .foregroundColor(w7Gold)
                        Text(em.incDeg)
                            .font(.system(size: 9.5, weight: .black, design: .monospaced))
                            .foregroundColor(w7Cyan)

                        // Visual Halite Prism + Refracted Beam
                        ZStack {
                            RoundedRectangle(cornerRadius: 8)
                                .fill(Color.black.opacity(0.55))
                                .overlay(RoundedRectangle(cornerRadius: 8).stroke(aligned ? Color.green : w7Brass.opacity(0.45), lineWidth: 1.2))
                            W7PrismTriangleShape()
                                .fill(w7Ice.opacity(0.28))
                                .overlay(W7PrismTriangleShape().stroke(w7Ice.opacity(0.85), lineWidth: 1.2))
                                .frame(width: 34, height: 30)
                            // Refracted Ray Indicator
                            Rectangle()
                                .fill(aligned ? w7Gold : w7Amber)
                                .frame(width: 2.5, height: 28)
                                .offset(y: 12)
                                .rotationEffect(.degrees(Double(-deg)))
                            Text("\(deg)°")
                                .font(.system(size: 14, weight: .black, design: .monospaced))
                                .foregroundColor(aligned ? w7Phosphor : .white)
                                .offset(y: -18)
                        }
                        .frame(height: 68)

                        HStack(spacing: 3) {
                            w7StepBtn("−5°") { store.r67StepPrism(index: em.idx, delta: -5) }
                            w7StepBtn("−1°") { store.r67StepPrism(index: em.idx, delta: -1) }
                        }
                        HStack(spacing: 3) {
                            w7StepBtn("+1°") { store.r67StepPrism(index: em.idx, delta: 1) }
                            w7StepBtn("+5°") { store.r67StepPrism(index: em.idx, delta: 5) }
                        }
                    }
                    .frame(maxWidth: .infinity)
                    .padding(7)
                    .background(Color.white.opacity(0.05))
                    .overlay(RoundedRectangle(cornerRadius: 10).stroke(aligned ? Color.green.opacity(0.7) : Color.white.opacity(0.14), lineWidth: 1.1))
                    .clipShape(RoundedRectangle(cornerRadius: 10))
                }
            }

            HStack(spacing: 10) {
                if !aligned {
                    primaryButton(store.L("Focus Chandelier Beam", "校准棱镜光束")) { store.r67CommitPrisms() }
                } else {
                    Text("✓ \(store.L("HALITE CHANDELIER LIT · RATCHET PAWL EXPOSED!", "石盐吊灯大放光明 · 锻铁棘爪已显露！"))")
                        .font(.system(size: 9.5, weight: .black, design: .monospaced))
                        .foregroundColor(w7Phosphor)
                }
                secondaryButton(store.L("Close", "关闭")) { store.closeOverlay() }
            }
        }
    }

    // MARK: - W7.27 Room 67: Davy-Lamp Methane Flame-Cap Gas Chimney
    var r67DavyChimneyView: some View {
        let lampIn = store.flags.contains("r67_lamp_placed")
        let opened = store.flags.contains("r67_vent_open")
        let pcts: [Int] = (0..<3).map { i in i < store.r67MethanePct.count ? store.r67MethanePct[i] : 15 }

        let chartRows: [(pct: String, mm: String)] = [
            ("1.5% CH₄", "12 mm"),
            ("2.0% CH₄", "20 mm"),
            ("2.5% CH₄", "32 mm"),
            ("3.0% CH₄", "48 mm")
        ]
        let galleries: [(idx: Int, nameEN: String, nameZH: String, capMm: Int)] = [
            (0, "West Gallery", "西巷道", 20),
            (1, "Crown Seam", "顶板矿脉", 48),
            (2, "Sump Drift", "底槽排水道", 68)
        ]

        return modalCard(title: "🏮 \(store.L("Davy-Lamp Methane Gas Chimney", "戴维安全灯甲烷焰帽检测筒"))", maxWidth: 500) {
            if !lampIn {
                w7WarnBanner(
                    "The brass gas-testing chimney is dark — seat the lit Miner's Davy Safety Lamp inside the chimney first to observe the blue methane flame caps!",
                    "甲烷检测玻璃筒内漆黑一片 — 请先将「矿工戴维安全灯」放入检测筒，以观测蓝色甲烷焰帽高度！"
                )
            }

            // Historic Firedamp Calibration Chart
            VStack(spacing: 5) {
                Text("HISTORIC FIREDAMP FLAME-CAP SCALE (MINER'S BENCH CHART)")
                    .font(.system(size: 8.5, weight: .black, design: .monospaced))
                    .foregroundColor(w7Gold)
                HStack(spacing: 5) {
                    ForEach(chartRows, id: \.pct) { row in
                        VStack(spacing: 2) {
                            Text(row.pct)
                                .font(.system(size: 9, weight: .black, design: .monospaced))
                                .foregroundColor(w7Cyan)
                            Text(row.mm)
                                .font(.system(size: 11.5, weight: .black, design: .monospaced))
                                .foregroundColor(.white)
                        }
                        .frame(maxWidth: .infinity)
                        .padding(.vertical, 5)
                        .background(Color.white.opacity(0.06))
                        .clipShape(RoundedRectangle(cornerRadius: 6))
                    }
                }
                Text(store.L(
                    "Track the blue cap height increment per +0.5% CH₄ step to extrapolate higher gas readings.",
                    "留意每增加 +0.5% 甲烷浓度时蓝色焰帽高度的递增规律，外推更高浓度读数。"
                ))
                .font(.system(size: 9, weight: .semibold))
                .foregroundColor(.white.opacity(0.76))
                .multilineTextAlignment(.center)
            }
            .padding(8)
            .background(w7SteelBg)
            .overlay(RoundedRectangle(cornerRadius: 9).stroke(w7Cyan.opacity(0.45), lineWidth: 1.2))
            .clipShape(RoundedRectangle(cornerRadius: 9))

            // 3 Gallery Flame-Cap Viewports & Methane Percentage Dials
            HStack(spacing: 7) {
                ForEach(galleries, id: \.idx) { g in
                    let pctVal = pcts[g.idx]
                    let capFrac = CGFloat(g.capMm) / 72.0
                    VStack(spacing: 5) {
                        Text(store.L(g.nameEN, g.nameZH))
                            .font(.system(size: 9.5, weight: .black))
                            .foregroundColor(w7Gold)
                            .lineLimit(1)
                            .minimumScaleFactor(0.8)

                        // Blue Methane Halo Cap Column
                        ZStack(alignment: .bottom) {
                            RoundedRectangle(cornerRadius: 7)
                                .fill(Color.black.opacity(0.65))
                                .overlay(RoundedRectangle(cornerRadius: 7).stroke(lampIn ? w7Cyan.opacity(0.55) : Color.white.opacity(0.18), lineWidth: 1))
                            if lampIn {
                                VStack(spacing: 0) {
                                    W7FlameCapShape()
                                        .fill(LinearGradient(
                                            colors: [Color(red: 0.25, green: 0.65, blue: 1.0).opacity(0.85), Color(red: 0.14, green: 0.34, blue: 0.92).opacity(0.45)],
                                            startPoint: .top,
                                            endPoint: .bottom
                                        ))
                                        .frame(width: 28, height: max(14, 54 * capFrac))
                                    Circle()
                                        .fill(w7Amber)
                                        .frame(width: 10, height: 10)
                                }
                                .padding(.bottom, 3)
                            }
                            Text(lampIn ? "\(g.capMm) mm" : "— mm")
                                .font(.system(size: 10, weight: .black, design: .monospaced))
                                .foregroundColor(lampIn ? w7Ice : .white.opacity(0.4))
                                .frame(maxWidth: .infinity, maxHeight: .infinity, alignment: .top)
                                .padding(.top, 4)
                        }
                        .frame(height: 76)

                        Text(String(format: "%.1f%%", Double(pctVal) / 10.0))
                            .font(.system(size: 17, weight: .black, design: .monospaced))
                            .foregroundColor(opened ? w7Phosphor : w7Gold)

                        HStack(spacing: 4) {
                            w7StepBtn("−0.5") { store.r67StepMethane(index: g.idx, delta: -5) }
                            w7StepBtn("+0.5") { store.r67StepMethane(index: g.idx, delta: 5) }
                        }
                    }
                    .frame(maxWidth: .infinity)
                    .padding(7)
                    .background(Color.white.opacity(0.05))
                    .overlay(RoundedRectangle(cornerRadius: 10).stroke(opened ? Color.green.opacity(0.7) : Color.white.opacity(0.15), lineWidth: 1.1))
                    .clipShape(RoundedRectangle(cornerRadius: 10))
                }
            }

            HStack(spacing: 10) {
                if !opened {
                    primaryButton(store.L("Commit Gas-Cage Dial", "锁定甲烷配比表盘")) { store.r67CommitMethane() }
                } else {
                    Text("✓ \(store.L("VENTILATION DIAL LOCKED · BRAKE BAR FREED!", "通风配比校验通过 · 橡木制动杠杆已释出！"))")
                        .font(.system(size: 9.5, weight: .black, design: .monospaced))
                        .foregroundColor(w7Phosphor)
                }
                secondaryButton(store.L("Close", "关闭")) { store.closeOverlay() }
            }
        }
    }

    // MARK: - W7.28 Room 67: Oak Brake Lever Bar + Iron Ratchet Pawl Combine
    var inspectBrakeBarView: some View {
        let isBuilt = store.flags.contains("r67_hoist_built") || store.inv.contains("hoistHandle")
        let holdingCompanion = store.selectedItem == "ratchetPawl" || store.selectedItem == "brakeBar"

        return w7CombineCard(
            title: "🪵 \(store.L("Oak Brake Lever Bar", "橡木制动杠杆"))",
            baseAsset: "prop_brake_bar",
            combinedAsset: "prop_hoist_handle",
            baseSymbol: "wrench.fill",
            combinedSymbol: "switch.2",
            isCombined: isBuilt,
            holdingCompanion: holdingCompanion,
            stampLine: store.L("SALT-MINE CHAPEL −130 M · TIMBER HOIST BRAKE", "−130 m 地下盐矿圣堂 · 绞车制动柄"),
            statusReadyEN: "RATCHET PAWL PINNED — ENGAGED HOIST BRAKE HANDLE READY FOR QUADRANT",
            statusReadyZH: "锻铁棘爪已销接锁紧 — 完整绞车制动柄就绪，可插入绞车扇形齿槽",
            statusPendingEN: "Mortised brake bar pivot cannot catch the iron drum teeth — needs Iron Ratchet Pawl",
            statusPendingZH: "橡木制动杆枢轴缺少锻铁棘爪，无法咬合绞车制动齿盘",
            hintHoldingEN: "✋ Holding Iron Ratchet Pawl — tap above to pin it into the mortised pivot!",
            hintHoldingZH: "✋ 已拿起锻铁棘轮棘爪 — 点击上方橡木枢轴销接组装！",
            hintNeedEN: "Select Iron Ratchet Pawl (or Oak Brake Lever Bar) from the toolbox first, then tap above.",
            hintNeedZH: "请先从右侧工具箱选中「锻铁棘轮棘爪」（或橡木制动杠杆），再点击上方装配。",
            buttonEN: "Pin Iron Ratchet Pawl",
            buttonZH: "销接锻铁棘爪",
            onCombine: { store.handleAction("r67_combineHoist") }
        )
    }

    // =========================================================================
    // MARK: - ROOM 68: VOLCANIC OBSERVATORY THERMAL BUNKER (3 Modals)
    // =========================================================================

    // MARK: - W7.29 Room 68: FLIR Infrared Spectrometer Wall (Wien's Law Ranking)
    var r68FlirSpectraView: some View {
        let lensIn = store.flags.contains("r68_lens_mounted")
        let solved = store.flags.contains("r68_flir_solved")
        let order = store.r68FumaroleOrder

        let fumaroles: [(code: String, greek: String, lambda: String, heatTint: Color)] = [
            ("A", "Α", "2.8 µm", Color(red: 0.96, green: 0.44, blue: 0.16)),
            ("B", "Β", "4.2 µm", Color(red: 0.72, green: 0.24, blue: 0.34)),
            ("G", "Γ", "2.3 µm", Color(red: 1.00, green: 0.68, blue: 0.20)),
            ("D", "Δ", "4.6 µm", Color(red: 0.56, green: 0.20, blue: 0.44)),
            ("E", "Ε", "3.5 µm", Color(red: 0.88, green: 0.32, blue: 0.22))
        ]
        let greekMap: [String: String] = ["A": "Α", "B": "Β", "G": "Γ", "D": "Δ", "E": "Ε"]

        return modalCard(title: "🌡️ \(store.L("FLIR Infrared Spectrometer Wall", "红外热成像光谱分析墙"))", maxWidth: 500) {
            if !lensIn {
                w7WarnBanner(
                    "Thermal spectrometer objective is blinded by visible lava glare — thread the Germanium IR Filter Lens onto the FLIR wall first!",
                    "红外镜头缺少滤光片而被岩浆可见光致盲 — 请先将「锗晶体红外滤镜」旋装上光谱墙镜头！"
                )
            }

            // Wien's Displacement Law Plaque
            VStack(spacing: 3) {
                Text("WIEN'S DISPLACEMENT LAW · λ_max · T = 2898 µm·K")
                    .font(.system(size: 10, weight: .black, design: .monospaced))
                    .foregroundColor(w7Gold)
                Text(store.L(
                    "Tap all 5 caldera fumaroles in strict order from HOTTEST (highest T) → COOLEST (lowest T).",
                    "依照维恩位移定律计算黑体温度，按「最炽热（最高 T）→ 最低温（最低 T）」顺序依次点选 5 处喷气孔。"
                ))
                .font(.system(size: 9.5, weight: .bold))
                .foregroundColor(.white.opacity(0.86))
                .multilineTextAlignment(.center)
            }
            .frame(maxWidth: .infinity)
            .padding(8)
            .background(Color(red: 0.16, green: 0.06, blue: 0.05))
            .overlay(RoundedRectangle(cornerRadius: 9).stroke(w7Lava.opacity(0.65), lineWidth: 1.2))
            .clipShape(RoundedRectangle(cornerRadius: 9))

            // 5 Interactive Fumarole Spectral Cards
            HStack(spacing: 6) {
                ForEach(fumaroles, id: \.code) { f in
                    let rankIdx = order.firstIndex(of: f.code)
                    let picked = rankIdx != nil
                    Button {
                        store.r68PickFumarole(f.code)
                    } label: {
                        VStack(spacing: 5) {
                            Text(f.greek)
                                .font(.system(size: 20, weight: .black, design: .serif))
                                .foregroundColor(picked ? .black : .white)
                            Text(lensIn ? f.lambda : "GLARE")
                                .font(.system(size: 10, weight: .black, design: .monospaced))
                                .foregroundColor(picked ? .black.opacity(0.85) : (lensIn ? w7Gold : w7Crimson))
                            Text(rankIdx.map { "#\($0 + 1)" } ?? "—")
                                .font(.system(size: 9.5, weight: .black, design: .monospaced))
                                .foregroundColor(picked ? .black : .white.opacity(0.5))
                                .padding(.horizontal, 7)
                                .padding(.vertical, 2)
                                .background(picked ? Color.white.opacity(0.65) : Color.black.opacity(0.45))
                                .clipShape(Capsule())
                        }
                        .frame(maxWidth: .infinity)
                        .padding(.vertical, 10)
                        .background(picked ? w7Gold : (lensIn ? f.heatTint.opacity(0.32) : Color.white.opacity(0.05)))
                        .overlay(RoundedRectangle(cornerRadius: 10).stroke(picked ? w7Gold : (lensIn ? f.heatTint : Color.white.opacity(0.18)), lineWidth: picked ? 2 : 1.2))
                        .clipShape(RoundedRectangle(cornerRadius: 10))
                    }
                }
            }

            // Chosen Ranking Strip + Clear Button
            VStack(spacing: 6) {
                HStack {
                    Text(store.L("RANKING (HOTTEST → COOLEST)", "当前温度排序（最热 → 最冷）"))
                        .font(.system(size: 8.5, weight: .black, design: .monospaced))
                        .foregroundColor(w7Amber)
                    Spacer()
                    Button { store.r68ClearFumaroles() } label: {
                        Text(store.L("Clear", "清空"))
                            .font(.system(size: 9.5, weight: .bold))
                            .foregroundColor(w7Amber)
                            .padding(.horizontal, 8)
                            .padding(.vertical, 3)
                            .background(Color.white.opacity(0.08))
                            .clipShape(Capsule())
                    }
                }
                HStack(spacing: 5) {
                    ForEach(0..<5, id: \.self) { slot in
                        let code = slot < order.count ? order[slot] : nil
                        let label = code.flatMap { greekMap[$0] } ?? "—"
                        Text("#\(slot + 1): \(label)")
                            .font(.system(size: 11, weight: .black, design: .monospaced))
                            .foregroundColor(code != nil ? (solved ? w7Phosphor : w7Gold) : .white.opacity(0.38))
                            .frame(maxWidth: .infinity)
                            .padding(.vertical, 6)
                            .background(Color.black.opacity(0.55))
                            .overlay(RoundedRectangle(cornerRadius: 7).stroke(solved ? Color.green : (code != nil ? w7Gold.opacity(0.65) : Color.white.opacity(0.15)), lineWidth: 1))
                            .clipShape(RoundedRectangle(cornerRadius: 7))
                    }
                }
            }
            .padding(8)
            .background(Color.white.opacity(0.04))
            .clipShape(RoundedRectangle(cornerRadius: 9))

            HStack(spacing: 10) {
                if !solved {
                    primaryButton(store.L("Commit Thermal Ranking", "提交温度梯度排序")) { store.r68CommitFlir() }
                } else {
                    Text("✓ \(store.L("GRADIENT VERIFIED · OVERRIDE CHIP EJECTED!", "热梯度验证通过 · 防震越权芯片已弹出！"))")
                        .font(.system(size: 9.5, weight: .black, design: .monospaced))
                        .foregroundColor(w7Phosphor)
                }
                secondaryButton(store.L("Close", "关闭")) { store.closeOverlay() }
            }
        }
    }

    // MARK: - W7.30 Room 68: Sulfur-Vent Triple Surge Timing Strip Chart (CRT)
    var r68SulfurChartView: some View {
        let pipes: [(nameEN: String, nameZH: String, rem: Int, mod: Int, accent: Color)] = [
            ("East Pipe", "东路排气阀", 3, 5, w7Amber),
            ("Center Pipe", "中路排气阀", 5, 7, w7Gold),
            ("West Pipe", "西路排气阀", 2, 4, w7Cyan)
        ]

        return modalCard(title: "🌋 \(store.L("Sulfur-Vent Triple Surge Strip Chart", "三路硫磺排气脉冲记录纸带"))", maxWidth: 500) {
            VStack(spacing: 4) {
                Text("ANALOG SO₂ SCRUBBER RECORDER · CAPTURE WINDOW: 1 – 140 s")
                    .font(.system(size: 9, weight: .black, design: .monospaced))
                    .foregroundColor(w7Gold)
                Text(store.L(
                    "All three sulfur vents surge periodically. Find the unique second t ∈ [1, 140] when all three blow simultaneously, and enter that 3-digit timer on the Sulfur Bank keypad!",
                    "三路硫磺废气阀均呈固定周期脉冲泄压。请找出 1–140 秒窗口内三路同时喷发的唯一时刻 t，将 3 位秒数输入硫磺洗涤台键盘！"
                ))
                .font(.system(size: 10, weight: .bold))
                .foregroundColor(.white.opacity(0.9))
                .multilineTextAlignment(.center)
            }
            .frame(maxWidth: .infinity)
            .padding(9)
            .background(Color(red: 0.14, green: 0.13, blue: 0.04))
            .overlay(RoundedRectangle(cornerRadius: 9).stroke(w7Gold.opacity(0.6), lineWidth: 1.2))
            .clipShape(RoundedRectangle(cornerRadius: 9))

            // 3 Periodic SO2 Strip-Chart Tracks (t = 1..24 s visual preview)
            VStack(spacing: 8) {
                ForEach(pipes, id: \.nameEN) { pipe in
                    VStack(alignment: .leading, spacing: 4) {
                        HStack {
                            Text(store.L(pipe.nameEN, pipe.nameZH))
                                .font(.system(size: 10.5, weight: .black))
                                .foregroundColor(pipe.accent)
                            Spacer()
                            Text("t ≡ \(pipe.rem)  (mod \(pipe.mod) s)")
                                .font(.system(size: 11.5, weight: .black, design: .monospaced))
                                .foregroundColor(.white)
                                .padding(.horizontal, 8)
                                .padding(.vertical, 2)
                                .background(pipe.accent.opacity(0.22))
                                .overlay(RoundedRectangle(cornerRadius: 5).stroke(pipe.accent, lineWidth: 1))
                                .clipShape(RoundedRectangle(cornerRadius: 5))
                        }

                        // 24-second visual pulse tick strip
                        HStack(spacing: 2) {
                            ForEach(1...24, id: \.self) { sec in
                                let hit = (sec % pipe.mod == pipe.rem)
                                VStack(spacing: 1) {
                                    RoundedRectangle(cornerRadius: 2)
                                        .fill(hit ? pipe.accent : Color.white.opacity(0.08))
                                        .frame(height: hit ? 16 : 6)
                                    Text(sec % 4 == 0 || hit ? "\(sec)" : "")
                                        .font(.system(size: 6.5, weight: .bold, design: .monospaced))
                                        .foregroundColor(hit ? pipe.accent : .white.opacity(0.35))
                                }
                                .frame(maxWidth: .infinity)
                            }
                        }
                    }
                    .padding(8)
                    .background(w7SteelBg)
                    .overlay(RoundedRectangle(cornerRadius: 9).stroke(pipe.accent.opacity(0.45), lineWidth: 1.1))
                    .clipShape(RoundedRectangle(cornerRadius: 9))
                }
            }

            Text(store.L(
                "Note: 4, 5, and 7 are pairwise coprime (4 × 5 × 7 = 140), guaranteeing a unique simultaneous surge second in 1..140 s.",
                "提示：4、5、7 两两互质（最小公倍数 140），因此 1–140 秒内存在唯一的三路同步喷发时刻。"
            ))
            .font(.system(size: 9.5, weight: .bold, design: .monospaced))
            .foregroundColor(w7Phosphor)
            .multilineTextAlignment(.center)

            primaryButton(store.L("Step Back from Chart", "收起脉冲记录")) { store.closeOverlay() }
        }
    }

    // MARK: - W7.31 Room 68: Ceramic Key Housing + Seismic Override Chip Combine
    var inspectKeyHousingView: some View {
        let isBuilt = store.flags.contains("r68_seismic_built") || store.inv.contains("seismicKey")
        let holdingCompanion = store.selectedItem == "overrideChip" || store.selectedItem == "keyHousing"

        return w7CombineCard(
            title: "🛡️ \(store.L("Ceramic Key Housing", "耐热陶瓷钥匙壳"))",
            baseAsset: "prop_key_housing",
            combinedAsset: "prop_seismic_key",
            baseSymbol: "lock.shield.fill",
            combinedSymbol: "cpu.fill",
            isCombined: isBuilt,
            holdingCompanion: holdingCompanion,
            stampLine: store.L("CALDERA THERMAL BUNKER · SEISMIC OVERRIDE", "火山口热力地堡 · 防震越权钥匙"),
            statusReadyEN: "OVERRIDE CHIP SEATED — PROGRAMMED SEISMIC KEY READY FOR SHUTTER",
            statusReadyZH: "防震越权芯片已装妥 — 编程防震越权钥匙就绪，可开启防震卷帘闸门",
            statusPendingEN: "Insulated ceramic housing bay is empty — needs Seismic Override Chip",
            statusPendingZH: "耐热陶瓷钥匙壳内部绝缘槽空置 — 需装入防震越权芯片方可通过闸门校验",
            hintHoldingEN: "✋ Holding Seismic Override Chip — tap above to seat it into the ceramic bay!",
            hintHoldingZH: "✋ 已拿起防震越权芯片 — 点击上方耐热陶瓷槽嵌装编程钥匙！",
            hintNeedEN: "Select Seismic Override Chip (or Ceramic Key Housing) from the toolbox first, then tap above.",
            hintNeedZH: "请先从右侧工具箱选中「防震越权芯片」（或耐热陶瓷钥匙壳），再点击上方装配。",
            buttonEN: "Seat Override Chip",
            buttonZH: "嵌装防震越权芯片",
            onCombine: { store.handleAction("r68_combineSeismic") }
        )
    }
}

// MARK: - Wave 7 File-Private Geometric Shapes (iOS 16+ Safe)

private struct W7PrismTriangleShape: Shape {
    func path(in rect: CGRect) -> Path {
        var p = Path()
        p.move(to: CGPoint(x: rect.midX, y: rect.minY))
        p.addLine(to: CGPoint(x: rect.maxX, y: rect.maxY))
        p.addLine(to: CGPoint(x: rect.minX, y: rect.maxY))
        p.closeSubpath()
        return p
    }
}

private struct W7FlameCapShape: Shape {
    func path(in rect: CGRect) -> Path {
        var p = Path()
        p.move(to: CGPoint(x: rect.midX, y: rect.minY))
        p.addQuadCurve(to: CGPoint(x: rect.maxX, y: rect.maxY), control: CGPoint(x: rect.maxX * 0.88, y: rect.midY))
        p.addLine(to: CGPoint(x: rect.minX, y: rect.maxY))
        p.addQuadCurve(to: CGPoint(x: rect.midX, y: rect.minY), control: CGPoint(x: rect.maxX * 0.12, y: rect.midY))
        p.closeSubpath()
        return p
    }
}
