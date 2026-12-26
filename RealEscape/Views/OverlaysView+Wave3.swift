import SwiftUI
import UIKit

// MARK: - Wave 3 (Rooms 19–28) Expert & Grandmaster Interactive Puzzle Modals
extension StageOverlaysView {

    // MARK: - Shared Wave 3 Palette & Small Controls
    private var w3Brass: Color { Color(red: 0.90, green: 0.72, blue: 0.41) }
    private var w3Gold: Color { Color(red: 0.96, green: 0.82, blue: 0.44) }

    private func w3StepBtn(_ title: String, action: @escaping () -> Void) -> some View {
        Button(action: action) {
            Text(title)
                .font(.system(size: 11.5, weight: .bold, design: .monospaced))
                .foregroundColor(.white)
                .frame(maxWidth: .infinity)
                .padding(.vertical, 7)
                .background(Color.white.opacity(0.12))
                .overlay(RoundedRectangle(cornerRadius: 7).stroke(Color.white.opacity(0.18), lineWidth: 1))
                .clipShape(RoundedRectangle(cornerRadius: 7))
        }
    }

    // MARK: - W3.1 Room 19: Darkroom White Light vs Red Safelight Switchboard
    var r19SwitchboardModal: some View {
        let isRed = store.flags.contains("r19_red_light")
        let flasks: [(code: String, nameEN: String, nameZH: String, color: Color)] = [
            ("A", "Red", "红", Color(red: 0.90, green: 0.20, blue: 0.20)),
            ("B", "Blue", "蓝", Color(red: 0.20, green: 0.52, blue: 0.96)),
            ("C", "Green", "绿", Color(red: 0.18, green: 0.78, blue: 0.36)),
            ("D", "Yellow", "黄", Color(red: 0.95, green: 0.80, blue: 0.18))
        ]

        return modalCard(title: "💡 \(store.L("Darkroom Light Switchboard", "暗房双色照明控制盒"))", maxWidth: 450) {
            // Switch bar
            HStack(spacing: 12) {
                HStack(spacing: 8) {
                    Circle()
                        .fill(isRed ? Color(red: 0.95, green: 0.12, blue: 0.14) : Color(red: 1.0, green: 0.96, blue: 0.84))
                        .frame(width: 14, height: 14)
                        .shadow(color: isRed ? .red : .yellow, radius: 7)
                    VStack(alignment: .leading, spacing: 2) {
                        Text(isRed ? store.L("RED SAFELIGHT ACTIVE", "暗房红安全灯开启") : store.L("WHITE WORK LIGHT ACTIVE", "白炽照明灯开启"))
                            .font(.system(size: 11.5, weight: .black))
                            .foregroundColor(isRed ? Color(red: 1.0, green: 0.42, blue: 0.42) : w3Gold)
                        Text(isRed ? store.L("Safe for silver-halide paper", "可安全取出未曝光银盐相纸") : store.L("True color visible — fogs raw paper!", "可见真实试剂色标，但会令相纸曝光"))
                            .font(.system(size: 10))
                            .foregroundColor(.white.opacity(0.68))
                    }
                }
                Spacer()
                Button { store.r19ToggleLight() } label: {
                    Text(isRed ? store.L("Switch White", "切回白光") : store.L("Switch Red", "切换红灯"))
                        .font(.system(size: 11.5, weight: .heavy))
                        .foregroundColor(.black)
                        .padding(.horizontal, 12)
                        .padding(.vertical, 8)
                        .background(isRed ? Color(red: 0.96, green: 0.92, blue: 0.80) : Color(red: 0.94, green: 0.24, blue: 0.24))
                        .clipShape(RoundedRectangle(cornerRadius: 8))
                }
            }
            .padding(11)
            .background(isRed ? Color(red: 0.24, green: 0.03, blue: 0.04) : Color.white.opacity(0.06))
            .overlay(RoundedRectangle(cornerRadius: 10).stroke(isRed ? Color.red.opacity(0.65) : w3Brass.opacity(0.45), lineWidth: 1.3))
            .clipShape(RoundedRectangle(cornerRadius: 10))

            // 4 Reagent Flasks
            VStack(spacing: 6) {
                Text(store.L("REAGENT SHELF FLASKS", "试剂架四色玻璃瓶"))
                    .font(.system(size: 9.5, weight: .heavy)).tracking(1.3)
                    .foregroundColor(isRed ? Color.red.opacity(0.75) : w3Brass)
                HStack(spacing: 8) {
                    ForEach(flasks, id: \.code) { f in
                        let displayCol = isRed ? Color(red: 0.42, green: 0.11, blue: 0.12) : f.color
                        VStack(spacing: 5) {
                            ZStack {
                                RoundedRectangle(cornerRadius: 8)
                                    .fill(isRed ? Color(red: 0.16, green: 0.02, blue: 0.03) : Color.white.opacity(0.08))
                                    .frame(height: 54)
                                VStack(spacing: 2) {
                                    Rectangle()
                                        .fill(Color.white.opacity(isRed ? 0.25 : 0.45))
                                        .frame(width: 14, height: 8)
                                    RoundedRectangle(cornerRadius: 6)
                                        .fill(displayCol)
                                        .frame(width: 34, height: 30)
                                        .overlay(
                                            Text(f.code)
                                                .font(.system(size: 14, weight: .black, design: .monospaced))
                                                .foregroundColor(isRed ? Color(red: 0.15, green: 0.02, blue: 0.02) : .black.opacity(0.85))
                                        )
                                }
                            }
                            Text(isRed ? store.L("Mono", "单色") : store.L(f.nameEN, f.nameZH))
                                .font(.system(size: 10.5, weight: .bold))
                                .foregroundColor(isRed ? Color.red.opacity(0.6) : .white.opacity(0.88))
                        }
                        .frame(maxWidth: .infinity)
                    }
                }
            }
            .padding(10)
            .background(isRed ? Color(red: 0.18, green: 0.02, blue: 0.03) : Color.white.opacity(0.04))
            .overlay(RoundedRectangle(cornerRadius: 10).stroke(isRed ? Color.red.opacity(0.45) : Color.white.opacity(0.14), lineWidth: 1))
            .clipShape(RoundedRectangle(cornerRadius: 10))

            // Red-and-Cyan Exposure Chart
            ZStack {
                RoundedRectangle(cornerRadius: 10)
                    .fill(isRed
                          ? LinearGradient(colors: [Color(red: 0.62, green: 0.06, blue: 0.08), Color(red: 0.48, green: 0.04, blue: 0.06)], startPoint: .topLeading, endPoint: .bottomTrailing)
                          : LinearGradient(colors: [Color(red: 0.96, green: 0.94, blue: 0.88), Color(red: 0.90, green: 0.87, blue: 0.80)], startPoint: .topLeading, endPoint: .bottomTrailing))
                    .overlay(RoundedRectangle(cornerRadius: 10).stroke(isRed ? Color.red.opacity(0.75) : Color.black.opacity(0.35), lineWidth: 1.5))

                if isRed {
                    // Under Red Safelight, red decoys optically disappear leaving crisp dark cyan formula
                    VStack(spacing: 5) {
                        Text(store.L("EXPOSURE CHART (CYAN CHANNEL ISOLATED)", "曝光参数表（红灯滤除干扰线）"))
                            .font(.system(size: 9.5, weight: .heavy)).tracking(1.1)
                            .foregroundColor(Color(red: 0.08, green: 0.02, blue: 0.03).opacity(0.8))
                        Text("f/4 @ 4s  →  f/8")
                            .font(.system(size: 24, weight: .black, design: .monospaced))
                            .foregroundColor(Color(red: 0.04, green: 0.03, blue: 0.04))
                    }
                    .padding(.vertical, 14)
                } else {
                    // Under White Light, dense crimson optical clutter masks the cyan channel
                    ZStack {
                        Path { p in
                            for i in 0..<11 {
                                let x = CGFloat(i) * 38
                                p.move(to: CGPoint(x: x, y: 0))
                                p.addLine(to: CGPoint(x: x - 48, y: 86))
                                p.move(to: CGPoint(x: x - 20, y: 0))
                                p.addLine(to: CGPoint(x: x + 36, y: 86))
                            }
                        }
                        .stroke(Color(red: 0.88, green: 0.14, blue: 0.16).opacity(0.65), lineWidth: 2.4)

                        Text("f/2.8@9s  884  f/11@2s")
                            .font(.system(size: 19, weight: .black, design: .monospaced))
                            .foregroundColor(Color(red: 0.86, green: 0.12, blue: 0.14).opacity(0.85))
                            .rotationEffect(.degrees(-4))
                        Text("36 · f/5.6@7s · 19 · f/16")
                            .font(.system(size: 16, weight: .heavy, design: .monospaced))
                            .foregroundColor(Color(red: 0.90, green: 0.18, blue: 0.16).opacity(0.75))
                            .offset(y: 16)
                        Text("f/4 @ 4s → f/8")
                            .font(.system(size: 14, weight: .bold, design: .monospaced))
                            .foregroundColor(Color.cyan.opacity(0.26))
                    }
                    .frame(height: 82)
                    .clipped()
                }
            }
            .frame(height: 86)

            primaryButton(store.L("Step Back", "收回视线")) { store.closeOverlay() }
        }
    }

    // MARK: - W3.2 Room 19: Beseler 50mm Enlarger (Thin Lens & Reciprocity)
    var r19EnlargerModal: some View {
        let redOn = store.flags.contains("r19_red_light")
        let paperIn = store.flags.contains("r19_paper_in")
        let bellowsFrac = max(0.25, min(1.0, CGFloat(store.r19FocusV - 50) / 150.0))

        return modalCard(title: "📷 \(store.L("Beseler 50mm Optical Enlarger", "贝斯勒 50mm 光学放大机"))", maxWidth: 450) {
            // Optical spec placard
            HStack(spacing: 12) {
                Label("f = 50 mm", systemImage: "camera.aperture")
                Text("·")
                Label("u = 75 mm", systemImage: "arrow.up.and.down")
                Text("·")
                Text(store.L("Aperture: f/8", "光圈：f/8"))
            }
            .font(.system(size: 11.5, weight: .heavy, design: .monospaced))
            .foregroundColor(w3Gold)
            .frame(maxWidth: .infinity)
            .padding(.vertical, 8)
            .background(Color.white.opacity(0.06))
            .overlay(RoundedRectangle(cornerRadius: 8).stroke(w3Brass.opacity(0.45), lineWidth: 1))
            .clipShape(RoundedRectangle(cornerRadius: 8))

            // Safety Warnings
            if !redOn || !paperIn {
                VStack(alignment: .leading, spacing: 4) {
                    if !redOn {
                        Text("⚠️ \(store.L("White light is ON — switch to Red Safelight before exposing paper!", "当前开着白光——请先切换红安全灯，否则相纸会直接走光报废！"))")
                            .font(.system(size: 11, weight: .bold))
                            .foregroundColor(Color(red: 1.0, green: 0.45, blue: 0.40))
                    }
                    if !paperIn {
                        Text("⚠️ \(store.L("Easel is empty — select Unexposed Photo Paper and place it on the enlarger easel first.", "放相框尚未装纸——请先拿起「未曝光相纸」放入放大机底座。"))")
                            .font(.system(size: 11, weight: .bold))
                            .foregroundColor(Color(red: 0.98, green: 0.78, blue: 0.34))
                    }
                }
                .frame(maxWidth: .infinity, alignment: .leading)
                .padding(9)
                .background(Color.red.opacity(0.14))
                .overlay(RoundedRectangle(cornerRadius: 8).stroke(Color.red.opacity(0.5), lineWidth: 1))
                .clipShape(RoundedRectangle(cornerRadius: 8))
            }

            // Enlarger Bellows Schematic
            ZStack {
                RoundedRectangle(cornerRadius: 10)
                    .fill(redOn ? Color(red: 0.16, green: 0.03, blue: 0.04) : Color(red: 0.09, green: 0.09, blue: 0.11))
                    .overlay(RoundedRectangle(cornerRadius: 10).stroke(Color.white.opacity(0.16), lineWidth: 1))

                VStack(spacing: 2) {
                    RoundedRectangle(cornerRadius: 4)
                        .fill(Color(white: 0.24))
                        .frame(width: 78, height: 18)
                        .overlay(Text("50mm HEAD").font(.system(size: 8.5, weight: .heavy, design: .monospaced)).foregroundColor(.white.opacity(0.85)))
                    Rectangle()
                        .fill(Color(red: 0.40, green: 0.35, blue: 0.32))
                        .frame(width: 44, height: 18 + 38 * bellowsFrac)
                        .overlay(
                            VStack(spacing: 4) {
                                ForEach(0..<4, id: \.self) { _ in
                                    Rectangle().fill(Color.black.opacity(0.55)).frame(height: 1.5)
                                }
                            }
                        )
                    // Light cone
                    Path { p in
                        p.move(to: CGPoint(x: 100, y: 0))
                        p.addLine(to: CGPoint(x: 130, y: 0))
                        p.addLine(to: CGPoint(x: 185, y: 34))
                        p.addLine(to: CGPoint(x: 45, y: 34))
                        p.closeSubpath()
                    }
                    .fill(redOn ? Color.red.opacity(0.24) : Color.yellow.opacity(0.22))
                    .frame(width: 230, height: 34)

                    RoundedRectangle(cornerRadius: 3)
                        .fill(paperIn ? Color(red: 0.94, green: 0.91, blue: 0.85) : Color.white.opacity(0.14))
                        .frame(width: 156, height: 12)
                        .overlay(
                            Text(paperIn ? store.L("8×10 PAPER LOADED", "已装 8×10 银盐相纸") : store.L("EMPTY EASEL", "空放相框"))
                                .font(.system(size: 8, weight: .black))
                                .foregroundColor(paperIn ? .black : .white.opacity(0.5))
                        )
                }
                .padding(.vertical, 10)
            }
            .frame(height: 146)

            // Focus Bellows v & Exposure Timer Steppers
            HStack(spacing: 10) {
                VStack(spacing: 6) {
                    Text(store.L("FOCUS BELLOWS (v)", "调焦皮腔像距 (v)"))
                        .font(.system(size: 10, weight: .bold)).foregroundColor(.white.opacity(0.7))
                    Text("\(store.r19FocusV) mm")
                        .font(.system(size: 22, weight: .black, design: .monospaced))
                        .foregroundColor(w3Gold)
                    HStack(spacing: 6) {
                        w3StepBtn("−10") { store.r19StepFocus(-10) }
                        w3StepBtn("+10") { store.r19StepFocus(10) }
                    }
                }
                .frame(maxWidth: .infinity).padding(10)
                .background(Color.white.opacity(0.05))
                .overlay(RoundedRectangle(cornerRadius: 10).stroke(Color.white.opacity(0.16), lineWidth: 1))
                .clipShape(RoundedRectangle(cornerRadius: 10))

                VStack(spacing: 6) {
                    Text(store.L("TIMER @ f/8", "f/8 曝光定时"))
                        .font(.system(size: 10, weight: .bold)).foregroundColor(.white.opacity(0.7))
                    Text("\(store.r19ExposeSec) s")
                        .font(.system(size: 22, weight: .black, design: .monospaced))
                        .foregroundColor(Color(red: 1.0, green: 0.44, blue: 0.36))
                    HStack(spacing: 6) {
                        w3StepBtn("−2") { store.r19StepExposure(-2) }
                        w3StepBtn("+2") { store.r19StepExposure(2) }
                    }
                }
                .frame(maxWidth: .infinity).padding(10)
                .background(Color.white.opacity(0.05))
                .overlay(RoundedRectangle(cornerRadius: 10).stroke(Color.white.opacity(0.16), lineWidth: 1))
                .clipShape(RoundedRectangle(cornerRadius: 10))
            }

            HStack(spacing: 10) {
                primaryButton("⚡ \(store.L("Flash Expose", "闪光曝光"))") { store.r19FlashEnlarger() }
                secondaryButton(store.L("Close", "关闭")) { store.closeOverlay() }
            }
        }
    }

    // MARK: - W3.3 Room 19: 3 Stainless Chemical Developing Trays
    var r19ChemicalTraysModal: some View {
        let isFixed = store.flags.contains("r19_print_fixed")
        let trays: [(step: Int, en: String, zh: String, tint: Color)] = [
            (1, "1. Developer", "1. 显影液", Color(red: 0.72, green: 0.56, blue: 0.30)),
            (2, "2. Stop Bath", "2. 停显液", Color(red: 0.68, green: 0.40, blue: 0.28)),
            (3, "3. Fixer", "3. 定影液", Color(red: 0.36, green: 0.66, blue: 0.78))
        ]
        let prints: [(code: String, digit: String)] = [("A", "6"), ("B", "2"), ("C", "9"), ("D", "4")]

        return modalCard(title: "🧪 \(store.L("Stainless Developing Trays", "不锈钢暗房冲洗药盘"))", maxWidth: 450) {
            HStack(spacing: 8) {
                ForEach(trays, id: \.step) { t in
                    let done = isFixed || store.r19BathStep >= t.step
                    Button { store.r19DipTray(t.step) } label: {
                        VStack(spacing: 7) {
                            ZStack {
                                RoundedRectangle(cornerRadius: 8)
                                    .fill(t.tint.opacity(done ? 0.42 : 0.20))
                                    .frame(height: 54)
                                    .overlay(RoundedRectangle(cornerRadius: 8).stroke(done ? Color.green : Color.white.opacity(0.28), lineWidth: 1.4))
                                Text(done ? "✓" : "\(t.step)")
                                    .font(.system(size: 20, weight: .black, design: .monospaced))
                                    .foregroundColor(done ? .green : .white)
                            }
                            Text(store.L(t.en, t.zh))
                                .font(.system(size: 11, weight: .bold))
                                .foregroundColor(.white)
                                .lineLimit(1)
                        }
                        .frame(maxWidth: .infinity)
                        .padding(8)
                        .background(Color.white.opacity(0.05))
                        .clipShape(RoundedRectangle(cornerRadius: 10))
                    }
                }
            }

            if isFixed {
                VStack(spacing: 8) {
                    Text(store.L("FIXED B&W CONTACT SHEET — ETCHED FLASK BASES", "已定影黑白印相样片——试剂瓶底铭刻数字"))
                        .font(.system(size: 9.5, weight: .heavy)).tracking(1.0)
                        .foregroundColor(Color(white: 0.18))
                    HStack(spacing: 8) {
                        ForEach(prints, id: \.code) { p in
                            VStack(spacing: 3) {
                                Text(p.code)
                                    .font(.system(size: 11, weight: .bold, design: .monospaced))
                                    .foregroundColor(Color(white: 0.72))
                                Text(p.digit)
                                    .font(.system(size: 24, weight: .black, design: .serif))
                                    .foregroundColor(.white)
                            }
                            .frame(maxWidth: .infinity).padding(.vertical, 8)
                            .background(Color(white: 0.11))
                            .overlay(RoundedRectangle(cornerRadius: 6).stroke(Color(white: 0.45), lineWidth: 1))
                            .clipShape(RoundedRectangle(cornerRadius: 6))
                        }
                    }
                    Text("A = 6  ·  B = 2  ·  C = 9  ·  D = 4")
                        .font(.system(size: 15, weight: .black, design: .monospaced))
                        .foregroundColor(Color(white: 0.10))
                }
                .padding(12)
                .background(Color(white: 0.92))
                .overlay(RoundedRectangle(cornerRadius: 10).stroke(Color.black, lineWidth: 2))
                .clipShape(RoundedRectangle(cornerRadius: 10))
            } else {
                Text(store.L("Dip the latent exposed sheet strictly in chemical order: Developer → Stop Bath → Fixer. (\(store.r19BathStep)/3 complete)", "请将潜影相纸严格按「显影液 → 停显液 → 定影液」顺序浸入三只不锈钢药盘。（当前进度 \(store.r19BathStep)/3）"))
                    .font(.system(size: 12))
                    .foregroundColor(.white.opacity(0.76))
                    .multilineTextAlignment(.center)
                    .padding(.vertical, 8)
            }

            secondaryButton(store.L("Close", "关闭")) { store.closeOverlay() }
        }
    }

    // MARK: - W3.4 Room 20: 4-Gate Cascaded IEEE Boolean Logic Board (Zero Answer Hints!)
    var r20LogicBoardModal: some View {
        let a = store.r20LogicBits.count > 0 ? store.r20LogicBits[0] : false
        let b = store.r20LogicBits.count > 1 ? store.r20LogicBits[1] : false
        let c = store.r20LogicBits.count > 2 ? store.r20LogicBits[2] : false
        let d = store.r20LogicBits.count > 3 ? store.r20LogicBits[3] : false

        let g1 = (a != b)
        let g2 = (b || c)
        let g3 = (g1 && d)
        let g4 = (g2 != c)
        let labels = ["A", "B", "C", "D"]

        return modalCard(title: "🔌 \(store.L("IEEE Orbital Logic PCB", "轨道舱 IEEE 逻辑电路板"))", maxWidth: 460) {
            // 4 Binary Input Switches
            HStack(spacing: 8) {
                ForEach(0..<4, id: \.self) { i in
                    let on = i < store.r20LogicBits.count ? store.r20LogicBits[i] : false
                    Button { store.r20ToggleBit(i) } label: {
                        VStack(spacing: 5) {
                            Text(labels[i])
                                .font(.system(size: 13, weight: .black, design: .monospaced))
                                .foregroundColor(on ? .black : .white)
                            Text(on ? "1 (HIGH)" : "0 (LOW)")
                                .font(.system(size: 10, weight: .heavy, design: .monospaced))
                                .foregroundColor(on ? .black.opacity(0.85) : .white.opacity(0.65))
                        }
                        .frame(maxWidth: .infinity).padding(.vertical, 10)
                        .background(on ? Color(red: 0.34, green: 0.94, blue: 0.62) : Color.white.opacity(0.08))
                        .overlay(RoundedRectangle(cornerRadius: 9).stroke(on ? Color.green : Color.white.opacity(0.22), lineWidth: 1.4))
                        .clipShape(RoundedRectangle(cornerRadius: 9))
                    }
                }
            }

            // 4 IEEE Gate Blocks on dark green PCB
            VStack(spacing: 8) {
                HStack(spacing: 8) {
                    w3GateBlock(id: "G1", expr: "A ⊕ B", kind: .xor, active: g1)
                    w3GateBlock(id: "G2", expr: "B ∨ C", kind: .or, active: g2)
                }
                HStack(spacing: 8) {
                    w3GateBlock(id: "G3", expr: "G1 ∧ D", kind: .and, active: g3)
                    w3GateBlock(id: "G4", expr: "G2 ⊕ C", kind: .xor, active: g4)
                }
            }
            .padding(10)
            .background(Color(red: 0.04, green: 0.11, blue: 0.08))
            .overlay(RoundedRectangle(cornerRadius: 10).stroke(Color(red: 0.24, green: 0.54, blue: 0.38).opacity(0.55), lineWidth: 1.4))
            .clipShape(RoundedRectangle(cornerRadius: 10))

            Text(store.L("Illuminate all 4 status LEDs GREEN (1) simultaneously to unlock orbital life-support power.", "拨动 A、B、C、D 四个二进制开关，使 G1–G4 四个门电路状态灯全部同时亮起绿灯（1）。"))
                .font(.system(size: 12)).foregroundColor(.white.opacity(0.75)).multilineTextAlignment(.center)

            secondaryButton(store.L("Close", "关闭")) { store.closeOverlay() }
        }
    }

    private enum W3GateKind { case and, or, xor }

    private func w3GateBlock(id: String, expr: String, kind: W3GateKind, active: Bool) -> some View {
        HStack(spacing: 8) {
            // IEEE Gate Symbol
            ZStack {
                switch kind {
                case .and:
                    Path { p in
                        p.move(to: CGPoint(x: 4, y: 4))
                        p.addLine(to: CGPoint(x: 18, y: 4))
                        p.addArc(center: CGPoint(x: 18, y: 16), radius: 12, startAngle: .degrees(-90), endAngle: .degrees(90), clockwise: false)
                        p.addLine(to: CGPoint(x: 4, y: 28))
                        p.closeSubpath()
                    }
                    .stroke(w3Gold, lineWidth: 2)
                case .or:
                    Path { p in
                        p.move(to: CGPoint(x: 4, y: 4))
                        p.addQuadCurve(to: CGPoint(x: 32, y: 16), control: CGPoint(x: 20, y: 4))
                        p.addQuadCurve(to: CGPoint(x: 4, y: 28), control: CGPoint(x: 20, y: 28))
                        p.addQuadCurve(to: CGPoint(x: 4, y: 4), control: CGPoint(x: 12, y: 16))
                    }
                    .stroke(w3Gold, lineWidth: 2)
                case .xor:
                    Path { p in
                        p.move(to: CGPoint(x: 8, y: 4))
                        p.addQuadCurve(to: CGPoint(x: 34, y: 16), control: CGPoint(x: 23, y: 4))
                        p.addQuadCurve(to: CGPoint(x: 8, y: 28), control: CGPoint(x: 23, y: 28))
                        p.addQuadCurve(to: CGPoint(x: 8, y: 4), control: CGPoint(x: 15, y: 16))
                        p.move(to: CGPoint(x: 3, y: 4))
                        p.addQuadCurve(to: CGPoint(x: 3, y: 28), control: CGPoint(x: 10, y: 16))
                    }
                    .stroke(w3Gold, lineWidth: 2)
                }
            }
            .frame(width: 36, height: 32)

            VStack(alignment: .leading, spacing: 2) {
                Text(id).font(.system(size: 11, weight: .black, design: .monospaced)).foregroundColor(w3Brass)
                Text(expr).font(.system(size: 13, weight: .bold, design: .monospaced)).foregroundColor(.white)
            }
            Spacer()
            Circle()
                .fill(active ? Color.green : Color(red: 0.85, green: 0.18, blue: 0.20))
                .frame(width: 14, height: 14)
                .shadow(color: active ? .green : .red, radius: 6)
        }
        .padding(.horizontal, 10).padding(.vertical, 9)
        .frame(maxWidth: .infinity)
        .background(Color.white.opacity(0.05))
        .overlay(RoundedRectangle(cornerRadius: 8).stroke(active ? Color.green.opacity(0.75) : Color.red.opacity(0.4), lineWidth: 1.2))
        .clipShape(RoundedRectangle(cornerRadius: 8))
    }

    // MARK: - W3.5 Room 20: 3-Axis Dalton Partial-Pressure Gas Manifold
    var r20GasPanelModal: some View {
        let v1 = store.r20GasTurns.count > 0 ? store.r20GasTurns[0] : 0
        let v2 = store.r20GasTurns.count > 1 ? store.r20GasTurns[1] : 0
        let v3 = store.r20GasTurns.count > 2 ? store.r20GasTurns[2] : 0

        let o2 = 4 * v1 + 2 * v2 + 1 * v3
        let n2 = 15 * v3
        let he = 2 * v2
        let total = o2 + n2 + he
        let allOK = (o2 == 21 && n2 == 75 && he == 4)

        let cyls: [(title: String, sub: String, delta: String)] = [
            ("CYL 1", store.L("Pure O₂", "纯氧瓶"), "+4 O₂"),
            ("CYL 2", store.L("Heliox", "氦氧混合"), "+2 O₂ · +2 He"),
            ("CYL 3", store.L("Nitrox", "氮氧混合"), "+1 O₂ · +15 N₂")
        ]

        return modalCard(title: "🛸 \(store.L("Dalton 3-Axis Gas Manifold", "道尔顿三轴分压混气面板"))", maxWidth: 460) {
            HStack {
                Text(store.L("CABIN TOTAL PRESSURE", "气闸总压"))
                    .font(.system(size: 10.5, weight: .heavy)).foregroundColor(.white.opacity(0.68))
                Spacer()
                Text("\(total) / 100 kPa")
                    .font(.system(size: 16, weight: .black, design: .monospaced))
                    .foregroundColor(allOK ? .green : (total > 100 ? .red : w3Gold))
            }
            .padding(.horizontal, 12).padding(.vertical, 8)
            .background(Color.white.opacity(0.06))
            .overlay(RoundedRectangle(cornerRadius: 8).stroke(allOK ? Color.green : Color.white.opacity(0.16), lineWidth: 1.2))
            .clipShape(RoundedRectangle(cornerRadius: 8))

            // 3 Partial-Pressure Target Meters
            HStack(spacing: 8) {
                w3GasMeter(gas: "O₂", current: o2, target: 21, tint: Color(red: 0.34, green: 0.80, blue: 1.0))
                w3GasMeter(gas: "N₂", current: n2, target: 75, tint: Color(red: 0.66, green: 0.60, blue: 1.0))
                w3GasMeter(gas: "He", current: he, target: 4, tint: Color(red: 0.98, green: 0.72, blue: 0.32))
            }

            // 3 Cylinder Valve Steppers
            HStack(spacing: 8) {
                ForEach(0..<3, id: \.self) { i in
                    let turns = i < store.r20GasTurns.count ? store.r20GasTurns[i] : 0
                    VStack(spacing: 5) {
                        Text(cyls[i].title).font(.system(size: 11, weight: .black)).foregroundColor(w3Gold)
                        Text(cyls[i].sub).font(.system(size: 9.5, weight: .semibold)).foregroundColor(.white.opacity(0.7))
                        Text(cyls[i].delta).font(.system(size: 9, weight: .bold, design: .monospaced)).foregroundColor(Color(red: 0.45, green: 0.92, blue: 0.74))
                        Text("\(turns)")
                            .font(.system(size: 22, weight: .black, design: .monospaced)).foregroundColor(.white)
                        HStack(spacing: 6) {
                            w3StepBtn("−") { store.r20StepGas(index: i, delta: -1) }
                            w3StepBtn("+") { store.r20StepGas(index: i, delta: 1) }
                        }
                    }
                    .frame(maxWidth: .infinity).padding(8)
                    .background(Color.white.opacity(0.05))
                    .overlay(RoundedRectangle(cornerRadius: 10).stroke(Color.white.opacity(0.16), lineWidth: 1))
                    .clipShape(RoundedRectangle(cornerRadius: 10))
                }
            }

            secondaryButton(store.L("Close", "关闭")) { store.closeOverlay() }
        }
    }

    private func w3GasMeter(gas: String, current: Int, target: Int, tint: Color) -> some View {
        let ok = current == target
        let barCol: Color = ok ? .green : (current > target ? .red : tint)
        return VStack(spacing: 4) {
            Text(gas).font(.system(size: 11, weight: .black)).foregroundColor(.white.opacity(0.75))
            Text("\(current) / \(target)")
                .font(.system(size: 14, weight: .black, design: .monospaced))
                .foregroundColor(barCol)
            Text("kPa").font(.system(size: 9, design: .monospaced)).foregroundColor(.white.opacity(0.5))
            GeometryReader { g in
                ZStack(alignment: .leading) {
                    Capsule().fill(Color.white.opacity(0.12))
                    Capsule().fill(barCol)
                        .frame(width: g.size.width * min(1.0, CGFloat(max(0, current)) / CGFloat(max(1, target))))
                }
            }
            .frame(height: 6)
        }
        .frame(maxWidth: .infinity).padding(8)
        .background(Color.white.opacity(0.05))
        .overlay(RoundedRectangle(cornerRadius: 9).stroke(ok ? Color.green : Color.white.opacity(0.16), lineWidth: 1.3))
        .clipShape(RoundedRectangle(cornerRadius: 9))
    }

    // MARK: - W3.6 Room 21: 3 Brass Wood-Glue Spool Clamps
    var r21ClampsModal: some View {
        let released = Set(store.r21ClampSeq)
        let clamps: [(id: String, en: String, zh: String, strainEN: String, strainZH: String, arrow: String)] = [
            ("Left", "Left", "左侧夹", "Edge Shear →", "边侧剪切 →", "→"),
            ("Center", "Center", "中央主夹", "⬇ Arch Peak ⬆", "⬇ 拱顶主压 ⬆", "⇕"),
            ("Right", "Right", "右侧夹", "← Edge Shear", "← 边侧剪切", "←")
        ]

        return modalCard(title: "🎻 \(store.L("Spruce Belly Wood-Glue Clamps", "云杉琴板黄铜木胶夹"))", maxWidth: 450) {
            // Violin spruce belly with strain arrows
            ZStack {
                RoundedRectangle(cornerRadius: 12)
                    .fill(LinearGradient(colors: [Color(red: 0.74, green: 0.46, blue: 0.19), Color(red: 0.52, green: 0.28, blue: 0.10)], startPoint: .top, endPoint: .bottom))
                    .overlay(RoundedRectangle(cornerRadius: 12).stroke(w3Brass.opacity(0.75), lineWidth: 2))

                // Spruce grain & center bridge line
                Rectangle().fill(Color.black.opacity(0.28)).frame(width: 2)

                HStack(spacing: 10) {
                    ForEach(clamps, id: \.id) { c in
                        let isOff = released.contains(c.id)
                        VStack(spacing: 5) {
                            Circle()
                                .fill(isOff ? Color.green.opacity(0.85) : Color(red: 0.92, green: 0.74, blue: 0.36))
                                .frame(width: 34, height: 34)
                                .overlay(
                                    Text(isOff ? "✓" : c.arrow)
                                        .font(.system(size: 16, weight: .black))
                                        .foregroundColor(.black)
                                )
                                .shadow(color: .black.opacity(0.5), radius: 3, y: 2)
                            Text(store.L(c.strainEN, c.strainZH))
                                .font(.system(size: 9.5, weight: .heavy))
                                .foregroundColor(isOff ? Color.green : Color(red: 1.0, green: 0.92, blue: 0.72))
                                .padding(.horizontal, 6).padding(.vertical, 3)
                                .background(Color.black.opacity(0.45))
                                .clipShape(Capsule())
                        }
                        .frame(maxWidth: .infinity)
                        .opacity(isOff ? 0.55 : 1.0)
                    }
                }
                .padding(.horizontal, 8)
            }
            .frame(height: 112)

            // Release order pills
            HStack(spacing: 8) {
                ForEach(0..<3, id: \.self) { i in
                    let tag = i < store.r21ClampSeq.count ? store.r21ClampSeq[i] : "—"
                    Text("\(i + 1). \(tag)")
                        .font(.system(size: 11.5, weight: .heavy, design: .monospaced))
                        .foregroundColor(i < store.r21ClampSeq.count ? w3Gold : .white.opacity(0.4))
                        .frame(maxWidth: .infinity).padding(.vertical, 6)
                        .background(Color.white.opacity(0.06))
                        .clipShape(Capsule())
                }
            }

            // 3 Release Buttons
            HStack(spacing: 8) {
                ForEach(clamps, id: \.id) { c in
                    let done = released.contains(c.id)
                    Button { store.r21ReleaseClamp(c.id) } label: {
                        Text(done ? "✓ \(store.L(c.en, c.zh))" : store.L("Release \(c.en)", "松开\(c.zh)"))
                            .font(.system(size: 11.5, weight: .heavy))
                            .foregroundColor(done ? .black : .white)
                            .frame(maxWidth: .infinity).padding(.vertical, 10)
                            .background(done ? Color.green : Color.white.opacity(0.10))
                            .overlay(RoundedRectangle(cornerRadius: 8).stroke(w3Brass.opacity(0.55), lineWidth: 1.2))
                            .clipShape(RoundedRectangle(cornerRadius: 8))
                    }
                    .disabled(done)
                }
            }

            Text(store.L("Observe the strain arrows across the arched spruce belly. Relieve the clamps in the safe load-balancing sequence!", "观察云杉拱板上的应力箭头，按不震裂胶缝的安全卸荷顺序依次松开三只黄铜木胶夹！"))
                .font(.system(size: 11.5)).foregroundColor(.white.opacity(0.75)).multilineTextAlignment(.center)

            HStack(spacing: 10) {
                secondaryButton(store.L("Reset", "重置")) {
                    store.r21ClampSeq = []
                    SoundManager.shared.playBrassClick()
                }
                secondaryButton(store.L("Close", "关闭")) { store.closeOverlay() }
            }
        }
    }

    // MARK: - W3.7 Room 21: 4 Suspended Master Violins Vernier Caliper Rack
    var r21CaliperRackModal: some View {
        let violins: [(roman: String, len: Int, wid: Int)] = [
            ("I", 75, 25),
            ("II", 80, 16),
            ("III", 84, 12),
            ("IV", 72, 18)
        ]
        let idx = max(0, min(violins.count - 1, store.r21ViolinIdx))
        let sel = violins[idx]
        let benchOpened = store.flags.contains("r21_bench_open")
            || store.flags.contains("r21_clamps_ok")
            || store.flags.contains("r21_clamps_done")
            || store.r21ClampSeq == ["Center", "Left", "Right"]

        return modalCard(title: "📏 \(store.L("Brass Vernier Caliper Rack", "大师提琴黄铜游标卡尺架"))", maxWidth: 450) {
            // Violin I–IV Tabs
            HStack(spacing: 8) {
                ForEach(0..<4, id: \.self) { i in
                    let active = (idx == i)
                    Button {
                        store.r21ViolinIdx = i
                        SoundManager.shared.playTumblerTick()
                    } label: {
                        Text("\(store.L("Violin", "提琴")) \(violins[i].roman)")
                            .font(.system(size: 12, weight: .black, design: .serif))
                            .foregroundColor(active ? .black : .white)
                            .frame(maxWidth: .infinity).padding(.vertical, 8)
                            .background(active ? w3Gold : Color.white.opacity(0.08))
                            .overlay(RoundedRectangle(cornerRadius: 8).stroke(w3Brass.opacity(0.55), lineWidth: 1.2))
                            .clipShape(RoundedRectangle(cornerRadius: 8))
                    }
                }
            }

            // Caliper Measurement Readout Visual
            HStack(spacing: 14) {
                // Stylized F-hole silhouette with caliper arrows
                ZStack {
                    RoundedRectangle(cornerRadius: 10)
                        .fill(LinearGradient(colors: [Color(red: 0.45, green: 0.24, blue: 0.09), Color(red: 0.28, green: 0.14, blue: 0.05)], startPoint: .topLeading, endPoint: .bottomTrailing))
                        .overlay(RoundedRectangle(cornerRadius: 10).stroke(w3Brass.opacity(0.65), lineWidth: 1.5))
                    VStack(spacing: 2) {
                        Text("↕").font(.system(size: 15, weight: .black)).foregroundColor(w3Gold)
                        Text("ƒ").font(.system(size: 52, weight: .regular, design: .serif)).foregroundColor(Color(red: 0.08, green: 0.04, blue: 0.02))
                        Text("↔").font(.system(size: 15, weight: .black)).foregroundColor(w3Gold)
                    }
                }
                .frame(width: 96, height: 112)

                VStack(alignment: .leading, spacing: 8) {
                    Text("\(store.L("MASTER VIOLIN", "佛罗伦萨名琴")) \(sel.roman)")
                        .font(.system(size: 11, weight: .heavy)).tracking(1.2).foregroundColor(w3Brass)
                    HStack(spacing: 10) {
                        VStack(alignment: .leading, spacing: 2) {
                            Text("↕ L (\(store.L("F-Hole", "孔长")))").font(.system(size: 10, weight: .bold)).foregroundColor(.white.opacity(0.65))
                            Text("\(sel.len) mm").font(.system(size: 22, weight: .black, design: .monospaced)).foregroundColor(.white)
                        }
                        Spacer()
                        VStack(alignment: .leading, spacing: 2) {
                            Text("↔ W (\(store.L("Width", "孔距")))").font(.system(size: 10, weight: .bold)).foregroundColor(.white.opacity(0.65))
                            Text("\(sel.wid) mm").font(.system(size: 22, weight: .black, design: .monospaced)).foregroundColor(w3Gold)
                        }
                    }
                }
                .frame(maxWidth: .infinity)
            }
            .padding(12)
            .background(Color.white.opacity(0.05))
            .overlay(RoundedRectangle(cornerRadius: 10).stroke(Color.white.opacity(0.15), lineWidth: 1))
            .clipShape(RoundedRectangle(cornerRadius: 10))

            // Quick reference strip for all 4 violins
            HStack(spacing: 6) {
                ForEach(0..<4, id: \.self) { i in
                    let v = violins[i]
                    VStack(spacing: 2) {
                        Text(v.roman).font(.system(size: 10.5, weight: .black, design: .serif)).foregroundColor(w3Gold)
                        Text("L \(v.len)").font(.system(size: 9.5, weight: .bold, design: .monospaced)).foregroundColor(.white)
                        Text("W \(v.wid)").font(.system(size: 9.5, weight: .bold, design: .monospaced)).foregroundColor(.white.opacity(0.7))
                    }
                    .frame(maxWidth: .infinity).padding(.vertical, 6)
                    .background(idx == i ? w3Brass.opacity(0.22) : Color.white.opacity(0.04))
                    .overlay(RoundedRectangle(cornerRadius: 7).stroke(idx == i ? w3Gold : Color.white.opacity(0.12), lineWidth: 1))
                    .clipShape(RoundedRectangle(cornerRadius: 7))
                }
            }

            if benchOpened {
                HStack(spacing: 8) {
                    Text("🎻")
                    Text(store.L("Cremonese Bench Inlay Emblem:", "工作台克雷莫纳嵌标："))
                        .font(.system(size: 11.5, weight: .bold)).foregroundColor(.white.opacity(0.85))
                    Text("↕ / ↔")
                        .font(.system(size: 15, weight: .black, design: .monospaced)).foregroundColor(w3Gold)
                }
                .padding(.horizontal, 12).padding(.vertical, 7)
                .background(w3Brass.opacity(0.16))
                .overlay(Capsule().stroke(w3Gold.opacity(0.75), lineWidth: 1.2))
                .clipShape(Capsule())
            }

            primaryButton(store.L("Step Back", "收回视线")) { store.closeOverlay() }
        }
    }

    // MARK: - W3.8 Room 21: 4-String Violin Tuning Cradle (Zero Calculated Pitch Numbers!)
    var r21StringsModal: some View {
        let strings: [(roman: String, gauge: String, tension: String, thickness: CGFloat)] = [
            ("I", "0.60 mm", "9 kg", 2.4),
            ("II", "0.80 mm", "4 kg", 4.0),
            ("III", "0.50 mm", "16 kg", 1.5),
            ("IV", "0.75 mm", "9 kg", 3.4)
        ]

        return modalCard(title: "🎼 \(store.L("4-String Violin Tuning Cradle", "四弦小提琴定音弦架"))", maxWidth: 450) {
            VStack(spacing: 8) {
                ForEach(strings, id: \.roman) { s in
                    HStack(spacing: 10) {
                        Text(s.roman)
                            .font(.system(size: 15, weight: .black, design: .serif))
                            .foregroundColor(w3Gold)
                            .frame(width: 28)

                        // Visual proportional gut/steel string thickness
                        Rectangle()
                            .fill(LinearGradient(colors: [Color(white: 0.78), w3Gold, Color(white: 0.78)], startPoint: .leading, endPoint: .trailing))
                            .frame(height: s.thickness)
                            .clipShape(Capsule())

                        Text("\(s.gauge) · \(s.tension)")
                            .font(.system(size: 12, weight: .heavy, design: .monospaced))
                            .foregroundColor(.white)
                            .frame(width: 126, alignment: .trailing)
                    }
                    .padding(.horizontal, 12).padding(.vertical, 9)
                    .background(Color.white.opacity(0.05))
                    .overlay(RoundedRectangle(cornerRadius: 8).stroke(Color.white.opacity(0.14), lineWidth: 1))
                    .clipShape(RoundedRectangle(cornerRadius: 8))
                }
            }

            // Standard Tuning Emblem (Zero Pitch Numbers)
            VStack(spacing: 4) {
                Text(store.L("STANDARD VIOLIN TUNING (LOWEST → HIGHEST)", "标准小提琴定弦（由低音到高音）"))
                    .font(.system(size: 9.5, weight: .heavy)).tracking(1.1).foregroundColor(w3Brass)
                Text("🎻   G   →   D   →   A   →   E")
                    .font(.system(size: 18, weight: .black, design: .serif)).foregroundColor(.white)
            }
            .frame(maxWidth: .infinity).padding(10)
            .background(Color.white.opacity(0.06))
            .overlay(RoundedRectangle(cornerRadius: 9).stroke(w3Brass.opacity(0.5), lineWidth: 1.2))
            .clipShape(RoundedRectangle(cornerRadius: 9))

            Text(store.L("All four strings share identical length and density. Rank strings I–IV strictly from lowest to highest pitch using diameter and tension!", "四根琴弦等长且材质密度相同。依据弦径与张力将 I–IV 号弦从最低音到最高音排序！"))
                .font(.system(size: 11.5)).foregroundColor(.white.opacity(0.75)).multilineTextAlignment(.center)

            primaryButton(store.L("Step Back", "收回视线")) { store.closeOverlay() }
        }
    }

    // MARK: - W3.9 Room 22: 4 Royal Poison Phials & Litmus pH Spectrum
    var r22LitmusLabModal: some View {
        // Displayed alphabetically on imperial shelf so player reads colors against spectrum!
        let phials: [(en: String, zh: String, hueEN: String, hueZH: String, color: Color)] = [
            ("Aconite", "乌头", "Deep Violet", "深紫", Color(red: 0.50, green: 0.20, blue: 0.88)),
            ("Arsenic", "砒霜", "Emerald Green", "翠绿", Color(red: 0.14, green: 0.78, blue: 0.42)),
            ("Belladonna", "颠茄", "Crimson Red", "猩红", Color(red: 0.88, green: 0.14, blue: 0.20)),
            ("Hemlock", "毒芹", "Amber Yellow", "琥珀黄", Color(red: 0.96, green: 0.76, blue: 0.14))
        ]

        return modalCard(title: "🧪 \(store.L("Imperial Litmus Titration Rack", "皇家毒物石蕊显色架"))", maxWidth: 460) {
            HStack(spacing: 8) {
                ForEach(phials, id: \.en) { p in
                    VStack(spacing: 6) {
                        // Glass phial + dipped litmus paper strip
                        ZStack(alignment: .bottom) {
                            RoundedRectangle(cornerRadius: 9)
                                .fill(Color.white.opacity(0.07))
                                .frame(width: 56, height: 84)
                                .overlay(RoundedRectangle(cornerRadius: 9).stroke(Color.white.opacity(0.24), lineWidth: 1.2))

                            // Liquid base
                            RoundedRectangle(cornerRadius: 7)
                                .fill(p.color.opacity(0.32))
                                .frame(width: 48, height: 34)
                                .padding(.bottom, 4)

                            // Dipped litmus paper strip
                            VStack(spacing: 0) {
                                Rectangle().fill(Color(red: 0.94, green: 0.91, blue: 0.84)).frame(width: 14, height: 34)
                                Rectangle().fill(p.color).frame(width: 14, height: 38)
                            }
                            .overlay(Rectangle().stroke(Color.black.opacity(0.25), lineWidth: 0.6))
                            .padding(.bottom, 8)
                            .shadow(color: p.color.opacity(0.75), radius: 5)
                        }

                        Text(store.L(p.en, p.zh))
                            .font(.system(size: 11, weight: .heavy))
                            .foregroundColor(.white)
                            .lineLimit(1)
                        Text(store.L(p.hueEN, p.hueZH))
                            .font(.system(size: 9.5, weight: .bold))
                            .foregroundColor(p.color)
                    }
                    .frame(maxWidth: .infinity).padding(.vertical, 8)
                    .background(Color.white.opacity(0.04))
                    .clipShape(RoundedRectangle(cornerRadius: 10))
                }
            }

            // Acid -> Base Chromatic Spectrum Bar (No numeric pH labels)
            VStack(spacing: 6) {
                HStack {
                    Text("◄ \(store.L("ACID", "强酸"))")
                        .font(.system(size: 10.5, weight: .black))
                        .foregroundColor(Color(red: 0.95, green: 0.30, blue: 0.30))
                    Spacer()
                    Text(store.L("UNIVERSAL INDICATOR SPECTRUM", "通用石蕊酸碱色谱"))
                        .font(.system(size: 9, weight: .bold)).tracking(1.0)
                        .foregroundColor(.white.opacity(0.6))
                    Spacer()
                    Text("\(store.L("BASE", "强碱")) ►")
                        .font(.system(size: 10.5, weight: .black))
                        .foregroundColor(Color(red: 0.68, green: 0.44, blue: 0.98))
                }
                RoundedRectangle(cornerRadius: 7)
                    .fill(
                        LinearGradient(
                            colors: [
                                Color(red: 0.88, green: 0.14, blue: 0.20),
                                Color(red: 0.96, green: 0.76, blue: 0.14),
                                Color(red: 0.14, green: 0.78, blue: 0.42),
                                Color(red: 0.50, green: 0.20, blue: 0.88)
                            ],
                            startPoint: .leading, endPoint: .trailing
                        )
                    )
                    .frame(height: 16)
                    .overlay(RoundedRectangle(cornerRadius: 7).stroke(Color.white.opacity(0.3), lineWidth: 1))
            }
            .padding(10)
            .background(Color.white.opacity(0.05))
            .clipShape(RoundedRectangle(cornerRadius: 10))

            primaryButton(store.L("Step Back", "收回视线")) { store.closeOverlay() }
        }
    }

    // MARK: - W3.10 Room 22: 1742 Latin Royal Pharmacopoeia Parchment
    var r22PharmacopoeiaModal: some View {
        let rx: [(en: String, zh: String, dose: String)] = [
            ("Belladonna", "颠茄", "ʒii  ℈i"),
            ("Hemlock", "毒芹", "ʒi  ℈ii"),
            ("Arsenic", "砒霜", "ʒiii"),
            ("Aconite", "乌头", "ʒi  ℈i")
        ]

        return modalCard(title: "📜 \(store.L("1742 Latin Royal Pharmacopoeia", "1742 皇家拉丁药典"))", maxWidth: 440) {
            VStack(spacing: 12) {
                Text("PHARMACOPOEIA REGIA · MDCCXLII")
                    .font(.system(size: 10.5, weight: .heavy, design: .serif)).tracking(1.6)
                    .foregroundColor(Color(red: 0.45, green: 0.26, blue: 0.12))

                // Visual Nested Brass Weights Diagram (3 ℈ cups flush inside 1 ʒ cup — zero prose!)
                HStack(spacing: 16) {
                    // Single ʒ brass cup
                    VStack(spacing: 2) {
                        ZStack {
                            RoundedRectangle(cornerRadius: 6)
                                .fill(LinearGradient(colors: [Color(red: 0.82, green: 0.64, blue: 0.26), Color(red: 0.58, green: 0.42, blue: 0.14)], startPoint: .top, endPoint: .bottom))
                                .frame(width: 78, height: 42)
                                .overlay(RoundedRectangle(cornerRadius: 6).stroke(Color(red: 0.34, green: 0.22, blue: 0.06), lineWidth: 1.5))
                            Text("ʒ")
                                .font(.system(size: 22, weight: .black, design: .serif))
                                .foregroundColor(Color(red: 0.16, green: 0.10, blue: 0.03))
                        }
                    }

                    Text("=")
                        .font(.system(size: 22, weight: .black))
                        .foregroundColor(Color(red: 0.32, green: 0.20, blue: 0.08))

                    // 3 nested ℈ cups sitting flush inside identical outer silhouette
                    ZStack {
                        RoundedRectangle(cornerRadius: 6)
                            .stroke(Color(red: 0.38, green: 0.24, blue: 0.08), style: StrokeStyle(lineWidth: 1.6, dash: [4, 2]))
                            .frame(width: 78, height: 42)
                        HStack(spacing: 3) {
                            ForEach(0..<3, id: \.self) { _ in
                                RoundedRectangle(cornerRadius: 4)
                                    .fill(LinearGradient(colors: [Color(red: 0.86, green: 0.68, blue: 0.30), Color(red: 0.62, green: 0.46, blue: 0.16)], startPoint: .top, endPoint: .bottom))
                                    .frame(width: 22, height: 34)
                                    .overlay(Text("℈").font(.system(size: 13, weight: .black, design: .serif)).foregroundColor(Color(red: 0.16, green: 0.10, blue: 0.03)))
                            }
                        }
                    }
                }
                .padding(.vertical, 8).padding(.horizontal, 14)
                .background(Color.black.opacity(0.06))
                .clipShape(RoundedRectangle(cornerRadius: 8))

                // Latin Prescriptions Table
                VStack(spacing: 6) {
                    ForEach(rx, id: \.en) { row in
                        HStack {
                            Text(store.L(row.en, "\(row.en)（\(row.zh)）"))
                                .font(.custom("Georgia", size: 15).weight(.bold))
                                .foregroundColor(Color(red: 0.20, green: 0.14, blue: 0.09))
                            Spacer()
                            Text(row.dose)
                                .font(.system(size: 17, weight: .black, design: .serif))
                                .foregroundColor(Color(red: 0.56, green: 0.12, blue: 0.10))
                        }
                        .padding(.horizontal, 12).padding(.vertical, 6)
                        .background(Color.black.opacity(0.04))
                        .clipShape(RoundedRectangle(cornerRadius: 6))
                    }
                }
            }
            .padding(16)
            .background(LinearGradient(colors: [Color(red: 0.96, green: 0.92, blue: 0.82), Color(red: 0.88, green: 0.82, blue: 0.69)], startPoint: .topLeading, endPoint: .bottomTrailing))
            .overlay(RoundedRectangle(cornerRadius: 10).stroke(Color(red: 0.48, green: 0.34, blue: 0.18), lineWidth: 2))
            .clipShape(RoundedRectangle(cornerRadius: 10))

            primaryButton(store.L("Close Ledger", "合上药典")) { store.closeOverlay() }
        }
    }

    // MARK: - W3.11 Room 23: Rosewood Maelzel Pyramid Metronome
    var r23MetronomeModal: some View {
        let bpmScale = [60, 63, 66, 69, 72, 76, 80, 84, 88, 92, 96, 100, 120]
        let idx = max(0, min(bpmScale.count - 1, store.r23BpmIdx))
        let bpm = bpmScale[idx]
        let unlocked = store.flags.contains("r23_metro_ok")
        // On a real Maelzel metronome, faster BPM slides the weight LOWER on the pendulum rod
        let weightYOffset = -32 + CGFloat(idx) * (64.0 / CGFloat(bpmScale.count - 1))

        return modalCard(title: "⏱ \(store.L("Maelzel Pyramid Metronome", "梅尔策尔红木金字塔节拍器"))", maxWidth: 440) {
            // Mantel Plaque
            VStack(spacing: 3) {
                Text("3/4 WALTZ — 20 MEASURES = 45 SECONDS")
                    .font(.system(size: 12, weight: .black, design: .monospaced))
                    .foregroundColor(w3Gold)
                Text(store.L("Engraved Gilded Mantel Plaque", "3/4 拍华尔兹 — 20 小节 = 45 秒"))
                    .font(.system(size: 10.5, weight: .semibold))
                    .foregroundColor(.white.opacity(0.68))
            }
            .frame(maxWidth: .infinity).padding(.vertical, 8)
            .background(Color.white.opacity(0.06))
            .overlay(RoundedRectangle(cornerRadius: 8).stroke(w3Brass.opacity(0.5), lineWidth: 1.2))
            .clipShape(RoundedRectangle(cornerRadius: 8))

            // Pyramid Metronome Visual + Stepper
            HStack(spacing: 16) {
                ZStack {
                    // Rosewood pyramid body
                    Path { p in
                        p.move(to: CGPoint(x: 42, y: 8))
                        p.addLine(to: CGPoint(x: 82, y: 8))
                        p.addLine(to: CGPoint(x: 112, y: 128))
                        p.addLine(to: CGPoint(x: 12, y: 128))
                        p.closeSubpath()
                    }
                    .fill(LinearGradient(colors: [Color(red: 0.44, green: 0.18, blue: 0.12), Color(red: 0.24, green: 0.09, blue: 0.06)], startPoint: .top, endPoint: .bottom))
                    .overlay(
                        Path { p in
                            p.move(to: CGPoint(x: 42, y: 8))
                            p.addLine(to: CGPoint(x: 82, y: 8))
                            p.addLine(to: CGPoint(x: 112, y: 128))
                            p.addLine(to: CGPoint(x: 12, y: 128))
                            p.closeSubpath()
                        }
                        .stroke(w3Brass.opacity(0.75), lineWidth: 1.8)
                    )

                    // Recessed brass plate
                    Rectangle()
                        .fill(Color(red: 0.16, green: 0.12, blue: 0.07))
                        .frame(width: 28, height: 92)
                        .overlay(Rectangle().stroke(w3Brass.opacity(0.6), lineWidth: 1))

                    // Steel pendulum rod & sliding weight
                    Rectangle().fill(Color(white: 0.80)).frame(width: 2.5, height: 90)
                    RoundedRectangle(cornerRadius: 3)
                        .fill(w3Gold)
                        .frame(width: 22, height: 14)
                        .overlay(RoundedRectangle(cornerRadius: 3).stroke(Color.black.opacity(0.5), lineWidth: 1))
                        .offset(y: weightYOffset)
                }
                .frame(width: 124, height: 134)

                VStack(spacing: 10) {
                    Text(store.L("MAELZEL NOTCH", "游锤刻度"))
                        .font(.system(size: 10, weight: .bold)).foregroundColor(.white.opacity(0.6))
                    Text("\(bpm) BPM")
                        .font(.system(size: 28, weight: .black, design: .monospaced))
                        .foregroundColor(unlocked ? .green : w3Gold)
                    HStack(spacing: 8) {
                        w3StepBtn("▲ −") { store.r23StepBpm(-1) }
                        w3StepBtn("▼ +") { store.r23StepBpm(1) }
                    }
                    primaryButton(store.L("Release Pendulum", "释放摆锤")) { store.r23ReleaseMetronome() }
                }
                .frame(maxWidth: .infinity)
            }

            // Unlocked Base Drawer Ivory Slip
            if unlocked {
                VStack(spacing: 4) {
                    Text("✨ \(store.L("BASE DRAWER UNLOCKED — IVORY SLIP", "底座暗屉弹开 — 象牙密签"))")
                        .font(.system(size: 10, weight: .heavy)).tracking(1.1)
                        .foregroundColor(Color(red: 0.42, green: 0.28, blue: 0.12))
                    Text("+4  ·  −3  ·  +6  ·  −5")
                        .font(.system(size: 20, weight: .black, design: .monospaced))
                        .foregroundColor(Color(red: 0.14, green: 0.10, blue: 0.06))
                }
                .frame(maxWidth: .infinity).padding(10)
                .background(Color(red: 0.96, green: 0.93, blue: 0.85))
                .overlay(RoundedRectangle(cornerRadius: 9).stroke(w3Gold, lineWidth: 2))
                .clipShape(RoundedRectangle(cornerRadius: 9))
            }

            secondaryButton(store.L("Close", "关闭")) { store.closeOverlay() }
        }
    }

    // MARK: - W3.12 Room 23: Playable 1-Octave Bösendorfer Piano (NO Note Labels — Pearl Dot on E Only!)
    var r23KeyboardModal: some View {
        let whiteNotes = ["C", "D", "E", "F", "G", "A", "B"]
        let blackKeys: [(note: String, afterWhiteIdx: CGFloat)] = [
            ("C#", 1), ("D#", 2), ("F#", 4), ("G#", 5), ("A#", 6)
        ]

        return modalCard(title: "🎹 \(store.L("Bösendorfer Grand Keyboard", "博兰斯勒三角钢琴琴键"))", maxWidth: 460) {
            // 5-Note Sequence Pills
            HStack(spacing: 8) {
                ForEach(0..<5, id: \.self) { i in
                    let played = i < store.r23PianoSeq.count
                    Text(played ? "♪ #\(i + 1)" : "—")
                        .font(.system(size: 12, weight: .black, design: .monospaced))
                        .foregroundColor(played ? w3Gold : .white.opacity(0.35))
                        .frame(maxWidth: .infinity).padding(.vertical, 6)
                        .background(played ? w3Brass.opacity(0.18) : Color.white.opacity(0.06))
                        .overlay(Capsule().stroke(played ? w3Gold.opacity(0.75) : Color.white.opacity(0.14), lineWidth: 1))
                        .clipShape(Capsule())
                }
            }

            // Real 1-Octave Ivory & Ebony Keyboard
            GeometryReader { geo in
                let totalW = geo.size.width
                let totalH = geo.size.height
                let whiteW = totalW / 7.0
                let blackW = whiteW * 0.62
                let blackH = totalH * 0.60

                ZStack(alignment: .topLeading) {
                    // 7 Unlabeled Ivory White Keys
                    HStack(spacing: 1.5) {
                        ForEach(whiteNotes, id: \.self) { note in
                            Button { store.r23PressPianoKey(note) } label: {
                                ZStack(alignment: .bottom) {
                                    RoundedRectangle(cornerRadius: 5)
                                        .fill(LinearGradient(colors: [Color(red: 0.98, green: 0.97, blue: 0.93), Color(red: 0.88, green: 0.85, blue: 0.78)], startPoint: .top, endPoint: .bottom))
                                        .overlay(RoundedRectangle(cornerRadius: 5).stroke(Color.black.opacity(0.45), lineWidth: 1))
                                    // ONLY a glowing mother-of-pearl inlay dot on E!
                                    if note == "E" {
                                        Circle()
                                            .fill(RadialGradient(colors: [.white, Color(red: 0.76, green: 0.94, blue: 0.98), Color(red: 0.92, green: 0.80, blue: 0.96)], center: .center, startRadius: 1, endRadius: 8))
                                            .frame(width: 12, height: 12)
                                            .overlay(Circle().stroke(w3Brass, lineWidth: 1.2))
                                            .shadow(color: Color.cyan.opacity(0.75), radius: 5)
                                            .padding(.bottom, 12)
                                    }
                                }
                                .frame(maxWidth: .infinity, maxHeight: .infinity)
                            }
                            .buttonStyle(.plain)
                        }
                    }

                    // 5 Unlabeled Ebony Black Keys overlaid cleanly on top
                    ForEach(blackKeys, id: \.note) { bk in
                        Button { store.r23PressPianoKey(bk.note) } label: {
                            RoundedRectangle(cornerRadius: 4)
                                .fill(LinearGradient(colors: [Color(white: 0.22), Color(white: 0.04)], startPoint: .top, endPoint: .bottom))
                                .overlay(RoundedRectangle(cornerRadius: 4).stroke(Color.white.opacity(0.18), lineWidth: 0.8))
                                .shadow(color: .black.opacity(0.65), radius: 3, y: 2)
                                .frame(width: blackW, height: blackH)
                        }
                        .buttonStyle(.plain)
                        .position(x: bk.afterWhiteIdx * whiteW, y: blackH / 2)
                        .zIndex(2)
                    }
                }
            }
            .frame(height: 158)
            .padding(8)
            .background(Color(red: 0.14, green: 0.08, blue: 0.06))
            .overlay(RoundedRectangle(cornerRadius: 10).stroke(w3Brass.opacity(0.65), lineWidth: 2))
            .clipShape(RoundedRectangle(cornerRadius: 10))

            Text(store.L("Start on the glowing mother-of-pearl inlaid key and walk the 4 signed semitone steps from the metronome slip (every adjacent white & black key = 1 semitone).", "从镶嵌夜光珍珠母圆点的起始琴键弹起，按节拍器暗屉象牙签上的 4 个带符号半音步数依次弹奏（相邻黑白键各计 1 个半音）。"))
                .font(.system(size: 11.5)).foregroundColor(.white.opacity(0.76)).multilineTextAlignment(.center)

            HStack(spacing: 10) {
                secondaryButton(store.L("Reset", "重置")) {
                    store.r23PianoSeq = []
                    SoundManager.shared.playBrassClick()
                }
                secondaryButton(store.L("Close", "关闭")) { store.closeOverlay() }
            }
        }
    }

    // MARK: - W3.13 Room 24: Ultraviolet Statue Conservation Scan
    var r24StatueUVModal: some View {
        let cracks: [(partEN: String, partZH: String, span: Int)] = [
            ("Crown", "冠顶", 8),
            ("Shoulder", "肩部", 3),
            ("Ribs", "肋侧", 13),
            ("Hip", "胯部", 5)
        ]

        return modalCard(title: "🟣 \(store.L("UV Conservation Fracture Scan", "雕像紫外树脂裂纹扫描"))", maxWidth: 450) {
            VStack(spacing: 10) {
                HStack {
                    Text(store.L("365 nm UV EPOXY FLUORESCENCE (TOP → BOTTOM)", "365nm 紫外荧光裂纹（自上而下）"))
                        .font(.system(size: 9.5, weight: .heavy)).tracking(1.0)
                        .foregroundColor(Color(red: 0.78, green: 0.54, blue: 1.0))
                    Spacer()
                    Text("PLINTH: 18 kg")
                        .font(.system(size: 11, weight: .black, design: .monospaced))
                        .foregroundColor(w3Gold)
                        .padding(.horizontal, 8).padding(.vertical, 3)
                        .background(Color.white.opacity(0.08))
                        .clipShape(Capsule())
                }

                // 4 fluorescent cracks on calibrated 0-15 datum scale
                VStack(spacing: 8) {
                    ForEach(cracks, id: \.partEN) { c in
                        HStack(spacing: 10) {
                            Text(store.L(c.partEN, c.partZH))
                                .font(.system(size: 11.5, weight: .bold))
                                .foregroundColor(.white.opacity(0.88))
                                .frame(width: 68, alignment: .leading)

                            GeometryReader { g in
                                ZStack(alignment: .leading) {
                                    RoundedRectangle(cornerRadius: 4)
                                        .fill(Color.white.opacity(0.07))
                                    // Glowing fluorescent violet resin fracture bar
                                    RoundedRectangle(cornerRadius: 4)
                                        .fill(LinearGradient(colors: [Color(red: 0.62, green: 0.24, blue: 1.0), Color(red: 0.88, green: 0.56, blue: 1.0)], startPoint: .leading, endPoint: .trailing))
                                        .frame(width: max(12, g.size.width * CGFloat(c.span) / 15.0))
                                        .shadow(color: Color(red: 0.74, green: 0.34, blue: 1.0), radius: 6)
                                }
                            }
                            .frame(height: 16)

                            Text("\(c.span)")
                                .font(.system(size: 15, weight: .black, design: .monospaced))
                                .foregroundColor(Color(red: 0.88, green: 0.64, blue: 1.0))
                                .frame(width: 26, alignment: .trailing)
                        }
                    }
                }

                // Datum ruler ticks 0..15
                HStack {
                    Spacer().frame(width: 78)
                    HStack {
                        ForEach([0, 3, 6, 9, 12, 15], id: \.self) { t in
                            Text("\(t)").font(.system(size: 9, weight: .bold, design: .monospaced)).foregroundColor(.white.opacity(0.5))
                            if t != 15 { Spacer() }
                        }
                    }
                    Spacer().frame(width: 36)
                }
            }
            .padding(14)
            .background(LinearGradient(colors: [Color(red: 0.06, green: 0.03, blue: 0.14), Color(red: 0.10, green: 0.04, blue: 0.20)], startPoint: .top, endPoint: .bottom))
            .overlay(RoundedRectangle(cornerRadius: 10).stroke(Color(red: 0.66, green: 0.34, blue: 1.0).opacity(0.65), lineWidth: 1.5))
            .clipShape(RoundedRectangle(cornerRadius: 10))

            Text(store.L("Plinth chiseled stamp reads 18 kg. Span the 3-legged brass Golden Dividers to each UV crack length from Crown down to Hip.", "大理石基座铭刻重量 18 kg。将自上而下四条荧光树脂裂纹长度依次转移到三脚黄金比例规上测量。"))
                .font(.system(size: 11.5)).foregroundColor(.white.opacity(0.76)).multilineTextAlignment(.center)

            primaryButton(store.L("Switch Off UV", "关闭紫外灯")) { store.closeOverlay() }
        }
    }

    // MARK: - W3.14 Room 24: Interactive 3-Legged Brass Golden-Ratio Dividers
    var r24GoldenDividersModal: some View {
        let span = max(1, min(15, store.r24DividerSpan))
        let goldenPos = Double(span) / 1.61803398875
        let nearest = Int(goldenPos.rounded())

        return modalCard(title: "📐 \(store.L("3-Legged Golden-Ratio Dividers", "三脚黄铜黄金比例规"))", maxWidth: 460) {
            // Marble calibration slab with animated 3-legged brass dividers
            ZStack {
                RoundedRectangle(cornerRadius: 10)
                    .fill(LinearGradient(colors: [Color(red: 0.92, green: 0.90, blue: 0.87), Color(red: 0.80, green: 0.78, blue: 0.74)], startPoint: .top, endPoint: .bottom))
                    .overlay(RoundedRectangle(cornerRadius: 10).stroke(w3Brass, lineWidth: 2))

                GeometryReader { geo in
                    let pad: CGFloat = 22
                    let usableW = geo.size.width - pad * 2
                    let step = usableW / 15.0
                    let yScale = geo.size.height - 30
                    let x0 = pad
                    let xL = pad + CGFloat(span) * step
                    let xPhi = pad + CGFloat(goldenPos) * step
                    let pivotX = (x0 + xL) / 2
                    let pivotY: CGFloat = 24

                    ZStack {
                        // 3 hinged brass divider legs
                        Path { p in
                            // Left leg to 0
                            p.move(to: CGPoint(x: pivotX, y: pivotY))
                            p.addLine(to: CGPoint(x: x0, y: yScale - 4))
                            // Right leg to L
                            p.move(to: CGPoint(x: pivotX, y: pivotY))
                            p.addLine(to: CGPoint(x: xL, y: yScale - 4))
                            // Pantograph cross-bar
                            p.move(to: CGPoint(x: (pivotX + x0) / 2, y: (pivotY + yScale) / 2))
                            p.addLine(to: CGPoint(x: (pivotX + xL) / 2, y: (pivotY + yScale) / 2))
                        }
                        .stroke(Color(red: 0.44, green: 0.30, blue: 0.10), lineWidth: 3.0)

                        // Golden middle leg pointing cleanly to L / 1.618
                        Path { p in
                            p.move(to: CGPoint(x: pivotX, y: pivotY))
                            p.addLine(to: CGPoint(x: xPhi, y: yScale - 2))
                        }
                        .stroke(Color(red: 0.84, green: 0.56, blue: 0.08), lineWidth: 3.4)

                        // Top pivot rivet
                        Circle().fill(Color(red: 0.52, green: 0.34, blue: 0.08))
                            .frame(width: 12, height: 12)
                            .position(x: pivotX, y: pivotY)

                        // Highlight dot on golden middle leg tip
                        Circle().fill(Color.red)
                            .frame(width: 9, height: 9)
                            .position(x: xPhi, y: yScale - 2)

                        // 0..15 Marble Ruler Baseline & Ticks
                        Path { p in
                            p.move(to: CGPoint(x: pad, y: yScale))
                            p.addLine(to: CGPoint(x: pad + usableW, y: yScale))
                            for i in 0...15 {
                                let tx = pad + CGFloat(i) * step
                                p.move(to: CGPoint(x: tx, y: yScale))
                                p.addLine(to: CGPoint(x: tx, y: yScale + (i % 5 == 0 ? 10 : 6)))
                            }
                        }
                        .stroke(Color(red: 0.22, green: 0.20, blue: 0.18), lineWidth: 1.3)

                        ForEach(0...15, id: \.self) { i in
                            let tx = pad + CGFloat(i) * step
                            let isNearest = (i == nearest)
                            Text("\(i)")
                                .font(.system(size: isNearest ? 11 : 8.5, weight: isNearest ? .black : .bold, design: .monospaced))
                                .foregroundColor(isNearest ? Color(red: 0.78, green: 0.12, blue: 0.10) : Color(red: 0.25, green: 0.22, blue: 0.18))
                                .position(x: tx, y: yScale + 18)
                        }
                    }
                }
            }
            .frame(height: 152)

            // Controls & Live Pointer Readout
            HStack(spacing: 12) {
                VStack(spacing: 4) {
                    Text(store.L("OUTER SPAN (0 → L)", "外脚跨度 (0 → L)"))
                        .font(.system(size: 9.5, weight: .bold)).foregroundColor(.white.opacity(0.65))
                    Text("\(span)")
                        .font(.system(size: 24, weight: .black, design: .monospaced)).foregroundColor(.white)
                    HStack(spacing: 6) {
                        w3StepBtn("−1") { store.r24StepDivider(-1) }
                        w3StepBtn("+1") { store.r24StepDivider(1) }
                    }
                }
                .frame(maxWidth: .infinity).padding(10)
                .background(Color.white.opacity(0.05))
                .overlay(RoundedRectangle(cornerRadius: 10).stroke(Color.white.opacity(0.16), lineWidth: 1))
                .clipShape(RoundedRectangle(cornerRadius: 10))

                VStack(spacing: 4) {
                    Text(store.L("MIDDLE GOLDEN LEG", "中脚黄金指针对准"))
                        .font(.system(size: 9.5, weight: .bold)).foregroundColor(w3Brass)
                    Text(String(format: "%.2f", goldenPos))
                        .font(.system(size: 22, weight: .black, design: .monospaced)).foregroundColor(w3Gold)
                    Text("\(store.L("Nearest Tick", "最近整数刻度")): \(nearest)")
                        .font(.system(size: 11.5, weight: .heavy, design: .monospaced))
                        .foregroundColor(Color(red: 1.0, green: 0.45, blue: 0.42))
                }
                .frame(maxWidth: .infinity).padding(10)
                .background(Color.white.opacity(0.05))
                .overlay(RoundedRectangle(cornerRadius: 10).stroke(w3Brass.opacity(0.5), lineWidth: 1.2))
                .clipShape(RoundedRectangle(cornerRadius: 10))
            }

            secondaryButton(store.L("Close", "关闭")) { store.closeOverlay() }
        }
    }

    // MARK: - W3.15 Room 24: Travertine Pedestal 1:3 Torque Lever
    var r24TorqueLeverModal: some View {
        let notch = max(1, min(4, store.r24LeverNotch))
        let barIn = store.flags.contains("r24_bar_in")
        let rightTorque = barIn ? 6 * notch : 0
        let tiltDeg: Double = rightTorque < 18 ? -10.0 : (rightTorque == 18 ? 0.0 : 8.0)

        return modalCard(title: "⚖️ \(store.L("Pedestal 1:3 Torque Lever", "大理石底座力学杠杆"))", maxWidth: 450) {
            if !barIn {
                Text("⚠️ \(store.L("No counterweight mounted — pick the 6 kg Iron Weight from your toolbox and load it into the lever bay first.", "杠杆尚未挂载配重——请先选中工具箱里的「6kg 铸铁配重」装入底座杠杆舱。"))")
                    .font(.system(size: 11, weight: .bold))
                    .foregroundColor(Color(red: 0.98, green: 0.78, blue: 0.34))
                    .frame(maxWidth: .infinity, alignment: .leading)
                    .padding(8)
                    .background(Color.orange.opacity(0.14))
                    .overlay(RoundedRectangle(cornerRadius: 8).stroke(Color.orange.opacity(0.5), lineWidth: 1))
                    .clipShape(RoundedRectangle(cornerRadius: 8))
            }

            // Balance Lever Schematic
            ZStack {
                RoundedRectangle(cornerRadius: 10)
                    .fill(Color.white.opacity(0.05))
                    .overlay(RoundedRectangle(cornerRadius: 10).stroke(Color.white.opacity(0.16), lineWidth: 1))

                VStack(spacing: 0) {
                    ZStack {
                        // Tilting brass beam
                        HStack(spacing: 0) {
                            // Left 1x Shaft with 18 kg Marble Bust
                            VStack(spacing: 3) {
                                Text("🗿 18 kg")
                                    .font(.system(size: 11, weight: .black, design: .monospaced))
                                    .foregroundColor(.black)
                                    .padding(.horizontal, 8).padding(.vertical, 5)
                                    .background(Color(red: 0.90, green: 0.88, blue: 0.84))
                                    .clipShape(RoundedRectangle(cornerRadius: 5))
                                Text("1×")
                                    .font(.system(size: 9.5, weight: .bold, design: .monospaced)).foregroundColor(w3Gold)
                            }
                            .frame(width: 82)

                            // Right notched arm (1x..4x)
                            HStack(spacing: 0) {
                                ForEach(1...4, id: \.self) { n in
                                    VStack(spacing: 3) {
                                        if n == notch {
                                            Text("6 kg")
                                                .font(.system(size: 10, weight: .black, design: .monospaced))
                                                .foregroundColor(.black)
                                                .padding(.horizontal, 6).padding(.vertical, 4)
                                                .background(w3Gold)
                                                .clipShape(RoundedRectangle(cornerRadius: 4))
                                        } else {
                                            Color.clear.frame(height: 22)
                                        }
                                        Text("\(n)×")
                                            .font(.system(size: 10, weight: .heavy, design: .monospaced))
                                            .foregroundColor(n == notch ? w3Gold : .white.opacity(0.55))
                                    }
                                    .frame(maxWidth: .infinity)
                                }
                            }
                        }
                        .padding(.horizontal, 12)
                        .overlay(
                            Rectangle()
                                .fill(w3Brass)
                                .frame(height: 5)
                                .offset(y: 6)
                                .padding(.horizontal, 16)
                        )
                        .rotationEffect(.degrees(tiltDeg))
                        .animation(.easeInOut(duration: 0.25), value: notch)
                    }
                    .frame(height: 82)

                    // Brass fulcrum triangle anchored between left 1x and right arm
                    HStack {
                        Spacer().frame(width: 96)
                        Text("▲").font(.system(size: 20)).foregroundColor(w3Gold)
                        Spacer()
                    }
                }
                .padding(.vertical, 8)
            }
            .frame(height: 122)

            // Notch Selector Buttons 1x..4x
            HStack(spacing: 8) {
                ForEach(1...4, id: \.self) { n in
                    let active = (notch == n)
                    Button { store.r24SelectNotch(n) } label: {
                        Text("\(n)×")
                            .font(.system(size: 14, weight: .black, design: .monospaced))
                            .foregroundColor(active ? .black : .white)
                            .frame(maxWidth: .infinity).padding(.vertical, 10)
                            .background(active ? w3Gold : Color.white.opacity(0.08))
                            .overlay(RoundedRectangle(cornerRadius: 8).stroke(w3Brass.opacity(0.55), lineWidth: 1.2))
                            .clipShape(RoundedRectangle(cornerRadius: 8))
                    }
                }
            }

            Text(store.L("Balance the 18 kg Carrara marble bust on the 1× left shaft by hooking the 6 kg bronze bar at the exact mechanical-advantage notch.", "左侧 1× 力臂压着 18 kg 大理石雕像，请将 6 kg 青铜配重块挂在右侧精确杠杆刻度以平衡力矩。"))
                .font(.system(size: 11.5)).foregroundColor(.white.opacity(0.76)).multilineTextAlignment(.center)

            HStack(spacing: 10) {
                primaryButton("⚖️ \(store.L("Pull Lever", "压下杠杆"))") { store.r24PullLever() }
                secondaryButton(store.L("Close", "关闭")) { store.closeOverlay() }
            }
        }
    }

    // MARK: - W3.16 Room 25: Fabergé Egg Key Combine (eggStem + eggPinion -> eggGearKey)
    var inspectEggKeyModal: some View {
        let isForged = store.inv.contains("eggGearKey")
            || store.flags.contains("r25_egg_key_forged")
            || store.flags.contains("r25_key_forged")
            || store.flags.contains("r25_egg_open")
        let holdingPinion = store.selectedItem == "eggPinion"

        return modalCard(title: "👑 \(store.L("Fabergé Imperial Key Stem", "法贝热皇家蛋形发条钥"))", maxWidth: 390) {
            ZStack {
                RoundedRectangle(cornerRadius: 14)
                    .fill(Color.white.opacity(0.06))
                    .overlay(
                        RoundedRectangle(cornerRadius: 14)
                            .stroke(holdingPinion && !isForged ? Color.green : Color.white.opacity(0.18), lineWidth: holdingPinion ? 2.2 : 1.2)
                    )
                VStack(spacing: 10) {
                    let asset = isForged ? "prop_egg_gear_key" : "prop_egg_stem"
                    if UIImage(named: asset) != nil {
                        Image(asset)
                            .resizable()
                            .aspectRatio(contentMode: .fit)
                            .frame(width: 112, height: 112)
                    } else {
                        Image(systemName: isForged ? "crown.fill" : "key.viewfinder")
                            .font(.system(size: 56))
                            .foregroundColor(isForged ? w3Gold : Color(white: 0.85))
                    }
                    Text(isForged
                         ? store.L("24K PINION MESHED — IMPERIAL GEAR KEY READY", "24K 金齿轮已咬合——完整蛋形上链匙就绪")
                         : store.L("Platinum winding stem — missing 24K micro-pinion", "铂金发条柄杆——末端缺少微型纯金驱动齿轮"))
                        .font(.system(size: 11.5, weight: .bold))
                        .foregroundColor(isForged ? .green : .white.opacity(0.75))
                        .multilineTextAlignment(.center)
                }
                .padding(16)
            }
            .frame(height: 176)
            .onTapGesture { store.handleAction("r25_forgeEggKey") }

            Text(
                holdingPinion
                    ? store.L("✋ Holding Gold Pinion — tap the platinum stem above to mesh & forge!", "✋ 已拿起法贝热金齿轮 — 直接点击上方发条柄杆组装！")
                    : store.L("Select Gold Pinion from the right toolbox first, then tap the stem above.", "请先点右侧工具箱选中「法贝热金齿轮」，再点击上方发条主轴拼装。")
            )
            .font(.system(size: 12.5, weight: holdingPinion ? .bold : .regular))
            .foregroundColor(holdingPinion ? w3Brass : .white.opacity(0.75))
            .multilineTextAlignment(.center)

            secondaryButton(store.L("Close", "关闭")) { store.closeOverlay() }
        }
    }

    // MARK: - W3.17 Room 25: 1902 St. Petersburg Imperial Goldsmith Alloy Slips
    var r25AlloySlipsModal: some View {
        let eggOpened = store.flags.contains("r25_egg_open") || store.flags.contains("r25_egg_opened")
        let melts: [(icon: String, en: String, zh: String, mixEN: String, mixZH: String)] = [
            ("👑", "Crown", "皇冠", "20g 24K  +  10g 12K", "20g 24K  +  10g 12K"),
            ("⚜️", "Scepter", "权杖", "30g 18K  +  15g 9K", "30g 18K  +  15g 9K"),
            ("🌐", "Orb", "宝球", "10g 24K  +  20g 9K", "10g 24K  +  20g 9K"),
            ("🏆", "Chalice", "圣杯", "15g 24K  +  25g Pure Copper (0K)", "15g 24K  +  25g 纯铜 (0K)")
        ]

        return modalCard(title: "📜 \(store.L("1902 Goldsmith Alloy Slips", "1902 圣彼得堡熔金订单"))", maxWidth: 450) {
            VStack(spacing: 10) {
                HStack {
                    Text("FABERGÉ · ST. PETERSBURG · 1902")
                        .font(.system(size: 10, weight: .heavy, design: .serif)).tracking(1.3)
                        .foregroundColor(Color(red: 0.44, green: 0.28, blue: 0.10))
                    Spacer()
                    Text("24K HALLMARK")
                        .font(.system(size: 9.5, weight: .black, design: .monospaced))
                        .foregroundColor(Color(red: 0.66, green: 0.12, blue: 0.12))
                        .padding(.horizontal, 7).padding(.vertical, 2)
                        .overlay(Capsule().stroke(Color(red: 0.66, green: 0.12, blue: 0.12), lineWidth: 1))
                }

                VStack(spacing: 6) {
                    ForEach(melts, id: \.en) { m in
                        HStack(spacing: 8) {
                            Text(m.icon)
                            Text(store.L(m.en, m.zh))
                                .font(.system(size: 12.5, weight: .black, design: .serif))
                                .foregroundColor(Color(red: 0.22, green: 0.14, blue: 0.08))
                                .frame(width: 64, alignment: .leading)
                            Spacer()
                            Text(store.L(m.mixEN, m.mixZH))
                                .font(.system(size: 12.5, weight: .heavy, design: .monospaced))
                                .foregroundColor(Color(red: 0.16, green: 0.12, blue: 0.08))
                        }
                        .padding(.horizontal, 10).padding(.vertical, 7)
                        .background(Color.black.opacity(0.05))
                        .clipShape(RoundedRectangle(cornerRadius: 6))
                    }
                }
            }
            .padding(14)
            .background(LinearGradient(colors: [Color(red: 0.97, green: 0.94, blue: 0.85), Color(red: 0.89, green: 0.84, blue: 0.72)], startPoint: .topLeading, endPoint: .bottomTrailing))
            .overlay(RoundedRectangle(cornerRadius: 10).stroke(w3Brass, lineWidth: 2))
            .clipShape(RoundedRectangle(cornerRadius: 10))

            if eggOpened {
                VStack(spacing: 3) {
                    Text("🥚 \(store.L("IMPERIAL EGG ENGRAVED DIAL SEQUENCE", "法贝热彩蛋内壁转轮方向序列"))")
                        .font(.system(size: 9.5, weight: .heavy)).tracking(1.0).foregroundColor(w3Gold)
                    Text("👑 R   →   ⚜️ L   →   🌐 R   →   🏆 L")
                        .font(.system(size: 15, weight: .black, design: .monospaced)).foregroundColor(.white)
                }
                .frame(maxWidth: .infinity).padding(9)
                .background(Color(red: 0.34, green: 0.06, blue: 0.10))
                .overlay(RoundedRectangle(cornerRadius: 9).stroke(w3Gold.opacity(0.8), lineWidth: 1.4))
                .clipShape(RoundedRectangle(cornerRadius: 9))
            }

            primaryButton(store.L("Put Down Slips", "收起订单")) { store.closeOverlay() }
        }
    }

    // MARK: - W3.18 Room 25: 0–24K Brass Velvet Safe Radial Wheel
    var r25KaratWheelModal: some View {
        let icons = ["👑", "⚜️", "🌐", "🏆"]
        let val = max(0, min(24, store.r25WheelVal))
        let isRight = store.r25WheelDir == "R"

        return modalCard(title: "🔐 \(store.L("0–24K Velvet Vault Safe Wheel", "24K 黄金纯度丝绒保险箱转轮"))", maxWidth: 440) {
            // 4 Stop Slots
            HStack(spacing: 8) {
                ForEach(0..<4, id: \.self) { i in
                    let hasStop = i < store.r25WheelStops.count
                    VStack(spacing: 2) {
                        Text(icons[i]).font(.system(size: 12))
                        Text(hasStop ? store.r25WheelStops[i] : "—")
                            .font(.system(size: 13, weight: .black, design: .monospaced))
                            .foregroundColor(hasStop ? w3Gold : .white.opacity(0.35))
                    }
                    .frame(maxWidth: .infinity).padding(.vertical, 6)
                    .background(Color.white.opacity(0.06))
                    .overlay(RoundedRectangle(cornerRadius: 8).stroke(hasStop ? w3Gold : Color.white.opacity(0.16), lineWidth: 1.2))
                    .clipShape(RoundedRectangle(cornerRadius: 8))
                }
            }

            // Radial 0..24K Brass Dial
            ZStack {
                RoundedRectangle(cornerRadius: 12)
                    .fill(RadialGradient(colors: [Color(red: 0.06, green: 0.24, blue: 0.16), Color(red: 0.03, green: 0.12, blue: 0.08)], center: .center, startRadius: 12, endRadius: 120))
                    .overlay(RoundedRectangle(cornerRadius: 12).stroke(w3Brass.opacity(0.6), lineWidth: 1.5))

                VStack(spacing: 2) {
                    Text("▼").font(.system(size: 12, weight: .black)).foregroundColor(w3Gold)
                    ZStack {
                        Circle()
                            .fill(RadialGradient(colors: [Color(red: 0.30, green: 0.24, blue: 0.14), Color(red: 0.14, green: 0.11, blue: 0.07)], center: .center, startRadius: 8, endRadius: 68))
                            .overlay(Circle().stroke(w3Gold, lineWidth: 3))
                            .frame(width: 132, height: 132)

                        // 25 radial tick marks (0..24K)
                        ZStack {
                            ForEach(0...24, id: \.self) { k in
                                let angle = Double(k) * (360.0 / 25.0)
                                Rectangle()
                                    .fill(k % 4 == 0 ? w3Gold : Color.white.opacity(0.45))
                                    .frame(width: k % 4 == 0 ? 2 : 1, height: k % 4 == 0 ? 11 : 6)
                                    .offset(y: -58)
                                    .rotationEffect(.degrees(angle))
                            }
                        }
                        .rotationEffect(.degrees(-Double(val) * (360.0 / 25.0)))
                        .animation(.easeOut(duration: 0.18), value: val)

                        VStack(spacing: 1) {
                            Text(isRight ? "↻ RIGHT" : "↺ LEFT")
                                .font(.system(size: 9.5, weight: .heavy)).foregroundColor(w3Brass)
                            Text("\(store.r25WheelDir)-\(val)K")
                                .font(.system(size: 22, weight: .black, design: .monospaced)).foregroundColor(.white)
                        }
                    }
                }
                .padding(.vertical, 8)
            }
            .frame(height: 164)

            // Direction Toggle & Value Steppers
            HStack(spacing: 6) {
                Button { store.r25ToggleWheelDir() } label: {
                    Text(isRight ? "↻ R" : "↺ L")
                        .font(.system(size: 13, weight: .black, design: .monospaced))
                        .foregroundColor(.black)
                        .frame(width: 58).padding(.vertical, 8)
                        .background(w3Gold)
                        .clipShape(RoundedRectangle(cornerRadius: 7))
                }
                w3StepBtn("−5") { store.r25StepWheel(-5) }
                w3StepBtn("−1") { store.r25StepWheel(-1) }
                w3StepBtn("+1") { store.r25StepWheel(1) }
                w3StepBtn("+5") { store.r25StepWheel(5) }
            }

            HStack(spacing: 8) {
                primaryButton("🔒 \(store.L("Lock Stop", "锁定档位"))") { store.r25CommitWheelStop() }
                secondaryButton(store.L("Reset", "重置")) {
                    store.r25WheelStops = []
                    SoundManager.shared.playBrassClick()
                }
                secondaryButton(store.L("Close", "关闭")) { store.closeOverlay() }
            }
        }
    }

    // MARK: - W3.19 Room 26: Charred Maestro's Soda-Lime Annealing Kiln
    var r26AnnealingKilnModal: some View {
        let stages: [(titleEN: String, titleZH: String, range: String, rate: String, col: Color)] = [
            ("Stage 1", "阶段一", "520°C → 440°C", "−20°C/hr", Color(red: 0.98, green: 0.56, blue: 0.24)),
            ("Stage 2", "阶段二", "440°C → 260°C", "−60°C/hr", Color(red: 0.96, green: 0.78, blue: 0.30)),
            ("Stage 3", "阶段三", "260°C → 60°C", "−100°C/hr", Color(red: 0.42, green: 0.80, blue: 0.98))
        ]

        return modalCard(title: "🔥 \(store.L("Soda-Lime Glass Annealing Kiln", "穆拉诺钠钙玻璃退火窑"))", maxWidth: 460) {
            // Charred Maestro's Annealing Slope Graph
            VStack(spacing: 6) {
                ZStack {
                    RoundedRectangle(cornerRadius: 9)
                        .fill(Color(red: 0.14, green: 0.11, blue: 0.09))
                        .overlay(RoundedRectangle(cornerRadius: 9).stroke(w3Brass.opacity(0.45), lineWidth: 1.2))

                    GeometryReader { geo in
                        let lx: CGFloat = 46
                        let rx = geo.size.width - 16
                        let topY: CGFloat = 14
                        let botY = geo.size.height - 16
                        let x0 = lx
                        let x1 = lx + (rx - lx) * 0.44
                        let x2 = lx + (rx - lx) * 0.77
                        let x3 = rx

                        ZStack {
                            // Gridlines & Temp Labels
                            ForEach([520, 440, 260, 60], id: \.self) { t in
                                let y = w3AnnealY(CGFloat(t), topY: topY, botY: botY)
                                Path { p in
                                    p.move(to: CGPoint(x: lx, y: y))
                                    p.addLine(to: CGPoint(x: rx, y: y))
                                }
                                .stroke(Color.white.opacity(0.12), style: StrokeStyle(lineWidth: 1, dash: [3, 3]))
                                Text("\(t)°")
                                    .font(.system(size: 8.5, weight: .bold, design: .monospaced))
                                    .foregroundColor(.white.opacity(0.65))
                                    .position(x: 22, y: y)
                            }

                            // 3 Piecewise Cooling Segments
                            Path { p in
                                p.move(to: CGPoint(x: x0, y: w3AnnealY(520, topY: topY, botY: botY)))
                                p.addLine(to: CGPoint(x: x1, y: w3AnnealY(440, topY: topY, botY: botY)))
                            }
                            .stroke(stages[0].col, lineWidth: 3)

                            Path { p in
                                p.move(to: CGPoint(x: x1, y: w3AnnealY(440, topY: topY, botY: botY)))
                                p.addLine(to: CGPoint(x: x2, y: w3AnnealY(260, topY: topY, botY: botY)))
                            }
                            .stroke(stages[1].col, lineWidth: 3)

                            Path { p in
                                p.move(to: CGPoint(x: x2, y: w3AnnealY(260, topY: topY, botY: botY)))
                                p.addLine(to: CGPoint(x: x3, y: w3AnnealY(60, topY: topY, botY: botY)))
                            }
                            .stroke(stages[2].col, lineWidth: 3)

                            // Slope callouts
                            Text("−20°C/hr").font(.system(size: 9, weight: .black, design: .monospaced)).foregroundColor(stages[0].col)
                                .position(x: (x0 + x1) / 2 + 6, y: w3AnnealY(480, topY: topY, botY: botY) - 10)
                            Text("−60°C/hr").font(.system(size: 9, weight: .black, design: .monospaced)).foregroundColor(stages[1].col)
                                .position(x: (x1 + x2) / 2 + 16, y: w3AnnealY(350, topY: topY, botY: botY) - 8)
                            Text("−100°C/hr").font(.system(size: 9, weight: .black, design: .monospaced)).foregroundColor(stages[2].col)
                                .position(x: (x2 + x3) / 2 - 14, y: w3AnnealY(160, topY: topY, botY: botY) + 12)
                        }
                    }
                }
                .frame(height: 122)

                // Legend row
                HStack(spacing: 6) {
                    ForEach(0..<3, id: \.self) { i in
                        VStack(spacing: 1) {
                            Text(stages[i].range).font(.system(size: 9.5, weight: .bold, design: .monospaced)).foregroundColor(.white.opacity(0.85))
                            Text(stages[i].rate).font(.system(size: 9.5, weight: .black, design: .monospaced)).foregroundColor(stages[i].col)
                        }
                        .frame(maxWidth: .infinity).padding(.vertical, 4)
                        .background(Color.white.opacity(0.05))
                        .clipShape(RoundedRectangle(cornerRadius: 6))
                    }
                }
            }

            // 3 Brass Hour Cam Steppers
            HStack(spacing: 8) {
                ForEach(0..<3, id: \.self) { i in
                    let hrs = i < store.r26KilnHours.count ? store.r26KilnHours[i] : 1
                    VStack(spacing: 5) {
                        Text(store.L(stages[i].titleEN, stages[i].titleZH))
                            .font(.system(size: 10.5, weight: .heavy)).foregroundColor(stages[i].col)
                        Text("\(hrs) hr")
                            .font(.system(size: 22, weight: .black, design: .monospaced)).foregroundColor(.white)
                        HStack(spacing: 6) {
                            w3StepBtn("−") { store.r26StepKiln(index: i, delta: -1) }
                            w3StepBtn("+") { store.r26StepKiln(index: i, delta: 1) }
                        }
                    }
                    .frame(maxWidth: .infinity).padding(8)
                    .background(Color.white.opacity(0.05))
                    .overlay(RoundedRectangle(cornerRadius: 10).stroke(stages[i].col.opacity(0.55), lineWidth: 1.2))
                    .clipShape(RoundedRectangle(cornerRadius: 10))
                }
            }

            HStack(spacing: 10) {
                primaryButton("🔥 \(store.L("Pull Vent Lever", "拉下退火风门"))") { store.r26EngageKiln() }
                secondaryButton(store.L("Close", "关闭")) { store.closeOverlay() }
            }
        }
    }

    private func w3AnnealY(_ temp: CGFloat, topY: CGFloat, botY: CGFloat) -> CGFloat {
        botY - (temp - 60) / (520 - 60) * (botY - topY)
    }

    // MARK: - W3.20 Room 26: Interactive Additive RGB Murano Glass Prisms
    var r26MuranoPrismsModal: some View {
        let rOn = store.r26PrismBeams.count > 0 ? store.r26PrismBeams[0] : true
        let gOn = store.r26PrismBeams.count > 1 ? store.r26PrismBeams[1] : true
        let bOn = store.r26PrismBeams.count > 2 ? store.r26PrismBeams[2] : true

        let blendColor = Color(red: rOn ? 1.0 : 0.0, green: gOn ? 1.0 : 0.0, blue: bOn ? 1.0 : 0.0)
        let blendNameEN: String = {
            switch (rOn, gOn, bOn) {
            case (true, true, true): return "WHITE (R + G + B)"
            case (true, true, false): return "YELLOW (R + G)"
            case (false, true, true): return "CYAN (G + B)"
            case (true, false, true): return "MAGENTA (R + B)"
            case (true, false, false): return "PURE RED"
            case (false, true, false): return "PURE GREEN"
            case (false, false, true): return "PURE BLUE"
            default: return "DARK (OFF)"
            }
        }()
        let blendNameZH: String = {
            switch (rOn, gOn, bOn) {
            case (true, true, true): return "白光 (红 + 绿 + 蓝)"
            case (true, true, false): return "黄光 (红 + 绿)"
            case (false, true, true): return "青光 (绿 + 蓝)"
            case (true, false, true): return "品红 (红 + 蓝)"
            case (true, false, false): return "纯红光"
            case (false, true, false): return "纯绿光"
            case (false, false, true): return "纯蓝光"
            default: return "全灭"
            }
        }()

        return modalCard(title: "🌈 \(store.L("Murano RGB Optical Prisms", "穆拉诺 RGB 三原色光学棱镜"))", maxWidth: 440) {
            // Additive RGB Projection Wall
            ZStack {
                RoundedRectangle(cornerRadius: 12)
                    .fill(Color.black)
                    .overlay(RoundedRectangle(cornerRadius: 12).stroke(Color.white.opacity(0.22), lineWidth: 1.5))

                ZStack {
                    if rOn {
                        Circle()
                            .fill(Color(red: 1.0, green: 0.0, blue: 0.0))
                            .frame(width: 112, height: 112)
                            .offset(x: 0, y: -26)
                            .blendMode(.screen)
                    }
                    if gOn {
                        Circle()
                            .fill(Color(red: 0.0, green: 1.0, blue: 0.0))
                            .frame(width: 112, height: 112)
                            .offset(x: -30, y: 24)
                            .blendMode(.screen)
                    }
                    if bOn {
                        Circle()
                            .fill(Color(red: 0.0, green: 0.0, blue: 1.0))
                            .frame(width: 112, height: 112)
                            .offset(x: 30, y: 24)
                            .blendMode(.screen)
                    }
                }
                .compositingGroup()

                // Etched primary lens numerals
                Text("R = 3").font(.system(size: 13, weight: .black, design: .monospaced))
                    .foregroundColor(rOn ? .white : .white.opacity(0.32)).offset(x: 0, y: -56)
                Text("G = 5").font(.system(size: 13, weight: .black, design: .monospaced))
                    .foregroundColor(gOn ? .black : .white.opacity(0.32)).offset(x: -54, y: 42)
                Text("B = 1").font(.system(size: 13, weight: .black, design: .monospaced))
                    .foregroundColor(bOn ? .white : .white.opacity(0.32)).offset(x: 54, y: 42)
            }
            .frame(height: 176)

            // Live Additive Color Blend Swatch
            HStack(spacing: 10) {
                Circle()
                    .fill(blendColor)
                    .frame(width: 22, height: 22)
                    .overlay(Circle().stroke(Color.white.opacity(0.6), lineWidth: 1.4))
                Text("\(store.L("Blend", "混色")): \(store.L(blendNameEN, blendNameZH))")
                    .font(.system(size: 12.5, weight: .black, design: .monospaced))
                    .foregroundColor(.white)
                Spacer()
            }
            .padding(.horizontal, 12).padding(.vertical, 8)
            .background(Color.white.opacity(0.06))
            .clipShape(RoundedRectangle(cornerRadius: 8))

            // 3 Primary Beam Toggles
            HStack(spacing: 8) {
                w3BeamToggle(label: store.L("Red = 3", "红 = 3"), on: rOn, color: Color(red: 0.94, green: 0.22, blue: 0.22)) { store.r26ToggleBeam(0) }
                w3BeamToggle(label: store.L("Green = 5", "绿 = 5"), on: gOn, color: Color(red: 0.20, green: 0.84, blue: 0.36)) { store.r26ToggleBeam(1) }
                w3BeamToggle(label: store.L("Blue = 1", "蓝 = 1"), on: bOn, color: Color(red: 0.24, green: 0.52, blue: 0.98)) { store.r26ToggleBeam(2) }
            }

            primaryButton(store.L("Step Back", "收回视线")) { store.closeOverlay() }
        }
    }

    private func w3BeamToggle(label: String, on: Bool, color: Color, action: @escaping () -> Void) -> some View {
        Button(action: action) {
            Text(on ? "● \(label)" : "○ \(label)")
                .font(.system(size: 11.5, weight: .heavy, design: .monospaced))
                .foregroundColor(on ? .black : .white.opacity(0.75))
                .frame(maxWidth: .infinity).padding(.vertical, 9)
                .background(on ? color : Color.white.opacity(0.07))
                .overlay(RoundedRectangle(cornerRadius: 8).stroke(color.opacity(0.75), lineWidth: 1.4))
                .clipShape(RoundedRectangle(cornerRadius: 8))
        }
    }

    // MARK: - W3.21 Room 27: Gold-Leaf Medieval Illuminated Vellum Folio
    var r27IlluminatedFolioModal: some View {
        let lines: [(cap: String, rest: String, accent: Color)] = [
            ("C", "ustodes silentii…", Color(red: 0.68, green: 0.14, blue: 0.14)),
            ("L", "umen antiquum…", Color(red: 0.16, green: 0.32, blue: 0.64)),
            ("P", "ergamena celat…", Color(red: 0.16, green: 0.46, blue: 0.26)),
            ("S", "igillum septimum frangit catenam…", Color(red: 0.56, green: 0.20, blue: 0.48))
        ]

        return modalCard(title: "📖 \(store.L("Illuminated Vellum Folio", "牛津泥金羊皮古抄本"))", maxWidth: 450) {
            VStack(alignment: .leading, spacing: 10) {
                Text("CODEX OXONIENSIS · FOLIO IV")
                    .font(.system(size: 10, weight: .heavy, design: .serif)).tracking(1.6)
                    .foregroundColor(Color(red: 0.48, green: 0.30, blue: 0.12))

                VStack(alignment: .leading, spacing: 8) {
                    ForEach(lines, id: \.cap) { row in
                        HStack(spacing: 8) {
                            Text(row.cap)
                                .font(.system(size: 22, weight: .black, design: .serif))
                                .foregroundColor(Color(red: 0.99, green: 0.87, blue: 0.44))
                                .frame(width: 34, height: 34)
                                .background(row.accent)
                                .overlay(RoundedRectangle(cornerRadius: 5).stroke(Color(red: 0.86, green: 0.68, blue: 0.26), lineWidth: 2))
                                .clipShape(RoundedRectangle(cornerRadius: 5))
                                .shadow(color: Color(red: 0.80, green: 0.60, blue: 0.18).opacity(0.45), radius: 3)

                            Text(row.rest)
                                .font(.custom("Georgia", size: 15.5).italic())
                                .foregroundColor(Color(red: 0.18, green: 0.13, blue: 0.08))
                        }
                    }
                }

                // Crimson Wax Seal stamped VII inside a wheel
                HStack {
                    Text(store.L("Marginalia gilded drop-caps & wax seal", "泥金首字母边注与火漆印"))
                        .font(.system(size: 10.5, weight: .semibold))
                        .foregroundColor(Color(red: 0.42, green: 0.30, blue: 0.18))
                    Spacer()
                    ZStack {
                        Circle()
                            .fill(RadialGradient(colors: [Color(red: 0.78, green: 0.12, blue: 0.14), Color(red: 0.48, green: 0.05, blue: 0.07)], center: .topLeading, startRadius: 2, endRadius: 30))
                            .frame(width: 54, height: 54)
                            .shadow(color: .black.opacity(0.4), radius: 4, y: 2)
                        Circle()
                            .stroke(Color(red: 0.96, green: 0.80, blue: 0.42), style: StrokeStyle(lineWidth: 2.2, dash: [4, 2]))
                            .frame(width: 42, height: 42)
                        Text("VII")
                            .font(.system(size: 15, weight: .black, design: .serif))
                            .foregroundColor(Color(red: 0.98, green: 0.86, blue: 0.56))
                    }
                }
            }
            .padding(16)
            .background(LinearGradient(colors: [Color(red: 0.96, green: 0.92, blue: 0.81), Color(red: 0.87, green: 0.80, blue: 0.66)], startPoint: .topLeading, endPoint: .bottomTrailing))
            .overlay(RoundedRectangle(cornerRadius: 10).stroke(Color(red: 0.72, green: 0.54, blue: 0.22), lineWidth: 2.5))
            .clipShape(RoundedRectangle(cornerRadius: 10))

            primaryButton(store.L("Close Folio", "合上手抄本")) { store.closeOverlay() }
        }
    }

    // MARK: - W3.22 Room 27: Interactive Concentric Brass A–Z Caesar Cipher Wheel
    var r27CaesarDiskModal: some View {
        let alpha = Array("ABCDEFGHIJKLMNOPQRSTUVWXYZ")
        let shift = ((store.r27CaesarShift % 26) + 26) % 26

        return modalCard(title: "⚙️ \(store.L("Concentric Brass Caesar Disk", "同心黄铜凯撒密码盘"))", maxWidth: 460) {
            // Shift Header & Stepper Controls
            HStack(spacing: 12) {
                w3StepBtn("↺ −1") { store.r27StepCaesar(-1) }
                    .frame(width: 72)

                VStack(spacing: 2) {
                    Text("\(store.L("SHIFT", "偏移")) +\(shift)")
                        .font(.system(size: 11, weight: .heavy, design: .monospaced)).foregroundColor(w3Brass)
                    Text("Outer A  ↔  Inner \(String(alpha[shift]))")
                        .font(.system(size: 15, weight: .black, design: .monospaced)).foregroundColor(w3Gold)
                }
                .frame(maxWidth: .infinity)

                w3StepBtn("+1 ↻") { store.r27StepCaesar(1) }
                    .frame(width: 72)
            }
            .padding(10)
            .background(Color.white.opacity(0.06))
            .overlay(RoundedRectangle(cornerRadius: 10).stroke(w3Brass.opacity(0.55), lineWidth: 1.3))
            .clipShape(RoundedRectangle(cornerRadius: 10))

            // Full 2-Row Aligned Lookup Ribbon (split into two 13-letter bands for crisp readability)
            VStack(spacing: 8) {
                w3CaesarBand(alpha: alpha, range: 0..<13, shift: shift)
                w3CaesarBand(alpha: alpha, range: 13..<26, shift: shift)
            }

            Text(store.L("Top row = Outer Plaintext (A–Z). Bottom row = Inner Ciphertext rotated by +\(shift). Align Outer A with the wax seal shift to decrypt!", "上排为外环明文（A–Z），下排为旋转 +\(shift) 后的内环密文。按火漆印偏移对齐后，由内环密文反查外环明文！"))
                .font(.system(size: 11.5)).foregroundColor(.white.opacity(0.75)).multilineTextAlignment(.center)

            secondaryButton(store.L("Close", "关闭")) { store.closeOverlay() }
        }
    }

    private func w3CaesarBand(alpha: [Character], range: Range<Int>, shift: Int) -> some View {
        VStack(spacing: 3) {
            // Outer Plaintext row
            HStack(spacing: 2) {
                ForEach(range, id: \.self) { i in
                    Text(String(alpha[i]))
                        .font(.system(size: 11.5, weight: .black, design: .monospaced))
                        .foregroundColor(.white)
                        .frame(maxWidth: .infinity).padding(.vertical, 5)
                        .background(Color(red: 0.24, green: 0.19, blue: 0.12))
                        .clipShape(RoundedRectangle(cornerRadius: 4))
                }
            }
            // Inner Ciphertext row
            HStack(spacing: 2) {
                ForEach(range, id: \.self) { i in
                    let innerChar = alpha[(i + shift) % 26]
                    Text(String(innerChar))
                        .font(.system(size: 11.5, weight: .black, design: .monospaced))
                        .foregroundColor(.black)
                        .frame(maxWidth: .infinity).padding(.vertical, 5)
                        .background(w3Gold)
                        .clipShape(RoundedRectangle(cornerRadius: 4))
                }
            }
        }
        .padding(6)
        .background(Color.white.opacity(0.04))
        .overlay(RoundedRectangle(cornerRadius: 8).stroke(w3Brass.opacity(0.35), lineWidth: 1))
        .clipShape(RoundedRectangle(cornerRadius: 8))
    }

    // MARK: - W3.23 Room 27: 4-Ring Rotating A–Z Brass Reliquary Cylinder
    var r27ReliquaryLockModal: some View {
        let alphabet = Array("ABCDEFGHIJKLMNOPQRSTUVWXYZ")

        return modalCard(title: "🔐 \(store.L("Brass Reliquary Letter Cylinder", "圣物匣四环黄铜字母锁"))", maxWidth: 400) {
            HStack(spacing: 10) {
                ForEach(0..<4, id: \.self) { i in
                    let rawIdx = i < store.r27LetterDials.count ? store.r27LetterDials[i] : 0
                    let letterIdx = ((rawIdx % 26) + 26) % 26
                    VStack(spacing: 6) {
                        Button { store.r27StepLetter(index: i, delta: 1) } label: {
                            Text("▲")
                                .font(.system(size: 13, weight: .bold))
                                .foregroundColor(w3Gold)
                                .frame(width: 58, height: 32)
                                .background(Color.white.opacity(0.10))
                                .clipShape(RoundedRectangle(cornerRadius: 7))
                        }
                        Text(String(alphabet[letterIdx]))
                            .font(.system(size: 28, weight: .black, design: .serif))
                            .foregroundColor(Color(red: 0.98, green: 0.85, blue: 0.48))
                            .frame(width: 58, height: 56)
                            .background(LinearGradient(colors: [Color(red: 0.24, green: 0.18, blue: 0.10), Color(red: 0.14, green: 0.10, blue: 0.06)], startPoint: .top, endPoint: .bottom))
                            .overlay(RoundedRectangle(cornerRadius: 8).stroke(w3Brass, lineWidth: 1.8))
                            .clipShape(RoundedRectangle(cornerRadius: 8))
                        Button { store.r27StepLetter(index: i, delta: -1) } label: {
                            Text("▼")
                                .font(.system(size: 13, weight: .bold))
                                .foregroundColor(w3Gold)
                                .frame(width: 58, height: 32)
                                .background(Color.white.opacity(0.10))
                                .clipShape(RoundedRectangle(cornerRadius: 7))
                        }
                    }
                }
            }

            Text(store.L("Dial the 4-letter decrypted Latin folio plaintext to unlatch the Gothic reliquary casket.", "拨出由泥金抄本藏头字母经凯撒盘破译出的 4 位明文字母以开启圣物匣。"))
                .font(.system(size: 12)).foregroundColor(.white.opacity(0.75)).multilineTextAlignment(.center)

            secondaryButton(store.L("Close", "关闭")) { store.closeOverlay() }
        }
    }

    // MARK: - W3.24 Room 28: 1660s VOC Blaeu Atlantic Sea Chart & Ship's Chronometer
    var r28BlaeuChartModal: some View {
        modalCard(title: "🗺️ \(store.L("VOC Blaeu Chart & Chronometer", "东印度公司布劳海图与船钟"))", maxWidth: 460) {
            // Blaeu Atlantic Parchment Chart
            VStack(alignment: .leading, spacing: 8) {
                HStack {
                    Text("☉ \(store.L("Equinox 0°", "春分赤纬 0°"))")
                        .font(.system(size: 11.5, weight: .black, design: .serif))
                        .foregroundColor(Color(red: 0.62, green: 0.14, blue: 0.10))
                        .padding(.horizontal, 8).padding(.vertical, 3)
                        .background(Color(red: 0.86, green: 0.72, blue: 0.36).opacity(0.35))
                        .clipShape(Capsule())
                    Spacer()
                    Text("V.O.C. AMSTERDAM · 1664")
                        .font(.system(size: 9.5, weight: .heavy, design: .serif)).tracking(1.2)
                        .foregroundColor(Color(red: 0.38, green: 0.26, blue: 0.14))
                }

                // Engraved Nautical Scale Bar
                VStack(alignment: .leading, spacing: 3) {
                    Text("1° Lat = 60 NM   ·   1° Lon @ 60°N = 30 NM")
                        .font(.system(size: 11.5, weight: .black, design: .monospaced))
                        .foregroundColor(Color(red: 0.16, green: 0.12, blue: 0.08))
                }
                .frame(maxWidth: .infinity, alignment: .leading)
                .padding(8)
                .background(Color.black.opacity(0.06))
                .clipShape(RoundedRectangle(cornerRadius: 6))

                // Voyage Dead-Reckoning Log
                VStack(alignment: .leading, spacing: 4) {
                    Text(store.L("CAPTAIN'S DEAD-RECKONING LOG", "船长航迹推算日志"))
                        .font(.system(size: 9.5, weight: .heavy)).tracking(1.0)
                        .foregroundColor(Color(red: 0.46, green: 0.28, blue: 0.12))
                    Text("• \(store.L("Leg 1: Due North  30h @ 10 knots", "第一航段：正北 30 小时 @ 10 节"))")
                        .font(.system(size: 12.5, weight: .bold, design: .monospaced))
                        .foregroundColor(Color(red: 0.14, green: 0.12, blue: 0.10))
                    Text("• \(store.L("Leg 2: Due East   15h @ 8 knots", "第二航段：正东 15 小时 @ 8 节"))")
                        .font(.system(size: 12.5, weight: .bold, design: .monospaced))
                        .foregroundColor(Color(red: 0.14, green: 0.12, blue: 0.10))
                }
            }
            .padding(14)
            .background(LinearGradient(colors: [Color(red: 0.96, green: 0.92, blue: 0.81), Color(red: 0.87, green: 0.81, blue: 0.68)], startPoint: .topLeading, endPoint: .bottomTrailing))
            .overlay(RoundedRectangle(cornerRadius: 10).stroke(w3Brass, lineWidth: 2))
            .clipShape(RoundedRectangle(cornerRadius: 10))

            // Gimbaled Brass Greenwich Ship's Chronometer (14:20 GMT at Local Solar Noon)
            HStack(spacing: 14) {
                ZStack {
                    Circle()
                        .fill(RadialGradient(colors: [Color(red: 0.97, green: 0.95, blue: 0.89), Color(red: 0.86, green: 0.82, blue: 0.72)], center: .center, startRadius: 4, endRadius: 44))
                        .overlay(Circle().stroke(w3Gold, lineWidth: 4.5))
                        .frame(width: 84, height: 84)

                    // 12 dial hour ticks
                    ForEach(0..<12, id: \.self) { h in
                        Rectangle()
                            .fill(Color.black.opacity(0.75))
                            .frame(width: h % 3 == 0 ? 2 : 1, height: h % 3 == 0 ? 7 : 4)
                            .offset(y: -33)
                            .rotationEffect(.degrees(Double(h) * 30))
                    }
                    // Hour hand at 2:20 (70°)
                    Rectangle()
                        .fill(Color.black)
                        .frame(width: 2.8, height: 22)
                        .offset(y: -11)
                        .rotationEffect(.degrees(70))
                    // Minute hand at :20 (120°)
                    Rectangle()
                        .fill(Color(red: 0.70, green: 0.12, blue: 0.12))
                        .frame(width: 2, height: 30)
                        .offset(y: -15)
                        .rotationEffect(.degrees(120))
                    Circle().fill(w3Brass).frame(width: 7, height: 7)
                }

                VStack(alignment: .leading, spacing: 4) {
                    Text(store.L("GREENWICH MARINE CHRONOMETER", "格林威治船用天文钟"))
                        .font(.system(size: 10, weight: .heavy)).foregroundColor(w3Brass)
                    Text("14:20 GMT")
                        .font(.system(size: 22, weight: .black, design: .monospaced)).foregroundColor(w3Gold)
                    Text(store.L("Reading at Local Solar Noon (12:00)", "当地太阳正午 (12:00) 读数"))
                        .font(.system(size: 10.5, weight: .semibold)).foregroundColor(.white.opacity(0.8))
                    Text("24h = 360°")
                        .font(.system(size: 11, weight: .black, design: .monospaced)).foregroundColor(Color(red: 0.48, green: 0.88, blue: 0.98))
                }
                Spacer()
            }
            .padding(10)
            .background(Color.white.opacity(0.05))
            .overlay(RoundedRectangle(cornerRadius: 10).stroke(w3Brass.opacity(0.45), lineWidth: 1.2))
            .clipShape(RoundedRectangle(cornerRadius: 10))

            primaryButton(store.L("Step Back", "收起海图")) { store.closeOverlay() }
        }
    }

    // MARK: - W3.25 Room 28: Interactive Brass Marine Sextant Sight (Locks at 35°)
    var r28SextantModal: some View {
        let deg = store.r28SextantDeg
        let locked = (deg == 35)
        // Smooth vertical offset of golden equinox sun disk relative to horizon (0 at 35°)
        let sunYOffset = max(-66, min(66, CGFloat(35 - deg) * 1.45))

        return modalCard(title: "🔭 \(store.L("Brass Marine Sextant Sight", "黄铜航海六分仪目镜"))", maxWidth: 440) {
            // Circular Split-Mirror Sextant Eyepiece
            ZStack {
                Circle()
                    .fill(Color.black)
                    .frame(width: 196, height: 196)

                VStack(spacing: 0) {
                    // Crisp North Sea morning sky
                    LinearGradient(colors: [Color(red: 0.16, green: 0.34, blue: 0.56), Color(red: 0.56, green: 0.72, blue: 0.84)], startPoint: .top, endPoint: .bottom)
                    // Shimmering North Sea horizon water
                    LinearGradient(colors: [Color(red: 0.08, green: 0.24, blue: 0.36), Color(red: 0.03, green: 0.10, blue: 0.18)], startPoint: .top, endPoint: .bottom)
                }
                .frame(width: 184, height: 184)
                .clipShape(Circle())

                // Horizontal Horizon Hairline
                Rectangle()
                    .fill(locked ? Color.green : Color.white.opacity(0.75))
                    .frame(width: 184, height: locked ? 2.2 : 1.2)

                // Vertical Sight Reticle
                Rectangle()
                    .fill(Color.white.opacity(0.32))
                    .frame(width: 1, height: 184)

                // Golden Equinox Sun Disk resting on horizon at exact 35°
                Circle()
                    .fill(RadialGradient(colors: [Color(red: 1.0, green: 0.98, blue: 0.82), Color(red: 0.98, green: 0.74, blue: 0.20)], center: .center, startRadius: 2, endRadius: 18))
                    .frame(width: 30, height: 30)
                    .overlay(Circle().stroke(locked ? Color.green : Color.yellow, lineWidth: locked ? 2.2 : 1))
                    .shadow(color: Color.yellow.opacity(0.85), radius: 10)
                    .offset(y: sunYOffset - 15)
                    .animation(.easeInOut(duration: 0.2), value: deg)

                // Outer Brass Eyepiece Bezel
                Circle()
                    .stroke(LinearGradient(colors: [w3Gold, Color(red: 0.54, green: 0.38, blue: 0.14)], startPoint: .topLeading, endPoint: .bottomTrailing), lineWidth: 7)
                    .frame(width: 190, height: 190)
            }
            .frame(width: 200, height: 200)
            .clipShape(Circle())

            // Vernier Degree Readout & ±5° Controls
            HStack(spacing: 12) {
                w3StepBtn("−5°") { store.r28StepSextant(-5) }
                    .frame(width: 82)

                VStack(spacing: 2) {
                    Text(store.L("VERNIER ARC", "游标刻度"))
                        .font(.system(size: 9.5, weight: .bold)).foregroundColor(.white.opacity(0.6))
                    Text("\(deg)°")
                        .font(.system(size: 28, weight: .black, design: .monospaced))
                        .foregroundColor(locked ? .green : w3Gold)
                }
                .frame(maxWidth: .infinity)

                w3StepBtn("+5°") { store.r28StepSextant(5) }
                    .frame(width: 82)
            }
            .padding(.horizontal, 10).padding(.vertical, 8)
            .background(Color.white.opacity(0.06))
            .overlay(RoundedRectangle(cornerRadius: 10).stroke(locked ? Color.green : w3Brass.opacity(0.45), lineWidth: 1.3))
            .clipShape(RoundedRectangle(cornerRadius: 10))

            Text(locked
                 ? "✓ \(store.L("HORIZON LOCKED — Equinox Solar Noon Altitude: 35°", "海平线已锁定 — 春分太阳正午高度角：35°"))"
                 : store.L("Adjust the brass index arm (±5°) until the golden equinox sun disk rests tangentially on the North Sea horizon line.", "调节黄铜游标臂（±5°），将金色春分太阳圆盘平稳调至与北海海平线精准相切。"))
                .font(.system(size: 12, weight: locked ? .bold : .regular))
                .foregroundColor(locked ? .green : .white.opacity(0.76))
                .multilineTextAlignment(.center)

            secondaryButton(store.L("Close", "关闭")) { store.closeOverlay() }
        }
    }
}
