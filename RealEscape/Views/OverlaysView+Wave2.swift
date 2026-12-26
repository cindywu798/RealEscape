import SwiftUI
import UIKit

// MARK: - Wave 2 (Rooms 11–18) Hardcore Interactive Puzzle Modals
extension StageOverlaysView {

    // MARK: - W2.1 Room 11: Kyoto 9x9 Kaya Go Board (Atari Capture Counts: Pine=7, Crane=4, Plum=5, Bamboo=3)
    var r11GobanModal: some View {
        // 1-indexed (row, col) stones for the 4 isolated corner skirmishes
        let whiteSet: Set<String> = [
            // Top-Left Plum (5 White): (1,1),(1,2),(1,3),(2,1),(2,2)
            "1,1","1,2","1,3","2,1","2,2",
            // Top-Right Bamboo (3 White): (1,8),(1,9),(2,9)
            "1,8","1,9","2,9",
            // Bottom-Left Pine (7 White): (7,1),(7,2),(8,1),(8,2),(9,1),(9,2),(9,3)
            "7,1","7,2","8,1","8,2","9,1","9,2","9,3",
            // Bottom-Right Crane (4 White): (8,8),(8,9),(9,8),(9,9)
            "8,8","8,9","9,8","9,9"
        ]
        let blackSet: Set<String> = [
            // Plum Black wall (sole liberty 2,3)
            "1,4","3,1","3,2",
            // Bamboo Black wall (sole liberty 2,8)
            "1,7","3,9",
            // Pine Black wall (sole liberty 8,3)
            "6,1","6,2","7,3","9,4",
            // Crane Black wall (sole liberty 8,7)
            "7,8","7,9","9,7"
        ]
        let atariSet: Set<String> = ["2,3", "2,8", "8,3", "8,7"]

        return modalCard(title: "⚫ \(store.L("Kaya 9×9 Go Board (Goban)", "榧木 9×9 围棋盘"))", maxWidth: 440) {
            ZStack {
                RoundedRectangle(cornerRadius: 10)
                    .fill(LinearGradient(colors: [Color(red: 0.87, green: 0.69, blue: 0.37), Color(red: 0.76, green: 0.56, blue: 0.25)], startPoint: .topLeading, endPoint: .bottomTrailing))
                    .overlay(RoundedRectangle(cornerRadius: 10).stroke(Color(red: 0.38, green: 0.24, blue: 0.09), lineWidth: 5))

                // 9x9 Grid lines & stones
                GeometryReader { geo in
                    let pad: CGFloat = 22
                    let span = min(geo.size.width, geo.size.height) - pad * 2
                    let step = span / 8.0
                    let ox = (geo.size.width - span) / 2
                    let oy = (geo.size.height - span) / 2

                    ZStack {
                        // Corner crest watermarks
                        Text("🌸").font(.system(size: 16)).position(x: ox + step * 1.5, y: oy + step * 3.1).opacity(0.85)
                        Text("🎋").font(.system(size: 16)).position(x: ox + step * 6.5, y: oy + step * 3.1).opacity(0.85)
                        Text("🌲").font(.system(size: 16)).position(x: ox + step * 1.5, y: oy + step * 4.9).opacity(0.85)
                        Text("🦢").font(.system(size: 16)).position(x: ox + step * 6.5, y: oy + step * 4.9).opacity(0.85)

                        // Grid lines
                        Path { p in
                            for i in 0..<9 {
                                let d = CGFloat(i) * step
                                p.move(to: CGPoint(x: ox + d, y: oy))
                                p.addLine(to: CGPoint(x: ox + d, y: oy + span))
                                p.move(to: CGPoint(x: ox, y: oy + d))
                                p.addLine(to: CGPoint(x: ox + span, y: oy + d))
                            }
                        }
                        .stroke(Color(red: 0.22, green: 0.14, blue: 0.05).opacity(0.82), lineWidth: 1.1)

                        // Star point (Tengen)
                        Circle().fill(Color(red: 0.18, green: 0.11, blue: 0.04))
                            .frame(width: 6, height: 6)
                            .position(x: ox + 4 * step, y: oy + 4 * step)

                        // Stones & sole liberties
                        ForEach(1...9, id: \.self) { r in
                            ForEach(1...9, id: \.self) { c in
                                let key = "\(r),\(c)"
                                let px = ox + CGFloat(c - 1) * step
                                let py = oy + CGFloat(r - 1) * step
                                if whiteSet.contains(key) {
                                    Circle()
                                        .fill(RadialGradient(colors: [.white, Color(white: 0.80)], center: .topLeading, startRadius: 1, endRadius: 16))
                                        .overlay(Circle().stroke(Color.black.opacity(0.45), lineWidth: 0.8))
                                        .frame(width: step * 0.84, height: step * 0.84)
                                        .shadow(color: .black.opacity(0.42), radius: 2, y: 1.5)
                                        .position(x: px, y: py)
                                } else if blackSet.contains(key) {
                                    Circle()
                                        .fill(RadialGradient(colors: [Color(white: 0.34), Color(white: 0.05)], center: .topLeading, startRadius: 1, endRadius: 16))
                                        .frame(width: step * 0.84, height: step * 0.84)
                                        .shadow(color: .black.opacity(0.5), radius: 2, y: 1.5)
                                        .position(x: px, y: py)
                                } else if atariSet.contains(key) {
                                    Circle()
                                        .stroke(Color.red.opacity(0.85), style: StrokeStyle(lineWidth: 1.8, dash: [3, 2]))
                                        .frame(width: step * 0.54, height: step * 0.54)
                                        .position(x: px, y: py)
                                }
                            }
                        }
                    }
                }
            }
            .frame(width: 288, height: 288)

            HStack(spacing: 10) {
                Text("🌸 \(store.L("Top-L", "左上"))")
                Text("🎋 \(store.L("Top-R", "右上"))")
                Text("🌲 \(store.L("Bot-L", "左下"))")
                Text("🦢 \(store.L("Bot-R", "右下"))")
            }
            .font(.system(size: 11.5, weight: .bold))
            .foregroundColor(Color(red: 0.92, green: 0.78, blue: 0.45))

            Text(store.L("Each corner White chain sits in atari (1 dashed liberty left). Count how many White stones Black captures in each crest corner.", "四个角落的白棋均仅剩最后一口气（红虚线）。分别数出黑棋落子后在各家纹角提掉的白子枚数。"))
                .font(.system(size: 12)).foregroundColor(.white.opacity(0.75)).multilineTextAlignment(.center)

            primaryButton(store.L("Step Back", "收回视线")) { store.closeOverlay() }
        }
    }

    // MARK: - W2.2 Room 12: Venetian Corset Ribbon Knot Untangling (R1 -> L2 -> L1 -> R2)
    var r12CorsetModal: some View {
        let pulled = Set(store.r12RibbonSeq)
        return modalCard(title: "🎀 \(store.L("Venetian Satin Corset Weave", "威尼斯缎面束身衣丝带结"))", maxWidth: 420) {
            Text(store.L("Trace the over/under ribbon crossings! Pull ONLY the unobstructed topmost strand at each step.", "观察四股丝带的上下压叠关系！每次必须先拉出完全位于最上层无压挡的那一股。"))
                .font(.system(size: 12.5)).foregroundColor(.white.opacity(0.76)).multilineTextAlignment(.center)

            ZStack {
                RoundedRectangle(cornerRadius: 12)
                    .fill(LinearGradient(colors: [Color(red: 0.34, green: 0.06, blue: 0.10), Color(red: 0.19, green: 0.03, blue: 0.06)], startPoint: .top, endPoint: .bottom))
                    .overlay(RoundedRectangle(cornerRadius: 12).stroke(Color(red: 0.85, green: 0.68, blue: 0.32).opacity(0.5), lineWidth: 1.5))

                // Drawn strictly bottom-to-top in Z-order: R2 (bottom) < L1 < L2 < R1 (top)!
                if !pulled.contains("R2") {
                    ribbonSegment(from: CGPoint(x: 248, y: 174), to: CGPoint(x: 68, y: 88), color: Color(red: 0.72, green: 0.52, blue: 0.20), label: "R2")
                }
                if !pulled.contains("L1") {
                    ribbonSegment(from: CGPoint(x: 64, y: 54), to: CGPoint(x: 244, y: 144), color: Color(red: 0.90, green: 0.74, blue: 0.36), label: "L1")
                }
                if !pulled.contains("L2") {
                    ribbonSegment(from: CGPoint(x: 64, y: 174), to: CGPoint(x: 244, y: 54), color: Color(red: 0.88, green: 0.30, blue: 0.36), label: "L2")
                }
                if !pulled.contains("R1") {
                    ribbonSegment(from: CGPoint(x: 248, y: 44), to: CGPoint(x: 68, y: 146), color: Color(red: 0.98, green: 0.86, blue: 0.56), label: "R1")
                }
            }
            .frame(width: 312, height: 214)

            HStack(spacing: 8) {
                ForEach(["L1", "R1", "L2", "R2"], id: \.self) { tag in
                    let done = pulled.contains(tag)
                    Button { store.r12TapRibbon(tag) } label: {
                        Text(done ? "✓ \(tag)" : tag)
                            .font(.system(size: 13.5, weight: .heavy, design: .monospaced))
                            .foregroundColor(done ? .black : .white)
                            .frame(maxWidth: .infinity)
                            .padding(.vertical, 10)
                            .background(done ? Color.green : Color.white.opacity(0.10))
                            .overlay(RoundedRectangle(cornerRadius: 8).stroke(Color(red: 0.90, green: 0.72, blue: 0.41).opacity(0.55), lineWidth: 1.2))
                            .clipShape(RoundedRectangle(cornerRadius: 8))
                    }
                    .disabled(done)
                }
            }

            HStack(spacing: 12) {
                secondaryButton(store.L("Reset Knot", "重置丝带")) { store.r12RibbonSeq = [] }
                secondaryButton(store.L("Close", "关闭")) { store.closeOverlay() }
            }
        }
    }

    private func ribbonSegment(from: CGPoint, to: CGPoint, color: Color, label: String) -> some View {
        ZStack {
            Path { p in
                p.move(to: from)
                p.addLine(to: to)
            }
            .stroke(Color.black.opacity(0.75), style: StrokeStyle(lineWidth: 20, lineCap: .round))

            Path { p in
                p.move(to: from)
                p.addLine(to: to)
            }
            .stroke(color, style: StrokeStyle(lineWidth: 14, lineCap: .round))

            Text(label)
                .font(.system(size: 10.5, weight: .black, design: .monospaced))
                .foregroundColor(.black)
                .padding(.horizontal, 5).padding(.vertical, 2)
                .background(Color.white.opacity(0.92))
                .clipShape(Capsule())
                .position(x: from.x, y: from.y)
        }
    }

    // MARK: - W2.3 Room 12: 3-Wing Vanity Mirror Reflection (+30 / 0 / -30)
    var r12VanityMirrorsModal: some View {
        let aL = store.r12Mirrors[0]
        let aC = store.r12Mirrors[1]
        let aR = store.r12Mirrors[2]
        let hitC = (aL == 30)
        let hitR = hitC && (aC == 0)
        let hitMask = hitR && (aR == -30)
        let wingNames = [store.L("Left Wing", "左镜翼"), store.L("Center Mirror", "中镜面"), store.L("Right Wing", "右镜翼")]

        return modalCard(title: "🪞 \(store.L("3-Wing Vanity Optical Alignment", "三折梳妆镜反射光路校准"))", maxWidth: 460) {
            ZStack {
                RoundedRectangle(cornerRadius: 12)
                    .fill(Color(red: 0.08, green: 0.05, blue: 0.07))
                    .overlay(RoundedRectangle(cornerRadius: 12).stroke(Color(red: 0.88, green: 0.72, blue: 0.36).opacity(0.4), lineWidth: 1.2))

                // Optical diagram (top-down view): Spotlight fires North (up) into Left Wing -> Center -> Right -> Mask (South)
                Path { p in
                    // Incoming beam from lamp bottom-left to Left Wing (75, 84)
                    p.move(to: CGPoint(x: 75, y: 175))
                    p.addLine(to: CGPoint(x: 75, y: 86))
                    // Deflected ray from Left Wing: angle = 2*aL clockwise from North (at +30° -> 60° hits Center at 185, 42)
                    let rad1 = Double(2 * aL) * .pi / 180.0
                    let cPt = hitC ? CGPoint(x: 185, y: 42) : CGPoint(x: 75 + 110 * sin(rad1), y: 86 - 110 * cos(rad1))
                    p.addLine(to: cPt)
                    if hitC {
                        // Center mirror: incoming N60°E -> outgoing S60°E when aC=0°
                        let out2 = Double(120 + 2 * aC) * .pi / 180.0
                        let rPt = hitR ? CGPoint(x: 295, y: 86) : CGPoint(x: 185 + 115 * sin(out2), y: 42 - 115 * cos(out2))
                        p.addLine(to: rPt)
                        if hitR {
                            let out3 = Double(180 + 2 * (aR + 30)) * .pi / 180.0
                            let mPt = hitMask ? CGPoint(x: 295, y: 175) : CGPoint(x: 295 + 100 * sin(out3), y: 86 - 100 * cos(out3))
                            p.addLine(to: mPt)
                        }
                    }
                }
                .stroke(Color(red: 1.0, green: 0.86, blue: 0.36), style: StrokeStyle(lineWidth: 3, lineCap: .round))
                .shadow(color: .yellow.opacity(0.8), radius: 6)

                // Mirror bars
                Rectangle().fill(Color.cyan.opacity(0.85)).frame(width: 58, height: 6)
                    .rotationEffect(.degrees(Double(aL))).position(x: 75, y: 86)
                Rectangle().fill(Color.cyan.opacity(0.85)).frame(width: 68, height: 6)
                    .rotationEffect(.degrees(Double(aC))).position(x: 185, y: 42)
                Rectangle().fill(Color.cyan.opacity(0.85)).frame(width: 58, height: 6)
                    .rotationEffect(.degrees(Double(aR))).position(x: 295, y: 86)

                Text("💡 0° N").font(.system(size: 10, weight: .bold)).foregroundColor(.yellow).position(x: 75, y: 186)
                Text("🎭 MASK").font(.system(size: 10, weight: .bold)).foregroundColor(hitMask ? .green : .orange).position(x: 295, y: 186)
            }
            .frame(width: 370, height: 204)

            HStack(spacing: 10) {
                ForEach(0..<3, id: \.self) { i in
                    VStack(spacing: 6) {
                        Text(wingNames[i]).font(.system(size: 10.5, weight: .bold)).foregroundColor(.white.opacity(0.75))
                        Text("\(store.r12Mirrors[i] > 0 ? "+" : "")\(store.r12Mirrors[i])°")
                            .font(.system(size: 18, weight: .black, design: .monospaced))
                            .foregroundColor(Color(red: 0.96, green: 0.80, blue: 0.40))
                        HStack(spacing: 6) {
                            Button { store.r12StepMirror(index: i, delta: -15) } label: {
                                Text("−15°").font(.system(size: 11, weight: .bold)).foregroundColor(.white)
                                    .padding(.horizontal, 8).padding(.vertical, 6).background(Color.white.opacity(0.12)).clipShape(RoundedRectangle(cornerRadius: 6))
                            }
                            Button { store.r12StepMirror(index: i, delta: 15) } label: {
                                Text("+15°").font(.system(size: 11, weight: .bold)).foregroundColor(.white)
                                    .padding(.horizontal, 8).padding(.vertical, 6).background(Color.white.opacity(0.12)).clipShape(RoundedRectangle(cornerRadius: 6))
                            }
                        }
                    }
                    .frame(maxWidth: .infinity).padding(8)
                    .background(Color.white.opacity(0.05))
                    .overlay(RoundedRectangle(cornerRadius: 10).stroke(Color.white.opacity(0.15), lineWidth: 1))
                    .clipShape(RoundedRectangle(cornerRadius: 10))
                }
            }

            secondaryButton(store.L("Close", "关闭")) { store.closeOverlay() }
        }
    }

    // MARK: - W2.4 Room 12: Treble-Clef C-Major Aria Dyads (C4-G4, D4-F4, E4-A4, F4-B4 -> 7,3,5,6)
    var r12AriaScoreModal: some View {
        // Staff step above bottom line E4 = 0: C4=-2, D4=-1, E4=0, F4=1, G4=2, A4=3, B4=4
        let bars: [(roman: String, n1: Int, n2: Int)] = [
            ("I", -2, 2),   // C4 -> G4 (7 semitones)
            ("II", -1, 1),  // D4 -> F4 (3 semitones)
            ("III", 0, 3),  // E4 -> A4 (5 semitones)
            ("IV", 1, 4)    // F4 -> B4 (6 semitones)
        ]
        return modalCard(title: "🎼 \(store.L("Prima Donna's Treble Aria", "首席女高音高音谱号手稿"))", maxWidth: 460) {
            VStack(spacing: 10) {
                Text("ATTO II · C MAJOR (NO SHARPS / FLATS)")
                    .font(.system(size: 10, weight: .heavy)).tracking(1.6)
                    .foregroundColor(Color(red: 0.38, green: 0.26, blue: 0.14))

                ZStack {
                    // 5 staff lines spaced 12pt apart (E4 at y=110, G4=98, B4=86, D5=74, F5=62)
                    Path { p in
                        for l in 0..<5 {
                            let y = CGFloat(62 + l * 12)
                            p.move(to: CGPoint(x: 14, y: y))
                            p.addLine(to: CGPoint(x: 376, y: y))
                        }
                        // Bar dividers
                        for b in 1..<4 {
                            let x = CGFloat(74 + b * 75)
                            p.move(to: CGPoint(x: x, y: 62))
                            p.addLine(to: CGPoint(x: x, y: 110))
                        }
                    }
                    .stroke(Color(red: 0.22, green: 0.16, blue: 0.10), lineWidth: 1.2)

                    Text("𝄞").font(.system(size: 56)).foregroundColor(Color(red: 0.18, green: 0.13, blue: 0.08)).position(x: 36, y: 84)

                    ForEach(Array(bars.enumerated()), id: \.offset) { idx, b in
                        let baseX = CGFloat(92 + idx * 75)
                        let y1 = CGFloat(110 - b.n1 * 6)
                        let y2 = CGFloat(110 - b.n2 * 6)
                        Group {
                            Text(b.roman).font(.system(size: 11, weight: .black)).foregroundColor(Color(red: 0.65, green: 0.14, blue: 0.14)).position(x: baseX + 18, y: 24)
                            // Ledger line for Middle C4 (step -2)
                            if b.n1 == -2 {
                                Rectangle().fill(Color(red: 0.22, green: 0.16, blue: 0.10)).frame(width: 22, height: 1.4).position(x: baseX, y: y1)
                            }
                            // Red slur arc connecting dyad
                            Path { p in
                                p.move(to: CGPoint(x: baseX, y: y1 - 12))
                                p.addQuadCurve(to: CGPoint(x: baseX + 34, y: y2 - 12), control: CGPoint(x: baseX + 17, y: min(y1, y2) - 28))
                            }
                            .stroke(Color(red: 0.78, green: 0.14, blue: 0.14), lineWidth: 2.0)

                            // Note 1 + stem
                            Ellipse().fill(Color(red: 0.14, green: 0.10, blue: 0.07)).frame(width: 13, height: 9.5).rotationEffect(.degrees(-16)).position(x: baseX, y: y1)
                            Rectangle().fill(Color(red: 0.14, green: 0.10, blue: 0.07)).frame(width: 1.5, height: 28).position(x: baseX + 6, y: y1 - 14)

                            // Note 2 + stem
                            Ellipse().fill(Color(red: 0.14, green: 0.10, blue: 0.07)).frame(width: 13, height: 9.5).rotationEffect(.degrees(-16)).position(x: baseX + 34, y: y2)
                            Rectangle().fill(Color(red: 0.14, green: 0.10, blue: 0.07)).frame(width: 1.5, height: 28).position(x: baseX + 40, y: y2 - 14)
                        }
                    }
                }
                .frame(width: 390, height: 146)
            }
            .padding(12)
            .background(LinearGradient(colors: [Color(red: 0.97, green: 0.94, blue: 0.87), Color(red: 0.89, green: 0.84, blue: 0.74)], startPoint: .topLeading, endPoint: .bottomTrailing))
            .clipShape(RoundedRectangle(cornerRadius: 10))

            Text(store.L("Four crimson-slurred dyad bars on a standard Treble Clef staff (bottom line = E4, middle C4 on ledger line below).", "标准高音谱号 C 大调乐谱上的四组红连音双音（下加一线为中央 C4，第一线为 E4）。"))
                .font(.system(size: 12)).foregroundColor(.white.opacity(0.76)).multilineTextAlignment(.center)

            primaryButton(store.L("Put Down Score", "收起乐谱")) { store.closeOverlay() }
        }
    }

    // MARK: - W2.5 Room 13: 35mm Keykode & Optical Soundtrack Splicer (Combine tornReel + spliceKit)
    var inspectFilmReelModal: some View {
        let codes = ["K+0048", "K+0064", "K+0080", "K+0096"]
        let holdingKit = store.selectedItem == "spliceKit"
        return modalCard(title: "🎞️ \(store.L("35mm Griswold Film Splicer", "35mm 电影胶片剪接台"))", maxWidth: 450) {
            Text(store.L("Flip upside-down strips so the cyan optical soundtrack runs unbroken along the LEFT margin, and sort ascending Keykode (1 FT between cuts).", "翻转倒置胶片使青色光学声轨全部位于左侧边缘，并按边码递增排列（每段间距 1 FT）。"))
                .font(.system(size: 12)).foregroundColor(.white.opacity(0.76)).multilineTextAlignment(.center)

            VStack(spacing: 6) {
                ForEach(0..<4, id: \.self) { slot in
                    let codeIdx = store.r13StripOrder[slot]
                    let flipped = store.r13StripFlipped[slot]
                    HStack(spacing: 8) {
                        // Visual 35mm celluloid strip
                        HStack(spacing: 0) {
                            if !flipped {
                                Rectangle().fill(Color.cyan.opacity(0.85)).frame(width: 8)
                            }
                            HStack {
                                Text("🎞").font(.system(size: 14))
                                Text(codes[codeIdx])
                                    .font(.system(size: 14, weight: .black, design: .monospaced))
                                    .foregroundColor(Color(red: 0.96, green: 0.84, blue: 0.45))
                                Spacer()
                                Text(flipped ? store.L("TRACK RIGHT ⚠", "声轨在右 ⚠") : store.L("TRACK LEFT ✓", "左声轨 ✓"))
                                    .font(.system(size: 10, weight: .bold))
                                    .foregroundColor(flipped ? .orange : .green)
                            }
                            .padding(.horizontal, 10)
                            if flipped {
                                Rectangle().fill(Color.orange.opacity(0.85)).frame(width: 8)
                            }
                        }
                        .frame(height: 38)
                        .background(Color(red: 0.14, green: 0.13, blue: 0.12))
                        .overlay(RoundedRectangle(cornerRadius: 6).stroke(Color.white.opacity(0.2), lineWidth: 1))
                        .clipShape(RoundedRectangle(cornerRadius: 6))

                        Button { store.r13FlipStrip(slot: slot) } label: {
                            Text("↺").font(.system(size: 14, weight: .bold)).foregroundColor(.white)
                                .frame(width: 32, height: 34).background(Color.white.opacity(0.12)).clipShape(RoundedRectangle(cornerRadius: 7))
                        }
                        Button { store.r13SwapStrips(slotA: slot, slotB: slot - 1) } label: {
                            Text("↑").font(.system(size: 13, weight: .bold)).foregroundColor(.white)
                                .frame(width: 28, height: 34).background(Color.white.opacity(slot == 0 ? 0.04 : 0.12)).clipShape(RoundedRectangle(cornerRadius: 7))
                        }
                        .disabled(slot == 0)
                        Button { store.r13SwapStrips(slotA: slot, slotB: slot + 1) } label: {
                            Text("↓").font(.system(size: 13, weight: .bold)).foregroundColor(.white)
                                .frame(width: 28, height: 34).background(Color.white.opacity(slot == 3 ? 0.04 : 0.12)).clipShape(RoundedRectangle(cornerRadius: 7))
                        }
                        .disabled(slot == 3)
                    }
                }
            }

            Text(store.L("📏 Engraved Splicer Gauge: Each consecutive Keykode mark = exactly 1 FT", "📏 钢台刻度：相邻边码刻线间距 = 恰好 1 英尺 (1 FT)"))
                .font(.system(size: 11, weight: .bold)).foregroundColor(Color(red: 0.72, green: 0.88, blue: 1.0))

            HStack(spacing: 10) {
                primaryButton(holdingKit ? store.L("✋ Cement Splice Now!", "✋ 立即涂胶粘接！") : store.L("Cement Splice (Pick Kit)", "涂胶粘接（先选剪接器）")) {
                    store.handleAction("r13_spliceFilm")
                }
                secondaryButton(store.L("Close", "关闭")) { store.closeOverlay() }
            }
        }
    }

    // MARK: - W2.6 Room 13: Projected Silver Screen Slates (8365s)
    var r13PortholeSlatesModal: some View {
        let slates: [(String, String, String)] = [
            ("SLATE I", "12 FT", "24 FPS"),
            ("SLATE II", "3 FT", "16 FPS"),
            ("SLATE III", "9 FT", "24 FPS"),
            ("SLATE IV", "5 FT", "16 FPS")
        ]
        return modalCard(title: "📽️ \(store.L("Projected Cinema Test Slates", "银幕放映测试片头"))", maxWidth: 440) {
            LazyVGrid(columns: [GridItem(.flexible(), spacing: 10), GridItem(.flexible(), spacing: 10)], spacing: 10) {
                ForEach(slates, id: \.0) { s in
                    VStack(spacing: 5) {
                        Text(s.0).font(.system(size: 10.5, weight: .heavy)).tracking(1.6).foregroundColor(.black.opacity(0.65))
                        Text(s.1).font(.system(size: 22, weight: .black, design: .monospaced)).foregroundColor(.black)
                        Text("@ \(s.2)").font(.system(size: 13, weight: .bold, design: .monospaced)).foregroundColor(Color(red: 0.22, green: 0.22, blue: 0.25))
                    }
                    .frame(maxWidth: .infinity).padding(.vertical, 14)
                    .background(LinearGradient(colors: [Color(white: 0.94), Color(white: 0.80)], startPoint: .top, endPoint: .bottom))
                    .overlay(RoundedRectangle(cornerRadius: 8).stroke(Color.black, lineWidth: 2))
                    .clipShape(RoundedRectangle(cornerRadius: 8))
                }
            }
            .padding(12)
            .background(Color.black)
            .overlay(RoundedRectangle(cornerRadius: 10).stroke(Color.white.opacity(0.25), lineWidth: 1.5))
            .clipShape(RoundedRectangle(cornerRadius: 10))

            Text(store.L("Convert each reel slate's footage into exact playback SECONDS using the frames-per-foot rate deduced on the 35mm splicer.", "利用 35mm 剪接台推算出的每英尺帧数，将四组测试片头换算为精确放映秒数（SEC）。"))
                .font(.system(size: 12)).foregroundColor(.white.opacity(0.75)).multilineTextAlignment(.center)

            primaryButton(store.L("Step Back", "收回视线")) { store.closeOverlay() }
        }
    }

    // MARK: - W2.7 Room 14: Dual-Voltage Bus Partition (220V / 110V)
    var r14DualBusModal: some View {
        let ratings = [15, 25, 40, 55, 80, 115]
        let busA = zip(ratings, store.r14BusSwitches).reduce(0) { $0 + ($1.1 == 1 ? $1.0 : 0) }
        let busB = zip(ratings, store.r14BusSwitches).reduce(0) { $0 + ($1.1 == -1 ? $1.0 : 0) }

        return modalCard(title: "⚡ \(store.L("Dual-Bus Alpine Switchboard", "雪峰双母线电压配电屏"))", maxWidth: 460) {
            Text(store.L("Tap each transformer toggle to route it: OFF → BUS A (220V) → BUS B (110V). Balance BOTH buses simultaneously!", "点击每个变压器拨片在「断开 → 母线 A (220V) → 母线 B (110V)」间切换，使两条母线同时达标！"))
                .font(.system(size: 12)).foregroundColor(.white.opacity(0.76)).multilineTextAlignment(.center)

            HStack(spacing: 14) {
                busMeter(title: "BUS A (HEATER)", current: busA, target: 220, tint: Color(red: 0.96, green: 0.72, blue: 0.28))
                busMeter(title: "BUS B (BEACON)", current: busB, target: 110, tint: Color(red: 0.36, green: 0.78, blue: 0.98))
            }

            LazyVGrid(columns: Array(repeating: GridItem(.flexible(), spacing: 8), count: 3), spacing: 8) {
                ForEach(0..<ratings.count, id: \.self) { i in
                    let st = store.r14BusSwitches[i]
                    let badge = st == 1 ? "BUS A ▲" : (st == -1 ? "BUS B ▼" : "OFF")
                    let bg = st == 1 ? Color(red: 0.94, green: 0.72, blue: 0.28) : (st == -1 ? Color(red: 0.36, green: 0.78, blue: 0.98) : Color.white.opacity(0.08))
                    Button { store.r14CycleBus(i) } label: {
                        VStack(spacing: 4) {
                            Text("\(ratings[i])V")
                                .font(.system(size: 17, weight: .black, design: .monospaced))
                                .foregroundColor(st == 0 ? .white : .black)
                            Text(badge)
                                .font(.system(size: 9.5, weight: .heavy))
                                .foregroundColor(st == 0 ? .white.opacity(0.55) : .black.opacity(0.85))
                        }
                        .frame(maxWidth: .infinity).padding(.vertical, 11)
                        .background(bg)
                        .overlay(RoundedRectangle(cornerRadius: 9).stroke(Color.white.opacity(0.22), lineWidth: 1.2))
                        .clipShape(RoundedRectangle(cornerRadius: 9))
                    }
                }
            }

            secondaryButton(store.L("Close", "关闭")) { store.closeOverlay() }
        }
    }

    private func busMeter(title: String, current: Int, target: Int, tint: Color) -> some View {
        let ok = current == target
        return VStack(spacing: 5) {
            Text(title).font(.system(size: 9.5, weight: .bold)).foregroundColor(.white.opacity(0.65))
            Text("\(current)V / \(target)V")
                .font(.system(size: 17, weight: .black, design: .monospaced))
                .foregroundColor(ok ? .green : (current > target ? .red : tint))
            GeometryReader { g in
                ZStack(alignment: .leading) {
                    Capsule().fill(Color.white.opacity(0.12))
                    Capsule().fill(ok ? Color.green : (current > target ? Color.red : tint))
                        .frame(width: g.size.width * min(1.0, CGFloat(current) / CGFloat(target)))
                }
            }
            .frame(height: 8)
        }
        .padding(10)
        .frame(maxWidth: .infinity)
        .background(Color.white.opacity(0.05))
        .overlay(RoundedRectangle(cornerRadius: 10).stroke(ok ? Color.green : Color.white.opacity(0.18), lineWidth: 1.4))
        .clipShape(RoundedRectangle(cornerRadius: 10))
    }

    // MARK: - W2.8 Room 14: Live Flashing Crimson Alpine Morse Beacon (4927)
    var r14MorseWindowModal: some View {
        let groups = ["· · · · —", "— — — — ·", "· · — — —", "— — · · ·"]
        return modalCard(title: "📡 \(store.L("Ridge Pylon Morse Beacon", "雪峰信号塔摩斯灯标"))", maxWidth: 440) {
            TimelineView(.periodic(from: .now, by: 0.9)) { ctx in
                let activeIdx = Int(ctx.date.timeIntervalSinceReferenceDate / 0.9) % 4
                VStack(spacing: 12) {
                    ZStack {
                        RoundedRectangle(cornerRadius: 12)
                            .fill(LinearGradient(colors: [Color(red: 0.05, green: 0.10, blue: 0.18), Color(red: 0.10, green: 0.16, blue: 0.26)], startPoint: .top, endPoint: .bottom))
                        VStack(spacing: 10) {
                            Circle()
                                .fill(Color.red)
                                .frame(width: 24, height: 24)
                                .shadow(color: .red, radius: 14)
                            HStack(spacing: 8) {
                                ForEach(0..<4, id: \.self) { i in
                                    VStack(spacing: 4) {
                                        Text("#\(i + 1)").font(.system(size: 9.5, weight: .bold)).foregroundColor(.white.opacity(0.55))
                                        Text(groups[i])
                                            .font(.system(size: 13, weight: .black, design: .monospaced))
                                            .foregroundColor(activeIdx == i ? Color(red: 1.0, green: 0.45, blue: 0.45) : .white.opacity(0.82))
                                    }
                                    .frame(maxWidth: .infinity).padding(.vertical, 8)
                                    .background(activeIdx == i ? Color.red.opacity(0.24) : Color.white.opacity(0.06))
                                    .overlay(RoundedRectangle(cornerRadius: 8).stroke(activeIdx == i ? Color.red : Color.white.opacity(0.15), lineWidth: 1.3))
                                    .clipShape(RoundedRectangle(cornerRadius: 8))
                                }
                            }
                            .padding(.horizontal, 10)
                        }
                        .padding(.vertical, 14)
                    }
                    .frame(height: 138)
                }
            }

            VStack(spacing: 4) {
                Text(store.L("SURVIVING BRASS RADIO BEZEL STAMPS", "窗框残留黄铜电报刻度"))
                    .font(.system(size: 10, weight: .bold)).tracking(1.4).foregroundColor(Color(red: 0.92, green: 0.76, blue: 0.42))
                Text("1  =  · — — — —          6  =  — · · · ·")
                    .font(.system(size: 15, weight: .heavy, design: .monospaced)).foregroundColor(.white)
            }
            .frame(maxWidth: .infinity).padding(10)
            .background(Color.white.opacity(0.06))
            .overlay(RoundedRectangle(cornerRadius: 8).stroke(Color(red: 0.88, green: 0.72, blue: 0.36).opacity(0.4), lineWidth: 1))
            .clipShape(RoundedRectangle(cornerRadius: 8))

            Text(store.L("Deduce the cyclic 5-pulse International Morse numeral system from 1 & 6 to decode the 4-digit locker code.", "根据残留的 1 与 6 规律推导出完整国际摩斯数字编码，破译 4 位应急钢柜密码。"))
                .font(.system(size: 12)).foregroundColor(.white.opacity(0.75)).multilineTextAlignment(.center)

            primaryButton(store.L("Step Back", "离开窗口")) { store.closeOverlay() }
        }
    }

    // MARK: - W2.9 Room 15: Horizontally Mirrored Lead Type Chase with Turned Sorts (KERN)
    var r15LeadTypeModal: some View {
        // Each row is rendered horizontally mirrored (x: -1), and ONE metal sort is ALSO flipped upside-down (y: -1)!
        let rows: [(word: String, turnedIdx: Int)] = [
            ("TOKENS", 2),  // K inverted
            ("LETTER", 1),  // E inverted
            ("PRESS", 1),   // R inverted
            ("ALBION", 5)   // N inverted
        ]
        return modalCard(title: "🔩 \(store.L("Mirrored Lead-Type Chase", "大理石拼版台铅字版"))", maxWidth: 440) {
            VStack(spacing: 8) {
                ForEach(Array(rows.enumerated()), id: \.offset) { rIdx, row in
                    let chars = Array(row.word)
                    HStack(spacing: 5) {
                        Text("\(rIdx + 1)").font(.system(size: 11, weight: .bold, design: .monospaced)).foregroundColor(.white.opacity(0.45)).frame(width: 18)
                        HStack(spacing: 4) {
                            ForEach(0..<chars.count, id: \.self) { cIdx in
                                let isTurned = (cIdx == row.turnedIdx)
                                Text(String(chars[cIdx]))
                                    .font(.system(size: 20, weight: .black, design: .serif))
                                    .foregroundColor(Color(white: 0.86))
                                    // Horizontal mirror relief (scaleX = -1), plus vertical inversion for the turned sort!
                                    .scaleEffect(x: -1, y: isTurned ? -1 : 1)
                                    .frame(width: 38, height: 40)
                                    .background(LinearGradient(colors: [Color(white: 0.28), Color(white: 0.16)], startPoint: .topLeading, endPoint: .bottomTrailing))
                                    .overlay(RoundedRectangle(cornerRadius: 4).stroke(Color.white.opacity(0.24), lineWidth: 1))
                                    .clipShape(RoundedRectangle(cornerRadius: 4))
                            }
                        }
                        // Reverse visual sequence right-to-left like real letterpress chases
                        .environment(\.layoutDirection, .rightToLeft)
                    }
                }
            }
            .padding(14)
            .background(Color(red: 0.08, green: 0.09, blue: 0.10))
            .overlay(RoundedRectangle(cornerRadius: 10).stroke(Color(white: 0.35), lineWidth: 3))
            .clipShape(RoundedRectangle(cornerRadius: 10))

            Text(store.L("Metal letterpress type is cast horizontally mirrored right-to-left. In each of the 4 rows, exactly ONE sort was dropped upside-down!", "金属活字天然呈左右镜像倒排。四行铅字中，每一行都恰好有一枚铅字被上下颠倒放反了！"))
                .font(.system(size: 12)).foregroundColor(.white.opacity(0.76)).multilineTextAlignment(.center)

            primaryButton(store.L("Step Back", "移开视线")) { store.closeOverlay() }
        }
    }

    // MARK: - W2.10 Room 15: 4-Ring Brass A-Z Letter Cylinder (KERN)
    var r15LetterLockModal: some View {
        let alphabet = Array("ABCDEFGHIJKLMNOPQRSTUVWXYZ")
        return modalCard(title: "🔐 \(store.L("Typecase Letter Cylinder", "活字木柜四环字母锁"))", maxWidth: 400) {
            HStack(spacing: 10) {
                ForEach(0..<4, id: \.self) { i in
                    VStack(spacing: 6) {
                        Button { store.r15StepLetter(index: i, delta: 1) } label: {
                            Text("▲").font(.system(size: 13, weight: .bold)).foregroundColor(Color(red: 0.92, green: 0.76, blue: 0.42))
                                .frame(width: 58, height: 32).background(Color.white.opacity(0.10)).clipShape(RoundedRectangle(cornerRadius: 7))
                        }
                        Text(String(alphabet[store.r15LetterDials[i]]))
                            .font(.system(size: 28, weight: .black, design: .serif))
                            .foregroundColor(Color(red: 0.98, green: 0.85, blue: 0.48))
                            .frame(width: 58, height: 56)
                            .background(LinearGradient(colors: [Color(red: 0.24, green: 0.18, blue: 0.10), Color(red: 0.14, green: 0.10, blue: 0.06)], startPoint: .top, endPoint: .bottom))
                            .overlay(RoundedRectangle(cornerRadius: 8).stroke(Color(red: 0.88, green: 0.70, blue: 0.34), lineWidth: 1.8))
                            .clipShape(RoundedRectangle(cornerRadius: 8))
                        Button { store.r15StepLetter(index: i, delta: -1) } label: {
                            Text("▼").font(.system(size: 13, weight: .bold)).foregroundColor(Color(red: 0.92, green: 0.76, blue: 0.42))
                                .frame(width: 58, height: 32).background(Color.white.opacity(0.10)).clipShape(RoundedRectangle(cornerRadius: 7))
                        }
                    }
                }
            }

            Text(store.L("Dial the 4 upside-down turned sorts from Rows 1–4 of the lead-type chase.", "拨出大理石拼版台 1–4 行中被上下放反的四个铅字字母。"))
                .font(.system(size: 12)).foregroundColor(.white.opacity(0.75)).multilineTextAlignment(.center)

            secondaryButton(store.L("Close", "关闭")) { store.closeOverlay() }
        }
    }

    // MARK: - W2.11 Room 15: Dry Rubber Brayer + Ink Tin Combine
    var inspectBrayerModal: some View {
        let isInked = store.flags.contains("r15_brayer_inked")
        let holdingInk = store.selectedItem == "inkTin"
        return modalCard(title: "🖨️ \(store.L("Letterpress Rubber Brayer", "印刷橡胶油墨滚筒"))", maxWidth: 380) {
            ZStack {
                RoundedRectangle(cornerRadius: 14)
                    .fill(Color.white.opacity(0.06))
                    .overlay(RoundedRectangle(cornerRadius: 14).stroke(holdingInk && !isInked ? Color.green : Color.white.opacity(0.18), lineWidth: holdingInk ? 2.2 : 1.2))
                VStack(spacing: 10) {
                    let asset = isInked ? "prop_inked_brayer" : "prop_dry_brayer"
                    if UIImage(named: asset) != nil {
                        Image(asset).resizable().aspectRatio(contentMode: .fit).frame(width: 112, height: 112)
                    }
                    Text(isInked ? store.L("COATED IN GLOSSY BLACK INK", "已均匀裹满铅印黑油墨") : store.L("Bone-dry pale rubber roller", "干净无墨的干橡胶滚筒"))
                        .font(.system(size: 12, weight: .bold)).foregroundColor(isInked ? .green : .white.opacity(0.7))
                }
                .padding(16)
            }
            .frame(height: 170)
            .onTapGesture { store.handleAction("r15_coatBrayer") }

            Text(
                holdingInk ? store.L("✋ Holding Black Ink Tin — tap the roller above to coat it!", "✋ 已拿起黑墨盒 — 直接点击上方干滚筒蘸墨！")
                : store.L("Pick Black Ink Tin from the right toolbox first, then tap the dry roller above.", "请先点右侧工具箱选中「印刷黑墨盒」，再点击上方滚筒蘸墨。")
            )
            .font(.system(size: 12.5, weight: holdingInk ? .bold : .regular))
            .foregroundColor(holdingInk ? Color(red: 0.90, green: 0.72, blue: 0.41) : .white.opacity(0.75))
            .multilineTextAlignment(.center)

            secondaryButton(store.L("Close", "关闭")) { store.closeOverlay() }
        }
    }

    // MARK: - W2.12 Room 15: 36 PT Typographic Proof Specimen (¶=9, §=6, †=4, ‡=3 -> †¶‡§ = 4936)
    var r15ProofGaugeModal: some View {
        let cols: [(sym: String, count: Int)] = [("¶", 4), ("§", 6), ("†", 9), ("‡", 12)]
        return modalCard(title: "📜 \(store.L("Fleet Street 36 PT Proof Sheet", "舰队街 36 PT 打样清样"))", maxWidth: 440) {
            HStack(alignment: .center, spacing: 10) {
                // Vertical 36 PT Brass Rule
                VStack(spacing: 2) {
                    Text("36").font(.system(size: 12, weight: .black, design: .monospaced))
                    Text("PT").font(.system(size: 9, weight: .heavy))
                    Rectangle().fill(Color(red: 0.55, green: 0.36, blue: 0.12)).frame(width: 4, height: 156)
                }
                .foregroundColor(Color(red: 0.42, green: 0.25, blue: 0.08))

                // 4 blocks all spanning exact 168pt total height!
                ForEach(cols, id: \.sym) { col in
                    VStack(spacing: 4) {
                        Text(col.sym).font(.system(size: 16, weight: .black)).foregroundColor(Color(red: 0.65, green: 0.12, blue: 0.12))
                        VStack(spacing: 2) {
                            ForEach(0..<col.count, id: \.self) { _ in
                                RoundedRectangle(cornerRadius: 2)
                                    .fill(Color(red: 0.12, green: 0.11, blue: 0.10))
                                    .frame(height: max(6, (156 - CGFloat(col.count - 1) * 2) / CGFloat(col.count)))
                            }
                        }
                        .frame(height: 156)
                        Text("\(col.count) \(store.L("lines", "行"))")
                            .font(.system(size: 10, weight: .bold, design: .monospaced))
                            .foregroundColor(Color(red: 0.25, green: 0.20, blue: 0.14))
                    }
                    .frame(maxWidth: .infinity)
                }
            }
            .padding(14)
            .background(Color(red: 0.96, green: 0.93, blue: 0.86))
            .overlay(RoundedRectangle(cornerRadius: 10).stroke(Color.black.opacity(0.6), lineWidth: 2))
            .clipShape(RoundedRectangle(cornerRadius: 10))

            Text(store.L("Each stacked block fills the exact 36 PT brass rule. Divide 36 PT by each symbol's line count, then match the door shield order!", "四组铅字行高之和恰好都等于左侧 36 PT 铜尺。算出每个符号对应的字号磅值，再对照大门铭刻顺序输入！"))
                .font(.system(size: 12)).foregroundColor(.white.opacity(0.76)).multilineTextAlignment(.center)

            primaryButton(store.L("Put Down Proof", "收起清样")) { store.closeOverlay() }
        }
    }

    // MARK: - W2.13 Room 16: Dual 7m + 4m Hourglass State Machine (Target IX = 9m)
    var r16HourglassModal: some View {
        modalCard(title: "⏳ \(store.L("Dual Brass Hourglass Rack (Target: IX)", "双黄铜沙漏架（目标：IX = 9 分）"))", maxWidth: 440) {
            HStack(spacing: 16) {
                hourglassColumn(label: "7-MIN (A)", rem: store.r16HourglassA, cap: 7)
                VStack(spacing: 6) {
                    Text(store.L("ELAPSED", "已计时")).font(.system(size: 10, weight: .bold)).foregroundColor(.white.opacity(0.55))
                    Text("\(store.r16Elapsed)m")
                        .font(.system(size: 32, weight: .black, design: .monospaced))
                        .foregroundColor(store.r16Elapsed == 9 ? .green : Color(red: 0.96, green: 0.80, blue: 0.38))
                    Text("TARGET: IX (9m)").font(.system(size: 10, weight: .heavy)).foregroundColor(Color(red: 0.90, green: 0.72, blue: 0.41))
                }
                .frame(width: 110)
                hourglassColumn(label: "4-MIN (B)", rem: store.r16HourglassB, cap: 4)
            }

            HStack(spacing: 8) {
                secondaryButton(store.L("Flip A (7m)", "翻 A(7分)")) { store.r16FlipA() }
                secondaryButton(store.L("Flip Both", "同时翻转")) { store.r16FlipBoth() }
                secondaryButton(store.L("Flip B (4m)", "翻 B(4分)")) { store.r16FlipB() }
            }

            HStack(spacing: 10) {
                primaryButton(store.L("⏳ Advance to Next Empty", "⏳ 推进至下一沙漏流尽")) { store.r16AdvanceSand() }
                secondaryButton(store.L("Reset", "重置")) { store.r16ResetHourglass() }
            }
        }
    }

    private func hourglassColumn(label: String, rem: Int, cap: Int) -> some View {
        let topFrac = CGFloat(rem) / CGFloat(cap)
        let botFrac = 1.0 - topFrac
        return VStack(spacing: 6) {
            Text(label).font(.system(size: 11, weight: .heavy)).foregroundColor(Color(red: 0.94, green: 0.78, blue: 0.40))
            VStack(spacing: 2) {
                ZStack(alignment: .bottom) {
                    RoundedRectangle(cornerRadius: 6).fill(Color.white.opacity(0.08))
                    RoundedRectangle(cornerRadius: 4).fill(Color(red: 0.92, green: 0.74, blue: 0.34))
                        .frame(height: 52 * topFrac)
                }
                .frame(width: 68, height: 52)
                Rectangle().fill(Color(red: 0.82, green: 0.64, blue: 0.28)).frame(width: 16, height: 5)
                ZStack(alignment: .bottom) {
                    RoundedRectangle(cornerRadius: 6).fill(Color.white.opacity(0.08))
                    RoundedRectangle(cornerRadius: 4).fill(Color(red: 0.84, green: 0.62, blue: 0.26))
                        .frame(height: 52 * botFrac)
                }
                .frame(width: 68, height: 52)
            }
            Text("\(rem)m / \(cap)m").font(.system(size: 12, weight: .bold, design: .monospaced)).foregroundColor(.white)
        }
        .padding(10)
        .background(Color.white.opacity(0.05))
        .overlay(RoundedRectangle(cornerRadius: 10).stroke(Color.white.opacity(0.16), lineWidth: 1))
        .clipShape(RoundedRectangle(cornerRadius: 10))
    }

    // MARK: - W2.14 Room 16: Egyptian Base-10 Hieroglyph Limestone Rubbing (248°, 133°, 318°)
    var r16HieroglyphsModal: some View {
        modalCard(title: "🪨 \(store.L("Sahara Limestone Temple Rubbing", "撒哈拉石碑象形文字拓片"))", maxWidth: 450) {
            VStack(alignment: .leading, spacing: 12) {
                // Cracked Rosetta margin rule (zero Arabic digits!)
                VStack(alignment: .leading, spacing: 6) {
                    Text("MARGIN FRAGMENT").font(.system(size: 10, weight: .heavy)).tracking(1.5).foregroundColor(Color(red: 0.42, green: 0.30, blue: 0.16))
                    HStack(spacing: 8) {
                        egyptianGlyph(.ten)
                        Text("=").font(.system(size: 14, weight: .bold))
                        HStack(spacing: 3) { ForEach(0..<10, id: \.self) { _ in egyptianGlyph(.one) } }
                    }
                    HStack(spacing: 8) {
                        egyptianGlyph(.hundred)
                        Text("=").font(.system(size: 14, weight: .bold))
                        HStack(spacing: 3) { ForEach(0..<10, id: \.self) { _ in egyptianGlyph(.ten) } }
                    }
                }
                .padding(10)
                .frame(maxWidth: .infinity, alignment: .leading)
                .background(Color.black.opacity(0.07))
                .clipShape(RoundedRectangle(cornerRadius: 8))

                // True North Landmark Bearings
                egyptianRow(title: store.L("OBELISK (True °)", "方尖碑（真北方位）"), h: 2, t: 4, o: 8)
                egyptianRow(title: store.L("OASIS (True °)", "绿洲（真北方位）"), h: 1, t: 3, o: 3)
                egyptianRow(title: store.L("SPHINX (True °)", "狮身人面像（真北方位）"), h: 3, t: 1, o: 8)
            }
            .foregroundColor(Color(red: 0.18, green: 0.13, blue: 0.08))
            .padding(16)
            .background(LinearGradient(colors: [Color(red: 0.94, green: 0.89, blue: 0.78), Color(red: 0.85, green: 0.78, blue: 0.65)], startPoint: .topLeading, endPoint: .bottomTrailing))
            .clipShape(RoundedRectangle(cornerRadius: 10))

            Text(store.L("Decode the ancient base-10 true bearings, then check the sunlit brass compass for magnetic declination.", "破译古埃及十进制真北方位角，再结合阳光照亮的黄铜罗盘磁偏角进行换算。"))
                .font(.system(size: 12)).foregroundColor(.white.opacity(0.76)).multilineTextAlignment(.center)

            primaryButton(store.L("Put Down Rubbing", "收起拓片")) { store.closeOverlay() }
        }
    }

    private enum EgyptGlyphKind { case one, ten, hundred }

    private func egyptianGlyph(_ kind: EgyptGlyphKind) -> some View {
        Group {
            switch kind {
            case .one:
                Rectangle().fill(Color(red: 0.18, green: 0.13, blue: 0.08)).frame(width: 2.5, height: 15)
            case .ten:
                Path { p in
                    p.move(to: CGPoint(x: 1, y: 15))
                    p.addLine(to: CGPoint(x: 1, y: 6))
                    p.addArc(center: CGPoint(x: 6, y: 6), radius: 5, startAngle: .degrees(180), endAngle: .degrees(0), clockwise: false)
                    p.addLine(to: CGPoint(x: 11, y: 15))
                }
                .stroke(Color(red: 0.18, green: 0.13, blue: 0.08), lineWidth: 2.2)
                .frame(width: 12, height: 16)
            case .hundred:
                Path { p in
                    // Classic Egyptian coiled rope (100)
                    p.move(to: CGPoint(x: 14, y: 16))
                    p.addCurve(to: CGPoint(x: 4, y: 5), control1: CGPoint(x: 14, y: 2), control2: CGPoint(x: 4, y: 1))
                    p.addCurve(to: CGPoint(x: 10, y: 11), control1: CGPoint(x: 4, y: 12), control2: CGPoint(x: 11, y: 13))
                    p.addArc(center: CGPoint(x: 8.5, y: 8.5), radius: 2.2, startAngle: .degrees(0), endAngle: .degrees(240), clockwise: true)
                }
                .stroke(Color(red: 0.18, green: 0.13, blue: 0.08), lineWidth: 2.1)
                .frame(width: 16, height: 17)
            }
        }
    }

    private func egyptianRow(title: String, h: Int, t: Int, o: Int) -> some View {
        VStack(alignment: .leading, spacing: 5) {
            Text(title).font(.system(size: 11.5, weight: .heavy))
            HStack(spacing: 12) {
                HStack(spacing: 4) { ForEach(0..<h, id: \.self) { _ in egyptianGlyph(.hundred) } }
                HStack(spacing: 4) { ForEach(0..<t, id: \.self) { _ in egyptianGlyph(.ten) } }
                HStack(spacing: 3.5) { ForEach(0..<o, id: \.self) { _ in egyptianGlyph(.one) } }
            }
        }
    }

    // MARK: - W2.15 Room 16: Sunlit Brass Azimuth Lock (+13° E Declination -> 235° / 120° / 305°)
    var r16AzimuthLockModal: some View {
        let names = [store.L("OBELISK", "方尖碑"), store.L("OASIS", "绿洲"), store.L("SPHINX", "狮身人面像")]
        return modalCard(title: "🧭 \(store.L("Brass Azimuth Sight-Vanes", "黄铜方位罗盘瞄准锁"))", maxWidth: 460) {
            HStack(spacing: 12) {
                ZStack {
                    Circle().stroke(Color(red: 0.90, green: 0.72, blue: 0.41), lineWidth: 2).frame(width: 72, height: 72)
                    // True North 0°
                    Rectangle().fill(Color.white.opacity(0.8)).frame(width: 2, height: 30).offset(y: -15)
                    // Magnetic North +13° E
                    Rectangle().fill(Color.red).frame(width: 2.5, height: 30).offset(y: -15).rotationEffect(.degrees(13))
                    Text("★0°").font(.system(size: 8.5, weight: .bold)).foregroundColor(.white).offset(y: -42)
                }
                .frame(width: 82, height: 90)

                VStack(alignment: .leading, spacing: 4) {
                    Text(store.L("SUNLIT COMPASS HOUSING ENGRAVING", "阳光显影罗盘底座刻度"))
                        .font(.system(size: 10, weight: .heavy)).foregroundColor(Color(red: 0.95, green: 0.80, blue: 0.40))
                    Text(store.L("Magnetic North lies +13° EAST (clockwise) of True North. Adjust each stone-rubbing True Bearing to its Magnetic Azimuth.", "磁北位于真北顺时针东偏 +13° E。请将石碑拓片上的三组真方位角换算为磁方位角设定。"))
                        .font(.system(size: 11.5)).foregroundColor(.white.opacity(0.8))
                }
            }
            .padding(10)
            .background(Color.white.opacity(0.05))
            .clipShape(RoundedRectangle(cornerRadius: 10))

            HStack(spacing: 8) {
                ForEach(0..<3, id: \.self) { i in
                    VStack(spacing: 6) {
                        Text(names[i]).font(.system(size: 10.5, weight: .bold)).foregroundColor(.white.opacity(0.75))
                        Text("\(store.r16Azimuths[i])°")
                            .font(.system(size: 22, weight: .black, design: .monospaced))
                            .foregroundColor(Color(red: 0.96, green: 0.80, blue: 0.38))
                        HStack(spacing: 4) {
                            azBtn("−5°") { store.r16StepAzimuth(index: i, delta: -5) }
                            azBtn("+5°") { store.r16StepAzimuth(index: i, delta: 5) }
                        }
                        HStack(spacing: 4) {
                            azBtn("−30°") { store.r16StepAzimuth(index: i, delta: -30) }
                            azBtn("+30°") { store.r16StepAzimuth(index: i, delta: 30) }
                        }
                    }
                    .frame(maxWidth: .infinity).padding(8)
                    .background(Color.white.opacity(0.06))
                    .overlay(RoundedRectangle(cornerRadius: 10).stroke(Color.white.opacity(0.16), lineWidth: 1))
                    .clipShape(RoundedRectangle(cornerRadius: 10))
                }
            }

            secondaryButton(store.L("Close", "关闭")) { store.closeOverlay() }
        }
    }

    private func azBtn(_ title: String, action: @escaping () -> Void) -> some View {
        Button(action: action) {
            Text(title).font(.system(size: 10.5, weight: .bold, design: .monospaced)).foregroundColor(.white)
                .frame(maxWidth: .infinity).padding(.vertical, 6)
                .background(Color.white.opacity(0.12)).clipShape(RoundedRectangle(cornerRadius: 6))
        }
    }

    // MARK: - W2.16 Room 17: Coupled 3-Valve Pressure Manifold (V1=3, V2=4, V3=2 -> 15/15/15)
    var r17ManifoldModal: some View {
        let v1 = store.r17Valves[0], v2 = store.r17Valves[1], v3 = store.r17Valves[2]
        let pA = 5 + 2 * v1 + v2
        let pB = 2 + v1 + 2 * v2 + v3
        let pC = 7 + v2 + 2 * v3
        let specs = [
            ("V1", "+2A  +1B  +0C"),
            ("V2", "+1A  +2B  +1C"),
            ("V3", "+0A  +1B  +2C")
        ]
        return modalCard(title: "🎛️ \(store.L("3-Tank Ballast Pressure Manifold", "深海三罐耦合压载阀组"))", maxWidth: 460) {
            HStack(spacing: 10) {
                tankGauge(name: "TANK A", val: pA, base: 5)
                tankGauge(name: "TANK B", val: pB, base: 2)
                tankGauge(name: "TANK C", val: pC, base: 7)
            }

            HStack(spacing: 10) {
                ForEach(0..<3, id: \.self) { i in
                    VStack(spacing: 5) {
                        Text(specs[i].0).font(.system(size: 12, weight: .black)).foregroundColor(Color(red: 0.45, green: 0.92, blue: 0.72))
                        Text(specs[i].1).font(.system(size: 9.5, weight: .bold, design: .monospaced)).foregroundColor(.white.opacity(0.68))
                        Text("\(store.r17Valves[i])")
                            .font(.system(size: 24, weight: .black, design: .monospaced)).foregroundColor(.white)
                        HStack(spacing: 8) {
                            azBtn("−") { store.r17StepValve(index: i, delta: -1) }
                            azBtn("+") { store.r17StepValve(index: i, delta: 1) }
                        }
                    }
                    .frame(maxWidth: .infinity).padding(9)
                    .background(Color.white.opacity(0.06))
                    .overlay(RoundedRectangle(cornerRadius: 10).stroke(Color.white.opacity(0.18), lineWidth: 1))
                    .clipShape(RoundedRectangle(cornerRadius: 10))
                }
            }

            Text(store.L("Equalize ALL THREE ballast gauges simultaneously to 15 bar (GREEN SAFE ZONE).", "调节三组耦合阀门转数，使 A、B、C 三座压载罐同时精确达到 15 bar 绿区。"))
                .font(.system(size: 12)).foregroundColor(.white.opacity(0.75)).multilineTextAlignment(.center)

            secondaryButton(store.L("Close", "关闭")) { store.closeOverlay() }
        }
    }

    private func tankGauge(name: String, val: Int, base: Int) -> some View {
        let ok = val == 15
        let col: Color = ok ? .green : (val > 15 ? .red : .orange)
        return VStack(spacing: 4) {
            Text(name).font(.system(size: 10, weight: .bold)).foregroundColor(.white.opacity(0.6))
            Text("\(val) bar").font(.system(size: 18, weight: .black, design: .monospaced)).foregroundColor(col)
            Text("Base \(base) → 15").font(.system(size: 9.5, design: .monospaced)).foregroundColor(.white.opacity(0.5))
        }
        .frame(maxWidth: .infinity).padding(10)
        .background(Color.white.opacity(0.05))
        .overlay(RoundedRectangle(cornerRadius: 10).stroke(col.opacity(0.7), lineWidth: 1.5))
        .clipShape(RoundedRectangle(cornerRadius: 10))
    }

    // MARK: - W2.17 Room 17: Interactive 9x9 Dual 3-Circle Sonar Trilateration (A=(5,7), B=(4,6) -> 5746)
    var r17SonarGridModal: some View {
        let isA = store.r17SonarChannel == 0
        let pings: [(x: Int, y: Int, r: Int)] = isA
            ? [(1, 4, 5), (9, 4, 5), (2, 3, 5)]
            : [(1, 2, 5), (9, 6, 5), (4, 9, 3)]
        let accent: Color = isA ? Color(red: 0.25, green: 0.96, blue: 0.56) : Color(red: 0.98, green: 0.72, blue: 0.24)

        return modalCard(title: "📡 \(store.L("CRT Polar/Grid Sonar Scope", "深海荧光声呐三圆定位屏"))", maxWidth: 460) {
            HStack(spacing: 8) {
                Button { store.r17SonarChannel = 0; SoundManager.shared.playTumblerTick() } label: {
                    Text("CH-A (GREEN · XA,YA)").font(.system(size: 11, weight: .black))
                        .foregroundColor(isA ? .black : .green)
                        .frame(maxWidth: .infinity).padding(.vertical, 8)
                        .background(isA ? Color.green : Color.white.opacity(0.07))
                        .clipShape(RoundedRectangle(cornerRadius: 8))
                }
                Button { store.r17SonarChannel = 1; SoundManager.shared.playTumblerTick() } label: {
                    Text("CH-B (AMBER · XB,YB)").font(.system(size: 11, weight: .black))
                        .foregroundColor(!isA ? .black : .orange)
                        .frame(maxWidth: .infinity).padding(.vertical, 8)
                        .background(!isA ? Color.orange : Color.white.opacity(0.07))
                        .clipShape(RoundedRectangle(cornerRadius: 8))
                }
            }

            // Interactive 9x9 sonar screen with real range circles + tappable probe
            ZStack {
                RoundedRectangle(cornerRadius: 10).fill(Color(red: 0.02, green: 0.09, blue: 0.06))
                    .overlay(RoundedRectangle(cornerRadius: 10).stroke(accent.opacity(0.55), lineWidth: 1.5))

                GeometryReader { geo in
                    let pad: CGFloat = 24
                    let span = min(geo.size.width, geo.size.height) - pad * 2
                    let step = span / 8.0
                    let ox = (geo.size.width - span) / 2
                    let oy = (geo.size.height - span) / 2

                    ZStack {
                        // Grid lines (x: 1..9 left->right, y: 1..9 bottom->top)
                        Path { p in
                            for i in 0..<9 {
                                let d = CGFloat(i) * step
                                p.move(to: CGPoint(x: ox + d, y: oy))
                                p.addLine(to: CGPoint(x: ox + d, y: oy + span))
                                p.move(to: CGPoint(x: ox, y: oy + d))
                                p.addLine(to: CGPoint(x: ox + span, y: oy + d))
                            }
                        }
                        .stroke(accent.opacity(0.18), lineWidth: 1)

                        // Axis labels 1..9
                        ForEach(1...9, id: \.self) { n in
                            Text("\(n)").font(.system(size: 9, weight: .bold, design: .monospaced)).foregroundColor(accent.opacity(0.75))
                                .position(x: ox + CGFloat(n - 1) * step, y: oy + span + 12)
                            Text("\(n)").font(.system(size: 9, weight: .bold, design: .monospaced)).foregroundColor(accent.opacity(0.75))
                                .position(x: ox - 12, y: oy + CGFloat(9 - n) * step)
                        }

                        // 3 range circles
                        ForEach(0..<3, id: \.self) { i in
                            let pg = pings[i]
                            let cx = ox + CGFloat(pg.x - 1) * step
                            let cy = oy + CGFloat(9 - pg.y) * step
                            Circle()
                                .stroke(accent.opacity(0.75), style: StrokeStyle(lineWidth: 1.8, dash: [5, 3]))
                                .frame(width: CGFloat(pg.r) * 2 * step, height: CGFloat(pg.r) * 2 * step)
                                .position(x: cx, y: cy)
                            Circle().fill(accent).frame(width: 7, height: 7).position(x: cx, y: cy)
                        }

                        // Probe crosshair
                        let px = ox + CGFloat(store.r17ProbeX - 1) * step
                        let py = oy + CGFloat(9 - store.r17ProbeY) * step
                        Circle().stroke(Color.white, lineWidth: 2).frame(width: 14, height: 14).position(x: px, y: py)

                        // Tappable 9x9 invisible grid targets
                        ForEach(1...9, id: \.self) { x in
                            ForEach(1...9, id: \.self) { y in
                                Color.clear.contentShape(Rectangle())
                                    .frame(width: step, height: step)
                                    .position(x: ox + CGFloat(x - 1) * step, y: oy + CGFloat(9 - y) * step)
                                    .onTapGesture {
                                        store.r17ProbeX = x; store.r17ProbeY = y
                                        SoundManager.shared.playTumblerTick()
                                    }
                            }
                        }
                    }
                }
            }
            .frame(width: 280, height: 280)
            .clipped()

            // Live range echo check for probed coordinate
            let distStrings = pings.map { pg -> String in
                let dx = store.r17ProbeX - pg.x
                let dy = store.r17ProbeY - pg.y
                let d = sqrt(Double(dx * dx + dy * dy))
                let match = abs(d - Double(pg.r)) < 0.001
                return "(\(pg.x),\(pg.y)) r=\(pg.r): \(String(format: "%.1f", d))\(match ? "✓" : "")"
            }
            VStack(spacing: 4) {
                Text("\(store.L("Probe", "探针")) (\(store.r17ProbeX), \(store.r17ProbeY))")
                    .font(.system(size: 12, weight: .black, design: .monospaced)).foregroundColor(.white)
                Text(distStrings.joined(separator: "  |  "))
                    .font(.system(size: 10.5, weight: .bold, design: .monospaced)).foregroundColor(accent)
            }

            primaryButton(store.L("Close Scope", "关闭声呐")) { store.closeOverlay() }
        }
    }

    // MARK: - W2.18 Room 17: Cast-Iron Hatch Wheel + Shear Pin Assembly
    var inspectHatchWheelModal: some View {
        let isPinned = store.flags.contains("r17_wheel_pinned")
        let holdingPin = store.selectedItem == "shearPin"
        return modalCard(title: "⚙️ \(store.L("Cast-Iron Hatch Wheel Hub", "铸铁舱门手轮组装"))", maxWidth: 380) {
            ZStack {
                RoundedRectangle(cornerRadius: 14)
                    .fill(Color.white.opacity(0.06))
                    .overlay(RoundedRectangle(cornerRadius: 14).stroke(holdingPin && !isPinned ? Color.green : Color.white.opacity(0.18), lineWidth: holdingPin ? 2.2 : 1.2))
                VStack(spacing: 10) {
                    let asset = isPinned ? "prop_assembled_wheel" : "prop_hatch_wheel"
                    if UIImage(named: asset) != nil {
                        Image(asset).resizable().aspectRatio(contentMode: .fit).frame(width: 112, height: 112)
                    }
                    Text(isPinned ? store.L("SHEAR PIN LOCKED THROUGH HUB", "剪切销已锁穿中心轴孔") : store.L("Empty splined collar — missing shear pin", "中心花键轴孔空缺，缺少锁紧剪切销"))
                        .font(.system(size: 12, weight: .bold)).foregroundColor(isPinned ? .green : .white.opacity(0.72))
                }
                .padding(16)
            }
            .frame(height: 170)
            .onTapGesture { store.handleAction("r17_pinWheel") }

            Text(
                holdingPin ? store.L("✋ Holding Shear Pin — tap the wheel center collar above to lock!", "✋ 已拿起高强钢剪切销 — 直接点击上方手轮中心锁紧！")
                : store.L("Pick Shear Pin from the right toolbox first, then tap the wheel hub above.", "请先点右侧工具箱选中「高强钢剪切销」，再点击上方手轮组装。")
            )
            .font(.system(size: 12.5, weight: holdingPin ? .bold : .regular))
            .foregroundColor(holdingPin ? Color(red: 0.90, green: 0.72, blue: 0.41) : .white.opacity(0.75))
            .multilineTextAlignment(.center)

            secondaryButton(store.L("Close", "关闭")) { store.closeOverlay() }
        }
    }

    // MARK: - W2.19 Room 18: Pentagonal Sunlit Floor Sundial (72° D -> +144° -72° +144° +72° = D-G-E-A-C)
    var r18SundialModal: some View {
        let nodes: [(note: String, deg: Int)] = [("C", 0), ("D", 72), ("E", 144), ("G", 216), ("A", 288)]
        return modalCard(title: "☀️ \(store.L("Pentagonal Cathedral Sundial", "教堂五角石刻日晷"))", maxWidth: 420) {
            ZStack {
                Circle()
                    .fill(RadialGradient(colors: [Color(red: 0.88, green: 0.84, blue: 0.74), Color(red: 0.68, green: 0.63, blue: 0.54)], center: .center, startRadius: 10, endRadius: 125))
                    .overlay(Circle().stroke(Color(red: 0.44, green: 0.36, blue: 0.24), lineWidth: 7))

                // Sunlit iron gnomon shadow pointing sharply to 72° (D)
                Rectangle()
                    .fill(Color(red: 0.14, green: 0.10, blue: 0.08).opacity(0.85))
                    .frame(width: 6, height: 76)
                    .offset(y: -38)
                    .rotationEffect(.degrees(72))

                ForEach(nodes, id: \.note) { n in
                    let rad = Double(n.deg) * .pi / 180.0
                    let x = 118 + 82 * sin(rad)
                    let y = 118 - 82 * cos(rad)
                    VStack(spacing: 1) {
                        Text(n.note).font(.system(size: 16, weight: .black, design: .serif)).foregroundColor(.white)
                        Text("\(n.deg)°").font(.system(size: 9, weight: .bold, design: .monospaced)).foregroundColor(Color(red: 0.96, green: 0.84, blue: 0.45))
                    }
                    .frame(width: 44, height: 44)
                    .background(n.deg == 72 ? Color(red: 0.68, green: 0.16, blue: 0.14) : Color(red: 0.24, green: 0.28, blue: 0.24))
                    .overlay(Circle().stroke(Color(red: 0.90, green: 0.74, blue: 0.36), lineWidth: 2))
                    .clipShape(Circle())
                    .position(x: x, y: y)
                }

                Circle().fill(Color(red: 0.22, green: 0.18, blue: 0.14)).frame(width: 14, height: 14)
            }
            .frame(width: 236, height: 236)

            Text(store.L("The sunlit iron gnomon casts its shadow directly onto 72° (D). Apply the rose-window rim's signed angles (+144°, −72°, +144°, +72°) modulo 360°!", "正午铁晷影针精准指向 72° (D)。对照玫瑰花窗石框的带符号圆周角（+144°、−72°、+144°、+72°）做 360° 模运算！"))
                .font(.system(size: 12)).foregroundColor(.white.opacity(0.76)).multilineTextAlignment(.center)

            primaryButton(store.L("Step Back", "收回视线")) { store.closeOverlay() }
        }
    }

    // MARK: - W2.20 Room 18: Five-Bell Acoustic Diameter-to-Pitch Carillon (4-1-5-3-2)
    var r18BellRopesModal: some View {
        // R1=Med-Small(G), R2=Largest(C), R3=Smallest(A), R4=Med-Large(D), R5=Medium(E)
        let bells: [(rope: Int, size: CGFloat, rankEN: String, rankZH: String)] = [
            (1, 34, "Med-S", "偏小"),
            (2, 54, "Largest", "最大"),
            (3, 26, "Smallest", "最小"),
            (4, 46, "Med-L", "偏大"),
            (5, 40, "Medium", "中等")
        ]
        return modalCard(title: "🔔 \(store.L("Five-Bell Belfry Carillon", "哥特钟楼五铜钟拉绳阵"))", maxWidth: 460) {
            HStack(spacing: 8) {
                ForEach(0..<5, id: \.self) { i in
                    let pulled = i < store.r18BellSeq.count ? "R\(store.r18BellSeq[i])" : "—"
                    Text(pulled)
                        .font(.system(size: 13, weight: .black, design: .monospaced))
                        .foregroundColor(i < store.r18BellSeq.count ? Color(red: 0.96, green: 0.80, blue: 0.38) : .white.opacity(0.35))
                        .frame(maxWidth: .infinity).padding(.vertical, 6)
                        .background(Color.white.opacity(0.07)).clipShape(Capsule())
                }
            }

            HStack(alignment: .bottom, spacing: 8) {
                ForEach(bells, id: \.rope) { b in
                    Button { store.r18PullBell(b.rope) } label: {
                        VStack(spacing: 6) {
                            Spacer(minLength: 4)
                            Image(systemName: "bell.fill")
                                .font(.system(size: b.size))
                                .foregroundColor(Color(red: 0.86, green: 0.68, blue: 0.34))
                                .shadow(color: .black.opacity(0.6), radius: 4, y: 2)
                            Rectangle().fill(Color(red: 0.72, green: 0.58, blue: 0.38)).frame(width: 4, height: 32)
                            Text("R\(b.rope)").font(.system(size: 14, weight: .black, design: .monospaced)).foregroundColor(.white)
                            Text(store.L(b.rankEN, b.rankZH)).font(.system(size: 9.5, weight: .semibold)).foregroundColor(.white.opacity(0.65))
                        }
                        .frame(maxWidth: .infinity, minHeight: 152).padding(6)
                        .background(Color.white.opacity(0.06))
                        .overlay(RoundedRectangle(cornerRadius: 10).stroke(Color(red: 0.88, green: 0.72, blue: 0.36).opacity(0.45), lineWidth: 1.2))
                        .clipShape(RoundedRectangle(cornerRadius: 10))
                    }
                }
            }

            Text(store.L("Acoustic physics: Larger bronze bell diameter rings a LOWER pitch (C, D, E, G, A). Pull the 5 ropes in the sundial's pitch order!", "声学物理规律：铜钟口径越大音高越低（按五声 C·D·E·G·A 对应最大到最小）。按日晷算出的五音顺序依次拉响钟绳！"))
                .font(.system(size: 12)).foregroundColor(.white.opacity(0.75)).multilineTextAlignment(.center)

            HStack(spacing: 10) {
                secondaryButton(store.L("Reset Bells", "重置钟序")) { store.r18BellSeq = [] }
                secondaryButton(store.L("Close", "关闭")) { store.closeOverlay() }
            }
        }
    }
}
