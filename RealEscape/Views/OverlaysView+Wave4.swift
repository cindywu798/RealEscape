import SwiftUI
import UIKit

// MARK: - Wave 4 (Rooms 29–38 · Act 4: Industrial & Maritime Marvels) Interactive Puzzle Modals
extension StageOverlaysView {

    // MARK: - Shared Wave 4 Industrial & Maritime Palette & Controls
    private var w4Brass: Color { Color(red: 0.90, green: 0.72, blue: 0.41) }
    private var w4Gold: Color { Color(red: 0.96, green: 0.82, blue: 0.44) }
    private var w4Steel: Color { Color(red: 0.70, green: 0.78, blue: 0.86) }
    private var w4Copper: Color { Color(red: 0.88, green: 0.52, blue: 0.28) }
    private var w4BlueprintBg: Color { Color(red: 0.06, green: 0.13, blue: 0.22) }
    private var w4BlueprintLine: Color { Color(red: 0.36, green: 0.68, blue: 0.94) }
    private var w4Cardinals: [(deg: Int, label: String)] { [(0, "N"), (90, "E"), (180, "S"), (270, "W")] }
    private var w4ParchmentGrad: LinearGradient {
        LinearGradient(
            colors: [Color(red: 0.96, green: 0.92, blue: 0.82), Color(red: 0.88, green: 0.82, blue: 0.69)],
            startPoint: .topLeading,
            endPoint: .bottomTrailing
        )
    }

    private func w4StepBtn(_ title: String, action: @escaping () -> Void) -> some View {
        Button(action: action) {
            Text(title)
                .font(.system(size: 11.5, weight: .bold, design: .monospaced))
                .foregroundColor(.white)
                .frame(maxWidth: .infinity)
                .padding(.vertical, 7)
                .background(Color.white.opacity(0.11))
                .overlay(RoundedRectangle(cornerRadius: 7).stroke(w4Brass.opacity(0.32), lineWidth: 1))
                .clipShape(RoundedRectangle(cornerRadius: 7))
        }
    }

    private func w4CombineCard(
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
        return modalCard(title: title, maxWidth: 400) {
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
                                    : (holdingCompanion ? w4Gold : w4Brass.opacity(0.35)),
                                lineWidth: holdingCompanion && !isCombined ? 2.2 : 1.3
                            )
                    )

                VStack(spacing: 8) {
                    if let stamp = stampLine, !stamp.isEmpty {
                        Text(stamp)
                            .font(.system(size: 9.5, weight: .black, design: .monospaced))
                            .tracking(0.8)
                            .foregroundColor(w4Gold)
                            .padding(.horizontal, 9)
                            .padding(.vertical, 3)
                            .background(Color.black.opacity(0.45))
                            .overlay(Capsule().stroke(w4Brass.opacity(0.5), lineWidth: 1))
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
                            .foregroundColor(isCombined ? .green : w4Gold)
                            .frame(height: 92)
                    }

                    Text(isCombined ? store.L(statusReadyEN, statusReadyZH) : store.L(statusPendingEN, statusPendingZH))
                        .font(.system(size: 11.5, weight: .bold))
                        .foregroundColor(isCombined ? .green : .white.opacity(0.80))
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
            .foregroundColor(holdingCompanion && !isCombined ? w4Gold : .white.opacity(0.74))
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
    // MARK: - ROOM 29: THE IRON HORSE CAB (4 Modals)
    // =========================================================================

    // MARK: - W4.1 Room 29: Cobalt-Glazed Tin Plate + Forged Coal Tongs Combine
    var inspectTinPlateModal: some View {
        let isGripped = store.flags.contains("r29_plate_gripped") || store.inv.contains("tongsWithPlate")
        let holdingTongs = store.selectedItem == "brassTongs" || store.selectedItem == "tinPlate"

        return w4CombineCard(
            title: "🔥 \(store.L("Cobalt-Glazed Tin Plate", "钴釉铁片铭牌"))",
            baseAsset: "prop_tin_plate",
            combinedAsset: "prop_tongs_plate",
            baseSymbol: "rectangle.inset.filled",
            combinedSymbol: "flame.fill",
            isCombined: isGripped,
            holdingCompanion: holdingTongs,
            stampLine: store.L("COBALT-GLAZE TALLY — LEGIBLE AT 400°F", "钴釉铭牌 — 400°F 灼烧显影"),
            statusReadyEN: "FORGED TONGS GRIPPING PLATE — SAFE FOR FIREBOX COALS",
            statusReadyZH: "锻铁火钳已夹稳铁片 — 可安全伸入煤炉灼烧",
            statusPendingEN: "Pale cobalt glaze obscures etched workshop markings (Baldwin 1924)",
            statusPendingZH: "苍白钴釉遮盖了蚀刻刻度（鲍德温机车厂 1924）",
            hintHoldingEN: "✋ Holding Forged Coal Tongs — tap above to clamp the tin plate safely!",
            hintHoldingZH: "✋ 已拿起锻铁火钳 — 点击上方铁片夹紧固定！",
            hintNeedEN: "Select Forged Coal Tongs from the toolbox first, then tap the tin plate above.",
            hintNeedZH: "请先从右侧工具箱选中「锻铁火钳」，再点击上方铁片夹持。",
            buttonEN: "Clamp with Tongs",
            buttonZH: "用火钳夹持",
            onCombine: { store.handleAction("r29_combinePlate") }
        )
    }

    // MARK: - W4.2 Room 29: Baldwin 1924 Locomotive Indicator Card & Tunnel Rule
    var r29IndicatorCardModal: some View {
        let matrixRows: [(psi: Int, notches: [String])] = [
            (240, ["N3", "N5", "N8", "N1"]),
            (215, ["N2", "N4", "N7", "N6"]),
            (190, ["N1", "N3", "N5", "N8"]),
            (165, ["N4", "N6", "N2", "N3"])
        ]
        let strokeHeaders = ["1/4", "1/2", "3/4", "Full"]

        return modalCard(title: "📈 \(store.L("Baldwin Indicator Card", "鲍德温蒸汽示功图"))", maxWidth: 470) {
            // Riveted Brass Tunnel Siding Rule Plaque
            VStack(spacing: 4) {
                Text("BALDWIN LOCOMOTIVE WORKS · PACIFIC 4-6-2")
                    .font(.system(size: 9.5, weight: .heavy, design: .monospaced))
                    .tracking(1.1)
                    .foregroundColor(w4Brass)
                Text(store.L("REDLINE: 240 PSI  ·  PILOT DOME: 40 PSI", "红线警戒：240 PSI  ·  初始引燃压力：40 PSI"))
                    .font(.system(size: 11, weight: .bold, design: .monospaced))
                    .foregroundColor(Color(red: 1.0, green: 0.48, blue: 0.42))
                Text(store.L("TUNNEL SIDING HOLD: MAINTAIN 25 PSI BELOW REDLINE", "隧道避让线规程：维持低于红线 25 PSI"))
                    .font(.system(size: 12, weight: .black, design: .monospaced))
                    .foregroundColor(w4Gold)
            }
            .frame(maxWidth: .infinity)
            .padding(.vertical, 9)
            .padding(.horizontal, 10)
            .background(Color(red: 0.18, green: 0.12, blue: 0.08))
            .overlay(RoundedRectangle(cornerRadius: 9).stroke(w4Brass.opacity(0.65), lineWidth: 1.4))
            .clipShape(RoundedRectangle(cornerRadius: 9))

            // Blueprint Indicator Curve Plot (Pressure vs Piston Stroke)
            VStack(spacing: 6) {
                HStack {
                    Text(store.L("CYLINDER PRESSURE vs. PISTON STROKE", "气缸压力 × 活塞冲程示功曲线"))
                        .font(.system(size: 9.5, weight: .heavy, design: .monospaced))
                        .foregroundColor(w4BlueprintLine)
                    Spacer()
                    Text("NOTCHES 1–8")
                        .font(.system(size: 9, weight: .bold, design: .monospaced))
                        .foregroundColor(.white.opacity(0.65))
                }

                GeometryReader { geo in
                    let lx: CGFloat = 46
                    let rx = geo.size.width - 14
                    let topY: CGFloat = 14
                    let botY = geo.size.height - 20
                    let colCount = 4
                    let rowCount = 4

                    ZStack {
                        // Horizontal Pressure Gridlines
                        ForEach(0..<rowCount, id: \.self) { r in
                            let y = topY + CGFloat(r) * (botY - topY) / CGFloat(rowCount - 1)
                            Path { p in
                                p.move(to: CGPoint(x: lx, y: y))
                                p.addLine(to: CGPoint(x: rx, y: y))
                            }
                            .stroke(r == 0 ? Color.red.opacity(0.55) : w4BlueprintLine.opacity(0.28), style: StrokeStyle(lineWidth: r == 0 ? 1.4 : 1, dash: [4, 3]))

                            Text("\(matrixRows[r].psi)")
                                .font(.system(size: 9.5, weight: .bold, design: .monospaced))
                                .foregroundColor(r == 0 ? Color(red: 1.0, green: 0.45, blue: 0.40) : .white.opacity(0.8))
                                .position(x: 22, y: y)
                        }

                        // Vertical Piston Stroke Gridlines
                        ForEach(0..<colCount, id: \.self) { c in
                            let x = lx + CGFloat(c) * (rx - lx) / CGFloat(colCount - 1)
                            Path { p in
                                p.move(to: CGPoint(x: x, y: topY))
                                p.addLine(to: CGPoint(x: x, y: botY))
                            }
                            .stroke(w4BlueprintLine.opacity(0.25), lineWidth: 1)

                            Text(strokeHeaders[c])
                                .font(.system(size: 9.5, weight: .heavy, design: .monospaced))
                                .foregroundColor(w4Gold)
                                .position(x: x, y: geo.size.height - 8)
                        }

                        // Authentic swept expansion curves across indicator card
                        ForEach(0..<rowCount, id: \.self) { r in
                            let y = topY + CGFloat(r) * (botY - topY) / CGFloat(rowCount - 1)
                            Path { p in
                                p.move(to: CGPoint(x: lx, y: y))
                                p.addCurve(
                                    to: CGPoint(x: rx, y: y + (r == 3 ? 0 : 12)),
                                    control1: CGPoint(x: lx + (rx - lx) * 0.35, y: y - 4),
                                    control2: CGPoint(x: lx + (rx - lx) * 0.70, y: y + 6)
                                )
                            }
                            .stroke(w4BlueprintLine.opacity(0.38), lineWidth: 1.4)
                        }

                        // Crisp Notch Intersection Nodes
                        ForEach(0..<rowCount, id: \.self) { r in
                            let y = topY + CGFloat(r) * (botY - topY) / CGFloat(rowCount - 1)
                            ForEach(0..<colCount, id: \.self) { c in
                                let x = lx + CGFloat(c) * (rx - lx) / CGFloat(colCount - 1)
                                Text(matrixRows[r].notches[c])
                                    .font(.system(size: 9.5, weight: .black, design: .monospaced))
                                    .foregroundColor(.black)
                                    .frame(width: 26, height: 18)
                                    .background(r == 0 ? Color(red: 1.0, green: 0.62, blue: 0.56) : w4Gold)
                                    .clipShape(RoundedRectangle(cornerRadius: 4))
                                    .position(x: x, y: y)
                            }
                        }
                    }
                }
                .frame(height: 148)
            }
            .padding(11)
            .background(w4BlueprintBg)
            .overlay(RoundedRectangle(cornerRadius: 10).stroke(w4BlueprintLine.opacity(0.55), lineWidth: 1.4))
            .clipShape(RoundedRectangle(cornerRadius: 10))

            Text(store.L("Cross-reference operating boiler pressure (PSI) against each exhaust piston stroke to read its brass throttle notch.", "按目标锅炉工作压力（PSI）所在行，对照各个活塞冲程纵列读取对应节气门刻度档位。"))
                .font(.system(size: 11.5))
                .foregroundColor(.white.opacity(0.75))
                .multilineTextAlignment(.center)

            primaryButton(store.L("Put Down Chart", "收起示功图")) { store.closeOverlay() }
        }
    }

    // MARK: - W4.3 Room 29: 5-Valve Boiler Steam Manifold
    var r29BoilerManifoldModal: some View {
        let plateRevealed = store.flags.contains("r29_plate_heated") || store.flags.contains("r29_boiler_ok")

        let specs: [(code: String, delta: Int, isBleed: Bool, hiddenUntilHeat: Bool)] = [
            ("A", 95, false, false),
            ("B", 70, false, false),
            ("C", 65, false, true),
            ("D", 45, false, true),
            ("E", -30, true, false)
        ]

        let currentPSI: Int = {
            var total = 40
            for i in 0..<specs.count {
                if i < store.r29Valves.count && store.r29Valves[i] {
                    total += specs[i].delta
                }
            }
            return total
        }()
        let clampedPSI = max(0, min(260, currentPSI))
        let needleAngle = -130.0 + (Double(clampedPSI) / 260.0) * 260.0
        let overRedline = currentPSI >= 240
        let solved = store.flags.contains("r29_boiler_ok")

        return modalCard(title: "⚙️ \(store.L("Boiler Steam Manifold", "锅炉五阀蒸汽歧管"))", maxWidth: 460) {
            // Circular Brass Bourdon Steam Dome Pressure Gauge
            HStack(spacing: 14) {
                ZStack {
                    Circle()
                        .fill(RadialGradient(colors: [Color(red: 0.96, green: 0.93, blue: 0.85), Color(red: 0.83, green: 0.78, blue: 0.67)], center: .center, startRadius: 6, endRadius: 56))
                        .overlay(Circle().stroke(LinearGradient(colors: [w4Gold, Color(red: 0.52, green: 0.36, blue: 0.14)], startPoint: .topLeading, endPoint: .bottomTrailing), lineWidth: 5))
                        .frame(width: 108, height: 108)

                    // Redline danger arc (240..260 PSI)
                    Circle()
                        .trim(from: 0.667, to: 0.722)
                        .stroke(Color.red.opacity(0.85), lineWidth: 6)
                        .rotationEffect(.degrees(140))
                        .frame(width: 88, height: 88)

                    // Gauge Ticks
                    ForEach(0..<14, id: \.self) { t in
                        let deg = -130.0 + Double(t) * 20.0
                        Rectangle()
                            .fill(t >= 12 ? Color.red : Color.black.opacity(0.75))
                            .frame(width: t % 2 == 0 ? 2 : 1, height: t % 2 == 0 ? 7 : 4)
                            .offset(y: -42)
                            .rotationEffect(.degrees(deg))
                    }

                    // Live Needle
                    Rectangle()
                        .fill(overRedline ? Color.red : Color(red: 0.14, green: 0.10, blue: 0.08))
                        .frame(width: 2.6, height: 36)
                        .offset(y: -16)
                        .rotationEffect(.degrees(needleAngle))
                        .animation(.spring(response: 0.3, dampingFraction: 0.7), value: currentPSI)

                    Circle().fill(w4Brass).frame(width: 10, height: 10)

                    Text("PSI")
                        .font(.system(size: 8.5, weight: .black, design: .monospaced))
                        .foregroundColor(.black.opacity(0.65))
                        .offset(y: 24)
                }

                VStack(alignment: .leading, spacing: 5) {
                    Text(store.L("STEAM DOME PRESSURE", "蒸汽穹顶实时表压"))
                        .font(.system(size: 9.5, weight: .heavy))
                        .tracking(1.0)
                        .foregroundColor(w4Brass)
                    Text("\(currentPSI) PSI")
                        .font(.system(size: 28, weight: .black, design: .monospaced))
                        .foregroundColor(solved ? .green : (overRedline ? Color(red: 1.0, green: 0.36, blue: 0.32) : w4Gold))
                    Text(store.L("Pilot Base: 40 PSI  ·  Redline: 240 PSI", "引燃底压：40 PSI  ·  红线：240 PSI"))
                        .font(.system(size: 10.5, weight: .bold, design: .monospaced))
                        .foregroundColor(.white.opacity(0.75))
                    if !plateRevealed {
                        Text(store.L("C & D tags blackened — reveal tally via heat", "C、D 阀铭牌被煤灰熏黑 — 需灼烧铁片显影"))
                            .font(.system(size: 10, weight: .semibold))
                            .foregroundColor(w4Copper)
                    }
                }
                Spacer()
            }
            .padding(11)
            .background(Color.white.opacity(0.05))
            .overlay(RoundedRectangle(cornerRadius: 10).stroke(solved ? Color.green : w4Brass.opacity(0.45), lineWidth: 1.3))
            .clipShape(RoundedRectangle(cornerRadius: 10))

            // 5 Brass Handwheel Valve Controls (A–E)
            HStack(spacing: 7) {
                ForEach(0..<specs.count, id: \.self) { i in
                    let sp = specs[i]
                    let isOpen = i < store.r29Valves.count ? store.r29Valves[i] : false
                    let showVal = !sp.hiddenUntilHeat || plateRevealed
                    let tagText = showVal ? (sp.delta > 0 ? "+\(sp.delta)" : "\(sp.delta)") : "???"
                    let accent: Color = sp.isBleed ? Color(red: 0.38, green: 0.80, blue: 0.98) : w4Gold

                    Button { store.r29ToggleValve(i) } label: {
                        VStack(spacing: 6) {
                            Text(sp.code)
                                .font(.system(size: 13, weight: .black, design: .monospaced))
                                .foregroundColor(isOpen ? .black : accent)

                            ZStack {
                                Circle()
                                    .stroke(isOpen ? Color.black.opacity(0.8) : accent.opacity(0.75), lineWidth: 3)
                                    .frame(width: 30, height: 30)
                                Image(systemName: "plus")
                                    .font(.system(size: 14, weight: .black))
                                    .foregroundColor(isOpen ? .black : accent)
                                    .rotationEffect(.degrees(isOpen ? 45 : 0))
                                    .animation(.easeInOut(duration: 0.2), value: isOpen)
                            }

                            Text(tagText)
                                .font(.system(size: 11, weight: .black, design: .monospaced))
                                .foregroundColor(isOpen ? .black : (showVal ? .white : Color.orange))

                            Text(isOpen ? store.L("OPEN", "开") : store.L("SHUT", "关"))
                                .font(.system(size: 9, weight: .heavy))
                                .foregroundColor(isOpen ? .black.opacity(0.8) : .white.opacity(0.55))
                        }
                        .frame(maxWidth: .infinity)
                        .padding(.vertical, 9)
                        .background(isOpen ? accent : Color.white.opacity(0.06))
                        .overlay(RoundedRectangle(cornerRadius: 9).stroke(isOpen ? accent : Color.white.opacity(0.18), lineWidth: 1.3))
                        .clipShape(RoundedRectangle(cornerRadius: 9))
                    }
                }
            }

            Text(store.L("Valves A–D feed steam supply; Valve E opens the relief bleed.", "A–D 为进气增压阀，E 为泄压放气阀。"))
                .font(.system(size: 11))
                .foregroundColor(.white.opacity(0.70))

            secondaryButton(store.L("Close", "关闭")) { store.closeOverlay() }
        }
    }

    // MARK: - W4.4 Room 29: Brass 8-Notch Locomotive Throttle Quadrant
    var r29ThrottleQuadrantModal: some View {
        let keyIn = store.flags.contains("r29_detent_in") || store.flags.contains("r29_throttle_ok")
        let lastNotch = store.r29ThrottleSeq.last ?? 1
        let armDeg = -56.0 + Double(max(1, min(8, lastNotch)) - 1) * 16.0

        return modalCard(title: "🚂 \(store.L("Brass 8-Notch Throttle Quadrant", "黄铜八档节气阀扇形架"))", maxWidth: 450) {
            if !keyIn {
                Text("⚠️ \(store.L("Detent pawl slot empty — seat the Brass Quadrant Detent Key first if locked.", "棘齿键槽为空 — 若手柄卡锁，请先插入「黄铜节气阀棘齿键」。"))")
                    .font(.system(size: 11, weight: .bold))
                    .foregroundColor(w4Gold)
                    .frame(maxWidth: .infinity)
                    .padding(8)
                    .background(Color.orange.opacity(0.14))
                    .overlay(RoundedRectangle(cornerRadius: 8).stroke(Color.orange.opacity(0.45), lineWidth: 1))
                    .clipShape(RoundedRectangle(cornerRadius: 8))
            }

            // Curved Serrated Quadrant Arc & Pivoting Lever Arm
            ZStack {
                RoundedRectangle(cornerRadius: 12)
                    .fill(LinearGradient(colors: [Color(red: 0.17, green: 0.13, blue: 0.09), Color(red: 0.09, green: 0.07, blue: 0.06)], startPoint: .top, endPoint: .bottom))
                    .overlay(RoundedRectangle(cornerRadius: 12).stroke(w4Brass.opacity(0.5), lineWidth: 1.4))

                ZStack {
                    Circle()
                        .trim(from: 0.58, to: 0.92)
                        .stroke(w4Brass.opacity(0.7), style: StrokeStyle(lineWidth: 9, dash: [4, 4]))
                        .frame(width: 176, height: 176)
                        .offset(y: 44)

                    // Lever Handle
                    VStack(spacing: 0) {
                        RoundedRectangle(cornerRadius: 4)
                            .fill(Color(red: 0.84, green: 0.24, blue: 0.18))
                            .frame(width: 16, height: 22)
                        Rectangle()
                            .fill(w4Gold)
                            .frame(width: 6, height: 66)
                    }
                    .offset(y: -44)
                    .rotationEffect(.degrees(armDeg))
                    .animation(.spring(response: 0.28, dampingFraction: 0.68), value: lastNotch)
                    .offset(y: 44)

                    Circle()
                        .fill(w4Brass)
                        .frame(width: 18, height: 18)
                        .overlay(Circle().stroke(Color.black, lineWidth: 2))
                        .offset(y: 44)
                }
                .clipped()
            }
            .frame(height: 112)

            // 4-Step Pulled Notch Tally
            HStack(spacing: 8) {
                ForEach(0..<4, id: \.self) { i in
                    let hasVal = i < store.r29ThrottleSeq.count
                    Text(hasVal ? "N\(store.r29ThrottleSeq[i])" : "—")
                        .font(.system(size: 14, weight: .black, design: .monospaced))
                        .foregroundColor(hasVal ? w4Gold : .white.opacity(0.35))
                        .frame(maxWidth: .infinity)
                        .padding(.vertical, 7)
                        .background(Color.white.opacity(0.06))
                        .overlay(RoundedRectangle(cornerRadius: 7).stroke(hasVal ? w4Gold : Color.white.opacity(0.15), lineWidth: 1.1))
                        .clipShape(RoundedRectangle(cornerRadius: 7))
                }
            }

            // 8 Tactile Brass Notch Buttons (2 rows of 4)
            VStack(spacing: 7) {
                ForEach(0..<2, id: \.self) { row in
                    HStack(spacing: 7) {
                        ForEach(1...4, id: \.self) { col in
                            let notch = row * 4 + col
                            let active = store.r29ThrottleSeq.last == notch
                            Button { store.r29PullThrottle(notch) } label: {
                                Text("\(store.L("Notch", "档")) \(notch)")
                                    .font(.system(size: 12.5, weight: .black, design: .monospaced))
                                    .foregroundColor(active ? .black : .white)
                                    .frame(maxWidth: .infinity)
                                    .padding(.vertical, 10)
                                    .background(active ? w4Gold : Color.white.opacity(0.09))
                                    .overlay(RoundedRectangle(cornerRadius: 8).stroke(w4Brass.opacity(0.55), lineWidth: 1.2))
                                    .clipShape(RoundedRectangle(cornerRadius: 8))
                            }
                        }
                    }
                }
            }

            HStack(spacing: 10) {
                secondaryButton(store.L("Reset", "重置")) {
                    store.r29ThrottleSeq = []
                    SoundManager.shared.playBrassClick()
                }
                secondaryButton(store.L("Close", "关闭")) { store.closeOverlay() }
            }
        }
    }

    // =========================================================================
    // MARK: - ROOM 30: THE AIRSHIP CONTROL CAR (3 Modals)
    // =========================================================================

    // MARK: - W4.5 Room 30: Zeppelin 5-Station Ballast Trim Rack
    var r30BallastRackModal: some View {
        let leverIn = store.flags.contains("r30_lever_in")
        let stations: [(code: String, posEN: String, posZH: String, massKg: Int, dumpTorque: Int)] = [
            ("B1", "+7m FWD", "+7m 前", 20, -140),
            ("B2", "+5m FWD", "+5m 前", 25, -125),
            ("B3", "+3m FWD", "+3m 前", 30, -90),
            ("B4", "−4m AFT", "−4m 后", 15, 60),
            ("B5", "−2m AFT", "−2m 后", 20, 40)
        ]

        let dumpDelta: Int = {
            var sum = 0
            for i in 0..<stations.count {
                if i < store.r30Ballast.count && store.r30Ballast[i] {
                    sum += stations[i].dumpTorque
                }
            }
            return sum
        }()
        let netTorque = 175 + dumpDelta
        let isLevel = (netTorque == 0)
        let pitchDeg = max(-18.0, min(18.0, Double(netTorque) * 0.08))

        return modalCard(title: "🎈 \(store.L("Zeppelin Ballast Trim Rack", "齐柏林压载水箱配平架"))", maxWidth: 465) {
            // Live Duralumin Clinometer & Pitch Horizon
            VStack(spacing: 6) {
                HStack {
                    Text(store.L("GONDOLA CLINOMETER", "吊舱纵倾仪"))
                        .font(.system(size: 9.5, weight: .heavy, design: .monospaced))
                        .foregroundColor(w4Steel)
                    Spacer()
                    Text(isLevel ? "0.0° · \(store.L("LEVEL TRIM", "水平配平"))" : "\(netTorque > 0 ? "+" : "")\(netTorque) kg·m")
                        .font(.system(size: 14, weight: .black, design: .monospaced))
                        .foregroundColor(isLevel ? .green : w4Gold)
                }

                ZStack {
                    RoundedRectangle(cornerRadius: 9)
                        .fill(w4BlueprintBg)
                        .overlay(RoundedRectangle(cornerRadius: 9).stroke(isLevel ? Color.green : w4Steel.opacity(0.45), lineWidth: 1.4))

                    // Reference Level Hairline
                    Path { p in
                        p.move(to: CGPoint(x: 16, y: 34))
                        p.addLine(to: CGPoint(x: 390, y: 34))
                    }
                    .stroke(Color.white.opacity(0.22), style: StrokeStyle(lineWidth: 1, dash: [4, 4]))

                    // Tilting Zeppelin Hull Silhouette
                    HStack(spacing: 4) {
                        Text(store.L("AFT", "艇尾"))
                            .font(.system(size: 8.5, weight: .black, design: .monospaced))
                            .foregroundColor(w4Steel.opacity(0.7))
                        Capsule()
                            .fill(LinearGradient(colors: [Color(white: 0.65), Color(white: 0.88), Color(white: 0.55)], startPoint: .top, endPoint: .bottom))
                            .frame(width: 190, height: 22)
                            .overlay(
                                Text("LZ-129")
                                    .font(.system(size: 9, weight: .black, design: .monospaced))
                                    .foregroundColor(.black.opacity(0.7))
                            )
                        Text(store.L("NOSE", "艇首"))
                            .font(.system(size: 8.5, weight: .black, design: .monospaced))
                            .foregroundColor(w4Gold)
                    }
                    .rotationEffect(.degrees(pitchDeg))
                    .animation(.spring(response: 0.32, dampingFraction: 0.7), value: netTorque)
                }
                .frame(height: 68)

                Text(store.L("Initial Nose-Down Imbalance: +175 kg·m  ·  Dumping FWD lifts nose (−), AFT drops nose (+)", "初始艇首下沉力矩：+175 kg·m  ·  排放前部压载水抬头(−)，排放后部低头(+)"))
                    .font(.system(size: 10, weight: .semibold))
                    .foregroundColor(.white.opacity(0.72))
                    .multilineTextAlignment(.center)
            }
            .padding(10)
            .background(Color.white.opacity(0.05))
            .clipShape(RoundedRectangle(cornerRadius: 10))

            if !leverIn {
                Text("⚠️ \(store.L("Station B3 spindle lacks a lever — fit the Duralumin Ballast Lever on the rack first.", "B3 阀门缺少拉柄 — 请先从海图桌拿取「硬铝压载水阀柄」装上。"))")
                    .font(.system(size: 10.5, weight: .bold))
                    .foregroundColor(Color(red: 1.0, green: 0.68, blue: 0.34))
                    .frame(maxWidth: .infinity)
                    .padding(7)
                    .background(Color.orange.opacity(0.14))
                    .overlay(RoundedRectangle(cornerRadius: 8).stroke(Color.orange.opacity(0.45), lineWidth: 1))
                    .clipShape(RoundedRectangle(cornerRadius: 8))
            }

            // 5 Water-Ballast Dump Toggle Stations (B1–B5)
            HStack(spacing: 6) {
                ForEach(0..<stations.count, id: \.self) { i in
                    let st = stations[i]
                    let dumped = i < store.r30Ballast.count ? store.r30Ballast[i] : false
                    let missingLever = (i == 2 && !leverIn)

                    Button { store.r30ToggleBallast(i) } label: {
                        VStack(spacing: 5) {
                            Text(st.code)
                                .font(.system(size: 12.5, weight: .black, design: .monospaced))
                                .foregroundColor(dumped ? .black : w4Gold)

                            // Water Tank Level Indicator
                            ZStack(alignment: .bottom) {
                                RoundedRectangle(cornerRadius: 4)
                                    .fill(Color.black.opacity(0.45))
                                    .frame(width: 26, height: 30)
                                if !dumped {
                                    RoundedRectangle(cornerRadius: 3)
                                        .fill(Color(red: 0.28, green: 0.68, blue: 0.94))
                                        .frame(width: 22, height: 22)
                                        .padding(.bottom, 2)
                                }
                            }

                            Text(store.L(st.posEN, st.posZH))
                                .font(.system(size: 9, weight: .bold, design: .monospaced))
                                .foregroundColor(dumped ? .black : .white)
                                .lineLimit(1)
                            Text("\(st.massKg) kg")
                                .font(.system(size: 9.5, weight: .black, design: .monospaced))
                                .foregroundColor(dumped ? .black.opacity(0.85) : w4Steel)
                            Text(missingLever ? "🔒" : (dumped ? store.L("DUMP", "已排") : store.L("FULL", "满载")))
                                .font(.system(size: 8.5, weight: .black))
                                .foregroundColor(dumped ? .black : (missingLever ? .orange : .white.opacity(0.65)))
                        }
                        .frame(maxWidth: .infinity)
                        .padding(.vertical, 8)
                        .background(dumped ? Color(red: 0.42, green: 0.86, blue: 0.98) : Color.white.opacity(0.06))
                        .overlay(RoundedRectangle(cornerRadius: 9).stroke(missingLever ? Color.orange : (dumped ? Color.cyan : Color.white.opacity(0.18)), lineWidth: 1.3))
                        .clipShape(RoundedRectangle(cornerRadius: 9))
                    }
                }
            }

            secondaryButton(store.L("Close", "关闭")) { store.closeOverlay() }
        }
    }

    // MARK: - W4.6 Room 30: Barograph Drum & 3-Leg Pressure Lock
    var r30BarographLockModal: some View {
        let legs: [(titleEN: String, titleZH: String, altM: Int)] = [
            ("LEG I", "第一航段", 600),
            ("LEG II", "第二航段", 1200),
            ("LEG III", "第三航段", 1700)
        ]

        return modalCard(title: "⏱ \(store.L("Barograph Pressure Lock", "气压记录鼓与舵机压力锁"))", maxWidth: 465) {
            // ISA Aneroid Lapse-Rate Formula Plaque
            VStack(spacing: 4) {
                Text("ISA ANEROID BAROMETRIC TABLE · ZEPPELIN 1936")
                    .font(.system(size: 9, weight: .heavy, design: .monospaced))
                    .foregroundColor(w4Brass)
                Text("QNH = 1016 hPa  ·  0–1000m: −12 hPa / 100m  ·  >1000m: −10 hPa / 100m")
                    .font(.system(size: 10.5, weight: .black, design: .monospaced))
                    .foregroundColor(w4Gold)
                    .multilineTextAlignment(.center)
            }
            .frame(maxWidth: .infinity)
            .padding(9)
            .background(Color.white.opacity(0.06))
            .overlay(RoundedRectangle(cornerRadius: 9).stroke(w4Brass.opacity(0.5), lineWidth: 1.2))
            .clipShape(RoundedRectangle(cornerRadius: 9))

            // Revolving Ink Barograph Altitude Trace Drum
            ZStack {
                RoundedRectangle(cornerRadius: 10)
                    .fill(w4ParchmentGrad)
                    .overlay(RoundedRectangle(cornerRadius: 10).stroke(w4Brass, lineWidth: 1.8))

                GeometryReader { geo in
                    let w = geo.size.width
                    let h = geo.size.height
                    let pts: [CGPoint] = [
                        CGPoint(x: 18, y: h - 14),
                        CGPoint(x: w * 0.24, y: h - 26),
                        CGPoint(x: w * 0.54, y: h - 46),
                        CGPoint(x: w * 0.84, y: 18)
                    ]
                    let gridFracs: [CGFloat] = [0.25, 0.55, 0.82]
                    ZStack {
                        // Altitude gridlines
                        ForEach(gridFracs, id: \.self) { frac in
                            Path { p in
                                p.move(to: CGPoint(x: 10, y: h * frac))
                                p.addLine(to: CGPoint(x: w - 10, y: h * frac))
                            }
                            .stroke(Color(red: 0.45, green: 0.34, blue: 0.22).opacity(0.25), lineWidth: 1)
                        }

                        // Violet Barograph Ink Trace
                        Path { p in
                            p.move(to: pts[0])
                            for pt in pts.dropFirst() {
                                p.addLine(to: pt)
                            }
                        }
                        .stroke(Color(red: 0.36, green: 0.14, blue: 0.56), lineWidth: 2.5)

                        // 3 Flight Leg Altitude Pin Markers
                        ForEach(0..<3, id: \.self) { i in
                            let pt = pts[i + 1]
                            Circle()
                                .fill(Color(red: 0.68, green: 0.14, blue: 0.16))
                                .frame(width: 8, height: 8)
                                .position(pt)
                            Text("\(legs[i].altM) m")
                                .font(.system(size: 10.5, weight: .black, design: .monospaced))
                                .foregroundColor(Color(red: 0.18, green: 0.12, blue: 0.08))
                                .padding(.horizontal, 5)
                                .padding(.vertical, 2)
                                .background(Color.white.opacity(0.8))
                                .clipShape(RoundedRectangle(cornerRadius: 4))
                                .position(x: pt.x, y: max(12, pt.y - 14))
                        }
                    }
                }
            }
            .frame(height: 82)

            // 3 Rotary hPa Pressure Drums
            HStack(spacing: 8) {
                ForEach(0..<3, id: \.self) { i in
                    let val = i < store.r30Pressures.count ? store.r30Pressures[i] : 900
                    VStack(spacing: 5) {
                        Text("\(store.L(legs[i].titleEN, legs[i].titleZH)) · \(legs[i].altM)m")
                            .font(.system(size: 10, weight: .heavy))
                            .foregroundColor(w4Brass)
                            .lineLimit(1)

                        Text("\(val)")
                            .font(.system(size: 22, weight: .black, design: .monospaced))
                            .foregroundColor(w4Gold)
                        Text("hPa")
                            .font(.system(size: 9, weight: .bold, design: .monospaced))
                            .foregroundColor(.white.opacity(0.6))

                        HStack(spacing: 4) {
                            w4StepBtn("−10") { store.r30StepPressure(index: i, delta: -10) }
                            w4StepBtn("+10") { store.r30StepPressure(index: i, delta: 10) }
                        }
                        HStack(spacing: 4) {
                            w4StepBtn("−1") { store.r30StepPressure(index: i, delta: -1) }
                            w4StepBtn("+1") { store.r30StepPressure(index: i, delta: 1) }
                        }
                    }
                    .frame(maxWidth: .infinity)
                    .padding(8)
                    .background(Color.white.opacity(0.05))
                    .overlay(RoundedRectangle(cornerRadius: 10).stroke(w4Brass.opacity(0.4), lineWidth: 1.2))
                    .clipShape(RoundedRectangle(cornerRadius: 10))
                }
            }

            secondaryButton(store.L("Close", "关闭")) { store.closeOverlay() }
        }
    }

    // MARK: - W4.7 Room 30: Rudder Clutch Gear Collar + Spoke Pin Combine
    var inspectRudderKeyModal: some View {
        let isForged = store.flags.contains("r30_rudder_forged") || store.inv.contains("rudderLockKey")
        let holdingPart = store.selectedItem == "spokePin" || store.selectedItem == "gearCollar"

        return w4CombineCard(
            title: "⚙️ \(store.L("Rudder Clutch Gear Collar", "方向舵离合齿圈"))",
            baseAsset: "prop_brass_gear",
            combinedAsset: "prop_rudder_key",
            baseSymbol: "gearshape.fill",
            combinedSymbol: "key.fill",
            isCombined: isForged,
            holdingCompanion: holdingPart,
            stampLine: "ZEPPELIN RUDDER HUB · TRANSVERSE BORE",
            statusReadyEN: "SPOKE PIN LOCKED — RUDDER CLUTCH KEY READY",
            statusReadyZH: "舵轮插销已锁穿 — 方向舵离合钥匙组装完毕",
            statusPendingEN: "Machined brass clutch collar — transverse spoke bore empty",
            statusPendingZH: "精铣黄铜离合齿圈 — 横向传力销孔尚空",
            hintHoldingEN: "✋ Holding companion piece — tap above to thread pin & forge Rudder Key!",
            hintHoldingZH: "✋ 已拿起配对零件 — 点击上方齿圈穿销组装方向舵钥匙！",
            hintNeedEN: "Select Brass Rudder Spoke Pin (or Gear Collar) from the toolbox first, then tap above.",
            hintNeedZH: "请先从右侧工具箱选中「黄铜舵轮插销」（或齿圈），再点击上方组装。",
            buttonEN: "Assemble Rudder Key",
            buttonZH: "穿销组装舵钥匙",
            onCombine: { store.handleAction("r30_combineRudderKey") }
        )
    }

    // =========================================================================
    // MARK: - ROOM 31: THE GRAND LINER BRIDGE (4 Modals)
    // =========================================================================

    // MARK: - W4.8 Room 31: 1926 Admiralty Signal Book & North Atlantic Chart
    var r31SignalBookModal: some View {
        let flags: [(code: String, name: String, style: String)] = [
            ("D", "Delta", "yby"),
            ("F", "Foxtrot", "wdiamond"),
            ("H", "Hotel", "wr"),
            ("S", "Sierra", "wbsq"),
            ("K", "Kilo", "yb"),
            ("P", "Papa", "bwsq")
        ]

        return modalCard(title: "📖 \(store.L("1926 Admiralty Signal Book", "1926 英国海军信号旗典与海图"))", maxWidth: 470) {
            // Drawn ICS Maritime Signal Flags Grid (2×3)
            VStack(spacing: 8) {
                HStack {
                    Text("INTERNATIONAL CODE OF SIGNALS · 1926")
                        .font(.system(size: 9.5, weight: .heavy, design: .serif))
                        .tracking(1.1)
                        .foregroundColor(Color(red: 0.34, green: 0.22, blue: 0.10))
                    Spacer()
                    Text("ADMIRALTY PLATE IV")
                        .font(.system(size: 9, weight: .black, design: .monospaced))
                        .foregroundColor(Color(red: 0.56, green: 0.14, blue: 0.14))
                }

                LazyVGrid(columns: [GridItem(.flexible(), spacing: 8), GridItem(.flexible(), spacing: 8), GridItem(.flexible(), spacing: 8)], spacing: 8) {
                    ForEach(flags, id: \.code) { fl in
                        HStack(spacing: 7) {
                            w4ICSFlagIcon(style: fl.style)
                                .frame(width: 36, height: 26)
                                .overlay(RoundedRectangle(cornerRadius: 2).stroke(Color.black.opacity(0.6), lineWidth: 1))
                            VStack(alignment: .leading, spacing: 1) {
                                Text(fl.code)
                                    .font(.system(size: 14, weight: .black, design: .serif))
                                    .foregroundColor(Color(red: 0.12, green: 0.08, blue: 0.05))
                                Text(fl.name)
                                    .font(.system(size: 9.5, weight: .bold))
                                    .foregroundColor(Color(red: 0.34, green: 0.24, blue: 0.14))
                            }
                            Spacer(minLength: 0)
                        }
                        .padding(6)
                        .background(Color.black.opacity(0.06))
                        .clipShape(RoundedRectangle(cornerRadius: 6))
                    }
                }

                // Engine-Order Pennant Legend
                HStack(spacing: 10) {
                    HStack(spacing: 5) {
                        w4PennantShape()
                            .fill(Color(red: 0.12, green: 0.56, blue: 0.24))
                            .frame(width: 24, height: 14)
                        Text(store.L("GREEN = AHEAD", "绿三角旗 = 前进 (AHEAD)"))
                            .font(.system(size: 10, weight: .black, design: .monospaced))
                            .foregroundColor(Color(red: 0.08, green: 0.36, blue: 0.14))
                    }
                    Spacer()
                    HStack(spacing: 5) {
                        w4PennantShape()
                            .fill(Color(red: 0.78, green: 0.14, blue: 0.16))
                            .frame(width: 24, height: 14)
                        Text(store.L("RED = ASTERN", "红三角旗 = 后退 (ASTERN)"))
                            .font(.system(size: 10, weight: .black, design: .monospaced))
                            .foregroundColor(Color(red: 0.62, green: 0.10, blue: 0.12))
                    }
                }
                .padding(.horizontal, 8)
                .padding(.vertical, 6)
                .background(Color.black.opacity(0.07))
                .clipShape(RoundedRectangle(cornerRadius: 6))

                Text("F = FULL   ·   H = HALF   ·   S = SLOW   ·   D = DEAD SLOW")
                    .font(.system(size: 10, weight: .heavy, design: .monospaced))
                    .foregroundColor(Color(red: 0.20, green: 0.14, blue: 0.09))
            }
            .padding(12)
            .background(w4ParchmentGrad)
            .overlay(RoundedRectangle(cornerRadius: 10).stroke(w4Brass, lineWidth: 2))
            .clipShape(RoundedRectangle(cornerRadius: 10))

            // North Atlantic Navigation Chart Strip
            VStack(alignment: .leading, spacing: 4) {
                Text(store.L("NORTH ATLANTIC CHART · PARALLEL RULER PLOT", "北大西洋海图 · 平行尺航线标注"))
                    .font(.system(size: 9.5, weight: .heavy, design: .monospaced))
                    .foregroundColor(w4BlueprintLine)
                Text("TRUE COURSE (TC) = 247°   ·   VARIATION (1928) = 14° W")
                    .font(.system(size: 12, weight: .black, design: .monospaced))
                    .foregroundColor(w4Gold)
                Text("TVMDC: TRUE → VAR → MAG → DEV → COMPASS  (WEST ADD · EAST SUBTRACT)")
                    .font(.system(size: 9.5, weight: .bold, design: .monospaced))
                    .foregroundColor(.white.opacity(0.78))
            }
            .frame(maxWidth: .infinity, alignment: .leading)
            .padding(10)
            .background(w4BlueprintBg)
            .overlay(RoundedRectangle(cornerRadius: 9).stroke(w4BlueprintLine.opacity(0.5), lineWidth: 1.2))
            .clipShape(RoundedRectangle(cornerRadius: 9))

            primaryButton(store.L("Close Signal Book", "合上信号旗典")) { store.closeOverlay() }
        }
    }

    private func w4ICSFlagIcon(style: String) -> some View {
        GeometryReader { geo in
            let w = geo.size.width
            let h = geo.size.height
            ZStack {
                switch style {
                case "wr": // Hotel: White left, Red right
                    HStack(spacing: 0) {
                        Color.white
                        Color(red: 0.82, green: 0.12, blue: 0.14)
                    }
                case "wdiamond": // Foxtrot: White with Red diamond
                    Color.white
                    Path { p in
                        p.move(to: CGPoint(x: w / 2, y: 2))
                        p.addLine(to: CGPoint(x: w - 3, y: h / 2))
                        p.addLine(to: CGPoint(x: w / 2, y: h - 2))
                        p.addLine(to: CGPoint(x: 3, y: h / 2))
                        p.closeSubpath()
                    }
                    .fill(Color(red: 0.82, green: 0.12, blue: 0.14))
                case "yby": // Delta: Yellow-Blue-Yellow horizontal stripes
                    VStack(spacing: 0) {
                        Color(red: 0.96, green: 0.82, blue: 0.14).frame(height: h * 0.25)
                        Color(red: 0.12, green: 0.30, blue: 0.72).frame(height: h * 0.50)
                        Color(red: 0.96, green: 0.82, blue: 0.14).frame(height: h * 0.25)
                    }
                case "wbsq": // Sierra: White with Blue center square
                    Color.white
                    Rectangle()
                        .fill(Color(red: 0.12, green: 0.30, blue: 0.72))
                        .frame(width: w * 0.44, height: h * 0.48)
                case "yb": // Kilo: Yellow left, Blue right
                    HStack(spacing: 0) {
                        Color(red: 0.96, green: 0.82, blue: 0.14)
                        Color(red: 0.12, green: 0.30, blue: 0.72)
                    }
                default: // Papa: Blue with White center square
                    Color(red: 0.12, green: 0.30, blue: 0.72)
                    Rectangle()
                        .fill(Color.white)
                        .frame(width: w * 0.44, height: h * 0.48)
                }
            }
        }
    }

    private func w4PennantShape() -> Path {
        Path { p in
            p.move(to: CGPoint(x: 0, y: 0))
            p.addLine(to: CGPoint(x: 24, y: 7))
            p.addLine(to: CGPoint(x: 0, y: 14))
            p.closeSubpath()
        }
    }

    // MARK: - W4.9 Room 31: Chadburn Brass Engine-Order Telegraph
    var r31TelegraphModal: some View {
        let aheadCmds: [(cmd: String, en: String, zh: String, deg: Double)] = [
            ("FULL AHEAD", "FULL AHEAD", "全速前进", -72),
            ("HALF AHEAD", "HALF AHEAD", "半速前进", -52),
            ("SLOW AHEAD", "SLOW AHEAD", "慢速前进", -32),
            ("DEAD SLOW AHEAD", "DEAD SLOW AHEAD", "微速前进", -14)
        ]
        let asternCmds: [(cmd: String, en: String, zh: String, deg: Double)] = [
            ("FULL ASTERN", "FULL ASTERN", "全速倒车", 72),
            ("HALF ASTERN", "HALF ASTERN", "半速倒车", 52),
            ("SLOW ASTERN", "SLOW ASTERN", "慢速倒车", 32),
            ("DEAD SLOW ASTERN", "DEAD SLOW ASTERN", "微速倒车", 14)
        ]

        let lastCmd = store.r31TelegraphSeq.last ?? "STOP"
        let leverDeg: Double = {
            if let m = aheadCmds.first(where: { $0.cmd == lastCmd }) { return m.deg }
            if let m = asternCmds.first(where: { $0.cmd == lastCmd }) { return m.deg }
            return 0
        }()

        return modalCard(title: "🔔 \(store.L("Chadburn Engine-Order Telegraph", "查德伯恩黄铜车钟传令器"))", maxWidth: 465) {
            // Semicircular Brass Telegraph Face & Animated Handle
            ZStack {
                RoundedRectangle(cornerRadius: 12)
                    .fill(Color(red: 0.10, green: 0.09, blue: 0.08))
                    .overlay(RoundedRectangle(cornerRadius: 12).stroke(w4Brass.opacity(0.55), lineWidth: 1.6))

                ZStack {
                    // Ahead green sector (left) & Astern red sector (right)
                    Circle()
                        .trim(from: 0.50, to: 0.72)
                        .stroke(Color(red: 0.18, green: 0.68, blue: 0.36), lineWidth: 12)
                        .frame(width: 144, height: 144)
                        .offset(y: 42)
                    Circle()
                        .trim(from: 0.78, to: 1.00)
                        .stroke(Color(red: 0.82, green: 0.20, blue: 0.22), lineWidth: 12)
                        .frame(width: 144, height: 144)
                        .offset(y: 42)
                    Circle()
                        .trim(from: 0.72, to: 0.78)
                        .stroke(w4Gold, lineWidth: 12)
                        .frame(width: 144, height: 144)
                        .offset(y: 42)

                    // Pivoting Brass Handle
                    VStack(spacing: 0) {
                        Capsule().fill(Color.black).frame(width: 18, height: 10)
                        Rectangle().fill(w4Gold).frame(width: 5, height: 58)
                    }
                    .offset(y: -34)
                    .rotationEffect(.degrees(leverDeg))
                    .animation(.spring(response: 0.28, dampingFraction: 0.66), value: lastCmd)
                    .offset(y: 42)

                    Circle().fill(w4Brass).frame(width: 16, height: 16).offset(y: 42)

                    Text(lastCmd)
                        .font(.system(size: 10.5, weight: .black, design: .monospaced))
                        .foregroundColor(w4Gold)
                        .offset(y: 12)
                }
                .clipped()
            }
            .frame(height: 104)

            // 4-Order Sequence Bar
            HStack(spacing: 5) {
                ForEach(0..<4, id: \.self) { i in
                    let entry = i < store.r31TelegraphSeq.count ? w4TelegraphShort(store.r31TelegraphSeq[i]) : "—"
                    Text("\(i + 1). \(entry)")
                        .font(.system(size: 10.5, weight: .black, design: .monospaced))
                        .foregroundColor(i < store.r31TelegraphSeq.count ? w4Gold : .white.opacity(0.35))
                        .frame(maxWidth: .infinity)
                        .padding(.vertical, 6)
                        .background(Color.white.opacity(0.06))
                        .clipShape(RoundedRectangle(cornerRadius: 6))
                }
            }

            // STOP Center Command + Twin AHEAD / ASTERN Columns
            Button { store.r31RingTelegraph("STOP") } label: {
                Text("⏹ STOP · \(store.L("ALL ENGINES STOP", "停车"))")
                    .font(.system(size: 11.5, weight: .black, design: .monospaced))
                    .foregroundColor(.black)
                    .frame(maxWidth: .infinity)
                    .padding(.vertical, 7)
                    .background(w4Gold)
                    .clipShape(RoundedRectangle(cornerRadius: 8))
            }

            HStack(spacing: 8) {
                VStack(spacing: 6) {
                    ForEach(aheadCmds, id: \.cmd) { item in
                        Button { store.r31RingTelegraph(item.cmd) } label: {
                            Text(store.L(item.en, item.zh))
                                .font(.system(size: 11, weight: .heavy, design: .monospaced))
                                .foregroundColor(.white)
                                .frame(maxWidth: .infinity)
                                .padding(.vertical, 8)
                                .background(Color(red: 0.10, green: 0.34, blue: 0.20))
                                .overlay(RoundedRectangle(cornerRadius: 7).stroke(Color.green.opacity(0.6), lineWidth: 1.1))
                                .clipShape(RoundedRectangle(cornerRadius: 7))
                        }
                    }
                }
                VStack(spacing: 6) {
                    ForEach(asternCmds, id: \.cmd) { item in
                        Button { store.r31RingTelegraph(item.cmd) } label: {
                            Text(store.L(item.en, item.zh))
                                .font(.system(size: 11, weight: .heavy, design: .monospaced))
                                .foregroundColor(.white)
                                .frame(maxWidth: .infinity)
                                .padding(.vertical, 8)
                                .background(Color(red: 0.38, green: 0.11, blue: 0.12))
                                .overlay(RoundedRectangle(cornerRadius: 7).stroke(Color.red.opacity(0.6), lineWidth: 1.1))
                                .clipShape(RoundedRectangle(cornerRadius: 7))
                        }
                    }
                }
            }

            HStack(spacing: 10) {
                secondaryButton(store.L("Reset", "重置")) {
                    store.r31TelegraphSeq = []
                    SoundManager.shared.playBrassClick()
                }
                secondaryButton(store.L("Close", "关闭")) { store.closeOverlay() }
            }
        }
    }

    private func w4TelegraphShort(_ cmd: String) -> String {
        switch cmd {
        case "FULL AHEAD": return "F·AHD"
        case "HALF AHEAD": return "H·AHD"
        case "SLOW AHEAD": return "S·AHD"
        case "DEAD SLOW AHEAD": return "DS·AHD"
        case "FULL ASTERN": return "F·AST"
        case "HALF ASTERN": return "H·AST"
        case "SLOW ASTERN": return "S·AST"
        case "DEAD SLOW ASTERN": return "DS·AST"
        default: return "STOP"
        }
    }

    // MARK: - W4.10 Room 31: Kelvin Soft-Iron Sphere + Brass Wingnut Combine
    var inspectKelvinBallModal: some View {
        let isBuilt = store.flags.contains("r31_kelvin_built") || store.inv.contains("assembledKelvinBall")
        let holdingPart = store.selectedItem == "brassWingnut" || store.selectedItem == "softIronBall"

        return w4CombineCard(
            title: "🧭 \(store.L("Kelvin Soft-Iron Sphere", "开尔文软铁校正球"))",
            baseAsset: "prop_kelvin_ball",
            combinedAsset: "prop_kelvin_mounted",
            baseSymbol: "circle.inset.filled",
            combinedSymbol: "safari.fill",
            isCombined: isBuilt,
            holdingCompanion: holdingPart,
            stampLine: "STARBOARD BINNACLE COMPENSATOR · 1928",
            statusReadyEN: "BRASS WINGNUT THREADED — KELVIN COMPENSATOR READY",
            statusReadyZH: "蝶形螺母已锁紧 — 磁差校正球装配就绪",
            statusPendingEN: "Soft-iron quadrantal sphere — threaded mounting stud bare",
            statusPendingZH: "软铁象限磁差校正球 — 底部螺柱尚缺紧固螺母",
            hintHoldingEN: "✋ Holding Brass Wingnut — tap above to thread onto the Kelvin sphere stud!",
            hintHoldingZH: "✋ 已拿起黄铜蝶形螺母 — 点击上方校正球旋紧固定！",
            hintNeedEN: "Select Brass Binnacle Wingnut from the toolbox first, then tap the sphere above.",
            hintNeedZH: "请先从右侧工具箱选中「黄铜罗经箱蝶形螺母」，再点击上方校正球组装。",
            buttonEN: "Thread Wingnut",
            buttonZH: "旋紧蝶形螺母",
            onCombine: { store.handleAction("r31_combineKelvin") }
        )
    }

    // MARK: - W4.11 Room 31: Brass Compass Binnacle Pelorus & Deviation Card
    var r31BinnacleDialModal: some View {
        let deg = ((store.r31PelorusDeg % 360) + 360) % 360
        let locked = (deg == 255)
        let devRows: [(mag: String, dev: String)] = [
            ("250° – 259°", "4° E"),
            ("260° – 270°", "6° E"),
            ("271° – 280°", "8° E")
        ]

        return modalCard(title: "🧭 \(store.L("Binnacle Pelorus & Deviation Card", "罗经箱方位盘与自差表"))", maxWidth: 455) {
            // Riveted Brass Deviation Card
            VStack(spacing: 5) {
                Text("BINNACLE DEVIATION CARD · TRUE → VAR → MAG → DEV → COMPASS")
                    .font(.system(size: 9, weight: .heavy, design: .monospaced))
                    .foregroundColor(w4Brass)
                HStack(spacing: 6) {
                    ForEach(devRows, id: \.mag) { r in
                        VStack(spacing: 2) {
                            Text("MAG \(r.mag)")
                                .font(.system(size: 9.5, weight: .bold, design: .monospaced))
                                .foregroundColor(.white.opacity(0.75))
                            Text("DEV \(r.dev)")
                                .font(.system(size: 12, weight: .black, design: .monospaced))
                                .foregroundColor(w4Gold)
                        }
                        .frame(maxWidth: .infinity)
                        .padding(.vertical, 6)
                        .background(Color.white.opacity(0.06))
                        .overlay(RoundedRectangle(cornerRadius: 7).stroke(w4Brass.opacity(0.35), lineWidth: 1))
                        .clipShape(RoundedRectangle(cornerRadius: 7))
                    }
                }
                Text(store.L("West = Add (+)   ·   East = Subtract (−)", "西差加 (+)   ·   东差减 (−)"))
                    .font(.system(size: 10, weight: .bold, design: .monospaced))
                    .foregroundColor(w4BlueprintLine)
            }

            // 360° Rotating Pelorus Compass Ring
            ZStack {
                Circle()
                    .fill(RadialGradient(colors: [Color(red: 0.14, green: 0.16, blue: 0.19), Color(red: 0.05, green: 0.07, blue: 0.09)], center: .center, startRadius: 10, endRadius: 82))
                    .overlay(Circle().stroke(LinearGradient(colors: [w4Gold, Color(red: 0.48, green: 0.34, blue: 0.12)], startPoint: .topLeading, endPoint: .bottomTrailing), lineWidth: 6))
                    .frame(width: 160, height: 160)

                // Rotating Compass Rose
                ZStack {
                    ForEach(0..<36, id: \.self) { t in
                        let a = Double(t) * 10.0
                        Rectangle()
                            .fill(t % 9 == 0 ? w4Gold : Color.white.opacity(0.45))
                            .frame(width: t % 3 == 0 ? 2 : 1, height: t % 3 == 0 ? 10 : 5)
                            .offset(y: -66)
                            .rotationEffect(.degrees(a))
                    }
                    ForEach(w4Cardinals, id: \.deg) { card in
                        Text(card.label)
                            .font(.system(size: 12, weight: .black, design: .serif))
                            .foregroundColor(card.deg == 0 ? Color(red: 1.0, green: 0.36, blue: 0.32) : w4Gold)
                            .offset(y: -50)
                            .rotationEffect(.degrees(Double(card.deg)))
                    }
                }
                .rotationEffect(.degrees(-Double(deg)))
                .animation(.easeOut(duration: 0.18), value: deg)

                // Fixed Top Lubber Line Marker
                Text("▼")
                    .font(.system(size: 13, weight: .black))
                    .foregroundColor(locked ? .green : Color(red: 1.0, green: 0.36, blue: 0.30))
                    .offset(y: -74)

                VStack(spacing: 1) {
                    Text(store.L("PELORUS", "方位圈"))
                        .font(.system(size: 8.5, weight: .bold, design: .monospaced))
                        .foregroundColor(.white.opacity(0.6))
                    Text(String(format: "%03d°", deg))
                        .font(.system(size: 24, weight: .black, design: .monospaced))
                        .foregroundColor(locked ? .green : .white)
                }
            }
            .frame(height: 168)

            // Fine & Coarse Azimuth Steppers
            HStack(spacing: 5) {
                w4StepBtn("−15°") { store.r31StepPelorus(-15) }
                w4StepBtn("−5°") { store.r31StepPelorus(-5) }
                w4StepBtn("−1°") { store.r31StepPelorus(-1) }
                w4StepBtn("+1°") { store.r31StepPelorus(1) }
                w4StepBtn("+5°") { store.r31StepPelorus(5) }
                w4StepBtn("+15°") { store.r31StepPelorus(15) }
            }

            secondaryButton(store.L("Close", "关闭")) { store.closeOverlay() }
        }
    }

    // =========================================================================
    // MARK: - ROOM 32: THE ART-DECO BROADCAST BOOTH (2 Modals)
    // =========================================================================

    // MARK: - W4.12 Room 32: Magnetic Acetate Tape Reversal & 45° Foil Splicer
    var inspectTapeSpliceModal: some View {
        let isSpliced = store.flags.contains("r32_tape_spliced") || store.inv.contains("splicedTape")
        let flipped = store.r32TapeFlipped || isSpliced
        let holdingFoil = store.selectedItem == "splicingFoil" || store.selectedItem == "tornTape"

        return modalCard(title: "🎞️ \(store.L("45° Brass Tape Splicing Block", "45° 黄铜磁带接驳台"))", maxWidth: 460) {
            // Playback Travel Direction Header
            HStack {
                Text(store.L("PLAYBACK HEAD TRAVEL", "磁头走带方向"))
                    .font(.system(size: 9.5, weight: .heavy, design: .monospaced))
                    .foregroundColor(w4Brass)
                Spacer()
                Text("HEAD-IN  ►  ►  ►")
                    .font(.system(size: 11, weight: .black, design: .monospaced))
                    .foregroundColor(Color(red: 0.40, green: 0.92, blue: 0.62))
            }
            .padding(.horizontal, 10)
            .padding(.vertical, 6)
            .background(Color.white.opacity(0.05))
            .clipShape(RoundedRectangle(cornerRadius: 7))

            // Visual Oxide Acetate Tape Strip on 45° Guillotine Block
            ZStack {
                RoundedRectangle(cornerRadius: 12)
                    .fill(LinearGradient(colors: [Color(red: 0.24, green: 0.19, blue: 0.13), Color(red: 0.14, green: 0.11, blue: 0.08)], startPoint: .top, endPoint: .bottom))
                    .overlay(
                        RoundedRectangle(cornerRadius: 12)
                            .stroke(
                                isSpliced ? Color.green : (flipped && holdingFoil ? w4Gold : w4Brass.opacity(0.55)),
                                lineWidth: flipped && holdingFoil && !isSpliced ? 2.2 : 1.4
                            )
                    )

                VStack(spacing: 10) {
                    // Magnetic Oxide Tape Ribbon
                    ZStack {
                        HStack(spacing: isSpliced ? 0 : 12) {
                            RoundedRectangle(cornerRadius: 3)
                                .fill(Color(red: 0.22, green: 0.12, blue: 0.07))
                                .frame(height: 46)
                                .overlay(RoundedRectangle(cornerRadius: 3).stroke(Color(red: 0.65, green: 0.44, blue: 0.24).opacity(0.5), lineWidth: 1))
                            RoundedRectangle(cornerRadius: 3)
                                .fill(Color(red: 0.22, green: 0.12, blue: 0.07))
                                .frame(height: 46)
                                .overlay(RoundedRectangle(cornerRadius: 3).stroke(Color(red: 0.65, green: 0.44, blue: 0.24).opacity(0.5), lineWidth: 1))
                        }

                        // 45° Diagonal Guillotine Seam or Gleaming Aluminum Foil Patch
                        Rectangle()
                            .fill(isSpliced ? Color(white: 0.86) : Color.black.opacity(0.85))
                            .frame(width: isSpliced ? 22 : 3, height: 54)
                            .rotationEffect(.degrees(28))
                            .shadow(color: isSpliced ? Color.white.opacity(0.4) : .clear, radius: 4)

                        // Leader Cue Bursts & Direction Stamp
                        HStack {
                            Text(flipped ? "9 · 8 · 5" : "5 · 8 · 9")
                                .font(.system(size: 19, weight: .black, design: .monospaced))
                                .foregroundColor(flipped ? Color(red: 0.46, green: 0.96, blue: 0.68) : Color(red: 1.0, green: 0.48, blue: 0.42))
                            Spacer()
                            Text(flipped ? "► HEAD-IN" : "◄ TAIL-OUT")
                                .font(.system(size: 12, weight: .black, design: .monospaced))
                                .foregroundColor(flipped ? .black : .white)
                                .padding(.horizontal, 8)
                                .padding(.vertical, 4)
                                .background(flipped ? Color.green : Color(red: 0.80, green: 0.16, blue: 0.18))
                                .clipShape(Capsule())
                        }
                        .padding(.horizontal, 14)
                    }
                    .padding(.horizontal, 12)

                    Text(
                        isSpliced
                            ? store.L("✓ 45° ALUMINUM FOIL BONDED — MASTER TAPE READY FOR REEL DECK", "✓ 45° 铝箔接驳完成 — 母带已就绪，可装入盘式录音机")
                            : (flipped
                                ? store.L("Leader oriented HEAD-IN — ready for Aluminum Splicing Foil", "引带已翻转为正向（HEAD-IN）— 可贴合铝箔接驳条")
                                : store.L("Snapped acetate strip is wound TAIL-OUT (backward) — flip end-for-end first!", "断裂醋酸磁带当前为倒卷（TAIL-OUT）方向 — 请先首尾翻转！"))
                    )
                    .font(.system(size: 11, weight: .bold))
                    .foregroundColor(isSpliced ? .green : (flipped ? w4Gold : Color(red: 1.0, green: 0.60, blue: 0.46)))
                    .multilineTextAlignment(.center)
                }
                .padding(.vertical, 14)
            }
            .frame(height: 128)
            .onTapGesture { store.handleAction("r32_combineTape") }

            HStack(spacing: 8) {
                if !isSpliced {
                    Button { store.r32FlipTape() } label: {
                        Text(flipped ? "✓ \(store.L("Head-In Set", "已翻转正向"))" : "⇄ \(store.L("Flip Head-In", "首尾翻转磁带"))")
                            .font(.system(size: 12, weight: .heavy))
                            .foregroundColor(flipped ? .black : .white)
                            .frame(maxWidth: .infinity)
                            .padding(.vertical, 10)
                            .background(flipped ? Color.green.opacity(0.85) : Color(red: 0.22, green: 0.34, blue: 0.52))
                            .overlay(RoundedRectangle(cornerRadius: 9).stroke(Color.white.opacity(0.25), lineWidth: 1))
                            .clipShape(RoundedRectangle(cornerRadius: 9))
                    }

                    primaryButton(
                        holdingFoil
                            ? "✋ \(store.L("Bond Foil Splice", "贴合铝箔接驳"))"
                            : store.L("Splice (Pick Foil)", "接驳（先选铝箔）")
                    ) {
                        store.handleAction("r32_combineTape")
                    }
                }
                secondaryButton(store.L("Close", "关闭")) { store.closeOverlay() }
            }
        }
    }

    // MARK: - W4.13 Room 32: Art-Deco AM Superheterodyne Broadcast Console
    var r32SuperhetConsoleModal: some View {
        let isOffAir = store.flags.contains("r32_offair")
        let channels: [(code: String, en: String, zh: String, tint: Color)] = [
            ("f_RF", "Carrier RF", "载波频率", Color(red: 0.98, green: 0.78, blue: 0.34)),
            ("f_LO", "Local Osc", "本振频率", Color(red: 0.44, green: 0.86, blue: 0.98)),
            ("f_IMG", "Image Rej", "镜像抑制", Color(red: 0.96, green: 0.52, blue: 0.36))
        ]

        return modalCard(title: "📻 \(store.L("Art-Deco Superheterodyne Console", "装饰艺术超外差调谐控制台"))", maxWidth: 465) {
            // ON-AIR Status Bar + FCC Superheterodyne Formula Plate
            HStack(spacing: 10) {
                Text(isOffAir ? "● STUDIO CLEAR" : "● ON-AIR LOCKED")
                    .font(.system(size: 11, weight: .black, design: .monospaced))
                    .foregroundColor(isOffAir ? .black : .white)
                    .padding(.horizontal, 10)
                    .padding(.vertical, 6)
                    .background(isOffAir ? Color.green : Color(red: 0.84, green: 0.14, blue: 0.16))
                    .clipShape(Capsule())
                    .shadow(color: isOffAir ? .green.opacity(0.6) : .red.opacity(0.7), radius: 6)

                Spacer()

                VStack(alignment: .trailing, spacing: 2) {
                    Text("IF CRYSTAL = 455 kHz")
                        .font(.system(size: 10, weight: .black, design: .monospaced))
                        .foregroundColor(w4Gold)
                    Text("f_LO = f_RF + f_IF  |  f_IMG = f_LO + f_IF")
                        .font(.system(size: 9.5, weight: .bold, design: .monospaced))
                        .foregroundColor(.white.opacity(0.75))
                }
            }
            .padding(10)
            .background(Color.white.opacity(0.05))
            .overlay(RoundedRectangle(cornerRadius: 9).stroke(w4Brass.opacity(0.45), lineWidth: 1.2))
            .clipShape(RoundedRectangle(cornerRadius: 9))

            // 3 Bakelite Superheterodyne Tuning Capacitors
            VStack(spacing: 8) {
                ForEach(0..<3, id: \.self) { i in
                    let freq = i < store.r32TuneFreqs.count ? store.r32TuneFreqs[i] : 1000
                    let frac = max(0.0, min(1.0, CGFloat(freq - 500) / 1600.0))
                    let ch = channels[i]

                    VStack(spacing: 6) {
                        HStack {
                            Text("\(ch.code) · \(store.L(ch.en, ch.zh))")
                                .font(.system(size: 11, weight: .heavy, design: .monospaced))
                                .foregroundColor(ch.tint)
                            Spacer()
                            Text("\(freq) kHz")
                                .font(.system(size: 17, weight: .black, design: .monospaced))
                                .foregroundColor(.white)
                        }

                        // Illuminated Amber Art-Deco Vernier Scale Bar
                        GeometryReader { geo in
                            ZStack(alignment: .leading) {
                                RoundedRectangle(cornerRadius: 4)
                                    .fill(Color(red: 0.14, green: 0.10, blue: 0.06))
                                    .overlay(RoundedRectangle(cornerRadius: 4).stroke(w4Brass.opacity(0.4), lineWidth: 1))
                                HStack {
                                    ForEach(0..<17, id: \.self) { _ in
                                        Rectangle().fill(w4Gold.opacity(0.32)).frame(width: 1, height: 8)
                                        Spacer(minLength: 0)
                                    }
                                }
                                .padding(.horizontal, 6)

                                Rectangle()
                                    .fill(ch.tint)
                                    .frame(width: 4, height: 18)
                                    .shadow(color: ch.tint, radius: 4)
                                    .offset(x: max(4, min(geo.size.width - 8, geo.size.width * frac)))
                                    .animation(.easeOut(duration: 0.14), value: freq)
                            }
                        }
                        .frame(height: 18)

                        HStack(spacing: 6) {
                            w4StepBtn("−50") { store.r32StepTune(index: i, delta: -50) }
                            w4StepBtn("−5") { store.r32StepTune(index: i, delta: -5) }
                            w4StepBtn("+5") { store.r32StepTune(index: i, delta: 5) }
                            w4StepBtn("+50") { store.r32StepTune(index: i, delta: 50) }
                        }
                    }
                    .padding(9)
                    .background(Color.white.opacity(0.04))
                    .overlay(RoundedRectangle(cornerRadius: 9).stroke(ch.tint.opacity(0.35), lineWidth: 1.1))
                    .clipShape(RoundedRectangle(cornerRadius: 9))
                }
            }

            secondaryButton(store.L("Close", "关闭")) { store.closeOverlay() }
        }
    }

    // =========================================================================
    // MARK: - ROOM 33: THE SUBTERRANEAN SIGNAL BOX (3 Modals)
    // =========================================================================

    // MARK: - W4.14 Room 33: Subway Interlocking Track Mimic Diagram
    var r33MimicBoardModal: some View {
        let faultsVisible = store.flags.contains("r33_relay_open")

        return modalCard(title: "🚇 \(store.L("Subway Track Mimic Board", "地下铁联锁轨道模拟屏"))", maxWidth: 480) {
            // Legend Bar
            HStack(spacing: 10) {
                HStack(spacing: 4) {
                    Circle().fill(Color.red).frame(width: 9, height: 9)
                    Text(store.L("Occupied / Sump / Bumper", "红灯占用/积水/尽头"))
                }
                Spacer()
                HStack(spacing: 4) {
                    Text("⚡")
                    Text(faultsVisible ? store.L("600V Short Active (C1, N4)", "600V 短路告警 (C1, N4)") : store.L("600V Relay Overlay Offline", "600V 故障层未联通"))
                        .foregroundColor(faultsVisible ? Color.yellow : .white.opacity(0.5))
                }
            }
            .font(.system(size: 10, weight: .bold))
            .foregroundColor(.white.opacity(0.85))
            .padding(.horizontal, 10)
            .padding(.vertical, 6)
            .background(Color.white.opacity(0.05))
            .clipShape(RoundedRectangle(cornerRadius: 8))

            // Drawn 3-Track Interlocking Schematic (North / Center / South)
            ZStack {
                RoundedRectangle(cornerRadius: 12)
                    .fill(Color(red: 0.05, green: 0.09, blue: 0.12))
                    .overlay(RoundedRectangle(cornerRadius: 12).stroke(w4Steel.opacity(0.45), lineWidth: 1.5))

                GeometryReader { geo in
                    let w = geo.size.width
                    let h = geo.size.height
                    let yN = h * 0.22
                    let yC = h * 0.52
                    let yS = h * 0.82
                    let xIn = w * 0.07
                    let x1 = w * 0.18 // L1 (North -> N: N2 red, R: South L2)
                    let x2 = w * 0.34 // L2 (South -> N: South L3, R: Crossover C1 600V)
                    let x3 = w * 0.52 // L3 (South -> N: S4 red, R: Center L4)
                    let x4 = w * 0.69 // L4 (Center -> N: Center L5, R: Rail N4 600V)
                    let x5 = w * 0.84 // L5 (Center -> N: Bumper red, R: Exit Siding OUT)
                    let xOut = w * 0.95

                    ZStack {
                        // Base Track Lines
                        Path { p in
                            // Portal IN -> L1 -> N2 occupied
                            p.move(to: CGPoint(x: xIn, y: yN))
                            p.addLine(to: CGPoint(x: x1 + 48, y: yN))
                            // L1 (R) diverge to South L2
                            p.move(to: CGPoint(x: x1, y: yN))
                            p.addLine(to: CGPoint(x: x2, y: yS))
                            // L2 (N) straight along South -> L3 -> S4 sump
                            p.move(to: CGPoint(x: x2, y: yS))
                            p.addLine(to: CGPoint(x: x3 + 52, y: yS))
                            // L2 (R) diverge up Crossover C1
                            p.move(to: CGPoint(x: x2, y: yS))
                            p.addLine(to: CGPoint(x: x2 + 46, y: yC))
                            // L3 (R) diverge up to Center L4
                            p.move(to: CGPoint(x: x3, y: yS))
                            p.addLine(to: CGPoint(x: x4, y: yC))
                            // L4 (N) straight along Center -> L5 -> Bumper
                            p.move(to: CGPoint(x: x4, y: yC))
                            p.addLine(to: CGPoint(x: xOut - 6, y: yC))
                            // L4 (R) diverge up to Rail N4
                            p.move(to: CGPoint(x: x4, y: yC))
                            p.addLine(to: CGPoint(x: x4 + 44, y: yN))
                            // L5 (R) diverge down to Exit Siding OUT
                            p.move(to: CGPoint(x: x5, y: yC))
                            p.addLine(to: CGPoint(x: xOut, y: yS))
                        }
                        .stroke(w4Steel.opacity(0.65), lineWidth: 3)

                        // IN & OUT Portals
                        Group {
                            Text("IN")
                                .font(.system(size: 9.5, weight: .black, design: .monospaced))
                                .foregroundColor(.black)
                                .padding(.horizontal, 5).padding(.vertical, 2)
                                .background(Color.green)
                                .clipShape(RoundedRectangle(cornerRadius: 4))
                                .position(x: xIn, y: yN)

                            Text("OUT")
                                .font(.system(size: 9.5, weight: .black, design: .monospaced))
                                .foregroundColor(.black)
                                .padding(.horizontal, 5).padding(.vertical, 2)
                                .background(Color.green)
                                .clipShape(RoundedRectangle(cornerRadius: 4))
                                .position(x: xOut - 4, y: yS)
                        }

                        // Red Occupancy Lamps & 600V Short-Circuit Fault Highlights
                        Group {
                            w4MimicHazardBadge(label: "N2", color: .red, icon: "●")
                                .position(x: x1 + 52, y: yN)
                            w4MimicHazardBadge(label: "S4", color: .red, icon: "●")
                                .position(x: x3 + 56, y: yS)
                            w4MimicHazardBadge(label: "BMP", color: .red, icon: "■")
                                .position(x: xOut - 6, y: yC)

                            w4MimicHazardBadge(
                                label: faultsVisible ? "C1 600V" : "C1",
                                color: faultsVisible ? Color.yellow : Color.gray.opacity(0.55),
                                icon: faultsVisible ? "⚡" : "○"
                            )
                            .position(x: x2 + 52, y: yC - 2)

                            w4MimicHazardBadge(
                                label: faultsVisible ? "N4 600V" : "N4",
                                color: faultsVisible ? Color.yellow : Color.gray.opacity(0.55),
                                icon: faultsVisible ? "⚡" : "○"
                            )
                            .position(x: x4 + 48, y: yN)
                        }

                        // 5 Interlocking Switch Nodes L1–L5
                        Group {
                            w4MimicSwitchNode(label: "L1", isRev: store.r33Levers.count > 0 ? store.r33Levers[0] : false)
                                .position(x: x1, y: yN)
                            w4MimicSwitchNode(label: "L2", isRev: store.r33Levers.count > 1 ? store.r33Levers[1] : false)
                                .position(x: x2, y: yS)
                            w4MimicSwitchNode(label: "L3", isRev: store.r33Levers.count > 2 ? store.r33Levers[2] : false)
                                .position(x: x3, y: yS)
                            w4MimicSwitchNode(label: "L4", isRev: store.r33Levers.count > 3 ? store.r33Levers[3] : false)
                                .position(x: x4, y: yC)
                            w4MimicSwitchNode(label: "L5", isRev: store.r33Levers.count > 4 ? store.r33Levers[4] : false)
                                .position(x: x5, y: yC)
                        }
                    }
                }
            }
            .frame(height: 178)

            Text(store.L("N = Straight (Normal)  ·  R = Diverge (Reverse). Trace a hazard-free route from IN to OUT avoiding red lamps and energized 600V faults.", "N = 直通（定位） · R = 分岔（反位）。从 IN 到 OUT 规划避开所有红灯占用与 600V 短路区段的唯一安全路径。"))
                .font(.system(size: 11))
                .foregroundColor(.white.opacity(0.76))
                .multilineTextAlignment(.center)

            primaryButton(store.L("Step Back", "收回视线")) { store.closeOverlay() }
        }
    }

    private func w4MimicSwitchNode(label: String, isRev: Bool) -> some View {
        VStack(spacing: 1) {
            Text(label)
                .font(.system(size: 9.5, weight: .black, design: .monospaced))
                .foregroundColor(.black)
            Text(isRev ? "R" : "N")
                .font(.system(size: 8.5, weight: .heavy, design: .monospaced))
                .foregroundColor(isRev ? Color(red: 0.45, green: 0.08, blue: 0.04) : Color(red: 0.05, green: 0.22, blue: 0.40))
        }
        .padding(.horizontal, 5)
        .padding(.vertical, 2)
        .background(isRev ? w4Gold : w4Steel)
        .overlay(RoundedRectangle(cornerRadius: 5).stroke(Color.black, lineWidth: 1))
        .clipShape(RoundedRectangle(cornerRadius: 5))
    }

    private func w4MimicHazardBadge(label: String, color: Color, icon: String) -> some View {
        HStack(spacing: 2) {
            Text(icon).font(.system(size: 8.5))
            Text(label).font(.system(size: 8.5, weight: .black, design: .monospaced))
        }
        .foregroundColor(color == .yellow ? .black : .white)
        .padding(.horizontal, 5)
        .padding(.vertical, 2)
        .background(color.opacity(0.9))
        .clipShape(Capsule())
        .shadow(color: color.opacity(0.65), radius: 4)
    }

    // MARK: - W4.15 Room 33: Cast-Iron Armstrong 5-Lever Interlocking Frame
    var r33LeverFrameModal: some View {
        let codePreview = (0..<5).map { i in
            (i < store.r33Levers.count && store.r33Levers[i]) ? "R" : "N"
        }.joined(separator: " · ")

        return modalCard(title: "🕹️ \(store.L("Armstrong Interlocking Lever Frame", "阿姆斯特朗五杆联锁扳道架"))", maxWidth: 460) {
            HStack {
                Text(store.L("ROUTE ALIGNMENT", "当前道岔组合"))
                    .font(.system(size: 10, weight: .heavy, design: .monospaced))
                    .foregroundColor(w4Steel)
                Spacer()
                Text(codePreview)
                    .font(.system(size: 15, weight: .black, design: .monospaced))
                    .foregroundColor(w4Gold)
            }
            .padding(.horizontal, 12)
            .padding(.vertical, 8)
            .background(Color.white.opacity(0.06))
            .clipShape(RoundedRectangle(cornerRadius: 8))

            // 5 Vertical Interlocking Cast-Iron Levers
            HStack(spacing: 8) {
                ForEach(0..<5, id: \.self) { i in
                    let isRev = i < store.r33Levers.count ? store.r33Levers[i] : false
                    Button { store.r33ToggleLever(i) } label: {
                        VStack(spacing: 6) {
                            Text("L\(i + 1)")
                                .font(.system(size: 12, weight: .black, design: .monospaced))
                                .foregroundColor(w4Gold)

                            // Slotted Iron Quadrant Track
                            ZStack {
                                RoundedRectangle(cornerRadius: 6)
                                    .fill(Color.black.opacity(0.65))
                                    .frame(width: 24, height: 84)
                                    .overlay(RoundedRectangle(cornerRadius: 6).stroke(w4Steel.opacity(0.35), lineWidth: 1))

                                VStack {
                                    if isRev { Spacer() }
                                    RoundedRectangle(cornerRadius: 5)
                                        .fill(isRev ? Color(red: 0.90, green: 0.30, blue: 0.22) : Color(red: 0.28, green: 0.56, blue: 0.86))
                                        .frame(width: 34, height: 28)
                                        .overlay(
                                            Text(isRev ? "R" : "N")
                                                .font(.system(size: 13, weight: .black, design: .monospaced))
                                                .foregroundColor(.white)
                                        )
                                        .shadow(color: .black.opacity(0.6), radius: 3, y: 2)
                                    if !isRev { Spacer() }
                                }
                                .frame(height: 82)
                                .animation(.spring(response: 0.24, dampingFraction: 0.72), value: isRev)
                            }

                            Text(isRev ? store.L("REV", "反位") : store.L("NORM", "定位"))
                                .font(.system(size: 9.5, weight: .bold, design: .monospaced))
                                .foregroundColor(isRev ? w4Gold : w4Steel)
                        }
                        .frame(maxWidth: .infinity)
                        .padding(.vertical, 8)
                        .background(Color.white.opacity(0.05))
                        .overlay(RoundedRectangle(cornerRadius: 9).stroke(isRev ? w4Gold.opacity(0.65) : Color.white.opacity(0.16), lineWidth: 1.2))
                        .clipShape(RoundedRectangle(cornerRadius: 9))
                    }
                }
            }

            HStack(spacing: 10) {
                primaryButton("⚡ \(store.L("Pull Master Release Bar", "拉下总联锁释放杆"))") { store.r33PullMasterBar() }
                secondaryButton(store.L("Close", "关闭")) { store.closeOverlay() }
            }
        }
    }

    // MARK: - W4.16 Room 33: Deadman Key Shank + Bakelite T-Grip Combine
    var inspectDeadmanKeyModal: some View {
        let isBuilt = store.flags.contains("r33_deadman_built") || store.inv.contains("deadmanBrakeKey")
        let holdingPart = store.selectedItem == "deadmanGrip" || store.selectedItem == "deadmanShank"

        return w4CombineCard(
            title: "🔑 \(store.L("Deadman Brake Key Assembly", "司机制动总钥匙组装"))",
            baseAsset: "prop_key_blade",
            combinedAsset: "prop_deadman_key",
            baseSymbol: "key.viewfinder",
            combinedSymbol: "key.fill",
            isCombined: isBuilt,
            holdingCompanion: holdingPart,
            stampLine: "TRANSIT AUTHORITY · SPRING-LOCK COLLAR",
            statusReadyEN: "T-GRIP LOCKED — DEADMAN BRAKE MASTER KEY READY",
            statusReadyZH: "胶木握柄已旋锁 — 司机制动总钥匙装配完成",
            statusPendingEN: "Machined steel key shank — missing Bakelite T-grip handle",
            statusPendingZH: "精钢制动钥匙杆 — 缺少胶木 T 形安全握柄",
            hintHoldingEN: "✋ Holding companion part — tap above to twist-lock the spring collar!",
            hintHoldingZH: "✋ 已拿起配对组件 — 点击上方旋锁弹簧套筒！",
            hintNeedEN: "Select Bakelite Deadman T-Grip (or Key Shank) from the toolbox first, then tap above.",
            hintNeedZH: "请先从右侧工具箱选中「胶木司机制动T形握柄」（或钥匙杆），再点击上方组装。",
            buttonEN: "Lock T-Grip Collar",
            buttonZH: "旋锁 T 形握柄",
            onCombine: { store.handleAction("r33_combineDeadman") }
        )
    }

    // =========================================================================
    // MARK: - ROOM 34: THE HYDRO TURBINE HALL (3 Modals)
    // =========================================================================

    // MARK: - W4.17 Room 34: Three-Penstock Hydraulic Flow Conservation Valves
    var r34PenstockValvesModal: some View {
        let p1 = store.r34Penstocks.count > 0 ? store.r34Penstocks[0] : 30
        let p2 = store.r34Penstocks.count > 1 ? store.r34Penstocks[1] : 30
        let p3 = store.r34Penstocks.count > 2 ? store.r34Penstocks[2] : 30

        let eq1Val = p1 + p2 + p3
        let eq2Val = p1 - p2
        let eq3Val = p2 + 2 * p3
        let eq1OK = (eq1Val == 110)
        let eq2OK = (eq2Val == 15)
        let eq3OK = (eq3Val == 100)

        let gates: [(code: String, en: String, zh: String, val: Int, tint: Color)] = [
            ("P1", "Intake 1", "进水闸 1", p1, Color(red: 0.36, green: 0.78, blue: 0.98)),
            ("P2", "Intake 2", "进水闸 2", p2, Color(red: 0.44, green: 0.88, blue: 0.72)),
            ("P3", "Intake 3", "进水闸 3", p3, Color(red: 0.96, green: 0.78, blue: 0.36))
        ]

        return modalCard(title: "💧 \(store.L("Francis Turbine Penstock Gates", "混流式水轮机三路进水闸阀"))", maxWidth: 465) {
            // Engraved Bronze Hydraulic Balancing Plaque (3 Equations)
            VStack(spacing: 5) {
                Text("HYDRAULIC FLOW CONSERVATION · DAM GALLERY 1941")
                    .font(.system(size: 9, weight: .heavy, design: .monospaced))
                    .foregroundColor(w4Brass)
                w4HydroEqRow(label: store.L("Tailrace:  P1 + P2 + P3 = 110", "尾水总流：P1 + P2 + P3 = 110"), live: "\(eq1Val) m³/s", ok: eq1OK)
                w4HydroEqRow(label: store.L("Cavitation: P1 − P2 = 15", "气蚀压差：P1 − P2 = 15"), live: "\(eq2Val) m³/s", ok: eq2OK)
                w4HydroEqRow(label: store.L("Bypass:    P2 + 2·P3 = 100", "调压泄洪：P2 + 2·P3 = 100"), live: "\(eq3Val) m³/s", ok: eq3OK)
            }
            .padding(10)
            .background(w4BlueprintBg)
            .overlay(RoundedRectangle(cornerRadius: 10).stroke(w4BlueprintLine.opacity(0.55), lineWidth: 1.3))
            .clipShape(RoundedRectangle(cornerRadius: 10))

            // 3 Steel Penstock Handwheels (5..80 m³/s step 5)
            HStack(spacing: 8) {
                ForEach(0..<3, id: \.self) { i in
                    let g = gates[i]
                    let frac = max(0.06, min(1.0, CGFloat(g.val) / 80.0))
                    VStack(spacing: 6) {
                        Text("\(g.code) · \(store.L(g.en, g.zh))")
                            .font(.system(size: 10, weight: .heavy))
                            .foregroundColor(g.tint)

                        // Rotating Steel Handwheel & Vertical Water Column
                        HStack(spacing: 8) {
                            ZStack {
                                Circle()
                                    .stroke(g.tint, lineWidth: 3)
                                    .frame(width: 34, height: 34)
                                Image(systemName: "asterisk")
                                    .font(.system(size: 15, weight: .black))
                                    .foregroundColor(g.tint)
                                    .rotationEffect(.degrees(Double(g.val) * 6.0))
                                    .animation(.easeOut(duration: 0.18), value: g.val)
                            }
                            ZStack(alignment: .bottom) {
                                RoundedRectangle(cornerRadius: 4)
                                    .fill(Color.black.opacity(0.5))
                                    .frame(width: 14, height: 42)
                                RoundedRectangle(cornerRadius: 3)
                                    .fill(g.tint)
                                    .frame(width: 10, height: 38 * frac)
                                    .padding(.bottom, 2)
                                    .animation(.easeOut(duration: 0.18), value: g.val)
                            }
                        }

                        Text("\(g.val) m³/s")
                            .font(.system(size: 16, weight: .black, design: .monospaced))
                            .foregroundColor(.white)

                        HStack(spacing: 6) {
                            w4StepBtn("−5") { store.r34StepPenstock(index: i, delta: -5) }
                            w4StepBtn("+5") { store.r34StepPenstock(index: i, delta: 5) }
                        }
                    }
                    .frame(maxWidth: .infinity)
                    .padding(8)
                    .background(Color.white.opacity(0.05))
                    .overlay(RoundedRectangle(cornerRadius: 10).stroke(g.tint.opacity(0.45), lineWidth: 1.2))
                    .clipShape(RoundedRectangle(cornerRadius: 10))
                }
            }

            secondaryButton(store.L("Close", "关闭")) { store.closeOverlay() }
        }
    }

    private func w4HydroEqRow(label: String, live: String, ok: Bool) -> some View {
        HStack {
            Text(label)
                .font(.system(size: 11, weight: .bold, design: .monospaced))
                .foregroundColor(.white.opacity(0.88))
            Spacer()
            Text(ok ? "✓ \(live)" : live)
                .font(.system(size: 11.5, weight: .black, design: .monospaced))
                .foregroundColor(ok ? .green : w4Gold)
        }
        .padding(.horizontal, 8)
        .padding(.vertical, 4)
        .background(ok ? Color.green.opacity(0.14) : Color.white.opacity(0.04))
        .clipShape(RoundedRectangle(cornerRadius: 6))
    }

    // MARK: - W4.18 Room 34: Circular Brass Westinghouse Synchroscope Dial
    var r34SynchroscopeModal: some View {
        let deg = max(300, min(360, store.r34SynchroDeg))
        let locked = (deg == 342)
        let needleRot = Double(deg - 360) // e.g., 342° -> -18° left of 12 o'clock (0°/360° SYNC)

        return modalCard(title: "⚡ \(store.L("Westinghouse Phase Synchroscope", "西屋旋转相位同步表"))", maxWidth: 455) {
            // Dual Analog Frequency Meters + Breaker Lag Spec
            HStack(spacing: 8) {
                VStack(spacing: 2) {
                    Text(store.L("GRID BUS", "电网母线"))
                        .font(.system(size: 9, weight: .heavy, design: .monospaced))
                        .foregroundColor(w4Steel)
                    Text("60.00 Hz")
                        .font(.system(size: 16, weight: .black, design: .monospaced))
                        .foregroundColor(.white)
                }
                .frame(maxWidth: .infinity)
                .padding(.vertical, 7)
                .background(Color.white.opacity(0.05))
                .clipShape(RoundedRectangle(cornerRadius: 8))

                VStack(spacing: 2) {
                    Text(store.L("GEN #3 (FAST ↻)", "3号机组（偏快 ↻）"))
                        .font(.system(size: 9, weight: .heavy, design: .monospaced))
                        .foregroundColor(w4Gold)
                    Text("60.25 Hz")
                        .font(.system(size: 16, weight: .black, design: .monospaced))
                        .foregroundColor(w4Gold)
                }
                .frame(maxWidth: .infinity)
                .padding(.vertical, 7)
                .background(Color.white.opacity(0.05))
                .clipShape(RoundedRectangle(cornerRadius: 8))
            }

            Text(store.L("OIL BREAKER CLOSING LAG = 0.20 s  ·  SET ADVANCE-TRIP RING TO 360° − ADVANCE ANGLE SO CONTACTS CLOSE AT 0°", "油断路器合闸延迟 = 0.20 s · 提前合闸角环设定为 360° − 提前角，确保触点于 0° 瞬时闭合"))
                .font(.system(size: 10, weight: .bold, design: .monospaced))
                .foregroundColor(Color(red: 0.80, green: 0.88, blue: 0.96))
                .multilineTextAlignment(.center)
                .padding(.horizontal, 8)
                .padding(.vertical, 6)
                .background(w4BlueprintBg)
                .overlay(RoundedRectangle(cornerRadius: 8).stroke(w4BlueprintLine.opacity(0.45), lineWidth: 1))
                .clipShape(RoundedRectangle(cornerRadius: 8))

            // Circular Brass Westinghouse Synchroscope Dial
            ZStack {
                Circle()
                    .fill(RadialGradient(colors: [Color(red: 0.96, green: 0.94, blue: 0.88), Color(red: 0.82, green: 0.78, blue: 0.68)], center: .center, startRadius: 8, endRadius: 86))
                    .overlay(Circle().stroke(LinearGradient(colors: [w4Gold, Color(red: 0.45, green: 0.32, blue: 0.12)], startPoint: .topLeading, endPoint: .bottomTrailing), lineWidth: 7))
                    .frame(width: 172, height: 172)

                // Advance-Trip Sweep Sector from current ring deg to 360° (0°)
                Circle()
                    .trim(from: CGFloat(deg) / 360.0, to: 1.0)
                    .stroke(locked ? Color.green.opacity(0.55) : Color.orange.opacity(0.55), lineWidth: 10)
                    .rotationEffect(.degrees(-90))
                    .frame(width: 146, height: 146)

                // 36 Perimeter Degree Ticks
                ForEach(0..<36, id: \.self) { t in
                    let a = Double(t) * 10.0
                    Rectangle()
                        .fill(t == 0 ? Color(red: 0.75, green: 0.12, blue: 0.12) : Color.black.opacity(0.7))
                        .frame(width: t % 3 == 0 ? 2 : 1, height: t % 3 == 0 ? 9 : 5)
                        .offset(y: -71)
                        .rotationEffect(.degrees(a))
                }

                // Dial Labels
                Group {
                    Text("0° SYNC")
                        .font(.system(size: 8.5, weight: .black, design: .monospaced))
                        .foregroundColor(Color(red: 0.72, green: 0.10, blue: 0.10))
                        .offset(y: -53)
                    Text("↺ SLOW")
                        .font(.system(size: 8.5, weight: .heavy, design: .monospaced))
                        .foregroundColor(.black.opacity(0.65))
                        .offset(x: -44, y: 20)
                    Text("FAST ↻")
                        .font(.system(size: 8.5, weight: .heavy, design: .monospaced))
                        .foregroundColor(.black.opacity(0.65))
                        .offset(x: 44, y: 20)
                }

                // Outer Brass Advance-Trip Ring Dog Marker
                VStack(spacing: 0) {
                    TriangleIndicatorW4()
                        .fill(locked ? Color.green : Color(red: 0.90, green: 0.32, blue: 0.14))
                        .frame(width: 12, height: 10)
                    Spacer()
                }
                .frame(height: 158)
                .rotationEffect(.degrees(needleRot))
                .animation(.easeOut(duration: 0.18), value: deg)

                // Rotating Phase Needle
                VStack(spacing: 0) {
                    Rectangle()
                        .fill(Color(red: 0.10, green: 0.10, blue: 0.12))
                        .frame(width: 3, height: 54)
                    Rectangle()
                        .fill(Color(red: 0.65, green: 0.16, blue: 0.14))
                        .frame(width: 5, height: 16)
                }
                .offset(y: -18)
                .rotationEffect(.degrees(needleRot))
                .animation(.spring(response: 0.25, dampingFraction: 0.72), value: deg)

                Circle()
                    .fill(w4Brass)
                    .frame(width: 14, height: 14)
                    .overlay(Circle().stroke(Color.black, lineWidth: 1.5))

                Text("\(deg)°")
                    .font(.system(size: 16, weight: .black, design: .monospaced))
                    .foregroundColor(locked ? Color(red: 0.06, green: 0.48, blue: 0.20) : .black)
                    .offset(y: 44)
            }
            .frame(height: 178)

            // Advance-Trip Ring Stepper Controls (300°..360°)
            HStack(spacing: 5) {
                w4StepBtn("−10°") { store.r34StepSynchro(-10) }
                w4StepBtn("−2°") { store.r34StepSynchro(-2) }
                w4StepBtn("−1°") { store.r34StepSynchro(-1) }
                w4StepBtn("+1°") { store.r34StepSynchro(1) }
                w4StepBtn("+2°") { store.r34StepSynchro(2) }
                w4StepBtn("+10°") { store.r34StepSynchro(10) }
            }

            secondaryButton(store.L("Close", "关闭")) { store.closeOverlay() }
        }
    }

    // MARK: - W4.19 Room 34: Insulated Breaker Lever + Heavy Copper Bus Fuse Combine
    var inspectBreakerArmModal: some View {
        let isBuilt = store.flags.contains("r34_breaker_built") || store.inv.contains("fusedBreakerArm")
        let holdingPart = store.selectedItem == "busFuse" || store.selectedItem == "breakerHandle"

        return w4CombineCard(
            title: "⚡ \(store.L("Insulated Oil-Breaker Lever", "绝缘断路器操作拉杆"))",
            baseAsset: "prop_breaker_handle",
            combinedAsset: "prop_fused_breaker",
            baseSymbol: "bolt.slash.fill",
            combinedSymbol: "bolt.shield.fill",
            isCombined: isBuilt,
            holdingCompanion: holdingPart,
            stampLine: "WESTINGHOUSE 13.8kV · SPRING FUSE JAWS",
            statusReadyEN: "COPPER BUS FUSE SEATED — HIGH-VOLTAGE BREAKER ARM READY",
            statusReadyZH: "紫铜母线熔断器已卡紧 — 高压断路器拉杆组装完成",
            statusPendingEN: "Bakelite insulated knife-switch arm — brass fuse jaws empty",
            statusPendingZH: "胶木绝缘闸刀操作柄 — 黄铜熔丝弹簧夹槽空缺",
            hintHoldingEN: "✋ Holding Heavy Copper Bus Fuse — tap above to snap it into the spring jaws!",
            hintHoldingZH: "✋ 已拿起重型紫铜母线熔断器 — 点击上方夹槽卡紧装配！",
            hintNeedEN: "Select Heavy Copper Bus Fuse (or Breaker Lever) from the toolbox first, then tap above.",
            hintNeedZH: "请先从右侧工具箱选中「重型紫铜母线熔断器」（或操作柄），再点击上方组装。",
            buttonEN: "Snap Bus Fuse In",
            buttonZH: "卡装紫铜熔断器",
            onCombine: { store.handleAction("r34_combineBreaker") }
        )
    }

    // =========================================================================
    // MARK: - ROOM 35: THE FRESNEL LANTERN CROWN (3 Modals)
    // =========================================================================

    // MARK: - W4.20 Room 35: Fluted Brass Chimney + Cotton Wick Cartridge Combine
    var inspectArgandBurnerModal: some View {
        let isBuilt = store.flags.contains("r35_argand_built") || store.inv.contains("argandBurner")
        let holdingPart = store.selectedItem == "wickCartridge" || store.selectedItem == "brassChimney"

        return w4CombineCard(
            title: "🏮 \(store.L("First-Order Argand Burner", "一等灯塔阿甘德灯头"))",
            baseAsset: "prop_brass_chimney",
            combinedAsset: "prop_argand_burner",
            baseSymbol: "flame",
            combinedSymbol: "flame.fill",
            isCombined: isBuilt,
            holdingCompanion: holdingPart,
            stampLine: "TRINITY HOUSE 1889 · BAYONET COLLAR",
            statusReadyEN: "WICK CARTRIDGE LOCKED — ARGAND BURNER READY FOR FRESNEL CRADLE",
            statusReadyZH: "煤油棉芯已锁合 — 阿甘德灯头就绪，可装入菲涅尔透镜焦座",
            statusPendingEN: "Fluted brass draft chimney — missing kerosene cotton wick cartridge",
            statusPendingZH: "棱纹黄铜聚焰灯罩筒 — 缺少煤油棉芯灯筒",
            hintHoldingEN: "✋ Holding companion burner part — tap above to lock the bayonet collar!",
            hintHoldingZH: "✋ 已拿起配对部件 — 点击上方卡口旋锁组装灯头！",
            hintNeedEN: "Select Kerosene Cotton Wick Cartridge (or Brass Chimney) from the toolbox first, then tap above.",
            hintNeedZH: "请先从右侧工具箱选中「煤油棉芯灯筒」（或黄铜灯罩筒），再点击上方组装。",
            buttonEN: "Lock Argand Burner",
            buttonZH: "卡锁组装灯头",
            onCombine: { store.handleAction("r35_combineArgand") }
        )
    }

    // MARK: - W4.21 Room 35: First-Order Fresnel Thin-Lens Rail & Catadioptric Prisms
    var r35FresnelOpticsModal: some View {
        let burnerIn = store.flags.contains("r35_burner_in")
        let railCm = store.r35RailCm
        let prismDeg = store.r35PrismDeg
        let railFrac = max(0.0, min(1.0, CGFloat(railCm - 10) / 34.0))

        return modalCard(title: "🔦 \(store.L("First-Order Fresnel Optical Carriage", "一等菲涅尔透镜调焦滑轨"))", maxWidth: 465) {
            // Optical Laws & Glass Index Placard
            VStack(spacing: 3) {
                Text("1/u + 1/v = 1/f   ·   f = 12 cm   ·   u = 20 cm")
                    .font(.system(size: 11.5, weight: .black, design: .monospaced))
                    .foregroundColor(w4Gold)
                Text("CROWN FLINT GLASS n = 1.50   ·   θ_c = arcsin(1/n) (nearest °)")
                    .font(.system(size: 10, weight: .bold, design: .monospaced))
                    .foregroundColor(w4BlueprintLine)
            }
            .frame(maxWidth: .infinity)
            .padding(.vertical, 8)
            .padding(.horizontal, 10)
            .background(w4BlueprintBg)
            .overlay(RoundedRectangle(cornerRadius: 9).stroke(w4BlueprintLine.opacity(0.5), lineWidth: 1.2))
            .clipShape(RoundedRectangle(cornerRadius: 9))

            if !burnerIn {
                Text("⚠️ \(store.L("Focal cradle unlit — seat the Assembled Argand Burner inside the Fresnel cage first!", "中央焦座未点火 — 请先将「组装阿甘德灯头」装入菲涅尔透镜核心！"))")
                    .font(.system(size: 10.5, weight: .bold))
                    .foregroundColor(Color(red: 1.0, green: 0.66, blue: 0.34))
                    .frame(maxWidth: .infinity)
                    .padding(7)
                    .background(Color.orange.opacity(0.14))
                    .overlay(RoundedRectangle(cornerRadius: 8).stroke(Color.orange.opacity(0.45), lineWidth: 1))
                    .clipShape(RoundedRectangle(cornerRadius: 8))
            }

            // Visual Thin-Lens Rail (v) & Upper/Lower Catadioptric Prism Tilt Diagram
            ZStack {
                RoundedRectangle(cornerRadius: 11)
                    .fill(Color(red: 0.04, green: 0.07, blue: 0.13))
                    .overlay(RoundedRectangle(cornerRadius: 11).stroke(w4Brass.opacity(0.5), lineWidth: 1.4))

                GeometryReader { geo in
                    let w = geo.size.width
                    let h = geo.size.height
                    let midY = h * 0.50
                    let burnerX = w * 0.18
                    let lensX = w * 0.42
                    let mirrorX = w * 0.56 + (w * 0.34) * railFrac
                    let prismTilt = Double(prismDeg - 30) * 0.65

                    ZStack {
                        Group {
                            // Optical Axis Hairline
                            Path { p in
                                p.move(to: CGPoint(x: 16, y: midY))
                                p.addLine(to: CGPoint(x: w - 16, y: midY))
                            }
                            .stroke(Color.white.opacity(0.22), style: StrokeStyle(lineWidth: 1, dash: [4, 4]))

                            // Golden Light Rays (when Argand Burner is seated)
                            if burnerIn {
                                Path { p in
                                    // Upper ray -> upper catadioptric prism -> collimated beam
                                    p.move(to: CGPoint(x: burnerX, y: midY))
                                    p.addLine(to: CGPoint(x: lensX, y: midY - 40))
                                    p.addLine(to: CGPoint(x: w - 14, y: midY - 40 + CGFloat(42 - prismDeg) * 0.9))
                                    // Lower ray -> lower catadioptric prism -> collimated beam
                                    p.move(to: CGPoint(x: burnerX, y: midY))
                                    p.addLine(to: CGPoint(x: lensX, y: midY + 40))
                                    p.addLine(to: CGPoint(x: w - 14, y: midY + 40 - CGFloat(42 - prismDeg) * 0.9))
                                    // Central ray -> dioptric bullseye -> parabolic mirror v
                                    p.move(to: CGPoint(x: burnerX, y: midY))
                                    p.addLine(to: CGPoint(x: lensX, y: midY - 14))
                                    p.addLine(to: CGPoint(x: mirrorX, y: midY))
                                    p.move(to: CGPoint(x: burnerX, y: midY))
                                    p.addLine(to: CGPoint(x: lensX, y: midY + 14))
                                    p.addLine(to: CGPoint(x: mirrorX, y: midY))
                                }
                                .stroke(w4Gold.opacity(0.72), lineWidth: 1.8)
                            }
                        }

                        Group {
                            // Argand Flame / Cradle at u = 20 cm
                            Circle()
                                .fill(burnerIn ? Color(red: 1.0, green: 0.80, blue: 0.24) : Color.white.opacity(0.18))
                                .frame(width: 18, height: 18)
                                .shadow(color: burnerIn ? Color.orange : .clear, radius: 10)
                                .position(x: burnerX, y: midY)
                            Text("u=20")
                                .font(.system(size: 8.5, weight: .bold, design: .monospaced))
                                .foregroundColor(.white.opacity(0.75))
                                .position(x: burnerX, y: midY + 20)

                            // Central Dioptric Bullseye Lens
                            Capsule()
                                .fill(Color(red: 0.62, green: 0.88, blue: 1.0).opacity(0.55))
                                .overlay(Capsule().stroke(Color.cyan, lineWidth: 1.5))
                                .frame(width: 10, height: 42)
                                .position(x: lensX, y: midY)
                        }

                        Group {
                            // Upper & Lower Catadioptric Prisms (tilting with prismDeg)
                            TriangleIndicatorW4()
                                .fill(Color(red: 0.72, green: 0.92, blue: 1.0).opacity(0.78))
                                .overlay(TriangleIndicatorW4().stroke(Color.white, lineWidth: 1))
                                .frame(width: 24, height: 18)
                                .rotationEffect(.degrees(prismTilt))
                                .position(x: lensX, y: midY - 40)
                                .animation(.easeOut(duration: 0.16), value: prismDeg)

                            TriangleIndicatorW4()
                                .fill(Color(red: 0.72, green: 0.92, blue: 1.0).opacity(0.78))
                                .overlay(TriangleIndicatorW4().stroke(Color.white, lineWidth: 1))
                                .frame(width: 24, height: 18)
                                .rotationEffect(.degrees(180 - prismTilt))
                                .position(x: lensX, y: midY + 40)
                                .animation(.easeOut(duration: 0.16), value: prismDeg)

                            // Sliding Parabolic Mirror Carriage on Calibrated Vernier Rail (v)
                            RoundedRectangle(cornerRadius: 4)
                                .fill(w4Gold)
                                .frame(width: 8, height: 48)
                                .overlay(RoundedRectangle(cornerRadius: 4).stroke(Color.white, lineWidth: 1))
                                .position(x: mirrorX, y: midY)
                                .animation(.easeOut(duration: 0.16), value: railCm)

                            Text("v=\(railCm)")
                                .font(.system(size: 9, weight: .black, design: .monospaced))
                                .foregroundColor(w4Gold)
                                .position(x: mirrorX, y: midY + 34)

                            // Vernier Rail Track Base
                            Rectangle()
                                .fill(w4Brass.opacity(0.5))
                                .frame(width: w * 0.38, height: 3)
                                .position(x: w * 0.73, y: midY + 24)
                        }
                    }
                }
            }
            .frame(height: 126)

            // Side-by-side Rail (v) & Prism Tilt (θ) Steppers
            HStack(spacing: 10) {
                VStack(spacing: 5) {
                    Text(store.L("MIRROR RAIL (v)", "聚光反射镜滑轨 (v)"))
                        .font(.system(size: 10, weight: .heavy)).foregroundColor(w4Brass)
                    Text("\(railCm) cm")
                        .font(.system(size: 21, weight: .black, design: .monospaced)).foregroundColor(w4Gold)
                    HStack(spacing: 4) {
                        w4StepBtn("−5") { store.r35StepRail(-5) }
                        w4StepBtn("−1") { store.r35StepRail(-1) }
                        w4StepBtn("+1") { store.r35StepRail(1) }
                        w4StepBtn("+5") { store.r35StepRail(5) }
                    }
                }
                .frame(maxWidth: .infinity).padding(8)
                .background(Color.white.opacity(0.05))
                .overlay(RoundedRectangle(cornerRadius: 9).stroke(w4Brass.opacity(0.4), lineWidth: 1.1))
                .clipShape(RoundedRectangle(cornerRadius: 9))

                VStack(spacing: 5) {
                    Text(store.L("PRISM TILT (θ)", "折射棱镜倾角 (θ)"))
                        .font(.system(size: 10, weight: .heavy)).foregroundColor(w4BlueprintLine)
                    Text("\(prismDeg)°")
                        .font(.system(size: 21, weight: .black, design: .monospaced)).foregroundColor(.white)
                    HStack(spacing: 4) {
                        w4StepBtn("−5") { store.r35StepPrism(-5) }
                        w4StepBtn("−1") { store.r35StepPrism(-1) }
                        w4StepBtn("+1") { store.r35StepPrism(1) }
                        w4StepBtn("+5") { store.r35StepPrism(5) }
                    }
                }
                .frame(maxWidth: .infinity).padding(8)
                .background(Color.white.opacity(0.05))
                .overlay(RoundedRectangle(cornerRadius: 9).stroke(w4BlueprintLine.opacity(0.4), lineWidth: 1.1))
                .clipShape(RoundedRectangle(cornerRadius: 9))
            }

            HStack(spacing: 10) {
                primaryButton("✨ \(store.L("Align Fresnel Beam", "锁定菲涅尔聚光"))") { store.r35AlignFresnel() }
                secondaryButton(store.L("Close", "关闭")) { store.closeOverlay() }
            }
        }
    }

    // MARK: - W4.22 Room 35: Compass Mullion Flash Timing & 1889 Trinity House Light List
    var r35FlashListModal: some View {
        let sectors: [(dir: String, light: Int, dark: Int)] = [
            ("N", 3, 2),
            ("E", 1, 4),
            ("S", 2, 1),
            ("W", 4, 3)
        ]
        let beacons: [(spec: String, digit: String)] = [
            ("Iso 6s", "1"), ("Oc 7s", "2"),
            ("Iso 4s", "3"), ("Fl 5s", "4"),
            ("Fl 7s", "6"),  ("Oc 5s", "7"),
            ("Fl 3s", "8"),  ("Oc 3s", "9")
        ]

        return modalCard(title: "📜 \(store.L("1889 Trinity House Light List", "1889 英国灯塔局灯质信号表"))", maxWidth: 470) {
            // 4 Compass Mullion Beam Flash-Timing Bars (N → E → S → W)
            VStack(spacing: 6) {
                HStack {
                    Text(store.L("ROTATING BEAM TIMING (1s PENDULUM BLOCKS)", "旋转光束各方位闪灭计时（每格 1 秒）"))
                        .font(.system(size: 9.5, weight: .heavy, design: .monospaced))
                        .foregroundColor(w4Gold)
                    Spacer()
                    Text("N → E → S → W")
                        .font(.system(size: 9.5, weight: .black, design: .monospaced))
                        .foregroundColor(w4Steel)
                }

                VStack(spacing: 5) {
                    ForEach(sectors, id: \.dir) { s in
                        HStack(spacing: 8) {
                            Text(s.dir)
                                .font(.system(size: 13, weight: .black, design: .serif))
                                .foregroundColor(w4Gold)
                                .frame(width: 24)

                            HStack(spacing: 3) {
                                ForEach(0..<s.light, id: \.self) { _ in
                                    RoundedRectangle(cornerRadius: 3)
                                        .fill(Color(red: 1.0, green: 0.84, blue: 0.28))
                                        .frame(width: 24, height: 18)
                                        .overlay(Text("☀").font(.system(size: 9)).foregroundColor(.black))
                                }
                                ForEach(0..<s.dark, id: \.self) { _ in
                                    RoundedRectangle(cornerRadius: 3)
                                        .fill(Color(red: 0.14, green: 0.18, blue: 0.26))
                                        .frame(width: 24, height: 18)
                                        .overlay(RoundedRectangle(cornerRadius: 3).stroke(Color.white.opacity(0.2), lineWidth: 1))
                                }
                            }

                            Spacer()

                            Text(store.L("\(s.light)s ON / \(s.dark)s OFF", "亮 \(s.light)s / 暗 \(s.dark)s"))
                                .font(.system(size: 10.5, weight: .bold, design: .monospaced))
                                .foregroundColor(.white.opacity(0.85))
                        }
                        .padding(.horizontal, 9)
                        .padding(.vertical, 5)
                        .background(Color.white.opacity(0.05))
                        .clipShape(RoundedRectangle(cornerRadius: 7))
                    }
                }
            }
            .padding(10)
            .background(Color(red: 0.06, green: 0.09, blue: 0.14))
            .overlay(RoundedRectangle(cornerRadius: 10).stroke(w4Brass.opacity(0.5), lineWidth: 1.2))
            .clipShape(RoundedRectangle(cornerRadius: 10))

            // 1889 Trinity House Definitions & 8-Beacon Lookup Table
            VStack(spacing: 7) {
                Text("Fl: Light < Dark   ·   Oc: Light > Dark   ·   Iso: Light = Dark")
                    .font(.system(size: 10.5, weight: .black, design: .monospaced))
                    .foregroundColor(Color(red: 0.24, green: 0.14, blue: 0.06))

                LazyVGrid(columns: [GridItem(.flexible(), spacing: 6), GridItem(.flexible(), spacing: 6), GridItem(.flexible(), spacing: 6), GridItem(.flexible(), spacing: 6)], spacing: 6) {
                    ForEach(beacons, id: \.spec) { b in
                        VStack(spacing: 2) {
                            Text(b.spec)
                                .font(.system(size: 10.5, weight: .heavy, design: .monospaced))
                                .foregroundColor(Color(red: 0.26, green: 0.18, blue: 0.10))
                            Text("→ \(b.digit)")
                                .font(.system(size: 14, weight: .black, design: .monospaced))
                                .foregroundColor(Color(red: 0.64, green: 0.12, blue: 0.12))
                        }
                        .frame(maxWidth: .infinity)
                        .padding(.vertical, 6)
                        .background(Color.black.opacity(0.06))
                        .overlay(RoundedRectangle(cornerRadius: 6).stroke(Color(red: 0.56, green: 0.42, blue: 0.24).opacity(0.45), lineWidth: 1))
                        .clipShape(RoundedRectangle(cornerRadius: 6))
                    }
                }

                Text("ADMIRALTY OPTICS: Crown Flint Glass n = 1.50  ·  θ_c = arcsin(1/n)")
                    .font(.system(size: 9.5, weight: .bold, design: .monospaced))
                    .foregroundColor(Color(red: 0.34, green: 0.22, blue: 0.10))
            }
            .padding(11)
            .background(w4ParchmentGrad)
            .overlay(RoundedRectangle(cornerRadius: 10).stroke(w4Brass, lineWidth: 1.8))
            .clipShape(RoundedRectangle(cornerRadius: 10))

            primaryButton(store.L("Close Almanac", "合上灯塔年鉴")) { store.closeOverlay() }
        }
    }

    // =========================================================================
    // MARK: - ROOM 36: THE WARBIRD HANGAR COCKPIT (3 Modals)
    // =========================================================================

    // MARK: - W4.23 Room 36: Four-Tank Wing Fuel Crossfeed Manifold
    var r36FuelCrossfeedModal: some View {
        let flowA = store.r36Crossfeed.count > 0 ? store.r36Crossfeed[0] : 0
        let flowB = store.r36Crossfeed.count > 1 ? store.r36Crossfeed[1] : 0
        let flowC = store.r36Crossfeed.count > 2 ? store.r36Crossfeed[2] : 0

        let curL2 = 180 - flowA
        let curL1 = 90 + flowA - flowB
        let curR1 = 150 + flowB - flowC
        let curR2 = 60 + flowC
        let balanced = (curL2 == curL1 && curL1 == curR1 && curR1 == curR2)

        let tanks: [(id: String, initGal: Int, curGal: Int)] = [
            ("L2", 180, curL2),
            ("L1", 90, curL1),
            ("R1", 150, curR1),
            ("R2", 60, curR2)
        ]
        let valves: [(code: String, route: String, val: Int)] = [
            ("VALVE A", "L2 → L1", flowA),
            ("VALVE B", "L1 → R1", flowB),
            ("VALVE C", "R1 → R2", flowC)
        ]

        return modalCard(title: "⛽ \(store.L("4-Tank Wing Fuel Crossfeed", "机翼四油箱交叉输油面板"))", maxWidth: 465) {
            // 4 Wing Tank Live Sight-Glass Bars
            VStack(spacing: 6) {
                HStack {
                    Text(store.L("WING TANK BALANCE · TOTAL 480 GAL", "机翼油箱平衡表 · 总油量 480 加仑"))
                        .font(.system(size: 9.5, weight: .heavy, design: .monospaced))
                        .foregroundColor(w4Steel)
                    Spacer()
                    Text(balanced ? "● \(store.L("EQUALIZED", "四箱均衡"))" : "● \(store.L("WING IMBALANCE", "机翼失衡"))")
                        .font(.system(size: 9.5, weight: .black, design: .monospaced))
                        .foregroundColor(balanced ? .green : Color(red: 1.0, green: 0.40, blue: 0.36))
                }

                HStack(spacing: 8) {
                    ForEach(tanks, id: \.id) { tk in
                        let clampedFrac = max(0.04, min(1.0, CGFloat(max(0, tk.curGal)) / 210.0))
                        let barCol: Color = balanced ? .green : (tk.curGal < 0 || tk.curGal > 210 ? .red : w4Gold)

                        VStack(spacing: 4) {
                            Text(tk.id)
                                .font(.system(size: 12, weight: .black, design: .monospaced))
                                .foregroundColor(.white)
                            Text(store.L("Init \(tk.initGal)", "初 \(tk.initGal)"))
                                .font(.system(size: 8.5, weight: .bold, design: .monospaced))
                                .foregroundColor(.white.opacity(0.55))

                            ZStack(alignment: .bottom) {
                                RoundedRectangle(cornerRadius: 6)
                                    .fill(Color.black.opacity(0.55))
                                    .frame(height: 68)
                                    .overlay(RoundedRectangle(cornerRadius: 6).stroke(Color.white.opacity(0.18), lineWidth: 1))
                                RoundedRectangle(cornerRadius: 5)
                                    .fill(barCol)
                                    .frame(height: 64 * clampedFrac)
                                    .padding(2)
                                    .animation(.easeOut(duration: 0.18), value: tk.curGal)
                            }

                            Text("\(tk.curGal) gal")
                                .font(.system(size: 12, weight: .black, design: .monospaced))
                                .foregroundColor(barCol)
                        }
                        .frame(maxWidth: .infinity)
                        .padding(7)
                        .background(Color.white.opacity(0.04))
                        .overlay(RoundedRectangle(cornerRadius: 9).stroke(balanced ? Color.green.opacity(0.75) : Color.white.opacity(0.15), lineWidth: 1.1))
                        .clipShape(RoundedRectangle(cornerRadius: 9))
                    }
                }
            }

            // 3 Unidirectional Metered Transfer Conduits (0..120 gal step 30)
            HStack(spacing: 8) {
                ForEach(0..<3, id: \.self) { i in
                    let v = valves[i]
                    VStack(spacing: 4) {
                        Text(v.code)
                            .font(.system(size: 10.5, weight: .black, design: .monospaced))
                            .foregroundColor(w4Gold)
                        Text(v.route)
                            .font(.system(size: 10, weight: .bold, design: .monospaced))
                            .foregroundColor(w4BlueprintLine)
                        Text("\(v.val) gal")
                            .font(.system(size: 16, weight: .black, design: .monospaced))
                            .foregroundColor(.white)
                        HStack(spacing: 5) {
                            w4StepBtn("−30") { store.r36StepCrossfeed(index: i, delta: -30) }
                            w4StepBtn("+30") { store.r36StepCrossfeed(index: i, delta: 30) }
                        }
                    }
                    .frame(maxWidth: .infinity)
                    .padding(8)
                    .background(Color.white.opacity(0.05))
                    .overlay(RoundedRectangle(cornerRadius: 9).stroke(w4Brass.opacity(0.45), lineWidth: 1.2))
                    .clipShape(RoundedRectangle(cornerRadius: 9))
                }
            }

            HStack(spacing: 10) {
                primaryButton("⚡ \(store.L("Pull Boost Pump", "拉起增压输油开关"))") { store.r36PullBoost() }
                secondaryButton(store.L("Close", "关闭")) { store.closeOverlay() }
            }
        }
    }

    // MARK: - W4.24 Room 36: Brass Magneto Blade + Stamped Steel Bow Combine
    var inspectMagnetoKeyModal: some View {
        let isForged = store.flags.contains("r36_mag_forged") || store.inv.contains("magnetoKey")
        let holdingPart = store.selectedItem == "magnetoBow" || store.selectedItem == "magnetoBlade"

        return w4CombineCard(
            title: "🔑 \(store.L("Aircraft Magneto Ignition Key", "航空磁电机点火钥匙"))",
            baseAsset: "prop_key_blade",
            combinedAsset: "prop_gold_key",
            baseSymbol: "key.viewfinder",
            combinedSymbol: "airplane.circle.fill",
            isCombined: isForged,
            holdingCompanion: holdingPart,
            stampLine: "USAAF 1944 · DUAL-MAGNETO IGNITION",
            statusReadyEN: "RIVET PIN PRESSED — MAGNETO IGNITION KEY READY",
            statusReadyZH: "黄铜铆钉已压紧 — 航空磁电机点火钥匙组装完毕",
            statusPendingEN: "Cut brass magneto key blade — missing stamped steel ignition bow",
            statusPendingZH: "黄铜磁电机钥匙齿杆 — 缺少冲压钢点火钥匙柄",
            hintHoldingEN: "✋ Holding Stamped Steel Ignition Bow — tap above to press-pin the brass rivet!",
            hintHoldingZH: "✋ 已拿起冲压钢钥匙柄 — 点击上方铆接组装点火钥匙！",
            hintNeedEN: "Select Stamped Steel Ignition Bow (or Key Blade) from the toolbox first, then tap above.",
            hintNeedZH: "请先从右侧工具箱选中「冲压钢点火钥匙柄」（或齿杆），再点击上方组装。",
            buttonEN: "Rivet Magneto Key",
            buttonZH: "铆接点火钥匙",
            onCombine: { store.handleAction("r36_combineMagneto") }
        )
    }

    // MARK: - W4.25 Room 36: Recon Directional Gyro Dial & 5-Position Magneto Switch
    var r36CockpitDashModal: some View {
        let deg = ((store.r36GyroDeg % 360) + 360) % 360
        let gyroOK = (deg == 48)
        let keyIn = store.flags.contains("r36_magkey_in")
        let magActive = gyroOK && keyIn
        let positions = ["OFF", "L", "R", "BOTH", "START"]

        return modalCard(title: "✈️ \(store.L("Directional Gyro & Magneto Dash", "航向陀螺仪与磁电机开关盘"))", maxWidth: 470) {
            // Recon Flight Vector Dispatch Strip (Zero Computed Answers!)
            VStack(spacing: 2) {
                Text("RECON DISPATCH · 20,000 FT")
                    .font(.system(size: 8.5, weight: .heavy, design: .monospaced))
                    .foregroundColor(w4Brass)
                Text("TC 090° (E)  ·  TAS 120 kt  ·  WIND 360° @ 60 kt  ·  VAR 12° E")
                    .font(.system(size: 10.5, weight: .black, design: .monospaced))
                    .foregroundColor(Color(red: 0.48, green: 0.96, blue: 0.64))
            }
            .frame(maxWidth: .infinity)
            .padding(.vertical, 6)
            .padding(.horizontal, 8)
            .background(Color(red: 0.05, green: 0.12, blue: 0.08))
            .overlay(RoundedRectangle(cornerRadius: 8).stroke(Color.green.opacity(0.45), lineWidth: 1))
            .clipShape(RoundedRectangle(cornerRadius: 8))

            // Directional Gyro Dial + Heading Bug Steppers Side-by-Side
            HStack(spacing: 12) {
                ZStack {
                    Circle()
                        .fill(Color(red: 0.06, green: 0.08, blue: 0.07))
                        .overlay(Circle().stroke(gyroOK ? Color.green : w4Steel.opacity(0.7), lineWidth: 4))
                        .frame(width: 118, height: 118)

                    // Rotating Radium Compass Card
                    ZStack {
                        ForEach(0..<12, id: \.self) { t in
                            Rectangle()
                                .fill(t % 3 == 0 ? Color(red: 0.44, green: 0.96, blue: 0.60) : Color.white.opacity(0.45))
                                .frame(width: t % 3 == 0 ? 2 : 1, height: t % 3 == 0 ? 8 : 5)
                                .offset(y: -49)
                                .rotationEffect(.degrees(Double(t) * 30.0))
                        }
                        ForEach(w4Cardinals, id: \.deg) { c in
                            Text(c.label)
                                .font(.system(size: 10, weight: .black, design: .monospaced))
                                .foregroundColor(Color(red: 0.44, green: 0.96, blue: 0.60))
                                .offset(y: -36)
                                .rotationEffect(.degrees(Double(c.deg)))
                        }
                    }
                    .rotationEffect(.degrees(-Double(deg)))
                    .animation(.easeOut(duration: 0.16), value: deg)

                    // Top Heading Bug Marker & Center Aircraft Silhouette
                    Text("▼")
                        .font(.system(size: 10, weight: .black))
                        .foregroundColor(.orange)
                        .offset(y: -55)

                    Image(systemName: "airplane")
                        .font(.system(size: 18, weight: .bold))
                        .foregroundColor(w4Gold)
                        .rotationEffect(.degrees(-90))
                }

                VStack(spacing: 6) {
                    Text(store.L("DIRECTIONAL GYRO HDG", "航向陀螺仪磁航向"))
                        .font(.system(size: 9.5, weight: .heavy, design: .monospaced))
                        .foregroundColor(w4Steel)
                    Text(String(format: "%03d°", deg))
                        .font(.system(size: 28, weight: .black, design: .monospaced))
                        .foregroundColor(gyroOK ? .green : Color(red: 0.48, green: 0.96, blue: 0.64))

                    HStack(spacing: 5) {
                        w4StepBtn("−30°") { store.r36StepGyro(-30) }
                        w4StepBtn("−6°") { store.r36StepGyro(-6) }
                        w4StepBtn("−3°") { store.r36StepGyro(-3) }
                    }
                    HStack(spacing: 5) {
                        w4StepBtn("+3°") { store.r36StepGyro(3) }
                        w4StepBtn("+6°") { store.r36StepGyro(6) }
                        w4StepBtn("+30°") { store.r36StepGyro(30) }
                    }
                }
                .frame(maxWidth: .infinity)
            }
            .padding(10)
            .background(Color.white.opacity(0.04))
            .overlay(RoundedRectangle(cornerRadius: 10).stroke(gyroOK ? Color.green.opacity(0.65) : Color.white.opacity(0.16), lineWidth: 1.2))
            .clipShape(RoundedRectangle(cornerRadius: 10))

            // 5-Position Magneto Run-Up Panel
            VStack(spacing: 7) {
                HStack {
                    Text(store.L("MAGNETO IGNITION SWITCH", "双发磁电机点火开关"))
                        .font(.system(size: 9.5, weight: .heavy, design: .monospaced))
                        .foregroundColor(magActive ? .green : w4Brass)
                    Spacer()
                    Text(
                        magActive
                            ? store.L("✓ SHIELD OPEN · KEY IN", "✓ 护盖已开 · 钥匙就位")
                            : (!gyroOK
                                ? store.L("🔒 SHIELD LOCKED (SET GYRO)", "🔒 护盖锁定（先调磁航向）")
                                : store.L("🔑 INSERT MAGNETO KEY", "🔑 请先插入点火钥匙"))
                    )
                    .font(.system(size: 9, weight: .black, design: .monospaced))
                    .foregroundColor(magActive ? .green : .orange)
                }

                Text(store.L("PLACARD: PRIME BOTH → CHECK LEFT → CHECK RIGHT → RESTORE BOTH → ENGAGE START", "铭牌规程：预充 BOTH → 检左 L → 检右 R → 恢复 BOTH → 启动 START"))
                    .font(.system(size: 9.5, weight: .bold, design: .monospaced))
                    .foregroundColor(.white.opacity(0.74))
                    .multilineTextAlignment(.center)

                // 5-Step Progress Pills
                HStack(spacing: 5) {
                    ForEach(0..<5, id: \.self) { i in
                        let step = i < store.r36MagSeq.count ? store.r36MagSeq[i] : "—"
                        Text(step)
                            .font(.system(size: 10, weight: .black, design: .monospaced))
                            .foregroundColor(i < store.r36MagSeq.count ? w4Gold : .white.opacity(0.35))
                            .frame(maxWidth: .infinity)
                            .padding(.vertical, 4)
                            .background(Color.white.opacity(0.06))
                            .clipShape(RoundedRectangle(cornerRadius: 5))
                    }
                }

                // 5 Switch Position Buttons (OFF / L / R / BOTH / START)
                HStack(spacing: 6) {
                    ForEach(positions, id: \.self) { pos in
                        let isLast = store.r36MagSeq.last == pos
                        Button { store.r36TurnMagneto(pos) } label: {
                            Text(pos)
                                .font(.system(size: 11, weight: .black, design: .monospaced))
                                .foregroundColor(isLast ? .black : (magActive ? .white : .white.opacity(0.55)))
                                .frame(maxWidth: .infinity)
                                .padding(.vertical, 9)
                                .background(isLast ? w4Gold : (magActive ? Color.white.opacity(0.11) : Color.white.opacity(0.04)))
                                .overlay(RoundedRectangle(cornerRadius: 7).stroke(magActive ? w4Brass.opacity(0.6) : Color.white.opacity(0.14), lineWidth: 1.1))
                                .clipShape(RoundedRectangle(cornerRadius: 7))
                        }
                    }
                }
            }
            .padding(10)
            .background(Color.white.opacity(0.05))
            .overlay(RoundedRectangle(cornerRadius: 10).stroke(magActive ? Color.green.opacity(0.55) : w4Brass.opacity(0.35), lineWidth: 1.2))
            .clipShape(RoundedRectangle(cornerRadius: 10))

            HStack(spacing: 10) {
                secondaryButton(store.L("Reset Mag", "重置点火")) {
                    store.r36MagSeq = []
                    SoundManager.shared.playBrassClick()
                }
                secondaryButton(store.L("Close", "关闭")) { store.closeOverlay() }
            }
        }
    }

    // =========================================================================
    // MARK: - ROOM 37: THE VICTORIAN IRON FOUNDRY (3 Modals)
    // =========================================================================

    // MARK: - W4.26 Room 37: 1892 Victorian Smelting Chart & 4 Unmarked Ingot Bars
    var r37SmeltingChartModal: some View {
        let metals: [(en: String, zh: String, rho: String, melt: String)] = [
            ("Tin", "锡", "7.30 g/cm³", "232°C"),
            ("Iron", "铁", "7.90 g/cm³", "1538°C"),
            ("Copper", "红铜", "8.90 g/cm³", "1085°C"),
            ("Lead", "铅", "11.30 g/cm³", "327°C")
        ]

        return modalCard(title: "📜 \(store.L("1892 Smelting Chart & Ingot Rack", "1892 维多利亚熔炼表与金属锭架"))", maxWidth: 470) {
            // 1892 Smelting Chart Parchment Table
            VStack(spacing: 6) {
                HStack {
                    Text("VICTORIAN CUPOLA WORKS · 1892 METALLURGY")
                        .font(.system(size: 9.5, weight: .heavy, design: .serif))
                        .foregroundColor(Color(red: 0.36, green: 0.22, blue: 0.10))
                    Spacer()
                    Text("ρ = m / V")
                        .font(.system(size: 10.5, weight: .black, design: .monospaced))
                        .foregroundColor(Color(red: 0.62, green: 0.14, blue: 0.12))
                }

                HStack(spacing: 6) {
                    ForEach(metals, id: \.en) { m in
                        VStack(spacing: 2) {
                            Text(store.L(m.en, m.zh))
                                .font(.system(size: 11.5, weight: .black, design: .serif))
                                .foregroundColor(Color(red: 0.16, green: 0.10, blue: 0.06))
                            Text(m.rho)
                                .font(.system(size: 9.5, weight: .heavy, design: .monospaced))
                                .foregroundColor(Color(red: 0.24, green: 0.16, blue: 0.09))
                            Text(m.melt)
                                .font(.system(size: 10, weight: .black, design: .monospaced))
                                .foregroundColor(Color(red: 0.68, green: 0.18, blue: 0.10))
                        }
                        .frame(maxWidth: .infinity)
                        .padding(.vertical, 6)
                        .background(Color.black.opacity(0.06))
                        .clipShape(RoundedRectangle(cornerRadius: 6))
                    }
                }

                Text(store.L("Mold Placard: Hard-Metal Key Requires Melt > 900°C  ·  Cupola Blast Ceiling: 1150°C", "铸模铭牌：强力铁门钥匙须熔点 > 900°C  ·  鼓风熔炉极限温度：1150°C"))
                    .font(.system(size: 9.5, weight: .bold))
                    .foregroundColor(Color(red: 0.34, green: 0.20, blue: 0.10))
                    .multilineTextAlignment(.center)
            }
            .padding(11)
            .background(w4ParchmentGrad)
            .overlay(RoundedRectangle(cornerRadius: 10).stroke(w4Copper, lineWidth: 1.8))
            .clipShape(RoundedRectangle(cornerRadius: 10))

            // 4 Unmarked Ingots A–D (Dry Mass & Water Displacement) + Literal Pick Actions
            VStack(spacing: 6) {
                Text(store.L("UNMARKED INGOT BARS — DRY MASS & ARCHIMEDES DISPLACEMENT", "无铭牌金属锭 A–D —— 干重与阿基米德排水体积"))
                    .font(.system(size: 9.5, weight: .heavy, design: .monospaced))
                    .foregroundColor(w4Brass)

                HStack(spacing: 7) {
                    w4IngotPickCard(code: "A", mass: "584 g", vol: "80 cm³") {
                        store.handleAction("r37_pickIngot:A")
                    }
                    w4IngotPickCard(code: "B", mass: "474 g", vol: "60 cm³") {
                        store.handleAction("r37_pickIngot:B")
                    }
                    w4IngotPickCard(code: "C", mass: "445 g", vol: "50 cm³") {
                        store.handleAction("r37_pickIngot:C")
                    }
                    w4IngotPickCard(code: "D", mass: "452 g", vol: "40 cm³") {
                        store.handleAction("r37_pickIngot:D")
                    }
                }
            }

            secondaryButton(store.L("Close", "关闭")) { store.closeOverlay() }
        }
    }

    private func w4IngotPickCard(code: String, mass: String, vol: String, onPick: @escaping () -> Void) -> some View {
        Button(action: onPick) {
            VStack(spacing: 5) {
                Text("\(store.L("Bar", "锭")) \(code)")
                    .font(.system(size: 13, weight: .black, design: .monospaced))
                    .foregroundColor(w4Gold)

                // Stylized Unmarked Trapezoid Metal Bar
                RoundedRectangle(cornerRadius: 4)
                    .fill(LinearGradient(colors: [Color(white: 0.52), Color(white: 0.30)], startPoint: .top, endPoint: .bottom))
                    .frame(height: 22)
                    .overlay(Text(code).font(.system(size: 10, weight: .black, design: .monospaced)).foregroundColor(.white))

                Text(mass)
                    .font(.system(size: 11, weight: .black, design: .monospaced))
                    .foregroundColor(.white)
                Text(vol)
                    .font(.system(size: 10, weight: .bold, design: .monospaced))
                    .foregroundColor(w4BlueprintLine)
                Text(store.L("Take", "拿取"))
                    .font(.system(size: 9.5, weight: .heavy))
                    .foregroundColor(.black)
                    .frame(maxWidth: .infinity)
                    .padding(.vertical, 4)
                    .background(w4Brass)
                    .clipShape(RoundedRectangle(cornerRadius: 5))
            }
            .frame(maxWidth: .infinity)
            .padding(7)
            .background(Color.white.opacity(0.05))
            .overlay(RoundedRectangle(cornerRadius: 9).stroke(w4Brass.opacity(0.45), lineWidth: 1.2))
            .clipShape(RoundedRectangle(cornerRadius: 9))
        }
    }

    // MARK: - W4.27 Room 37: Blast-Furnace Counterweight Damper Governor
    var r37DamperRackModal: some View {
        let furnaceHot = store.flags.contains("r37_damper_open") || store.r37DamperSeq == ["A", "B", "C", "D"]
        let densitySlots = ["7.3", "7.9", "8.9", "11.3"]
        let bars: [(code: String, stats: String)] = [
            ("A", "584g / 80cm³"),
            ("B", "474g / 60cm³"),
            ("C", "445g / 50cm³"),
            ("D", "452g / 40cm³")
        ]
        let seated = Set(store.r37DamperSeq)

        return modalCard(title: "🔥 \(store.L("Cupola Blast Damper Governor", "化铁炉鼓风配重风门架"))", maxWidth: 460) {
            // Live Cupola Hearth Pyrometer
            HStack {
                Text(store.L("CUPOLA BLAST PYROMETER", "化铁炉实时高温计"))
                    .font(.system(size: 10, weight: .heavy, design: .monospaced))
                    .foregroundColor(w4Copper)
                Spacer()
                Text(furnaceHot ? "🔥 1150°C · \(store.L("FULL BLAST", "强风烈焰"))" : "500°C · \(store.L("DAMPED", "闷火低燃"))")
                    .font(.system(size: 14, weight: .black, design: .monospaced))
                    .foregroundColor(furnaceHot ? Color(red: 1.0, green: 0.72, blue: 0.24) : .white.opacity(0.75))
            }
            .padding(.horizontal, 12)
            .padding(.vertical, 8)
            .background(furnaceHot ? Color(red: 0.34, green: 0.12, blue: 0.04) : Color.white.opacity(0.05))
            .overlay(RoundedRectangle(cornerRadius: 9).stroke(furnaceHot ? Color.orange : w4Brass.opacity(0.45), lineWidth: 1.3))
            .clipShape(RoundedRectangle(cornerRadius: 9))

            // 4 Ascending Stamped Specific-Gravity Governor Cradles
            HStack(spacing: 8) {
                ForEach(0..<4, id: \.self) { i in
                    let hasBar = i < store.r37DamperSeq.count
                    VStack(spacing: 4) {
                        Text("\(densitySlots[i])")
                            .font(.system(size: 11.5, weight: .black, design: .monospaced))
                            .foregroundColor(w4Gold)
                        Text("g/cm³")
                            .font(.system(size: 8.5, weight: .bold, design: .monospaced))
                            .foregroundColor(.white.opacity(0.55))
                        Text(hasBar ? store.r37DamperSeq[i] : "—")
                            .font(.system(size: 20, weight: .black, design: .monospaced))
                            .foregroundColor(hasBar ? .black : .white.opacity(0.35))
                            .frame(maxWidth: .infinity)
                            .padding(.vertical, 7)
                            .background(hasBar ? w4Gold : Color.black.opacity(0.35))
                            .clipShape(RoundedRectangle(cornerRadius: 6))
                    }
                    .frame(maxWidth: .infinity)
                    .padding(7)
                    .background(Color.white.opacity(0.05))
                    .overlay(RoundedRectangle(cornerRadius: 9).stroke(hasBar ? w4Gold : Color.white.opacity(0.16), lineWidth: 1.2))
                    .clipShape(RoundedRectangle(cornerRadius: 9))
                }
            }

            // 4 Test-Weight Bar Placement Buttons
            HStack(spacing: 7) {
                ForEach(bars, id: \.code) { b in
                    let used = seated.contains(b.code)
                    Button { store.r37TapDamper(b.code) } label: {
                        VStack(spacing: 3) {
                            Text(used ? "✓ \(b.code)" : "\(store.L("Bar", "锭")) \(b.code)")
                                .font(.system(size: 13, weight: .black, design: .monospaced))
                                .foregroundColor(used ? .black : .white)
                            Text(b.stats)
                                .font(.system(size: 8.5, weight: .bold, design: .monospaced))
                                .foregroundColor(used ? .black.opacity(0.75) : w4Steel)
                                .lineLimit(1)
                        }
                        .frame(maxWidth: .infinity)
                        .padding(.vertical, 9)
                        .background(used ? Color.green.opacity(0.85) : Color.white.opacity(0.09))
                        .overlay(RoundedRectangle(cornerRadius: 8).stroke(w4Brass.opacity(0.55), lineWidth: 1.2))
                        .clipShape(RoundedRectangle(cornerRadius: 8))
                    }
                    .disabled(used)
                }
            }

            Text(store.L("Seat the four unmarked bars onto the governor cradles in strict ascending density order (7.3 → 7.9 → 8.9 → 11.3 g/cm³).", "按密度由小到大（7.3 → 7.9 → 8.9 → 11.3 g/cm³）的严格顺序，将四块金属锭依次挂入风门配重槽。"))
                .font(.system(size: 11))
                .foregroundColor(.white.opacity(0.74))
                .multilineTextAlignment(.center)

            HStack(spacing: 10) {
                secondaryButton(store.L("Reset", "重置")) {
                    store.r37DamperSeq = []
                    SoundManager.shared.playBrassClick()
                }
                secondaryButton(store.L("Close", "关闭")) { store.closeOverlay() }
            }
        }
    }

    // MARK: - W4.28 Room 37: Graphite Crucible in Tongs + Ingot C (Copper) Combine
    var inspectCrucibleModal: some View {
        let isLoaded = store.flags.contains("r37_crucible_loaded") || store.inv.contains("loadedCrucible")
        let holdingPart = store.selectedItem == "copperIngot" || store.selectedItem == "emptyCrucible"

        return w4CombineCard(
            title: "⚱️ \(store.L("Graphite Crucible in Tongs", "火钳夹持的石墨坩埚"))",
            baseAsset: "prop_empty_crucible",
            combinedAsset: "prop_loaded_crucible",
            baseSymbol: "cup.and.saucer.fill",
            combinedSymbol: "flame.circle.fill",
            isCombined: isLoaded,
            holdingCompanion: holdingPart,
            stampLine: "FOUNDRY HEARTH · 1150°C RATED GRAPHITE",
            statusReadyEN: "INGOT C SEATED — CRUCIBLE READY FOR BLAST HEARTH",
            statusReadyZH: "C 号红铜锭已入埚 — 可送入 1150°C 熔炉熔化",
            statusPendingEN: "Refractory graphite crucible gripped in iron tongs — bowl empty",
            statusPendingZH: "耐火石墨坩埚已由铁钳夹持 — 坩埚碗内尚空",
            hintHoldingEN: "✋ Holding Ingot C (Copper) — tap above to load it into the crucible bowl!",
            hintHoldingZH: "✋ 已拿起 C 号金属锭 — 点击上方坩埚装入！",
            hintNeedEN: "Select Ingot C (or Graphite Crucible) from the toolbox first, then tap above.",
            hintNeedZH: "请先从右侧工具箱选中「C号金属锭」（或石墨坩埚），再点击上方装填。",
            buttonEN: "Load Ingot into Crucible",
            buttonZH: "将金属锭装入坩埚",
            onCombine: { store.handleAction("r37_combineCrucible") }
        )
    }

    // =========================================================================
    // MARK: - ROOM 38: THE ALPINE RACK SWITCHHOUSE (2 Modals)
    // =========================================================================

    // MARK: - W4.29 Room 38: 16-Tooth Brass Spur Pinion + Bronze Cotter Pin Combine
    var inspectPinion16Modal: some View {
        let isKeyed = store.flags.contains("r38_pinion_keyed") || store.inv.contains("keyedPinion16")
        let holdingPart = store.selectedItem == "cotterPin" || store.selectedItem == "pinion16"

        return w4CombineCard(
            title: "⚙️ \(store.L("16-Tooth Brass Spur Pinion", "16齿黄铜正齿轮"))",
            baseAsset: "prop_egg_pinion",
            combinedAsset: "prop_brass_gear",
            baseSymbol: "gearshape",
            combinedSymbol: "gearshape.2.fill",
            isCombined: isKeyed,
            holdingCompanion: holdingPart,
            stampLine: "JUNGFRAU ABT-RACK · 16T HUB KEYWAY",
            statusReadyEN: "BRONZE COTTER PIN SEATED — KEYED 16T PINION READY FOR SHAFT 3",
            statusReadyZH: "青铜轴键开口销已锁紧 — 16齿齿轮可安装至齿轮箱",
            statusPendingEN: "16-tooth brass spur pinion — hub keyway empty (will slip without cotter pin)",
            statusPendingZH: "16齿黄铜正齿轮 — 中心键槽为空，缺少防打滑青铜开口销",
            hintHoldingEN: "✋ Holding Bronze Shaft Cotter Pin — tap above to seat it in the hub keyway!",
            hintHoldingZH: "✋ 已拿起青铜轴键开口销 — 点击上方齿轮键槽锁紧！",
            hintNeedEN: "Select Bronze Shaft Cotter Pin (or 16T Pinion) from the toolbox first, then tap above.",
            hintNeedZH: "请先从右侧工具箱选中「青铜轴键开口销」（或16齿齿轮），再点击上方装配。",
            buttonEN: "Seat Cotter Pin",
            buttonZH: "装入青铜开口销",
            onCombine: { store.handleAction("r38_combinePinion") }
        )
    }

    // MARK: - W4.30 Room 38: Two-Stage Compound Cast-Iron Semaphore Gearbox
    var r38GearboxModal: some View {
        let z1 = store.r38GearSlots.count > 0 ? store.r38GearSlots[0] : 0
        let z2 = store.r38GearSlots.count > 1 ? store.r38GearSlots[1] : 0
        let z3 = store.r38GearSlots.count > 2 ? store.r38GearSlots[2] : 0
        let z4 = store.r38GearSlots.count > 3 ? store.r38GearSlots[3] : 0
        let pinionUnlocked = store.flags.contains("r38_pinion_in")
        let palette = [15, 16, 24, 25, 28, 36]

        let s1Sum = z1 + z2
        let s2Sum = z3 + z4
        let s1OK = (z1 > 0 && z2 > 0 && s1Sum == 40)
        let s2OK = (z3 > 0 && z4 > 0 && s2Sum == 52)
        let ratioText: String = {
            if z1 > 0 && z2 > 0 && z3 > 0 && z4 > 0 {
                let num = z2 * z4
                let den = z1 * z3
                let g = w4GCD(num, den)
                return "\(num / g) : \(den / g)"
            }
            return "—"
        }()

        return modalCard(title: "⚙️ \(store.L("Two-Stage Compound Gearbox", "双级复式铸铁减速齿轮箱"))", maxWidth: 470) {
            // Compound Kinematics Formula & Center-Spacing Stamp
            HStack {
                VStack(alignment: .leading, spacing: 2) {
                    Text("STAGE 1: Z1 + Z2 = 40T   ·   STAGE 2: Z3 + Z4 = 52T")
                        .font(.system(size: 10, weight: .black, design: .monospaced))
                        .foregroundColor(w4Gold)
                    Text("RATIO = (Z2 / Z1) × (Z4 / Z3)")
                        .font(.system(size: 10, weight: .bold, design: .monospaced))
                        .foregroundColor(w4BlueprintLine)
                }
                Spacer()
                VStack(alignment: .trailing, spacing: 1) {
                    Text(store.L("RATIO", "减速比"))
                        .font(.system(size: 8.5, weight: .bold, design: .monospaced))
                        .foregroundColor(.white.opacity(0.6))
                    Text(ratioText)
                        .font(.system(size: 15, weight: .black, design: .monospaced))
                        .foregroundColor(.white)
                }
            }
            .padding(9)
            .background(w4BlueprintBg)
            .overlay(RoundedRectangle(cornerRadius: 9).stroke(w4BlueprintLine.opacity(0.5), lineWidth: 1.2))
            .clipShape(RoundedRectangle(cornerRadius: 9))

            // Two-Stage Cast-Iron Housing Schematic (Tap any slot Z1–Z4 to assign directly)
            HStack(spacing: 8) {
                // Stage 1: Z1 + Z2 = 40
                VStack(spacing: 6) {
                    HStack {
                        Text("STAGE 1").font(.system(size: 9.5, weight: .black, design: .monospaced)).foregroundColor(w4Brass)
                        Spacer()
                        Text("\(s1Sum)/40T")
                            .font(.system(size: 10, weight: .black, design: .monospaced))
                            .foregroundColor(s1OK ? .green : .white.opacity(0.75))
                    }
                    HStack(spacing: 8) {
                        w4GearSlotMenu(slot: 0, label: "Z1", teeth: z1, palette: palette, pinionUnlocked: pinionUnlocked)
                        Text("⇄").font(.system(size: 14, weight: .black)).foregroundColor(s1OK ? .green : w4Brass)
                        w4GearSlotMenu(slot: 1, label: "Z2", teeth: z2, palette: palette, pinionUnlocked: pinionUnlocked)
                    }
                }
                .frame(maxWidth: .infinity)
                .padding(9)
                .background(Color.white.opacity(0.05))
                .overlay(RoundedRectangle(cornerRadius: 10).stroke(s1OK ? Color.green : w4Brass.opacity(0.45), lineWidth: 1.3))
                .clipShape(RoundedRectangle(cornerRadius: 10))

                // Stage 2: Z3 + Z4 = 52
                VStack(spacing: 6) {
                    HStack {
                        Text("STAGE 2").font(.system(size: 9.5, weight: .black, design: .monospaced)).foregroundColor(w4Brass)
                        Spacer()
                        Text("\(s2Sum)/52T")
                            .font(.system(size: 10, weight: .black, design: .monospaced))
                            .foregroundColor(s2OK ? .green : .white.opacity(0.75))
                    }
                    HStack(spacing: 8) {
                        w4GearSlotMenu(slot: 2, label: "Z3", teeth: z3, palette: palette, pinionUnlocked: pinionUnlocked)
                        Text("⇄").font(.system(size: 14, weight: .black)).foregroundColor(s2OK ? .green : w4Brass)
                        w4GearSlotMenu(slot: 3, label: "Z4", teeth: z4, palette: palette, pinionUnlocked: pinionUnlocked)
                    }
                }
                .frame(maxWidth: .infinity)
                .padding(9)
                .background(Color.white.opacity(0.05))
                .overlay(RoundedRectangle(cornerRadius: 10).stroke(s2OK ? Color.green : w4Brass.opacity(0.45), lineWidth: 1.3))
                .clipShape(RoundedRectangle(cornerRadius: 10))
            }

            // 6-Gear Brass Spur Palette (15T, 16T, 24T, 25T, 28T, 36T)
            VStack(spacing: 5) {
                HStack {
                    Text(store.L("BRASS SPUR GEAR TRAY (TAP GEAR OR TAP Z1–Z4 ABOVE)", "黄铜齿轮托盘（点击齿轮自动顺位装入，或点上方 Z1–Z4 精确定位）"))
                        .font(.system(size: 9, weight: .bold))
                        .foregroundColor(.white.opacity(0.68))
                    Spacer()
                }
                HStack(spacing: 6) {
                    ForEach(palette, id: \.self) { teeth in
                        let locked16 = (teeth == 16 && !pinionUnlocked)
                        let assignedSlot = store.r38GearSlots.firstIndex(of: teeth)
                        let slotTag = assignedSlot.map { "Z\($0 + 1)" } ?? "—"
                        Button {
                            let targetSlot: Int
                            if let cur = assignedSlot {
                                targetSlot = (cur + 1) % 4
                            } else if let empty = store.r38GearSlots.firstIndex(of: 0) {
                                targetSlot = empty
                            } else {
                                targetSlot = 3
                            }
                            store.r38AssignGear(slot: targetSlot, teeth: teeth)
                        } label: {
                            VStack(spacing: 3) {
                                Image(systemName: locked16 ? "lock.fill" : "gearshape.fill")
                                    .font(.system(size: 14))
                                    .foregroundColor(locked16 ? .orange : (assignedSlot != nil ? .black : w4Gold))
                                Text("\(teeth)T")
                                    .font(.system(size: 11.5, weight: .black, design: .monospaced))
                                    .foregroundColor(locked16 ? .white.opacity(0.5) : (assignedSlot != nil ? .black : .white))
                                Text(locked16 ? store.L("LOCK", "待装") : slotTag)
                                    .font(.system(size: 8.5, weight: .black, design: .monospaced))
                                    .foregroundColor(locked16 ? .orange : (assignedSlot != nil ? .black.opacity(0.8) : .white.opacity(0.45)))
                            }
                            .frame(maxWidth: .infinity)
                            .padding(.vertical, 7)
                            .background(locked16 ? Color.white.opacity(0.04) : (assignedSlot != nil ? w4Gold : Color.white.opacity(0.08)))
                            .overlay(RoundedRectangle(cornerRadius: 8).stroke(locked16 ? Color.orange.opacity(0.5) : w4Brass.opacity(0.45), lineWidth: 1.1))
                            .clipShape(RoundedRectangle(cornerRadius: 8))
                        }
                    }
                }
            }

            HStack(spacing: 8) {
                primaryButton("⚙️ \(store.L("Engage Clutch", "扣合离合盖"))") { store.r38EngageGearbox() }
                secondaryButton(store.L("Clear", "清空")) {
                    store.r38GearSlots = [0, 0, 0, 0]
                    SoundManager.shared.playBrassClick()
                }
                secondaryButton(store.L("Close", "关闭")) { store.closeOverlay() }
            }
        }
    }

    private func w4GearSlotMenu(slot: Int, label: String, teeth: Int, palette: [Int], pinionUnlocked: Bool) -> some View {
        Menu {
            ForEach(palette, id: \.self) { t in
                let isLocked16 = (t == 16 && !pinionUnlocked)
                Button {
                    store.r38AssignGear(slot: slot, teeth: t)
                } label: {
                    Text(isLocked16 ? "🔒 16T (\(store.L("Keyed Pinion Needed", "需先安装16齿键销齿轮")))" : "\(t)T")
                }
            }
        } label: {
            VStack(spacing: 3) {
                Text(label)
                    .font(.system(size: 10, weight: .black, design: .monospaced))
                    .foregroundColor(w4Brass)
                ZStack {
                    Circle()
                        .fill(teeth > 0 ? w4Gold.opacity(0.22) : Color.black.opacity(0.45))
                        .overlay(Circle().stroke(teeth > 0 ? w4Gold : Color.white.opacity(0.25), style: StrokeStyle(lineWidth: 2, dash: teeth > 0 ? [] : [3, 3])))
                        .frame(width: 48, height: 48)
                    Text(teeth > 0 ? "\(teeth)T" : "?")
                        .font(.system(size: 13.5, weight: .black, design: .monospaced))
                        .foregroundColor(teeth > 0 ? w4Gold : .white.opacity(0.45))
                }
            }
            .frame(maxWidth: .infinity)
        }
    }

    private func w4GCD(_ a: Int, _ b: Int) -> Int {
        var x = abs(a)
        var y = abs(b)
        while y != 0 {
            let t = x % y
            x = y
            y = t
        }
        return max(1, x)
    }
}

private struct TriangleIndicatorW4: Shape {
    func path(in rect: CGRect) -> Path {
        var p = Path()
        p.move(to: CGPoint(x: rect.midX, y: rect.minY))
        p.addLine(to: CGPoint(x: rect.maxX, y: rect.maxY))
        p.addLine(to: CGPoint(x: rect.minX, y: rect.maxY))
        p.closeSubpath()
        return p
    }
}
