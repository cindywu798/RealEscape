import SwiftUI
import UIKit

// MARK: - Wave 6 (Rooms 49–58 · Act 6 Mid-Century Science & Espionage + Act 7 Luxury Hospitality & Culinary) Interactive Puzzle Modals
extension StageOverlaysView {

    // MARK: - Shared Wave 6 Palette & Controls
    private var w6Brass: Color { Color(red: 0.90, green: 0.72, blue: 0.41) }
    private var w6Gold: Color { Color(red: 0.96, green: 0.82, blue: 0.44) }
    private var w6Phosphor: Color { Color(red: 0.36, green: 0.96, blue: 0.62) }
    private var w6Cyan: Color { Color(red: 0.34, green: 0.82, blue: 0.96) }
    private var w6Amber: Color { Color(red: 0.98, green: 0.68, blue: 0.24) }
    private var w6Crimson: Color { Color(red: 0.88, green: 0.26, blue: 0.28) }
    private var w6Copper: Color { Color(red: 0.85, green: 0.49, blue: 0.28) }
    private var w6SteelBg: Color { Color(red: 0.06, green: 0.09, blue: 0.12) }
    private var w6ParchmentGrad: LinearGradient {
        LinearGradient(
            colors: [Color(red: 0.96, green: 0.92, blue: 0.82), Color(red: 0.88, green: 0.81, blue: 0.68)],
            startPoint: .topLeading,
            endPoint: .bottomTrailing
        )
    }

    private func w6StepBtn(_ title: String, action: @escaping () -> Void) -> some View {
        Button(action: action) {
            Text(title)
                .font(.system(size: 11.5, weight: .bold, design: .monospaced))
                .foregroundColor(.white)
                .frame(maxWidth: .infinity)
                .padding(.vertical, 7)
                .background(Color.white.opacity(0.11))
                .overlay(RoundedRectangle(cornerRadius: 7).stroke(w6Brass.opacity(0.32), lineWidth: 1))
                .clipShape(RoundedRectangle(cornerRadius: 7))
        }
    }

    private func w6WarnBanner(_ en: String, _ zh: String) -> some View {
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

    private func w6CombineCard(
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
                                    : (holdingCompanion ? w6Gold : w6Brass.opacity(0.35)),
                                lineWidth: holdingCompanion && !isCombined ? 2.2 : 1.3
                            )
                    )

                VStack(spacing: 8) {
                    if let stamp = stampLine, !stamp.isEmpty {
                        Text(stamp)
                            .font(.system(size: 9.5, weight: .black, design: .monospaced))
                            .tracking(0.8)
                            .foregroundColor(w6Gold)
                            .padding(.horizontal, 9)
                            .padding(.vertical, 3)
                            .background(Color.black.opacity(0.45))
                            .overlay(Capsule().stroke(w6Brass.opacity(0.5), lineWidth: 1))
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
                            .foregroundColor(isCombined ? .green : w6Gold)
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
            .foregroundColor(holdingCompanion && !isCombined ? w6Gold : .white.opacity(0.74))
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
    // MARK: - ROOM 49: SYSTEM/68 TAPE VAULT (3 Modals)
    // =========================================================================

    // MARK: - W6.1 Room 49: 5x8 Hollerith Punch Card 2D Even-Parity Matrix
    var r49PunchCardModal: some View {
        let fixed = store.r49ParityFlipped || store.flags.contains("r49_parity_fixed")
        let colHeaders = ["P", "64", "32", "16", "8", "4", "2", "1"]
        let rows: [[Int]] = [
            [1, 0, 1, 1, 0, 1, 1, 1],
            [1, 0, 1, 1, 0, 0, 1, 0],
            [0, 0, 1, 1, 1, fixed ? 0 : 1, 0, 1],
            [1, 0, 1, 1, 0, 1, 0, 0]
        ]
        let lrcRow: [Int] = [1, 0, 0, 0, 1, 0, 0, 0]
        let colSums: [Int] = (0..<8).map { c in
            rows.reduce(0) { $0 + $1[c] } + lrcRow[c]
        }

        return modalCard(title: "🗂️ \(store.L("Hollerith 2D Parity Punch Card", "霍勒里斯二维偶校验穿孔卡"))", maxWidth: 480) {
            // Card Spec Header
            VStack(spacing: 3) {
                Text("IBM SYSTEM/68 · 8-BIT ASCII EVEN-PARITY CARD")
                    .font(.system(size: 9.5, weight: .black, design: .monospaced))
                    .foregroundColor(Color(red: 0.14, green: 0.24, blue: 0.42))
                Text(store.L(
                    "Row: [P | 64 32 16 8 4 2 1] · P = EVEN row parity · Bits 64..1 = ASCII ('0'=48 .. '9'=57)",
                    "每行 [P | 64 32 16 8 4 2 1] · P 为行偶校验位 · 低7位为 ASCII 码（'0'=48 .. '9'=57）"
                ))
                .font(.system(size: 9.5, weight: .bold))
                .foregroundColor(Color(red: 0.22, green: 0.18, blue: 0.12))
                .multilineTextAlignment(.center)
                Text(store.L(
                    "Row 5 (LRC) = Column EVEN parity · Exactly ONE chad-stuck bit is flipped. Tap it to clear!",
                    "第 5 行 (LRC) 为列偶校验 · 仅有一处卡孔位翻转出错，点击该错误孔位将其修正！"
                ))
                .font(.system(size: 9, weight: .heavy))
                .foregroundColor(fixed ? Color(red: 0.10, green: 0.46, blue: 0.20) : Color(red: 0.68, green: 0.16, blue: 0.16))
                .multilineTextAlignment(.center)
            }
            .frame(maxWidth: .infinity)
            .padding(8)
            .background(w6ParchmentGrad)
            .overlay(RoundedRectangle(cornerRadius: 9).stroke(w6Brass, lineWidth: 1.5))
            .clipShape(RoundedRectangle(cornerRadius: 9))

            // 5x8 Interactive Hollerith Matrix
            VStack(spacing: 4) {
                // Bit weight header row
                HStack(spacing: 4) {
                    Text(store.L("ROW", "行"))
                        .font(.system(size: 8.5, weight: .black, design: .monospaced))
                        .foregroundColor(.white.opacity(0.55))
                        .frame(width: 28)
                    ForEach(0..<8, id: \.self) { c in
                        Text(colHeaders[c])
                            .font(.system(size: 9.5, weight: .black, design: .monospaced))
                            .foregroundColor(c == 0 ? w6Amber : w6Cyan)
                            .frame(maxWidth: .infinity)
                    }
                    Text(store.L("PAR", "校验"))
                        .font(.system(size: 8, weight: .black, design: .monospaced))
                        .foregroundColor(.white.opacity(0.55))
                        .frame(width: 34)
                    Text("ASC")
                        .font(.system(size: 8, weight: .black, design: .monospaced))
                        .foregroundColor(w6Gold)
                        .frame(width: 44)
                }

                // Data Rows 1..4
                ForEach(0..<4, id: \.self) { r in
                    w6PunchDataRow(rowIndex: r, bits: rows[r], fixed: fixed)
                }

                Divider().background(w6Brass.opacity(0.45))

                // LRC Row 5 (Column Even Parity)
                HStack(spacing: 4) {
                    Text("LRC")
                        .font(.system(size: 8.5, weight: .black, design: .monospaced))
                        .foregroundColor(w6Amber)
                        .frame(width: 28)
                    ForEach(0..<8, id: \.self) { c in
                        Text("\(lrcRow[c])")
                            .font(.system(size: 11, weight: .black, design: .monospaced))
                            .foregroundColor(lrcRow[c] == 1 ? w6Amber : .white.opacity(0.4))
                            .frame(maxWidth: .infinity)
                            .frame(height: 24)
                            .background(Color.white.opacity(0.05))
                            .overlay(RoundedRectangle(cornerRadius: 4).stroke(w6Amber.opacity(0.35), lineWidth: 1))
                            .clipShape(RoundedRectangle(cornerRadius: 4))
                    }
                    Text("COL")
                        .font(.system(size: 8, weight: .bold, design: .monospaced))
                        .foregroundColor(.white.opacity(0.5))
                        .frame(width: 34)
                    Text("—")
                        .font(.system(size: 9, weight: .bold, design: .monospaced))
                        .foregroundColor(.white.opacity(0.35))
                        .frame(width: 44)
                }

                // Live Column Parity Badges
                HStack(spacing: 4) {
                    Text("∑C")
                        .font(.system(size: 8.5, weight: .black, design: .monospaced))
                        .foregroundColor(.white.opacity(0.5))
                        .frame(width: 28)
                    ForEach(0..<8, id: \.self) { c in
                        let isEven = (colSums[c] % 2 == 0)
                        Text(isEven ? "E" : "ODD")
                            .font(.system(size: 8.5, weight: .black, design: .monospaced))
                            .foregroundColor(isEven ? w6Phosphor : .white)
                            .frame(maxWidth: .infinity)
                            .padding(.vertical, 3)
                            .background(isEven ? Color.green.opacity(0.16) : w6Crimson.opacity(0.85))
                            .clipShape(RoundedRectangle(cornerRadius: 4))
                    }
                    Spacer().frame(width: 82)
                }
            }
            .padding(9)
            .background(w6SteelBg)
            .overlay(RoundedRectangle(cornerRadius: 10).stroke(fixed ? Color.green : w6Brass.opacity(0.45), lineWidth: 1.3))
            .clipShape(RoundedRectangle(cornerRadius: 10))

            // ASCII Reference & Decoded Output Banner
            HStack {
                Text("'0'=48  '1'=49 ... '5'=53 ... '9'=57")
                    .font(.system(size: 9, weight: .bold, design: .monospaced))
                    .foregroundColor(.white.opacity(0.68))
                Spacer()
                Text(fixed ? "✓ ASCII: 7 2 9 4" : store.L("PARITY HALT · ODD ROW ∩ COL", "校验报错 · 找奇行∩奇列"))
                    .font(.system(size: 10, weight: .black, design: .monospaced))
                    .foregroundColor(fixed ? w6Phosphor : w6Crimson)
            }
            .padding(.horizontal, 10)
            .padding(.vertical, 6)
            .background(Color.black.opacity(0.45))
            .overlay(RoundedRectangle(cornerRadius: 8).stroke(fixed ? Color.green.opacity(0.65) : w6Crimson.opacity(0.45), lineWidth: 1))
            .clipShape(RoundedRectangle(cornerRadius: 8))

            secondaryButton(store.L("Close", "关闭")) { store.closeOverlay() }
        }
    }

    private func w6PunchDataRow(rowIndex: Int, bits: [Int], fixed: Bool) -> some View {
        let ones = bits.reduce(0, +)
        let isEven = (ones % 2 == 0)
        let asciiVal = bits[1] * 64 + bits[2] * 32 + bits[3] * 16 + bits[4] * 8 + bits[5] * 4 + bits[6] * 2 + bits[7]
        let asciiLabel: String = {
            if !isEven { return "ERR" }
            if asciiVal >= 48 && asciiVal <= 57 {
                return "\(asciiVal) '\(asciiVal - 48)'"
            }
            return "\(asciiVal)"
        }()

        return HStack(spacing: 4) {
            Text("R\(rowIndex + 1)")
                .font(.system(size: 9.5, weight: .black, design: .monospaced))
                .foregroundColor(isEven ? .white.opacity(0.8) : w6Crimson)
                .frame(width: 28)

            ForEach(0..<8, id: \.self) { c in
                let val = bits[c]
                let isTargetFixed = (fixed && rowIndex == 2 && c == 5)
                Button {
                    store.r49ToggleParityBit(row: rowIndex, col: c)
                } label: {
                    Text("\(val)")
                        .font(.system(size: 12, weight: .black, design: .monospaced))
                        .foregroundColor(isTargetFixed ? .black : (val == 1 ? .black : .white.opacity(0.5)))
                        .frame(maxWidth: .infinity)
                        .frame(height: 27)
                        .background(
                            isTargetFixed
                                ? w6Phosphor
                                : (val == 1 ? w6Gold : Color.white.opacity(0.06))
                        )
                        .overlay(
                            RoundedRectangle(cornerRadius: 4)
                                .stroke(
                                    isTargetFixed ? Color.green : (c == 0 ? w6Amber.opacity(0.6) : Color.white.opacity(0.18)),
                                    lineWidth: isTargetFixed ? 1.8 : 1
                                )
                        )
                        .clipShape(RoundedRectangle(cornerRadius: 4))
                }
            }

            Text(isEven ? "EVEN" : "ODD")
                .font(.system(size: 8.5, weight: .black, design: .monospaced))
                .foregroundColor(isEven ? w6Phosphor : .white)
                .frame(width: 34)
                .padding(.vertical, 4)
                .background(isEven ? Color.green.opacity(0.16) : w6Crimson.opacity(0.85))
                .clipShape(RoundedRectangle(cornerRadius: 4))

            Text(asciiLabel)
                .font(.system(size: 9, weight: .black, design: .monospaced))
                .foregroundColor(isEven ? w6Gold : w6Crimson)
                .frame(width: 44)
        }
    }

    // MARK: - W6.2 Room 49: 10.5-Inch Magnetic Tape Reel + Write-Enable Ring Combine
    var inspectTapeReelModal: some View {
        let isArmed = store.flags.contains("r49_tape_armed") || store.inv.contains("writableTapeReel")
        let holdingCompanion = store.selectedItem == "writeRing" || store.selectedItem == "magTapeReel"

        return w6CombineCard(
            title: "📼 \(store.L("10.5-Inch Magnetic Tape Reel", "10.5英寸大型机磁带盘"))",
            baseAsset: "prop_mag_tape",
            combinedAsset: "prop_armed_tape",
            baseSymbol: "recordingtape",
            combinedSymbol: "circle.circle.fill",
            isCombined: isArmed,
            holdingCompanion: holdingCompanion,
            stampLine: store.L("SYSTEM/68 · \"NO RING, NO WRITE\" INTERLOCK", "SYSTEM/68 ·「无环禁写」机械互锁"),
            statusReadyEN: "WRITE-ENABLE RING SEATED — ARMED TAPE READY FOR 9-TRACK DRIVE",
            statusReadyZH: "写允许环已卡紧 — 装环磁带盘就绪，可装上九轨磁带机",
            statusPendingEN: "Rear hub groove empty — drive write-interlock will reject unringed reel",
            statusPendingZH: "背面卡槽空置 — 缺少塑料写允许环，磁带机将拒绝写入引导",
            hintHoldingEN: "✋ Holding Write-Enable Ring — tap above to snap it into the rear hub groove!",
            hintHoldingZH: "✋ 已拿起塑料写允许环 — 点击上方磁带盘背面卡槽装入！",
            hintNeedEN: "Select Write-Enable Ring (or Magnetic Tape Reel) from the toolbox first, then tap above.",
            hintNeedZH: "请先从右侧工具箱选中「塑料写允许环」（或磁带盘），再点击上方装配。",
            buttonEN: "Snap Write-Enable Ring",
            buttonZH: "扣入写允许环",
            onCombine: { store.handleAction("r49_combineTape") }
        )
    }

    // MARK: - W6.3 Room 49: Front-Panel 9-Bit Octal Boot Switch Register
    var r49BootSwitchesModal: some View {
        let tapeBooted = store.flags.contains("r49_tape_booted")
        let bits: [Bool] = (0..<9).map { i in i < store.r49BootBits.count ? store.r49BootBits[i] : false }
        let d0 = (bits[0] ? 4 : 0) + (bits[1] ? 2 : 0) + (bits[2] ? 1 : 0)
        let d1 = (bits[3] ? 4 : 0) + (bits[4] ? 2 : 0) + (bits[5] ? 1 : 0)
        let d2 = (bits[6] ? 4 : 0) + (bits[7] ? 2 : 0) + (bits[8] ? 1 : 0)
        let decVal = d0 * 64 + d1 * 8 + d2
        let solved = store.flags.contains("r49_switches_done") || (tapeBooted && d0 == 5 && d1 == 3 && d2 == 6)

        return modalCard(title: "🎛️ \(store.L("System/68 Octal Boot Switches", "大型机八进制引导拨动开关"))", maxWidth: 475) {
            // Console CRT Header
            VStack(spacing: 4) {
                HStack {
                    Text(tapeBooted ? "● SYS TAPE ONLINE" : "● PARITY HALT · NO TAPE")
                        .font(.system(size: 9, weight: .black, design: .monospaced))
                        .foregroundColor(tapeBooted ? w6Phosphor : w6Crimson)
                    Spacer()
                    Text("OCTAL \(d0)\(d1)\(d2)  (DEC \(decVal))")
                        .font(.system(size: 11, weight: .black, design: .monospaced))
                        .foregroundColor(solved ? w6Phosphor : w6Gold)
                }
                Text(
                    tapeBooted
                        ? store.L("CRT HEADER: LOAD BOOT REGISTER OCTAL 536", "终端屏幕指令：LOAD BOOT REGISTER OCTAL 536")
                        : store.L("CRT STANDBY: MOUNT & THREAD ARMED 9-TRACK TAPE TO RECEIVE BOOT REGISTER", "终端待机：请先装入并穿好带写允许环的九轨磁带以读取引导指令")
                )
                .font(.system(size: 11.5, weight: .black, design: .monospaced))
                .foregroundColor(tapeBooted ? w6Phosphor : w6Amber)
                .multilineTextAlignment(.center)
                .frame(maxWidth: .infinity)
                .padding(.vertical, 6)
                .background(Color.black.opacity(0.65))
                .overlay(RoundedRectangle(cornerRadius: 6).stroke(tapeBooted ? w6Phosphor.opacity(0.55) : w6Amber.opacity(0.45), lineWidth: 1))
                .clipShape(RoundedRectangle(cornerRadius: 6))
            }
            .padding(9)
            .background(Color(red: 0.04, green: 0.09, blue: 0.07))
            .overlay(RoundedRectangle(cornerRadius: 10).stroke(solved ? Color.green : w6Brass.opacity(0.45), lineWidth: 1.3))
            .clipShape(RoundedRectangle(cornerRadius: 10))

            if !tapeBooted {
                w6WarnBanner(
                    "9-track tape drive is offline — mount the Armed Magnetic Tape Reel and thread it across the vacuum columns first.",
                    "九轨磁带机尚未就绪 — 请先将装环磁带盘装上磁带机并完成穿带引导。"
                )
            }

            // 3 Octal Triads [4 2 1] x 3
            HStack(spacing: 8) {
                w6OctalTriadGroup(title: store.L("TRIAD 1", "高三位"), digit: d0, startIdx: 0, bits: bits, isRed: true, solved: solved)
                w6OctalTriadGroup(title: store.L("TRIAD 2", "中三位"), digit: d1, startIdx: 3, bits: bits, isRed: false, solved: solved)
                w6OctalTriadGroup(title: store.L("TRIAD 3", "低三位"), digit: d2, startIdx: 6, bits: bits, isRed: true, solved: solved)
            }

            Text(store.L(
                "Flip the 9 heavy front-panel switches across three 3-bit octal triads [4 2 1] to match the CRT boot register.",
                "拨动三组 [4 2 1] 二进制拨动开关，使其八进制读数与终端屏幕引导寄存器一致。"
            ))
            .font(.system(size: 11))
            .foregroundColor(.white.opacity(0.74))
            .multilineTextAlignment(.center)

            secondaryButton(store.L("Close", "关闭")) { store.closeOverlay() }
        }
    }

    private func w6OctalTriadGroup(title: String, digit: Int, startIdx: Int, bits: [Bool], isRed: Bool, solved: Bool) -> some View {
        let weights = [4, 2, 1]
        return VStack(spacing: 6) {
            HStack {
                Text(title)
                    .font(.system(size: 8.5, weight: .bold, design: .monospaced))
                    .foregroundColor(.white.opacity(0.6))
                Spacer()
                Text("\(digit)")
                    .font(.system(size: 14, weight: .black, design: .monospaced))
                    .foregroundColor(solved ? w6Phosphor : w6Gold)
            }
            HStack(spacing: 5) {
                ForEach(0..<3, id: \.self) { offset in
                    let idx = startIdx + offset
                    let isOn = bits[idx]
                    Button {
                        store.r49ToggleBootBit(idx)
                    } label: {
                        VStack(spacing: 4) {
                            Text("\(weights[offset])")
                                .font(.system(size: 9.5, weight: .black, design: .monospaced))
                                .foregroundColor(w6Cyan)
                            RoundedRectangle(cornerRadius: 5)
                                .fill(Color.black.opacity(0.55))
                                .frame(height: 52)
                                .overlay(
                                    VStack {
                                        if !isOn { Spacer() }
                                        RoundedRectangle(cornerRadius: 4)
                                            .fill(
                                                isOn
                                                    ? (isRed ? w6Crimson : Color(red: 0.94, green: 0.92, blue: 0.86))
                                                    : Color.white.opacity(0.28)
                                            )
                                            .frame(height: 22)
                                            .overlay(
                                                Text(isOn ? "1" : "0")
                                                    .font(.system(size: 10, weight: .black, design: .monospaced))
                                                    .foregroundColor(isOn && !isRed ? .black : .white)
                                            )
                                        if isOn { Spacer() }
                                    }
                                    .padding(3)
                                )
                        }
                        .frame(maxWidth: .infinity)
                    }
                }
            }
        }
        .padding(7)
        .background(Color.white.opacity(0.05))
        .overlay(RoundedRectangle(cornerRadius: 9).stroke(solved ? Color.green.opacity(0.75) : (isRed ? w6Crimson.opacity(0.45) : Color.white.opacity(0.25)), lineWidth: 1.2))
        .clipShape(RoundedRectangle(cornerRadius: 9))
    }

    // =========================================================================
    // MARK: - ROOM 50: SUBTERRANEAN RADIOSONDE VAULT (4 Modals)
    // =========================================================================

    // MARK: - W6.4 Room 50: North Atlantic Synoptic Isobar Chart & Gantry Buoyancy Plaque
    var r50IsobarChartModal: some View {
        let sectors: [(id: Int, dirEN: String, dirZH: String, drop: String, dist: String)] = [
            (1, "Sector 1 (North)", "1号扇区（北）", "1004 → 992 hPa", "300 km"),
            (2, "Sector 2 (East)", "2号扇区（东）", "1012 → 992 hPa", "200 km"),
            (3, "Sector 3 (South)", "3号扇区（南）", "1008 → 996 hPa", "150 km"),
            (4, "Sector 4 (West)", "4号扇区（西）", "1000 → 988 hPa", "240 km")
        ]

        return modalCard(title: "🗺️ \(store.L("Synoptic Isobar Chart & Gantry Plaque", "北大西洋等压线图与龙门架浮力铭牌"))", maxWidth: 480) {
            // Part 1: North Atlantic Isobar Chart
            VStack(spacing: 6) {
                HStack {
                    Text(store.L("NORTH ATLANTIC ISOBAR CHART (1962)", "北大西洋天气等压线图（1962）"))
                        .font(.system(size: 9.5, weight: .black, design: .monospaced))
                        .foregroundColor(w6Cyan)
                    Spacer()
                    Text("G = ΔP / (km ÷ 100)")
                        .font(.system(size: 9.5, weight: .black, design: .monospaced))
                        .foregroundColor(w6Gold)
                }

                LazyVGrid(columns: [GridItem(.flexible(), spacing: 7), GridItem(.flexible(), spacing: 7)], spacing: 7) {
                    ForEach(sectors, id: \.id) { s in
                        VStack(alignment: .leading, spacing: 3) {
                            Text(store.L(s.dirEN, s.dirZH))
                                .font(.system(size: 10.5, weight: .black))
                                .foregroundColor(w6Gold)
                            Text(s.drop)
                                .font(.system(size: 11.5, weight: .heavy, design: .monospaced))
                                .foregroundColor(.white)
                            Text("\(store.L("Horizontal Span", "水平跨度")): \(s.dist)")
                                .font(.system(size: 9.5, weight: .bold, design: .monospaced))
                                .foregroundColor(w6Cyan)
                        }
                        .frame(maxWidth: .infinity, alignment: .leading)
                        .padding(8)
                        .background(Color.white.opacity(0.05))
                        .overlay(RoundedRectangle(cornerRadius: 8).stroke(w6Cyan.opacity(0.35), lineWidth: 1))
                        .clipShape(RoundedRectangle(cornerRadius: 8))
                    }
                }

                Text(store.L(
                    "Pressure Gradient G is measured in hPa per 100 km. Compare all 4 sectors to rank steepest → calmest.",
                    "气压梯度 G 单位为「百帕 / 100 公里」。计算四扇区梯度并比较由最陡至最平缓的排序。"
                ))
                .font(.system(size: 9.5))
                .foregroundColor(.white.opacity(0.72))
                .multilineTextAlignment(.center)
            }
            .padding(10)
            .background(w6SteelBg)
            .overlay(RoundedRectangle(cornerRadius: 10).stroke(w6Cyan.opacity(0.45), lineWidth: 1.2))
            .clipShape(RoundedRectangle(cornerRadius: 10))

            // Part 2: Gantry Ideal-Gas Brass Plaque
            VStack(alignment: .leading, spacing: 5) {
                Text(store.L("GANTRY BRASS PLAQUE · IDEAL-GAS BUOYANCY SPEC", "龙门架黄铜铭牌 · 理想气体氦气浮力参数"))
                    .font(.system(size: 9.5, weight: .black, design: .monospaced))
                    .foregroundColor(w6Gold)

                Text("• T = 300 K, P_atm = 100 kPa → RT = 2500 L·kPa/mol")
                    .font(.system(size: 10.5, weight: .bold, design: .monospaced))
                    .foregroundColor(.white.opacity(0.92))
                Text(store.L(
                    "• M_air = 29 g/mol, M_He = 4 g/mol → Net buoyant lift = 25 g / mol He",
                    "• 空气 29 g/mol，氦气 4 g/mol → 每摩尔氦气净浮力 = 25 g/mol"
                ))
                .font(.system(size: 10.5, weight: .bold))
                .foregroundColor(.white.opacity(0.90))
                Text(store.L(
                    "• Balloon + radiosonde dry tare = 750 g · Ceiling counterweight trip lift = 2250 g",
                    "• 气球与探空仪空重 = 750 g · 顶棚配重触发所需净升力 = 2250 g"
                ))
                .font(.system(size: 10.5, weight: .bold))
                .foregroundColor(w6Amber)
                Text(store.L(
                    "• Fixed transfer cylinder V = 60 L · Regulator Law: P = (n · R · T) / V",
                    "• 固定气瓶容积 V = 60 L · 理想气体方程：P = (n · R · T) / V"
                ))
                .font(.system(size: 10.5, weight: .black, design: .monospaced))
                .foregroundColor(w6Phosphor)
            }
            .frame(maxWidth: .infinity, alignment: .leading)
            .padding(10)
            .background(Color(red: 0.13, green: 0.10, blue: 0.06))
            .overlay(RoundedRectangle(cornerRadius: 10).stroke(w6Brass.opacity(0.6), lineWidth: 1.3))
            .clipShape(RoundedRectangle(cornerRadius: 10))

            primaryButton(store.L("Step Back", "收起图纸")) { store.closeOverlay() }
        }
    }

    // MARK: - W6.5 Room 50: Cast-Iron Valve Handwheel + Copper Seal Gasket Combine
    var inspectValveWheelModal: some View {
        let isSealed = store.flags.contains("r50_valve_sealed") || store.inv.contains("sealedValve")
        let holdingCompanion = store.selectedItem == "teflonRing" || store.selectedItem == "valveWheel"

        return w6CombineCard(
            title: "⚙️ \(store.L("Cast-Iron Valve Handwheel", "铸铁气阀手轮"))",
            baseAsset: "prop_valve_wheel",
            combinedAsset: "prop_sealed_valve",
            baseSymbol: "gearshape.fill",
            combinedSymbol: "circle.dashed",
            isCombined: isSealed,
            holdingCompanion: holdingCompanion,
            stampLine: store.L("MET LAB HELIUM MANIFOLD · 50 BAR SEAL", "气象实验室氦气汇流阀 · 50巴密封"),
            statusReadyEN: "COPPER GASKET SEATED — SEALED REGULATOR VALVE READY FOR MANIFOLD",
            statusReadyZH: "紫铜垫圈已嵌合 — 密封调压阀轮就绪，可安装到氦气汇流阀",
            statusPendingEN: "Raw valve collar will leak pressurized helium — needs Copper Seal Gasket",
            statusPendingZH: "阀座颈环缺少紫铜密封垫圈，直接充气会导致高压氦气泄漏",
            hintHoldingEN: "✋ Holding Copper Seal Gasket — tap above to seat the leak-proof seal onto the collar!",
            hintHoldingZH: "✋ 已拿起紫铜密封垫圈 — 点击上方阀轮卡装防漏密封圈！",
            hintNeedEN: "Select Copper Seal Gasket (or Valve Handwheel) from the toolbox first, then tap above.",
            hintNeedZH: "请先从右侧工具箱选中「紫铜密封垫圈」（或铸铁手轮），再点击上方装配。",
            buttonEN: "Seat Copper Gasket",
            buttonZH: "装配紫铜密封垫圈",
            onCombine: { store.handleAction("r50_combineValve") }
        )
    }

    // MARK: - W6.6 Room 50: Compressed Helium Regulator Manifold
    var r50HeliumManifoldModal: some View {
        let valveSeated = store.flags.contains("r50_valve_seated")
        let inflated = store.flags.contains("r50_balloon_inflated")
        let pressure = max(1000, min(7000, store.r50RegPressure))
        let norm = Double(pressure - 1000) / 6000.0
        let needleDeg = -125.0 + norm * 250.0

        return modalCard(title: "🎈 \(store.L("Compressed Helium Regulator", "高压氦气调压汇流阀"))", maxWidth: 455) {
            if !valveSeated {
                w6WarnBanner(
                    "Regulator stem is bare — assemble the Sealed Regulator Valve (Handwheel + Copper Gasket) and seat it on the manifold first.",
                    "调压阀杆未装手轮 — 请先组装「密封调压阀轮」并安装到氦气汇流阀上。"
                )
            }

            // Compact Formula Reference Strip
            Text("RT = 2500 · 25 g/mol · Tare 750 g + Trip 2250 g · V = 60 L")
                .font(.system(size: 9.5, weight: .black, design: .monospaced))
                .foregroundColor(w6Gold)
                .frame(maxWidth: .infinity)
                .padding(.vertical, 6)
                .background(Color.white.opacity(0.05))
                .overlay(RoundedRectangle(cornerRadius: 8).stroke(w6Brass.opacity(0.4), lineWidth: 1))
                .clipShape(RoundedRectangle(cornerRadius: 8))

            // Analog Brass Pressure Gauge
            ZStack {
                Circle()
                    .fill(RadialGradient(colors: [Color(red: 0.14, green: 0.15, blue: 0.16), Color(red: 0.05, green: 0.06, blue: 0.07)], center: .center, startRadius: 8, endRadius: 82))
                    .overlay(Circle().stroke(inflated ? Color.green : w6Brass, lineWidth: 5))
                    .frame(width: 162, height: 162)

                // Scale ticks 1..7 (x1000 kPa)
                ForEach(0..<7, id: \.self) { idx in
                    let angle = (-125.0 + Double(idx) * (250.0 / 6.0) - 90.0) * .pi / 180.0
                    let r: CGFloat = 58
                    Text("\(idx + 1)k")
                        .font(.system(size: 9.5, weight: .black, design: .monospaced))
                        .foregroundColor(idx >= 5 ? w6Crimson : .white.opacity(0.82))
                        .offset(x: CGFloat(cos(angle)) * r, y: CGFloat(sin(angle)) * r)
                }

                // Rotating Brass Needle
                W6GaugeNeedleShape()
                    .fill(inflated ? w6Phosphor : w6Crimson)
                    .frame(width: 10, height: 64)
                    .offset(y: -20)
                    .rotationEffect(.degrees(needleDeg))
                    .animation(.spring(response: 0.28, dampingFraction: 0.72), value: needleDeg)

                Circle()
                    .fill(w6Gold)
                    .frame(width: 14, height: 14)

                VStack(spacing: 1) {
                    Text("\(pressure) kPa")
                        .font(.system(size: 14, weight: .black, design: .monospaced))
                        .foregroundColor(inflated ? w6Phosphor : w6Gold)
                    Text("\(pressure / 100) bar")
                        .font(.system(size: 9.5, weight: .bold, design: .monospaced))
                        .foregroundColor(.white.opacity(0.6))
                }
                .offset(y: 44)
            }
            .frame(height: 170)

            // Pressure Steppers
            HStack(spacing: 6) {
                w6StepBtn("−500") { store.r50StepPressure(-500) }
                w6StepBtn("−250") { store.r50StepPressure(-250) }
                w6StepBtn("+250") { store.r50StepPressure(250) }
                w6StepBtn("+500") { store.r50StepPressure(500) }
            }

            HStack(spacing: 10) {
                if !inflated {
                    primaryButton(store.L("Commit Helium Valve", "开启充气调压阀")) { store.r50CommitHelium() }
                } else {
                    Text("✓ \(store.L("BALLOON INFLATED · COUNTERWEIGHT HOISTED", "探空气球已升起 · 配重铭牌已显露"))")
                        .font(.system(size: 10.5, weight: .black, design: .monospaced))
                        .foregroundColor(w6Phosphor)
                }
                secondaryButton(store.L("Close", "关闭")) { store.closeOverlay() }
            }
        }
    }

    // MARK: - W6.7 Room 50: Fortin Brass Barometer & 4-Sector Gradient Vents
    var r50BarometerModal: some View {
        let inflated = store.flags.contains("r50_balloon_inflated")
        let opened = store.flags.contains("r50_barometer_open")
        let hpa = max(980, min(1030, store.r50BaroHpa))
        let fillFrac = CGFloat(hpa - 980) / 50.0
        let sectorNames: [(id: Int, code: String, dirEN: String, dirZH: String)] = [
            (1, "S1", "North", "北"),
            (2, "S2", "East", "东"),
            (3, "S3", "South", "南"),
            (4, "S4", "West", "西")
        ]

        return modalCard(title: "🌡️ \(store.L("Fortin Brass Barometer & Vents", "福廷水银气压计与扇区风口"))", maxWidth: 470) {
            if !inflated {
                w6WarnBanner(
                    "Ceiling counterweight rests on the floor blocking the cistern pin — inflate the helium balloon at the manifold first to reveal the Eye plaque!",
                    "配重块仍压在地面锁死了气压计插销 — 请先前往氦气汇流阀精确充气升起气球，露出配重台风眼铭牌！"
                )
            } else {
                // Revealed Raised Counterweight Brass Plaque
                VStack(spacing: 3) {
                    Text("★ \(store.L("COUNTERWEIGHT PLAQUE · LOW-PRESSURE EYE = 988 hPa", "配重铭牌显影 · 低压台风眼 = 988 hPa"))")
                        .font(.system(size: 10, weight: .black, design: .monospaced))
                        .foregroundColor(w6Gold)
                    Text(store.L(
                        "Set Fortin vernier to [Eye + G1 + G2 + G3 + G4] hPa and open vents from STEEPEST → CALMEST gradient.",
                        "将游标调至 [988 + G1 + G2 + G3 + G4] hPa，并按气压梯度从最陡到最平缓依次打开四扇区风口。"
                    ))
                    .font(.system(size: 9.5, weight: .bold))
                    .foregroundColor(.white.opacity(0.86))
                    .multilineTextAlignment(.center)
                }
                .frame(maxWidth: .infinity)
                .padding(8)
                .background(Color(red: 0.14, green: 0.11, blue: 0.06))
                .overlay(RoundedRectangle(cornerRadius: 9).stroke(w6Gold.opacity(0.7), lineWidth: 1.3))
                .clipShape(RoundedRectangle(cornerRadius: 9))
            }

            // Sector Gradient Vent Sequence (Steepest -> Calmest)
            VStack(spacing: 6) {
                HStack {
                    Text(store.L("SECTOR VENTS (STEEPEST → CALMEST)", "扇区风口排序（最陡 → 最缓）"))
                        .font(.system(size: 9.5, weight: .black, design: .monospaced))
                        .foregroundColor(w6Cyan)
                    Spacer()
                    Button { store.r50ClearVents() } label: {
                        Text(store.L("Clear", "清空"))
                            .font(.system(size: 9.5, weight: .bold))
                            .foregroundColor(w6Amber)
                            .padding(.horizontal, 8)
                            .padding(.vertical, 3)
                            .background(Color.white.opacity(0.08))
                            .clipShape(Capsule())
                    }
                }

                // 4 Chosen Vent Slots
                HStack(spacing: 6) {
                    ForEach(0..<4, id: \.self) { slot in
                        let val = slot < store.r50VentOrder.count ? store.r50VentOrder[slot] : 0
                        Text(val > 0 ? "#\(slot + 1): S\(val)" : "#\(slot + 1): —")
                            .font(.system(size: 11, weight: .black, design: .monospaced))
                            .foregroundColor(val > 0 ? w6Gold : .white.opacity(0.4))
                            .frame(maxWidth: .infinity)
                            .padding(.vertical, 6)
                            .background(Color.white.opacity(0.06))
                            .overlay(RoundedRectangle(cornerRadius: 7).stroke(val > 0 ? w6Gold.opacity(0.65) : Color.white.opacity(0.15), lineWidth: 1))
                            .clipShape(RoundedRectangle(cornerRadius: 7))
                    }
                }

                // 4 Tappable Vent Buttons
                HStack(spacing: 6) {
                    ForEach(sectorNames, id: \.id) { s in
                        let picked = store.r50VentOrder.contains(s.id)
                        Button { store.r50PickVent(s.id) } label: {
                            VStack(spacing: 2) {
                                Text(s.code)
                                    .font(.system(size: 12, weight: .black, design: .monospaced))
                                    .foregroundColor(picked ? .black : w6Gold)
                                Text(store.L(s.dirEN, s.dirZH))
                                    .font(.system(size: 9, weight: .bold))
                                    .foregroundColor(picked ? .black.opacity(0.8) : .white.opacity(0.75))
                            }
                            .frame(maxWidth: .infinity)
                            .padding(.vertical, 7)
                            .background(picked ? w6Gold : Color.white.opacity(0.07))
                            .overlay(RoundedRectangle(cornerRadius: 8).stroke(picked ? w6Gold : w6Brass.opacity(0.4), lineWidth: 1.2))
                            .clipShape(RoundedRectangle(cornerRadius: 8))
                        }
                    }
                }
            }
            .padding(9)
            .background(w6SteelBg)
            .overlay(RoundedRectangle(cornerRadius: 10).stroke(Color.white.opacity(0.16), lineWidth: 1))
            .clipShape(RoundedRectangle(cornerRadius: 10))

            // Fortin Vernier Barometer Column (980..1030 hPa)
            VStack(spacing: 6) {
                HStack {
                    Text(store.L("FORTIN MERCURY VERNIER (980–1030 hPa)", "福廷水银气压游标（980–1030 hPa）"))
                        .font(.system(size: 9.5, weight: .black, design: .monospaced))
                        .foregroundColor(w6Brass)
                    Spacer()
                    Text("\(hpa) hPa")
                        .font(.system(size: 16, weight: .black, design: .monospaced))
                        .foregroundColor(opened ? w6Phosphor : w6Gold)
                }

                GeometryReader { geo in
                    ZStack(alignment: .leading) {
                        RoundedRectangle(cornerRadius: 6)
                            .fill(Color.black.opacity(0.6))
                        RoundedRectangle(cornerRadius: 6)
                            .fill(LinearGradient(colors: [Color(red: 0.65, green: 0.72, blue: 0.80), Color(red: 0.92, green: 0.95, blue: 0.98)], startPoint: .leading, endPoint: .trailing))
                            .frame(width: max(12, geo.size.width * fillFrac))
                            .animation(.easeOut(duration: 0.16), value: hpa)
                    }
                }
                .frame(height: 16)
                .overlay(RoundedRectangle(cornerRadius: 6).stroke(w6Brass.opacity(0.55), lineWidth: 1.2))

                HStack(spacing: 6) {
                    w6StepBtn("−5") { store.r50StepBaro(-5) }
                    w6StepBtn("−1") { store.r50StepBaro(-1) }
                    w6StepBtn("+1") { store.r50StepBaro(1) }
                    w6StepBtn("+5") { store.r50StepBaro(5) }
                }
            }
            .padding(9)
            .background(Color.white.opacity(0.05))
            .overlay(RoundedRectangle(cornerRadius: 10).stroke(opened ? Color.green : w6Brass.opacity(0.45), lineWidth: 1.2))
            .clipShape(RoundedRectangle(cornerRadius: 10))

            HStack(spacing: 10) {
                if !opened {
                    primaryButton(store.L("Release Cistern Catch", "释放水银槽卡扣")) { store.r50CommitBarometer() }
                } else {
                    Text("✓ \(store.L("CISTERN UNLOCKED", "水银槽已开启"))")
                        .font(.system(size: 11, weight: .black, design: .monospaced))
                        .foregroundColor(w6Phosphor)
                }
                secondaryButton(store.L("Close", "关闭")) { store.closeOverlay() }
            }
        }
    }

    // =========================================================================
    // MARK: - ROOM 51: THE CHANCELLERY SAFE ROOM (3 Modals)
    // =========================================================================

    // MARK: - W6.8 Room 51: Microfiche Glass Carrier + Diplomatic Microfiche Film Combine
    var inspectGlassCarrierModal: some View {
        let isFramed = store.flags.contains("r51_fiche_framed") || store.inv.contains("loadedMicrofiche")
        let holdingCompanion = store.selectedItem == "microficheCard" || store.selectedItem == "glassCarrier"

        return w6CombineCard(
            title: "🎞️ \(store.L("Microfiche Glass Carrier", "缩微玻璃载片夹"))",
            baseAsset: "prop_glass_carrier",
            combinedAsset: "prop_framed_fiche",
            baseSymbol: "rectangle.on.rectangle",
            combinedSymbol: "film.fill",
            isCombined: isFramed,
            holdingCompanion: holdingCompanion,
            stampLine: store.L("VIENNA EMBASSY · KODAK OPTICAL PLATEN", "维也纳使馆 · 光学缩微平片夹"),
            statusReadyEN: "MICROFICHE SANDWICHED FLAT — READY FOR OPTICAL READER",
            statusReadyZH: "缩微平片已压平装帧 — 可插入桌面缩微胶片阅读器投影",
            statusPendingEN: "Hinged optical glass platen is empty — requires Diplomatic Microfiche Film",
            statusPendingZH: "铰链玻璃载片夹为空 — 需夹入外交缩微平片才能聚焦显影",
            hintHoldingEN: "✋ Holding Diplomatic Microfiche Film — tap above to sandwich it inside the glass carrier!",
            hintHoldingZH: "✋ 已拿起外交缩微平片 — 点击上方玻璃载片夹装入压平！",
            hintNeedEN: "Select Diplomatic Microfiche Film (or Glass Carrier) from the toolbox first, then tap above.",
            hintNeedZH: "请先从右侧工具箱选中「外交缩微平片」（或玻璃载片夹），再点击上方装配。",
            buttonEN: "Frame Microfiche Film",
            buttonZH: "夹装缩微平片",
            onCombine: { store.handleAction("r51_combineFiche") }
        )
    }

    // MARK: - W6.9 Room 51: Desktop Microfiche Optical Reader & 6 Diplomatic Cables
    var r51MicroficheViewerModal: some View {
        let lit = store.flags.contains("r51_viewer_lit")
        let selectedSet = Set(store.r51SelectedCables)
        let filtered = store.flags.contains("r51_cables_filtered") || (lit && selectedSet == Set([0, 2, 4, 5]))

        // Indices 0..5 match Wave6_Integration.md §3/§4: valid TOP SECRET + VIENNA = {0, 2, 4, 5}
        let cables: [(idx: Int, date: String, cls: String, dest: String, plw: String)] = [
            (0, "Jun 12", "TOP SECRET", "VIENNA", "27-1-5"),
            (1, "Apr 03", "CONFIDENTIAL", "VIENNA", "14-1-4"),
            (2, "Dec 08", "TOP SECRET", "VIENNA", "68-2-4"),
            (3, "Aug 19", "TOP SECRET", "BERN", "42-2-1"),
            (4, "Mar 04", "TOP SECRET", "VIENNA", "14-2-3"),
            (5, "Sep 22", "TOP SECRET", "VIENNA", "42-3-2")
        ]

        return modalCard(title: "📽️ \(store.L("Microfiche Optical Cable Viewer", "缩微胶片外交电报阅读器"))", maxWidth: 480) {
            // Desk Dispatch Memo Filter Rule
            VStack(spacing: 3) {
                Text("CHANCELLERY DISPATCH MEMO · VIENNA 1966")
                    .font(.system(size: 9, weight: .black, design: .monospaced))
                    .foregroundColor(w6Amber)
                Text(store.L(
                    "Filter strictly for CLASS: TOP SECRET AND DEST: VIENNA. Ignore CONFIDENTIAL or BERN decoys. Order P-L-W indices chronologically (Mar → Jun → Sep → Dec).",
                    "严格筛选「等级：TOP SECRET（绝密）」且「目的地：VIENNA（维也纳）」的电报；剔除 CONFIDENTIAL 或 BERN 干扰项；按日期（3月→6月→9月→12月）排序「页-行-词 (P-L-W)」。"
                ))
                .font(.system(size: 9.5, weight: .bold))
                .foregroundColor(.white.opacity(0.88))
                .multilineTextAlignment(.center)
            }
            .frame(maxWidth: .infinity)
            .padding(8)
            .background(Color(red: 0.14, green: 0.10, blue: 0.05))
            .overlay(RoundedRectangle(cornerRadius: 9).stroke(w6Amber.opacity(0.55), lineWidth: 1.2))
            .clipShape(RoundedRectangle(cornerRadius: 9))

            if !lit {
                w6WarnBanner(
                    "Projection screen is dark — combine Glass Carrier + Microfiche Film, load it onto the reader, and power the halogen lamp first.",
                    "投影屏一片漆黑 — 请先组装「装帧缩微载片」、插入阅读器并点亮卤素投影灯。"
                )
            }

            // 6 Projected Amber Microfiche Frames (2x3 Grid)
            LazyVGrid(columns: [GridItem(.flexible(), spacing: 7), GridItem(.flexible(), spacing: 7)], spacing: 7) {
                ForEach(cables, id: \.idx) { c in
                    let isOn = selectedSet.contains(c.idx)
                    Button {
                        store.r51ToggleCable(c.idx)
                    } label: {
                        VStack(alignment: .leading, spacing: 4) {
                            HStack {
                                Text(lit ? c.date : "███ ██")
                                    .font(.system(size: 11, weight: .black, design: .monospaced))
                                    .foregroundColor(isOn ? w6Gold : w6Amber)
                                Spacer()
                                Text(lit ? "P-L-W: \(c.plw)" : "??-?-?")
                                    .font(.system(size: 10.5, weight: .black, design: .monospaced))
                                    .foregroundColor(isOn ? w6Phosphor : .white)
                            }
                            HStack(spacing: 5) {
                                Text(lit ? c.cls : "UNLIT")
                                    .font(.system(size: 8.5, weight: .black, design: .monospaced))
                                    .foregroundColor(c.cls == "TOP SECRET" ? w6Crimson : .white.opacity(0.7))
                                    .padding(.horizontal, 5)
                                    .padding(.vertical, 2)
                                    .background(Color.black.opacity(0.45))
                                    .clipShape(RoundedRectangle(cornerRadius: 4))
                                Text(lit ? c.dest : "—")
                                    .font(.system(size: 8.5, weight: .black, design: .monospaced))
                                    .foregroundColor(c.dest == "VIENNA" ? w6Cyan : .white.opacity(0.65))
                                    .padding(.horizontal, 5)
                                    .padding(.vertical, 2)
                                    .background(Color.black.opacity(0.45))
                                    .clipShape(RoundedRectangle(cornerRadius: 4))
                                Spacer()
                                if isOn {
                                    Image(systemName: "checkmark.circle.fill")
                                        .font(.system(size: 12))
                                        .foregroundColor(w6Phosphor)
                                }
                            }
                        }
                        .padding(8)
                        .background(
                            lit
                                ? (isOn ? Color(red: 0.22, green: 0.16, blue: 0.06) : Color(red: 0.12, green: 0.09, blue: 0.05))
                                : Color.black.opacity(0.55)
                        )
                        .overlay(
                            RoundedRectangle(cornerRadius: 9)
                                .stroke(isOn ? w6Phosphor : (lit ? w6Amber.opacity(0.42) : Color.white.opacity(0.12)), lineWidth: isOn ? 1.8 : 1)
                        )
                        .clipShape(RoundedRectangle(cornerRadius: 9))
                    }
                }
            }

            if filtered {
                Text("✓ \(store.L("CHRONOLOGICAL VIENNA TOP SECRET:", "已筛选维也纳绝密电报（按日期）：")) 14-2-3 · 27-1-5 · 42-3-2 · 68-2-4")
                    .font(.system(size: 10, weight: .black, design: .monospaced))
                    .foregroundColor(w6Phosphor)
                    .multilineTextAlignment(.center)
                    .frame(maxWidth: .infinity)
                    .padding(7)
                    .background(Color.green.opacity(0.14))
                    .overlay(RoundedRectangle(cornerRadius: 8).stroke(Color.green.opacity(0.6), lineWidth: 1))
                    .clipShape(RoundedRectangle(cornerRadius: 8))
            }

            secondaryButton(store.L("Close", "关闭")) { store.closeOverlay() }
        }
    }

    // MARK: - W6.10 Room 51: Treatise on Vienna Protocol Open Book Spreads
    var r51ProtocolBookModal: some View {
        let filtered = store.flags.contains("r51_cables_filtered")
        let excerpts: [(page: String, line: String, enText: String, zhHint: String)] = [
            ("Page 14", "Line 2", "Couriers report seven sealed pouches across border checkpoints.", "第14页 第2行（按英文空格分词，从第1词起数）"),
            ("Page 27", "Line 1", "Every treaty requires exactly four witnessed wax signatures.", "第27页 第1行（按英文空格分词，从第1词起数）"),
            ("Page 42", "Line 3", "Count nine marble tiles beneath the eastern hearth.", "第42页 第3行（按英文空格分词，从第1词起数）"),
            ("Page 68", "Line 2", "Pull the iron two times to release chains.", "第68页 第2行（按英文空格分词，从第1词起数）")
        ]

        return modalCard(title: "📖 \(store.L("Treatise on Vienna Protocol", "《维也纳外交礼宾条约汇编》"))", maxWidth: 480) {
            Text(store.L(
                "Ottendorf Book Cipher (1-indexed space-separated words: Page-Line-Word). Look up each chronological cable to obtain the 4-digit hearth mantel code.",
                "书页密码（页-行-词，英文词按空格从 1 开始计数）。按筛选出的日期顺序依次查出对应英文数词，即为大理石壁炉 4 位密码。"
            ))
            .font(.system(size: 10, weight: .bold))
            .foregroundColor(.white.opacity(0.8))
            .multilineTextAlignment(.center)

            if filtered {
                Text("★ \(store.L("Filtered Cable Order", "已筛选电报索引")): Mar 14-2-3 → Jun 27-1-5 → Sep 42-3-2 → Dec 68-2-4")
                    .font(.system(size: 9.5, weight: .black, design: .monospaced))
                    .foregroundColor(w6Phosphor)
                    .padding(.horizontal, 10)
                    .padding(.vertical, 5)
                    .background(Color.green.opacity(0.14))
                    .clipShape(Capsule())
            }

            ScrollView(.vertical, showsIndicators: false) {
                VStack(spacing: 8) {
                    ForEach(excerpts, id: \.page) { ex in
                        VStack(alignment: .leading, spacing: 4) {
                            HStack {
                                Text("\(ex.page) · \(ex.line)")
                                    .font(.system(size: 10, weight: .black, design: .monospaced))
                                    .foregroundColor(Color(red: 0.48, green: 0.18, blue: 0.10))
                                Spacer()
                                Text(ex.zhHint)
                                    .font(.system(size: 8.5, weight: .semibold))
                                    .foregroundColor(Color(red: 0.36, green: 0.28, blue: 0.20).opacity(0.75))
                            }
                            Text("“\(ex.enText)”")
                                .font(.custom("Georgia", size: 13.5))
                                .foregroundColor(Color(red: 0.14, green: 0.10, blue: 0.08))
                                .fixedSize(horizontal: false, vertical: true)
                        }
                        .frame(maxWidth: .infinity, alignment: .leading)
                        .padding(10)
                        .background(w6ParchmentGrad)
                        .overlay(RoundedRectangle(cornerRadius: 8).stroke(w6Brass, lineWidth: 1.4))
                        .clipShape(RoundedRectangle(cornerRadius: 8))
                    }
                }
            }
            .frame(maxHeight: 280)

            primaryButton(store.L("Close Volume", "合上条约汇编")) { store.closeOverlay() }
        }
    }

    // =========================================================================
    // MARK: - ROOM 52: NORAD SECTOR FOUR BUNKER (3 Modals)
    // =========================================================================

    // MARK: - W6.11 Room 52: Green-Phosphor PPI Radar Scope & Polar Extrapolation Plot
    var r52RadarPlotModal: some View {
        return modalCard(title: "📡 \(store.L("NORAD PPI Radar Scope & Plot", "NORAD 圆形 PPI 雷达标绘屏"))", maxWidth: 475) {
            // Circular Green-Phosphor PPI Radar Display
            ZStack {
                RoundedRectangle(cornerRadius: 12)
                    .fill(Color(red: 0.02, green: 0.07, blue: 0.04))
                    .overlay(RoundedRectangle(cornerRadius: 12).stroke(w6Phosphor.opacity(0.5), lineWidth: 1.4))

                GeometryReader { geo in
                    let cx = geo.size.width * 0.5
                    let cy = geo.size.height * 0.5
                    let maxR = min(geo.size.width, geo.size.height) * 0.42
                    // Scale: 80 km = maxR
                    let p0 = CGPoint(x: cx, y: cy - maxR) // (0, 80)
                    let p1 = CGPoint(x: cx + maxR * CGFloat(sqrt(3.0) / 4.0), y: cy - maxR * 0.25) // (20√3, 20)
                    let p2 = CGPoint(x: cx + maxR * CGFloat(sqrt(3.0) / 2.0), y: cy + maxR * 0.5)  // (40√3, -40)

                    ZStack {
                        // Concentric Range Rings (20, 40, 60, 80 km)
                        ForEach([0.25, 0.50, 0.75, 1.0], id: \.self) { frac in
                            let ringD: CGFloat = maxR * 2.0 * CGFloat(frac)
                            Circle()
                                .stroke(w6Phosphor.opacity(frac == 1.0 ? 0.55 : 0.22), lineWidth: 1)
                                .frame(width: ringD, height: ringD)
                                .position(x: cx, y: cy)
                        }

                        // N-S / E-W Crosshairs + 060° & 120° Bearing Spokes
                        Path { p in
                            p.move(to: CGPoint(x: cx, y: cy - maxR))
                            p.addLine(to: CGPoint(x: cx, y: cy + maxR))
                            p.move(to: CGPoint(x: cx - maxR, y: cy))
                            p.addLine(to: CGPoint(x: cx + maxR, y: cy))
                            // 060° spoke
                            p.move(to: CGPoint(x: cx, y: cy))
                            p.addLine(to: CGPoint(x: cx + maxR * CGFloat(sqrt(3.0) / 2.0), y: cy - maxR * 0.5))
                            // 120° spoke
                            p.move(to: CGPoint(x: cx, y: cy))
                            p.addLine(to: p2)
                        }
                        .stroke(w6Phosphor.opacity(0.22), style: StrokeStyle(lineWidth: 1, dash: [3, 3]))

                        // Measured Bogey Track T=00 -> T=01
                        Path { p in
                            p.move(to: p0)
                            p.addLine(to: p1)
                        }
                        .stroke(w6Phosphor, lineWidth: 2.2)

                        // Extrapolated Dashed Vector T=01 -> T=02?
                        Path { p in
                            p.move(to: p1)
                            p.addLine(to: p2)
                        }
                        .stroke(w6Amber, style: StrokeStyle(lineWidth: 1.8, dash: [5, 3]))

                        // Compass Bearing Labels
                        Text("000° N").font(.system(size: 8.5, weight: .black, design: .monospaced)).foregroundColor(w6Phosphor).position(x: cx, y: cy - maxR - 10)
                        Text("090° E").font(.system(size: 8.5, weight: .black, design: .monospaced)).foregroundColor(w6Phosphor).position(x: cx + maxR + 22, y: cy)
                        Text("180° S").font(.system(size: 8.5, weight: .black, design: .monospaced)).foregroundColor(w6Phosphor).position(x: cx, y: cy + maxR + 10)
                        Text("270° W").font(.system(size: 8.5, weight: .black, design: .monospaced)).foregroundColor(w6Phosphor).position(x: cx - maxR - 24, y: cy)

                        // Sweep Blip T=00
                        Circle().fill(w6Phosphor).frame(width: 9, height: 9).position(p0)
                        Text("T=00 (80km, 000°)").font(.system(size: 8.5, weight: .black, design: .monospaced)).foregroundColor(.white).position(x: cx - 58, y: p0.y + 8)

                        // Sweep Blip T=01
                        Circle().fill(w6Gold).frame(width: 9, height: 9).position(p1)
                        Text("T=01 (40km, 060°)").font(.system(size: 8.5, weight: .black, design: .monospaced)).foregroundColor(w6Gold).position(x: p1.x + 56, y: p1.y - 10)

                        // Unknown Extrapolated Blip T=02
                        Circle().stroke(w6Amber, lineWidth: 2).frame(width: 12, height: 12).position(p2)
                        Text("T=02 ?").font(.system(size: 9.5, weight: .black, design: .monospaced)).foregroundColor(w6Amber).position(x: p2.x + 26, y: p2.y + 4)
                    }
                }
            }
            .frame(height: 192)

            // Cartesian Conversion & Code Formats Plaque
            VStack(alignment: .leading, spacing: 4) {
                Text("POLAR → CARTESIAN (x = East, y = North) · sin 60° = √3/2, cos 60° = 1/2")
                    .font(.system(size: 9, weight: .black, design: .monospaced))
                    .foregroundColor(w6Phosphor)
                Text(store.L(
                    "• Constant-velocity bogey: P₀ = (0, 80) km · P₁ = (40·sin60°, 40·cos60°) = (20√3, 20) km",
                    "• 匀速目标：P₀ = (0, 80) km · P₁ = (40·sin60°, 40·cos60°) = (20√3, 20) km"
                ))
                .font(.system(size: 9.5, weight: .bold, design: .monospaced))
                .foregroundColor(.white.opacity(0.9))
                Text(store.L(
                    "• Velocity v = P₁ − P₀ = (+20√3 E, −60 N) km/min → P₂ = P₁ + v",
                    "• 速度矢量 v = P₁ − P₀ = (+20√3 东, −60 北) km/min → P₂ = P₁ + v"
                ))
                .font(.system(size: 9.5, weight: .bold, design: .monospaced))
                .foregroundColor(w6Cyan)
                Text(store.L(
                    "• LOCKER (6 digits): T=02 Intercept [Azimuth 3 digits][Range 3 digits]",
                    "• 武器柜（6位密码）：T=02 拦截矢量 [3位方位角°][3位距离km]"
                ))
                .font(.system(size: 9.5, weight: .black))
                .foregroundColor(w6Gold)
                Text(store.L(
                    "• DUAL CONSOLE AUTH: [True Course Heading °] & [Closest Point of Approach km]",
                    "• 双人发射台授权：[航向角 °（自正北顺时针）] 与 [最近接近距离 CPA km]"
                ))
                .font(.system(size: 9.5, weight: .black))
                .foregroundColor(w6Amber)
            }
            .frame(maxWidth: .infinity, alignment: .leading)
            .padding(9)
            .background(w6SteelBg)
            .overlay(RoundedRectangle(cornerRadius: 9).stroke(w6Phosphor.opacity(0.45), lineWidth: 1.2))
            .clipShape(RoundedRectangle(cornerRadius: 9))

            primaryButton(store.L("Step Back from Radar", "离开雷达标绘台")) { store.closeOverlay() }
        }
    }

    // MARK: - W6.12 Room 52: Deputy Officer Key B + Telescoping Linkage Rod Combine
    var inspectLaunchKeyBModal: some View {
        let isLinked = store.flags.contains("r52_keyb_linked") || store.inv.contains("linkedLaunchKey")
        let holdingCompanion = store.selectedItem == "extensionRod" || store.selectedItem == "launchKeyB"

        return w6CombineCard(
            title: "🔑 \(store.L("Deputy Officer Launch Key B", "副官B号启动钥匙"))",
            baseAsset: "prop_launch_key_b",
            combinedAsset: "prop_linked_key_b",
            baseSymbol: "key.fill",
            combinedSymbol: "line.diagonal",
            isCombined: isLinked,
            holdingCompanion: holdingCompanion,
            stampLine: store.L("NORAD TWO-MAN RULE · 2-METER SPAN", "NORAD 双人同步规则 · 2米跨距"),
            statusReadyEN: "LINKAGE ROD LOCKED — READY TO SYNC-TURN WITH COMMANDER KEY A",
            statusReadyZH: "伸缩连杆已锁紧 — 连杆联动B号钥匙就绪，可单人同步拧转双台",
            statusPendingEN: "Consoles A & B are 2 meters apart — attach Telescoping Linkage Rod to bow slot",
            statusPendingZH: "A、B 钥匙台相距两米 — 需将伸缩机械同步连杆装入钥匙柄槽以实现同步拧转",
            hintHoldingEN: "✋ Holding Telescoping Linkage Rod — tap above to couple it to Key B!",
            hintHoldingZH: "✋ 已拿起伸缩机械同步连杆 — 点击上方钥匙柄槽锁紧连杆！",
            hintNeedEN: "Select Telescoping Linkage Rod (or Launch Key B) from the toolbox first, then tap above.",
            hintNeedZH: "请先从右侧工具箱选中「伸缩机械同步连杆」（或B号钥匙），再点击上方装配。",
            buttonEN: "Couple Linkage Rod",
            buttonZH: "装配同步连杆",
            onCombine: { store.handleAction("r52_combineKeyB") }
        )
    }

    // MARK: - W6.13 Room 52: Dual-Operator Timed Launch-Key Console
    var r52DualConsoleModal: some View {
        let keyAIn = store.flags.contains("r52_keya_in")
        let keyBIn = store.flags.contains("r52_keyb_in")
        let overrideOn = store.flags.contains("r52_override_on")

        return modalCard(title: "🚨 \(store.L("NORAD Dual-Operator Override Console", "NORAD 双人防爆门授权控制台"))", maxWidth: 465) {
            // Dual Key Socket Status Row
            HStack(spacing: 8) {
                w6KeySocketBadge(
                    title: store.L("STATION A · KEY A", "A台 · 指挥官钥匙"),
                    seated: keyAIn,
                    overrideOn: overrideOn
                )
                w6KeySocketBadge(
                    title: store.L("STATION B · LINKED KEY B", "B台 · 连杆B号钥匙"),
                    seated: keyBIn,
                    overrideOn: overrideOn
                )
            }

            if !keyAIn || !keyBIn {
                w6WarnBanner(
                    "Both Commander Key A and Linkage-Armed Key B must be seated in Stations A & B before turning the synchronized override.",
                    "必须先将「指挥官A号钥匙」与「连杆联动B号钥匙」分别插入 A、B 钥匙孔，方可同步拧转解除防爆锁。"
                )
            }

            // Velocity reminder
            Text("v = (+20√3 E, −60 N) km/min  ·  P₁ = (20√3, 20) km")
                .font(.system(size: 9.5, weight: .black, design: .monospaced))
                .foregroundColor(w6Phosphor)
                .frame(maxWidth: .infinity)
                .padding(.vertical, 5)
                .background(Color(red: 0.03, green: 0.09, blue: 0.05))
                .overlay(RoundedRectangle(cornerRadius: 7).stroke(w6Phosphor.opacity(0.45), lineWidth: 1))
                .clipShape(RoundedRectangle(cornerRadius: 7))

            // Heading & CPA Dials
            HStack(spacing: 10) {
                VStack(spacing: 6) {
                    Text(store.L("TRUE COURSE HEADING", "真实航向角（0–350°）"))
                        .font(.system(size: 9, weight: .black, design: .monospaced))
                        .foregroundColor(w6Gold)
                    Text(String(format: "%03d°", store.r52HeadingDeg))
                        .font(.system(size: 26, weight: .black, design: .monospaced))
                        .foregroundColor(overrideOn ? w6Phosphor : .white)
                        .frame(maxWidth: .infinity)
                        .padding(.vertical, 8)
                        .background(Color.black.opacity(0.6))
                        .overlay(RoundedRectangle(cornerRadius: 8).stroke(overrideOn ? Color.green : w6Brass.opacity(0.5), lineWidth: 1.2))
                        .clipShape(RoundedRectangle(cornerRadius: 8))
                    HStack(spacing: 4) {
                        w6StepBtn("−30") { store.r52StepHeading(-30) }
                        w6StepBtn("−10") { store.r52StepHeading(-10) }
                        w6StepBtn("+10") { store.r52StepHeading(10) }
                        w6StepBtn("+30") { store.r52StepHeading(30) }
                    }
                }
                .frame(maxWidth: .infinity)
                .padding(8)
                .background(Color.white.opacity(0.05))
                .clipShape(RoundedRectangle(cornerRadius: 10))

                VStack(spacing: 6) {
                    Text(store.L("CLOSEST APPROACH (CPA)", "最近接近距离（CPA）"))
                        .font(.system(size: 9, weight: .black, design: .monospaced))
                        .foregroundColor(w6Cyan)
                    Text("\(store.r52CpaKm) km")
                        .font(.system(size: 26, weight: .black, design: .monospaced))
                        .foregroundColor(overrideOn ? w6Phosphor : .white)
                        .frame(maxWidth: .infinity)
                        .padding(.vertical, 8)
                        .background(Color.black.opacity(0.6))
                        .overlay(RoundedRectangle(cornerRadius: 8).stroke(overrideOn ? Color.green : w6Cyan.opacity(0.5), lineWidth: 1.2))
                        .clipShape(RoundedRectangle(cornerRadius: 8))
                    HStack(spacing: 4) {
                        w6StepBtn("−10") { store.r52StepCpa(-10) }
                        w6StepBtn("−5") { store.r52StepCpa(-5) }
                        w6StepBtn("+5") { store.r52StepCpa(5) }
                        w6StepBtn("+10") { store.r52StepCpa(10) }
                    }
                }
                .frame(maxWidth: .infinity)
                .padding(8)
                .background(Color.white.opacity(0.05))
                .clipShape(RoundedRectangle(cornerRadius: 10))
            }

            HStack(spacing: 10) {
                if !overrideOn {
                    primaryButton(store.L("Synchronized Dual-Key Turn", "双钥匙同步拧转授权")) { store.r52EngageSyncKeys() }
                } else {
                    Text("✓ \(store.L("BLAST DOOR OVERRIDE ACTIVE", "防爆门气动锁已解除"))")
                        .font(.system(size: 10.5, weight: .black, design: .monospaced))
                        .foregroundColor(w6Phosphor)
                }
                secondaryButton(store.L("Close", "关闭")) { store.closeOverlay() }
            }
        }
    }

    private func w6KeySocketBadge(title: String, seated: Bool, overrideOn: Bool) -> some View {
        HStack(spacing: 6) {
            Image(systemName: seated ? "key.fill" : "lock.fill")
                .font(.system(size: 13))
                .foregroundColor(overrideOn ? w6Phosphor : (seated ? w6Gold : w6Crimson))
            VStack(alignment: .leading, spacing: 1) {
                Text(title)
                    .font(.system(size: 8.5, weight: .black, design: .monospaced))
                    .foregroundColor(.white.opacity(0.75))
                Text(overrideOn ? store.L("TURNED ✓", "已同步拧转 ✓") : (seated ? store.L("SEATED", "已插入就位") : store.L("EMPTY", "空位")))
                    .font(.system(size: 10, weight: .black, design: .monospaced))
                    .foregroundColor(overrideOn ? w6Phosphor : (seated ? w6Gold : w6Crimson))
            }
            Spacer(minLength: 0)
        }
        .padding(8)
        .frame(maxWidth: .infinity)
        .background(Color.white.opacity(0.05))
        .overlay(RoundedRectangle(cornerRadius: 9).stroke(overrideOn ? Color.green : (seated ? w6Gold.opacity(0.7) : w6Crimson.opacity(0.45)), lineWidth: 1.2))
        .clipShape(RoundedRectangle(cornerRadius: 9))
    }

    // =========================================================================
    // MARK: - ROOM 53: THE WILSON CLOUD CHAMBER (3 Modals)
    // =========================================================================

    // MARK: - W6.14 Room 53: Geiger-Muller 4-Barrier CPM Shielding Log
    var r53GeigerLogModal: some View {
        let rows: [(nameEN: String, nameZH: String, paper: Int, al: Int, cu: Int, pb: Int)] = [
            ("Alpha (5 MeV)", "α粒子 (5 MeV)", 15, 12, 10, 9),
            ("Proton (10 MeV)", "质子 (10 MeV)", 1900, 16, 11, 10),
            ("Beta⁻ (3 MeV)", "β⁻电子 (3 MeV)", 2400, 1400, 18, 12),
            ("Gamma (1.3 MeV)", "γ射线 (1.3 MeV)", 3100, 2900, 2100, 24)
        ]

        return modalCard(title: "☢️ \(store.L("Geiger-Müller Shielding Log", "盖革计数器屏蔽穿透记录表"))", maxWidth: 485) {
            // Bench Header
            VStack(spacing: 3) {
                Text("NUCLEAR LAB 1958 · PROGRESSIVE BARRIER ATTENUATION (CPM)")
                    .font(.system(size: 9, weight: .black, design: .monospaced))
                    .foregroundColor(w6Amber)
                Text(store.L(
                    "STOPPED THRESHOLD: < 50 CPM (Counts Per Minute)",
                    "完全屏蔽判定阈值：< 50 CPM（每分钟计数）"
                ))
                .font(.system(size: 10.5, weight: .black, design: .monospaced))
                .foregroundColor(w6Phosphor)
            }
            .frame(maxWidth: .infinity)
            .padding(8)
            .background(Color(red: 0.14, green: 0.12, blue: 0.04))
            .overlay(RoundedRectangle(cornerRadius: 9).stroke(w6Amber.opacity(0.6), lineWidth: 1.3))
            .clipShape(RoundedRectangle(cornerRadius: 9))

            // 4-Barrier CPM Table
            VStack(spacing: 5) {
                HStack(spacing: 4) {
                    Text(store.L("Species", "粒子种类"))
                        .font(.system(size: 9, weight: .black, design: .monospaced))
                        .foregroundColor(.white.opacity(0.65))
                        .frame(width: 112, alignment: .leading)
                    ForEach(["Paper\n0.1mm", "Al\n1mm", "Cu\n5mm", "Pb\n50mm"], id: \.self) { hdr in
                        Text(hdr)
                            .font(.system(size: 8.5, weight: .black, design: .monospaced))
                            .foregroundColor(w6Cyan)
                            .multilineTextAlignment(.center)
                            .frame(maxWidth: .infinity)
                    }
                }
                .padding(.horizontal, 6)

                ForEach(rows, id: \.nameEN) { r in
                    HStack(spacing: 4) {
                        Text(store.L(r.nameEN, r.nameZH))
                            .font(.system(size: 9.5, weight: .heavy))
                            .foregroundColor(w6Gold)
                            .frame(width: 112, alignment: .leading)
                        w6CpmCell(r.paper)
                        w6CpmCell(r.al)
                        w6CpmCell(r.cu)
                        w6CpmCell(r.pb)
                    }
                    .padding(.horizontal, 6)
                    .padding(.vertical, 5)
                    .background(Color.white.opacity(0.05))
                    .clipShape(RoundedRectangle(cornerRadius: 6))
                }
            }
            .padding(8)
            .background(w6SteelBg)
            .overlay(RoundedRectangle(cornerRadius: 10).stroke(Color.white.opacity(0.16), lineWidth: 1))
            .clipShape(RoundedRectangle(cornerRadius: 10))

            // Lead Isotope Safe Ordering Instruction
            VStack(spacing: 3) {
                Text(store.L("LEAD ISOTOPE SAFE DIAL INSTRUCTION", "铅衬同位素保险柜密码规则"))
                    .font(.system(size: 9.5, weight: .black, design: .monospaced))
                    .foregroundColor(w6Gold)
                Text(store.L(
                    "Enter the 4 Cloud Chamber Track Numbers in order of INCREASING shielding required to stop them:\n[0.1 mm Paper] → [1 mm Al] → [5 mm Cu] → [50 mm Pb]",
                    "按阻挡该粒子所需屏蔽层由弱到强的顺序，依次输入云室中的 4 个粒子轨道编号：\n[0.1mm 纸] → [1mm 铝] → [5mm 铜] → [50mm 铅]"
                ))
                .font(.system(size: 10, weight: .bold))
                .foregroundColor(.white.opacity(0.9))
                .multilineTextAlignment(.center)
            }
            .frame(maxWidth: .infinity)
            .padding(9)
            .background(Color(red: 0.12, green: 0.09, blue: 0.06))
            .overlay(RoundedRectangle(cornerRadius: 9).stroke(w6Brass.opacity(0.55), lineWidth: 1.2))
            .clipShape(RoundedRectangle(cornerRadius: 9))

            primaryButton(store.L("Put Down Log", "放回记录本")) { store.closeOverlay() }
        }
    }

    private func w6CpmCell(_ cpm: Int) -> some View {
        let stopped = cpm < 50
        return Text("\(cpm)")
            .font(.system(size: 10.5, weight: .black, design: .monospaced))
            .foregroundColor(stopped ? w6Phosphor : w6Crimson)
            .frame(maxWidth: .infinity)
            .padding(.vertical, 4)
            .background(stopped ? Color.green.opacity(0.16) : Color.red.opacity(0.14))
            .overlay(RoundedRectangle(cornerRadius: 5).stroke(stopped ? Color.green.opacity(0.55) : Color.red.opacity(0.3), lineWidth: 1))
            .clipShape(RoundedRectangle(cornerRadius: 5))
    }

    // MARK: - W6.15 Room 53: Ceramic Coil Fuse + Copper Terminal Busbar Combine
    var inspectCoilFuseModal: some View {
        let isBuilt = store.flags.contains("r53_bridge_built") || store.inv.contains("magnetBridge")
        let holdingCompanion = store.selectedItem == "copperBusbar" || store.selectedItem == "coilFuse"

        return w6CombineCard(
            title: "⚡ \(store.L("Ceramic Coil Fuse", "陶瓷高压线圈保险丝"))",
            baseAsset: "prop_bus_fuse",
            combinedAsset: "prop_magnet_bridge",
            baseSymbol: "bolt.horizontal.fill",
            combinedSymbol: "wrench.and.screwdriver.fill",
            isCombined: isBuilt,
            holdingCompanion: holdingCompanion,
            stampLine: store.L("HELMHOLTZ COILS · EXCITATION POWER BRIDGE", "亥姆霍兹磁线圈 · 高压励磁桥"),
            statusReadyEN: "BUSBAR CLAMPED — FUSED HELMHOLTZ POWER BRIDGE READY FOR CHAMBER",
            statusReadyZH: "紫铜汇流排已卡接 — 亥姆霍兹励磁桥组装完毕，可接入云室线圈接线柱",
            statusPendingEN: "High-voltage ceramic fuse alone cannot span the coil binding posts — needs Copper Busbar",
            statusPendingZH: "高压保险丝无法直接跨越线圈接线柱 — 需搭配紫铜励磁汇流排卡装成桥",
            hintHoldingEN: "✋ Holding Copper Terminal Busbar — tap above to clamp the fuse onto the busbar clips!",
            hintHoldingZH: "✋ 已拿起紫铜励磁汇流排 — 点击上方保险丝卡夹装配励磁桥！",
            hintNeedEN: "Select Copper Terminal Busbar (or Ceramic Coil Fuse) from the toolbox first, then tap above.",
            hintNeedZH: "请先从右侧工具箱选中「紫铜励磁汇流排」（或陶瓷保险丝），再点击上方装配。",
            buttonEN: "Assemble Power Bridge",
            buttonZH: "装配亥姆霍兹励磁桥",
            onCombine: { store.handleAction("r53_combineBridge") }
        )
    }

    // MARK: - W6.16 Room 53: Wilson Cloud Chamber Lorentz Tracks & Particle Tagger
    var r53CloudChamberModal: some View {
        let lit = store.flags.contains("r53_chamber_lit")
        let tags: [Int] = (0..<4).map { i in i < store.r53TrackTags.count ? store.r53TrackTags[i] : 0 }
        let classified = store.flags.contains("r53_tracks_classified") || (lit && tags == [1, 2, 3, 4])

        let tracks: [(idx: Int, num: String, descEN: String, descZH: String, tint: Color)] = [
            (0, "#9", "Curves LEFT · Wide thick arc (r = 8 cm)", "向左偏转 · 宽粗大圆弧 (r = 8 cm)", w6Gold),
            (1, "#4", "Curves LEFT · Medium arc (r = 4 cm)", "向左偏转 · 中等圆弧 (r = 4 cm)", w6Cyan),
            (2, "#7", "Curves RIGHT · Tight thin arc (r = 2 cm)", "向右偏转 · 细紧小圆弧 (r = 2 cm)", w6Amber),
            (3, "#2", "Neutral straight path → symmetric V-fork", "无迹直线入射 → 对称 V 形正负电子对分叉", w6Phosphor)
        ]

        return modalCard(title: "🔬 \(store.L("Wilson Cloud Chamber (B ⊗)", "威尔逊粒子云室（磁场 B ⊗）"))", maxWidth: 480) {
            // Lorentz Right-Hand Rule Plaque
            VStack(spacing: 3) {
                Text("B ⊗ INTO CHAMBER · PARTICLES ENTER UPWARD (+y) · F = q(v × B)")
                    .font(.system(size: 8.5, weight: .black, design: .monospaced))
                    .foregroundColor(w6Cyan)
                Text(store.L(
                    "POSITIVE (+q) → LEFT · NEGATIVE (−q) → RIGHT · r = mv/(|q|B) ∝ m/|q| (Alpha m/q=2, Proton m/q=1)",
                    "正电荷向左偏转 · 负电荷向右偏转 · 曲率半径 r ∝ m/|q|（α粒子 m/q=2，质子 m/q=1）"
                ))
                .font(.system(size: 9.5, weight: .bold))
                .foregroundColor(.white.opacity(0.86))
                .multilineTextAlignment(.center)
            }
            .frame(maxWidth: .infinity)
            .padding(8)
            .background(w6SteelBg)
            .overlay(RoundedRectangle(cornerRadius: 9).stroke(w6Cyan.opacity(0.5), lineWidth: 1.2))
            .clipShape(RoundedRectangle(cornerRadius: 9))

            if !lit {
                w6WarnBanner(
                    "Helmholtz coils & arc lamp are unpowered — mount the Fused Power Bridge and throw the knife switch first.",
                    "亥姆霍兹磁线圈与弧光灯未通电 — 请先装上「亥姆霍兹励磁桥」并合上闸刀开关。"
                )
            }

            // Circular Cloud Chamber Vapor Track Viewport
            ZStack {
                Circle()
                    .fill(RadialGradient(
                        colors: lit
                            ? [Color(red: 0.05, green: 0.14, blue: 0.24), Color(red: 0.02, green: 0.04, blue: 0.09)]
                            : [Color(red: 0.05, green: 0.05, blue: 0.06), Color.black],
                        center: .center,
                        startRadius: 8,
                        endRadius: 96
                    ))
                    .overlay(Circle().stroke(classified ? Color.green : w6Brass, lineWidth: 4))
                    .frame(width: 176, height: 176)

                // B-field inward markers (⊗)
                ForEach(0..<4, id: \.self) { i in
                    let offsets: [(CGFloat, CGFloat)] = [(-54, -44), (54, -44), (-56, 32), (56, 32)]
                    Text("⊗")
                        .font(.system(size: 13, weight: .bold, design: .monospaced))
                        .foregroundColor(w6Cyan.opacity(lit ? 0.35 : 0.12))
                        .offset(x: offsets[i].0, y: offsets[i].1)
                }

                if lit {
                    // Track #9: Wide thick arc LEFT (r=8cm)
                    Path { p in
                        p.move(to: CGPoint(x: 88, y: 162))
                        p.addQuadCurve(to: CGPoint(x: 34, y: 34), control: CGPoint(x: 80, y: 80))
                    }
                    .stroke(w6Gold, style: StrokeStyle(lineWidth: 3.4, lineCap: .round))
                    .frame(width: 176, height: 176)

                    // Track #4: Medium arc LEFT (r=4cm)
                    Path { p in
                        p.move(to: CGPoint(x: 88, y: 162))
                        p.addQuadCurve(to: CGPoint(x: 24, y: 86), control: CGPoint(x: 72, y: 112))
                    }
                    .stroke(w6Cyan, style: StrokeStyle(lineWidth: 2.2, lineCap: .round))
                    .frame(width: 176, height: 176)

                    // Track #7: Tight thin arc RIGHT (r=2cm)
                    Path { p in
                        p.move(to: CGPoint(x: 88, y: 162))
                        p.addQuadCurve(to: CGPoint(x: 146, y: 110), control: CGPoint(x: 108, y: 120))
                    }
                    .stroke(w6Amber, style: StrokeStyle(lineWidth: 1.7, lineCap: .round))
                    .frame(width: 176, height: 176)

                    // Track #2: Neutral invisible path + V-fork pair
                    Path { p in
                        p.move(to: CGPoint(x: 88, y: 162))
                        p.addLine(to: CGPoint(x: 98, y: 92))
                    }
                    .stroke(w6Phosphor.opacity(0.55), style: StrokeStyle(lineWidth: 1.2, dash: [3, 3]))
                    .frame(width: 176, height: 176)
                    Path { p in
                        p.move(to: CGPoint(x: 98, y: 92))
                        p.addLine(to: CGPoint(x: 82, y: 34))
                        p.move(to: CGPoint(x: 98, y: 92))
                        p.addLine(to: CGPoint(x: 126, y: 40))
                    }
                    .stroke(w6Phosphor, style: StrokeStyle(lineWidth: 1.8, lineCap: .round))
                    .frame(width: 176, height: 176)

                    // Track number callouts
                    Text("#9").font(.system(size: 10, weight: .black, design: .monospaced)).foregroundColor(w6Gold).offset(x: -44, y: -50)
                    Text("#4").font(.system(size: 10, weight: .black, design: .monospaced)).foregroundColor(w6Cyan).offset(x: -56, y: -4)
                    Text("#7").font(.system(size: 10, weight: .black, design: .monospaced)).foregroundColor(w6Amber).offset(x: 56, y: 20)
                    Text("#2").font(.system(size: 10, weight: .black, design: .monospaced)).foregroundColor(w6Phosphor).offset(x: 24, y: -48)
                } else {
                    Text(store.L("DARK CHAMBER", "云室未通电"))
                        .font(.system(size: 10, weight: .black, design: .monospaced))
                        .foregroundColor(.white.opacity(0.35))
                }
            }
            .frame(height: 180)

            // 4 Interactive Track Species Taggers
            VStack(spacing: 5) {
                ForEach(tracks, id: \.idx) { tr in
                    let tagVal = tags[tr.idx]
                    let tagName: String = {
                        switch tagVal {
                        case 1: return store.L("Alpha (α)", "α粒子")
                        case 2: return store.L("Proton (p⁺)", "质子 p⁺")
                        case 3: return store.L("Beta⁻ (e⁻)", "β⁻ 电子")
                        case 4: return store.L("Gamma (γ)", "γ 射线")
                        default: return store.L("Tap to Tag", "点击标注")
                        }
                    }()
                    Button {
                        store.r53CycleTrackTag(tr.idx)
                    } label: {
                        HStack(spacing: 8) {
                            Text(tr.num)
                                .font(.system(size: 12, weight: .black, design: .monospaced))
                                .foregroundColor(.black)
                                .frame(width: 30, height: 24)
                                .background(tr.tint)
                                .clipShape(RoundedRectangle(cornerRadius: 5))
                            Text(store.L(tr.descEN, tr.descZH))
                                .font(.system(size: 10, weight: .bold))
                                .foregroundColor(.white.opacity(0.88))
                                .lineLimit(1)
                                .minimumScaleFactor(0.8)
                            Spacer()
                            Text(tagName)
                                .font(.system(size: 10, weight: .black, design: .monospaced))
                                .foregroundColor(tagVal == 0 ? .white.opacity(0.55) : (classified ? w6Phosphor : w6Gold))
                                .padding(.horizontal, 8)
                                .padding(.vertical, 4)
                                .background(tagVal == 0 ? Color.white.opacity(0.08) : tr.tint.opacity(0.22))
                                .overlay(RoundedRectangle(cornerRadius: 6).stroke(tagVal == 0 ? Color.white.opacity(0.2) : tr.tint, lineWidth: 1))
                                .clipShape(RoundedRectangle(cornerRadius: 6))
                        }
                        .padding(.horizontal, 8)
                        .padding(.vertical, 5)
                        .background(Color.white.opacity(0.05))
                        .clipShape(RoundedRectangle(cornerRadius: 8))
                    }
                }
            }

            if classified {
                Text("✓ \(store.L("ALL 4 TRACKS CLASSIFIED — CROSS-REFERENCE GEIGER LOG FOR LEAD SAFE!", "四条粒子轨迹已全部归类 — 对照盖革屏蔽顺序输入铅柜密码！"))")
                    .font(.system(size: 9.5, weight: .black, design: .monospaced))
                    .foregroundColor(w6Phosphor)
                    .multilineTextAlignment(.center)
            }

            secondaryButton(store.L("Close", "关闭")) { store.closeOverlay() }
        }
    }

    // =========================================================================
    // MARK: - ROOM 54: PERMAFROST SEED CRYO-VAULT (3 Modals)
    // =========================================================================

    // MARK: - W6.17 Room 54: Cryo-Thermostat Celsius-to-Kelvin Calibration
    var r54ThermostatModal: some View {
        let dials: [Int] = (0..<3).map { i in i < store.r54KelvinDials.count ? store.r54KelvinDials[i] : 273 }
        let opened = store.flags.contains("r54_thermo_open") || dials == [255, 270, 312]

        let chambers: [(idx: Int, titleEN: String, titleZH: String, ruleEN: String, ruleZH: String)] = [
            (0, "Ch.1 · Seed Bay", "1号 · 种子库", "18 °C below freezing", "冰点以下 18 °C"),
            (1, "Ch.2 · Buffer Lock", "2号 · 缓冲气闸", "15 °C warmer than Seed", "比种子库高 15 °C"),
            (2, "Ch.3 · De-Icer Coil", "3号 · 除霜盘管", "39 °C above freezing", "冰点以上 39 °C")
        ]

        return modalCard(title: "❄️ \(store.L("Arctic Cryo-Thermostat (Kelvin)", "北极种子库开尔文温控仪"))", maxWidth: 480) {
            // Cryo-Bench Kelvin Preservation Protocol Plaque
            VStack(spacing: 3) {
                Text("SVALBARD CRYO-BENCH PROTOCOL · INTEGER KELVIN STANDARD")
                    .font(.system(size: 9, weight: .black, design: .monospaced))
                    .foregroundColor(w6Cyan)
                Text(store.L(
                    "K = °C + 273  (Water Freezing Point = 0 °C = 273 K)",
                    "换算标准：K = °C + 273（水冰点 0 °C = 273 K）"
                ))
                .font(.system(size: 11, weight: .black, design: .monospaced))
                .foregroundColor(w6Gold)
                Text(store.L(
                    "Calibrate all three cryogenic chambers simultaneously to unlock the thermal probe compartment.",
                    "同时精确校准三组低温舱开尔文温控旋钮，以解锁除霜热芯暗格。"
                ))
                .font(.system(size: 9.5))
                .foregroundColor(.white.opacity(0.76))
                .multilineTextAlignment(.center)
            }
            .frame(maxWidth: .infinity)
            .padding(9)
            .background(w6SteelBg)
            .overlay(RoundedRectangle(cornerRadius: 10).stroke(opened ? Color.green : w6Cyan.opacity(0.55), lineWidth: 1.3))
            .clipShape(RoundedRectangle(cornerRadius: 10))

            // 3 Interactive Kelvin Steppers
            HStack(spacing: 8) {
                ForEach(chambers, id: \.idx) { ch in
                    let val = dials[ch.idx]
                    VStack(spacing: 5) {
                        Text(store.L(ch.titleEN, ch.titleZH))
                            .font(.system(size: 9.5, weight: .black))
                            .foregroundColor(w6Cyan)
                            .multilineTextAlignment(.center)
                            .lineLimit(1)
                            .minimumScaleFactor(0.8)

                        Text(store.L(ch.ruleEN, ch.ruleZH))
                            .font(.system(size: 8.5, weight: .bold))
                            .foregroundColor(.white.opacity(0.74))
                            .multilineTextAlignment(.center)
                            .frame(minHeight: 24)

                        Text("\(val) K")
                            .font(.system(size: 21, weight: .black, design: .monospaced))
                            .foregroundColor(opened ? w6Phosphor : w6Cyan)
                            .frame(maxWidth: .infinity)
                            .padding(.vertical, 8)
                            .background(Color.black.opacity(0.65))
                            .overlay(RoundedRectangle(cornerRadius: 8).stroke(opened ? Color.green : w6Cyan.opacity(0.55), lineWidth: 1.2))
                            .clipShape(RoundedRectangle(cornerRadius: 8))

                        HStack(spacing: 3) {
                            w6StepBtn("+10") { store.r54StepKelvin(index: ch.idx, delta: 10) }
                            w6StepBtn("+1") { store.r54StepKelvin(index: ch.idx, delta: 1) }
                        }
                        HStack(spacing: 3) {
                            w6StepBtn("−10") { store.r54StepKelvin(index: ch.idx, delta: -10) }
                            w6StepBtn("−1") { store.r54StepKelvin(index: ch.idx, delta: -1) }
                        }
                    }
                    .frame(maxWidth: .infinity)
                    .padding(7)
                    .background(Color.white.opacity(0.05))
                    .overlay(RoundedRectangle(cornerRadius: 10).stroke(opened ? Color.green.opacity(0.7) : Color.white.opacity(0.15), lineWidth: 1.1))
                    .clipShape(RoundedRectangle(cornerRadius: 10))
                }
            }

            if opened {
                Text("✓ \(store.L("THERMOSTAT COMPARTMENT UNLOCKED — COLLECT THERMAL DE-ICER CARTRIDGE!", "温控舱暗格已弹开 — 快取走电热除霜芯！"))")
                    .font(.system(size: 10, weight: .black, design: .monospaced))
                    .foregroundColor(w6Phosphor)
                    .multilineTextAlignment(.center)
            }

            secondaryButton(store.L("Close", "关闭")) { store.closeOverlay() }
        }
    }

    // MARK: - W6.18 Room 54: Thermal De-Icer Cartridge + 24V Cryo Lithium Battery Combine
    var inspectDeicerModal: some View {
        let isBuilt = store.flags.contains("r54_deicer_built") || store.inv.contains("poweredDeicer")
        let holdingCompanion = store.selectedItem == "batteryPack" || store.selectedItem == "heatCartridge"

        return w6CombineCard(
            title: "🔥 \(store.L("Thermal De-Icer Cartridge", "电热除霜芯"))",
            baseAsset: "prop_heat_cartridge",
            combinedAsset: "prop_powered_deicer",
            baseSymbol: "flame.fill",
            combinedSymbol: "battery.100",
            isCombined: isBuilt,
            holdingCompanion: holdingCompanion,
            stampLine: store.L("SVALBARD PERMAFROST · 24V HEATER BUS", "斯瓦尔巴永冻库 · 24V 除霜供电模块"),
            statusReadyEN: "24V LITHIUM PACK LOCKED — POWERED DE-ICER READY FOR DOOR JUNCTION",
            statusReadyZH: "24V耐寒锂电池已接通 — 通电除霜装置就绪，可安装至门框除霜接线箱",
            statusPendingEN: "Unpowered nichrome heating cartridge — needs 24V Cryo Lithium Battery",
            statusPendingZH: "电热除霜芯无电源 — 需插入 24V 耐寒锂电池组供电",
            hintHoldingEN: "✋ Holding 24V Cryo Lithium Battery — tap above to lock it into the terminal socket!",
            hintHoldingZH: "✋ 已拿起 24V 耐寒锂电池组 — 点击上方除霜芯接线座锁紧供电！",
            hintNeedEN: "Select 24V Cryo Lithium Battery (or Thermal De-Icer Cartridge) from the toolbox first, then tap above.",
            hintNeedZH: "请先从右侧工具箱选中「24V耐寒锂电池组」（或电热除霜芯），再点击上方装配。",
            buttonEN: "Connect 24V Battery",
            buttonZH: "接入 24V 锂电池",
            onCombine: { store.handleAction("r54_combineDeicer") }
        )
    }

    // MARK: - W6.19 Room 54: 4x4 Orthogonal-Quadrant Latin Square Seed Drawer Grid
    var r54SeedGridModal: some View {
        let grid: [Int] = (0..<16).map { i in i < store.r54SeedGrid.count ? store.r54SeedGrid[i] : 0 }
        let fixedIndices: Set<Int> = [0, 3, 4, 6, 10, 13]
        let solved = store.flags.contains("r54_grid_open") || grid == [1, 3, 2, 4, 2, 4, 1, 3, 3, 1, 4, 2, 4, 2, 3, 1]

        return modalCard(title: "🌾 \(store.L("4×4 Heritage Seed Drawer Grid", "4×4 古谷物标本抽屉阵"))", maxWidth: 455) {
            // Rule & Legend Header
            VStack(spacing: 5) {
                Text(store.L(
                    "Place Wheat (W), Rye (R), Barley (B), and Oats (O) ONCE in every row, every column, AND every bold 2×2 quadrant.",
                    "将小麦 (W)、黑麦 (R)、大麦 (B)、燕麦 (O) 填入抽屉，确保每行、每列及每个粗框 2×2 象限内各仅出现一次。"
                ))
                .font(.system(size: 10, weight: .bold))
                .foregroundColor(.white.opacity(0.88))
                .multilineTextAlignment(.center)

                HStack(spacing: 6) {
                    w6GrainLegendChip(code: "W", nameEN: "Wheat", nameZH: "小麦", color: w6Gold)
                    w6GrainLegendChip(code: "R", nameEN: "Rye", nameZH: "黑麦", color: w6Crimson)
                    w6GrainLegendChip(code: "B", nameEN: "Barley", nameZH: "大麦", color: w6Cyan)
                    w6GrainLegendChip(code: "O", nameEN: "Oats", nameZH: "燕麦", color: w6Phosphor)
                }
            }
            .padding(8)
            .background(w6SteelBg)
            .overlay(RoundedRectangle(cornerRadius: 9).stroke(solved ? Color.green : w6Cyan.opacity(0.45), lineWidth: 1.2))
            .clipShape(RoundedRectangle(cornerRadius: 9))

            // 2x2 Outer Grid of 2x2 Bold-Bordered Quadrants
            VStack(spacing: 6) {
                HStack(spacing: 6) {
                    w6SeedQuadrantBox(indices: [0, 1, 4, 5], grid: grid, fixed: fixedIndices, solved: solved)
                    w6SeedQuadrantBox(indices: [2, 3, 6, 7], grid: grid, fixed: fixedIndices, solved: solved)
                }
                HStack(spacing: 6) {
                    w6SeedQuadrantBox(indices: [8, 9, 12, 13], grid: grid, fixed: fixedIndices, solved: solved)
                    w6SeedQuadrantBox(indices: [10, 11, 14, 15], grid: grid, fixed: fixedIndices, solved: solved)
                }
            }
            .padding(7)
            .background(Color(red: 0.08, green: 0.11, blue: 0.14))
            .overlay(RoundedRectangle(cornerRadius: 11).stroke(solved ? Color.green : Color.white.opacity(0.28), lineWidth: 1.6))
            .clipShape(RoundedRectangle(cornerRadius: 11))

            Text(
                solved
                    ? "✓ \(store.L("LATIN-QUADRANT DRAWER MATRIX VERIFIED — CRYO-OVERRIDE KEYCARD RELEASED!", "四象限拉丁方阵验证通过 — 低温库门禁卡已弹出！"))"
                    : store.L("Bolted cells (🔒) are fixed specimen bays. Tap any unlocked aluminum drawer to cycle W → R → B → O.", "带锁标记 (🔒) 为螺栓固定的原生样本槽，点击其余铝制抽屉循环切换 W → R → B → O。")
            )
            .font(.system(size: 10, weight: solved ? .black : .regular))
            .foregroundColor(solved ? w6Phosphor : .white.opacity(0.72))
            .multilineTextAlignment(.center)

            secondaryButton(store.L("Close", "关闭")) { store.closeOverlay() }
        }
    }

    private func w6GrainLegendChip(code: String, nameEN: String, nameZH: String, color: Color) -> some View {
        HStack(spacing: 3) {
            Text(code)
                .font(.system(size: 10, weight: .black, design: .monospaced))
                .foregroundColor(.black)
                .frame(width: 17, height: 17)
                .background(color)
                .clipShape(RoundedRectangle(cornerRadius: 4))
            Text(store.L(nameEN, nameZH))
                .font(.system(size: 9, weight: .bold))
                .foregroundColor(.white.opacity(0.85))
        }
        .frame(maxWidth: .infinity)
        .padding(.vertical, 4)
        .background(Color.white.opacity(0.05))
        .clipShape(RoundedRectangle(cornerRadius: 6))
    }

    private func w6SeedQuadrantBox(indices: [Int], grid: [Int], fixed: Set<Int>, solved: Bool) -> some View {
        VStack(spacing: 4) {
            HStack(spacing: 4) {
                w6SeedCellButton(idx: indices[0], val: grid[indices[0]], isFixed: fixed.contains(indices[0]), solved: solved)
                w6SeedCellButton(idx: indices[1], val: grid[indices[1]], isFixed: fixed.contains(indices[1]), solved: solved)
            }
            HStack(spacing: 4) {
                w6SeedCellButton(idx: indices[2], val: grid[indices[2]], isFixed: fixed.contains(indices[2]), solved: solved)
                w6SeedCellButton(idx: indices[3], val: grid[indices[3]], isFixed: fixed.contains(indices[3]), solved: solved)
            }
        }
        .padding(5)
        .background(Color.white.opacity(0.04))
        .overlay(RoundedRectangle(cornerRadius: 8).stroke(solved ? Color.green.opacity(0.85) : w6Cyan.opacity(0.65), lineWidth: 1.8))
        .clipShape(RoundedRectangle(cornerRadius: 8))
    }

    private func w6SeedCellButton(idx: Int, val: Int, isFixed: Bool, solved: Bool) -> some View {
        let letter: String = {
            switch val {
            case 1: return "W"
            case 2: return "R"
            case 3: return "B"
            case 4: return "O"
            default: return "·"
            }
        }()
        let tint: Color = {
            switch val {
            case 1: return w6Gold
            case 2: return w6Crimson
            case 3: return w6Cyan
            case 4: return w6Phosphor
            default: return Color.white.opacity(0.35)
            }
        }()

        return Button {
            if !isFixed {
                store.r54CycleSeedCell(idx)
            }
        } label: {
            ZStack(alignment: .topTrailing) {
                RoundedRectangle(cornerRadius: 6)
                    .fill(
                        isFixed
                            ? tint.opacity(0.28)
                            : (val == 0 ? Color.black.opacity(0.45) : tint.opacity(0.18))
                    )
                    .overlay(
                        RoundedRectangle(cornerRadius: 6)
                            .stroke(
                                solved ? Color.green : (isFixed ? tint : (val == 0 ? Color.white.opacity(0.2) : tint.opacity(0.75))),
                                lineWidth: isFixed ? 1.6 : 1.1
                            )
                    )
                    .frame(height: 46)

                Text(letter)
                    .font(.system(size: 20, weight: .black, design: .monospaced))
                    .foregroundColor(val == 0 ? .white.opacity(0.3) : tint)
                    .frame(maxWidth: .infinity, maxHeight: .infinity)

                if isFixed {
                    Image(systemName: "lock.fill")
                        .font(.system(size: 8))
                        .foregroundColor(.white.opacity(0.65))
                        .padding(4)
                }
            }
            .frame(maxWidth: .infinity)
        }
        .disabled(isFixed)
    }

    // =========================================================================
    // MARK: - ROOM 55: THE RAIN-SLICKED CASEFILE (3 Modals)
    // =========================================================================

    // MARK: - W6.20 Room 55: Indented Legal Notepad + 4B Drafting Charcoal Pencil Combine
    var inspectNotepadModal: some View {
        let isRubbed = store.flags.contains("r55_memo_rubbed") || store.inv.contains("revealedMemo")
        let holdingCompanion = store.selectedItem == "charcoalPencil" || store.selectedItem == "indentedPad"
        let asset = isRubbed ? "prop_revealed_memo" : "prop_indented_pad"
        let sym = isRubbed ? "pencil.tip" : "doc.text.fill"

        return modalCard(title: "📝 \(store.L("Indented Legal Notepad", "压痕黄色便签纸"))", maxWidth: 425) {
            ZStack {
                RoundedRectangle(cornerRadius: 14)
                    .fill(
                        LinearGradient(
                            colors: [Color(red: 0.16, green: 0.13, blue: 0.09), Color(red: 0.09, green: 0.08, blue: 0.06)],
                            startPoint: .topLeading,
                            endPoint: .bottomTrailing
                        )
                    )
                    .overlay(
                        RoundedRectangle(cornerRadius: 14)
                            .stroke(
                                isRubbed ? Color.green.opacity(0.75) : (holdingCompanion ? w6Gold : w6Brass.opacity(0.38)),
                                lineWidth: holdingCompanion && !isRubbed ? 2.2 : 1.3
                            )
                    )

                VStack(spacing: 8) {
                    Text(store.L("1947 LA NOIR · FORENSIC CARBON IMPRESSION", "1947 洛杉矶侦探事务所 · 炭笔压痕显影"))
                        .font(.system(size: 9, weight: .black, design: .monospaced))
                        .foregroundColor(w6Gold)
                        .padding(.horizontal, 9)
                        .padding(.vertical, 3)
                        .background(Color.black.opacity(0.45))
                        .clipShape(Capsule())

                    if UIImage(named: asset) != nil {
                        Image(asset)
                            .resizable()
                            .aspectRatio(contentMode: .fit)
                            .frame(width: 96, height: 96)
                    } else {
                        Image(systemName: sym)
                            .font(.system(size: 46))
                            .foregroundColor(isRubbed ? w6Phosphor : w6Gold)
                            .frame(height: 82)
                    }

                    if isRubbed {
                        VStack(spacing: 4) {
                            Text("“SLAT ANGLE = 45° — READ ONLY AMBER LIT BANDS TOP TO BOTTOM — SKIP RED-PINNED DECOYS”")
                                .font(.system(size: 10.5, weight: .black, design: .monospaced))
                                .foregroundColor(Color(red: 0.18, green: 0.13, blue: 0.08))
                                .multilineTextAlignment(.center)
                            Text(store.L(
                                "Forensic graphite lifted the vanished detective's blind-alignment note!",
                                "软炭铅笔侧涂显影：「百叶窗倾角 = 45° — 仅自上而下读取琥珀霓虹光带数字 — 跳过红图钉干扰项」"
                            ))
                            .font(.system(size: 9.5, weight: .bold))
                            .foregroundColor(Color(red: 0.36, green: 0.22, blue: 0.10))
                            .multilineTextAlignment(.center)
                        }
                        .padding(9)
                        .background(w6ParchmentGrad)
                        .overlay(RoundedRectangle(cornerRadius: 8).stroke(w6Amber, lineWidth: 1.4))
                        .clipShape(RoundedRectangle(cornerRadius: 8))
                    } else {
                        Text(store.L(
                            "Blank yellow legal sheet bearing deep stylus indentations — rub sideways with soft 4B charcoal.",
                            "空白黄色便签纸上留有上一页的深刻笔迹压痕 — 需用 4B 软炭铅笔侧涂显影。"
                        ))
                        .font(.system(size: 11, weight: .bold))
                        .foregroundColor(.white.opacity(0.84))
                        .multilineTextAlignment(.center)
                    }
                }
                .padding(14)
            }
            .onTapGesture { store.handleAction("r55_combineMemo") }

            Text(
                isRubbed
                    ? store.L("✓ Shaded Carbon-Impression Memo stored in your toolbox. Go align the metal venetian blinds!", "✓ 显影炭笔压痕便条已收入工具箱。现在去调节金属百叶窗倾角！")
                    : (holdingCompanion
                        ? store.L("✋ Holding 4B Drafting Charcoal Pencil — tap the notepad above to shade the impression!", "✋ 已拿起 4B 软炭绘图铅笔 — 点击上方压痕便签纸涂抹显影！")
                        : store.L("Select 4B Drafting Charcoal Pencil (or Indented Legal Notepad) from the toolbox first, then tap above.", "请先从右侧工具箱选中「4B软炭绘图铅笔」（或压痕便签纸），再点击上方显影。"))
            )
            .font(.system(size: 11.5, weight: holdingCompanion && !isRubbed ? .bold : .regular))
            .foregroundColor(holdingCompanion && !isRubbed ? w6Gold : .white.opacity(0.75))
            .multilineTextAlignment(.center)

            HStack(spacing: 10) {
                if !isRubbed {
                    primaryButton(store.L("Shade with Charcoal", "炭笔侧涂显影")) { store.handleAction("r55_combineMemo") }
                }
                secondaryButton(store.L("Close", "关闭")) { store.closeOverlay() }
            }
        }
    }

    // MARK: - W6.21 Room 55: Metal Venetian Blinds Cleat & Slat Tilt Control
    var r55BlindsControlModal: some View {
        let unhooked = store.flags.contains("r55_cord_unhooked")
        let aligned = store.flags.contains("r55_blinds_aligned")
        let angle = max(0, min(90, store.r55SlatAngle))
        let amberGlow = aligned ? 0.65 : (angle == 0 ? 0.04 : 0.24)

        return modalCard(title: "🪟 \(store.L("Venetian Blinds Cleat & Tilt Dial", "金属百叶窗拉绳扣与倾角旋杆"))", maxWidth: 455) {
            // Visual Venetian Slats Over Amber Neon Streetlamp
            ZStack {
                RoundedRectangle(cornerRadius: 12)
                    .fill(
                        LinearGradient(
                            colors: [
                                Color(red: 0.96, green: 0.56, blue: 0.14).opacity(amberGlow),
                                Color(red: 0.08, green: 0.07, blue: 0.06)
                            ],
                            startPoint: .top,
                            endPoint: .bottom
                        )
                    )
                    .overlay(RoundedRectangle(cornerRadius: 12).stroke(aligned ? w6Amber : w6Brass.opacity(0.45), lineWidth: 1.5))

                VStack(spacing: 11) {
                    ForEach(0..<6, id: \.self) { _ in
                        RoundedRectangle(cornerRadius: 2)
                            .fill(Color(red: 0.62, green: 0.64, blue: 0.66))
                            .frame(height: max(3, 12 - CGFloat(angle) * 0.08))
                            .overlay(
                                RoundedRectangle(cornerRadius: 2)
                                    .stroke(aligned ? w6Amber.opacity(0.85) : Color.black.opacity(0.5), lineWidth: 0.8)
                            )
                            .shadow(color: aligned ? w6Amber.opacity(0.5) : .clear, radius: 5)
                    }
                }
                .padding(.horizontal, 26)
                .padding(.vertical, 14)

                VStack {
                    HStack {
                        Text(unhooked ? store.L("CORD CLEAT: UNHOOKED ✓", "拉绳扣：已解开 ✓") : store.L("CORD CLEAT: HOOKED 🔒", "拉绳扣：已锁死 🔒"))
                            .font(.system(size: 9, weight: .black, design: .monospaced))
                            .foregroundColor(unhooked ? w6Phosphor : w6Crimson)
                            .padding(.horizontal, 7)
                            .padding(.vertical, 3)
                            .background(Color.black.opacity(0.7))
                            .clipShape(Capsule())
                        Spacer()
                        Text("\(angle)°")
                            .font(.system(size: 16, weight: .black, design: .monospaced))
                            .foregroundColor(aligned ? w6Amber : .white)
                            .padding(.horizontal, 9)
                            .padding(.vertical, 3)
                            .background(Color.black.opacity(0.75))
                            .clipShape(Capsule())
                    }
                    Spacer()
                }
                .padding(10)
            }
            .frame(height: 158)

            // Step 1: Brass Cord Cleat
            if !unhooked {
                w6WarnBanner(
                    "Step 1: The brass lift cord is tied tight around the wall cleat, locking the tilt rod. Unhook it first!",
                    "第一步：黄铜拉绳死死缠在墙面挂扣上，锁住了百叶倾角旋杆。请先解开拉绳扣！"
                )
                primaryButton(store.L("Step 1: Unhook Brass Cord Cleat", "第一步：解开黄铜拉绳扣")) {
                    store.r55UnhookCord()
                }
            } else {
                // Step 2: Venetian Slat Tilt Dial (0..90 deg step 15)
                VStack(spacing: 6) {
                    Text(store.L("STEP 2 · TILT VENETIAN SLATS (0° – 90°, STEP 15°)", "第二步 · 旋转百叶窗倾角（0° – 90°，步进 15°）"))
                        .font(.system(size: 9.5, weight: .black, design: .monospaced))
                        .foregroundColor(aligned ? w6Amber : w6Gold)

                    HStack(spacing: 10) {
                        w6StepBtn("◀ −15°") { store.r55StepSlatAngle(-15) }
                        Text("\(angle)°")
                            .font(.system(size: 20, weight: .black, design: .monospaced))
                            .foregroundColor(aligned ? w6Phosphor : w6Amber)
                            .frame(width: 72)
                        w6StepBtn("+15° ▶") { store.r55StepSlatAngle(15) }
                    }
                }
                .padding(9)
                .background(Color.white.opacity(0.05))
                .overlay(RoundedRectangle(cornerRadius: 10).stroke(aligned ? w6Amber : Color.white.opacity(0.16), lineWidth: 1.2))
                .clipShape(RoundedRectangle(cornerRadius: 10))
            }

            if aligned {
                Text("✓ \(store.L("45° AMBER NEON BARS ALIGNED ACROSS CORK CASEBOARD — INSPECT THE BOARD!", "45° 琥珀霓虹光带已精准投射到软木案情板 — 快去查看案情板！"))")
                    .font(.system(size: 10, weight: .black, design: .monospaced))
                    .foregroundColor(w6Amber)
                    .multilineTextAlignment(.center)
            }

            secondaryButton(store.L("Close", "关闭")) { store.closeOverlay() }
        }
    }

    // MARK: - W6.22 Room 55: Noir Detective Cork Caseboard, 5 Exhibits & 4 Sworn Affidavits
    var r55CaseBoardModal: some View {
        let blindsAligned = store.flags.contains("r55_blinds_aligned")
        let drawerOpen = store.flags.contains("r55_drawer_open")

        let exhibits: [(id: String, titleEN: String, titleZH: String, bodyEN: String, bodyZH: String)] = [
            ("#2", "Ferry Manifest", "渡轮班次表", "Only ferry departs Dock 4 at 9:45 PM, arrives Midtown 10:05 PM.", "唯一一班渡轮 9:45 PM 离开 4 号码头，10:05 PM 抵达中城。"),
            ("#7", "Drawbridge Log", "开合桥日志", "Bridge RAISED / impassable continuously from 9:50 PM to 10:25 PM.", "开合桥在 9:50 PM – 10:25 PM 期间全程升起，禁止一切车辆通行。"),
            ("#5", "Switchboard Slip", "总机通话单", "Dock 4 payphone placed a call to Midtown Hotel from 10:02 to 10:07 PM.", "4 号码头公用电话于 10:02 – 10:07 PM 致电中城酒店。"),
            ("#3", "Weather Report", "气象台报告", "Citywide rainfall began strictly at 10:10 PM (dry prior to 10:10).", "全市降雨严格始于 10:10 PM（此前路面全干）。"),
            ("#6", "Hotel Register", "酒店登记簿", "Arthur checked in at 9:30 PM & remained in lobby all evening.", "亚瑟于 9:30 PM 办理入住，整晚未离开酒店大堂。")
        ]

        let affidavits: [(whoEN: String, whoZH: String, bodyEN: String, bodyZH: String)] = [
            ("Victor (#1)", "维克托（#1）", "Took the 9:45 PM ferry and reached Midtown Hotel dry at 10:08 PM.", "乘 9:45 PM 渡轮离开码头，10:08 PM 干爽抵达中城酒店。"),
            ("Clara (#4)", "克拉拉（#4）", "Stayed in Midtown Hotel from 9:55 PM and answered the 10:02–10:07 PM call.", "自 9:55 PM 起留在中城酒店，并于 10:02–10:07 PM 接听来电。"),
            ("Arthur (#8)", "亚瑟（#8）", "Sat in the Midtown Hotel lobby continuously from 9:30 PM.", "自 9:30 PM 起一直坐在中城酒店大堂。"),
            ("Hugo (#9)", "雨果（#9）", "Claims he drove across the Drawbridge out of Dock 4 at 10:05 PM right after rain started at 10:00 PM and reached Midtown at 10:12 PM.", "声称 10:00 PM 下雨后，自己于 10:05 PM 驾车通过开合桥离开 4 号码头，10:12 PM 抵达中城。")
        ]

        return modalCard(title: "📌 \(store.L("Detective Caseboard & Evidence Wall", "侦探软木案情板与证物档案"))", maxWidth: 490) {
            ScrollView(.vertical, showsIndicators: false) {
                VStack(spacing: 10) {
                    // Section 1: Amber Neon Venetian-Blind Projection Strip
                    VStack(spacing: 6) {
                        HStack {
                            Text(blindsAligned ? "★ \(store.L("AMBER NEON BLIND STRIPS (TOP → BOTTOM)", "琥珀霓虹光带显影（自上而下）"))" : store.L("DIM CORKBOARD PIN STRIP", "昏暗软木板数字区"))
                                .font(.system(size: 9.5, weight: .black, design: .monospaced))
                                .foregroundColor(blindsAligned ? w6Amber : .white.opacity(0.6))
                            Spacer()
                            Text(blindsAligned ? "45° LIT" : store.L("UNLIT", "未对齐"))
                                .font(.system(size: 9, weight: .black, design: .monospaced))
                                .foregroundColor(blindsAligned ? w6Phosphor : w6Crimson)
                        }

                        if !blindsAligned {
                            Text(store.L(
                                "Six digits (4, 8, 3, 9, 1, 6) are pinned in shadow — align the metal venetian blinds to project amber neon strips across the board!",
                                "阴影中钉着六枚数字标签（4、8、3、9、1、6）— 先调节百叶窗将琥珀霓虹光带投射到软木板上！"
                            ))
                            .font(.system(size: 10))
                            .foregroundColor(.white.opacity(0.72))
                            .multilineTextAlignment(.center)
                            .padding(.vertical, 6)
                        } else {
                            // 4 Top-to-Bottom Amber Lit Bands with Red-Pinned Decoys 4 & 9 clearly distinguished
                            VStack(spacing: 4) {
                                w6NoirBandRow(bandNum: 1, amberDigit: "8", decoyDigit: "4")
                                w6NoirBandRow(bandNum: 2, amberDigit: "3", decoyDigit: nil)
                                w6NoirBandRow(bandNum: 3, amberDigit: "1", decoyDigit: "9")
                                w6NoirBandRow(bandNum: 4, amberDigit: "6", decoyDigit: nil)
                            }
                            Text(store.L(
                                "Memo rule: Read ONLY amber-lit bands top-to-bottom; skip red-pinned decoys (🔴).",
                                "压痕便条规则：仅自上而下读取琥珀光带内的数字，跳过红色图钉干扰项（🔴）。"
                            ))
                            .font(.system(size: 9, weight: .bold))
                            .foregroundColor(w6Amber)
                        }
                    }
                    .padding(9)
                    .background(blindsAligned ? Color(red: 0.16, green: 0.10, blue: 0.04) : Color.black.opacity(0.45))
                    .overlay(RoundedRectangle(cornerRadius: 10).stroke(blindsAligned ? w6Amber : Color.white.opacity(0.16), lineWidth: 1.3))
                    .clipShape(RoundedRectangle(cornerRadius: 10))

                    // Section 2: 5 Hard Evidence Exhibits
                    VStack(alignment: .leading, spacing: 5) {
                        Text(store.L("HARD EVIDENCE EXHIBITS · DOCK 4 HEIST WINDOW (10:00–10:15 PM)", "铁证证物一览 · 4号码头失窃窗口（10:00–10:15 PM）"))
                            .font(.system(size: 9.5, weight: .black, design: .monospaced))
                            .foregroundColor(w6Gold)

                        ForEach(exhibits, id: \.id) { ex in
                            HStack(alignment: .top, spacing: 7) {
                                Text(ex.id)
                                    .font(.system(size: 10, weight: .black, design: .monospaced))
                                    .foregroundColor(.black)
                                    .frame(width: 28, height: 22)
                                    .background(w6Gold)
                                    .clipShape(RoundedRectangle(cornerRadius: 5))
                                VStack(alignment: .leading, spacing: 1) {
                                    Text(store.L(ex.titleEN, ex.titleZH))
                                        .font(.system(size: 10, weight: .black))
                                        .foregroundColor(w6Amber)
                                    Text(store.L(ex.bodyEN, ex.bodyZH))
                                        .font(.system(size: 9.5))
                                        .foregroundColor(.white.opacity(0.88))
                                        .fixedSize(horizontal: false, vertical: true)
                                }
                            }
                            .frame(maxWidth: .infinity, alignment: .leading)
                            .padding(6)
                            .background(Color.white.opacity(0.04))
                            .clipShape(RoundedRectangle(cornerRadius: 7))
                        }
                    }
                    .padding(9)
                    .background(w6SteelBg)
                    .overlay(RoundedRectangle(cornerRadius: 10).stroke(w6Brass.opacity(0.45), lineWidth: 1.2))
                    .clipShape(RoundedRectangle(cornerRadius: 10))

                    // Section 3: 4 Sworn Witness Affidavits & Strongbox Plaque (Revealed once r55_drawer_open)
                    VStack(alignment: .leading, spacing: 5) {
                        Text(store.L("SWORN WITNESS AFFIDAVITS & STRONGBOX PLAQUE", "四份宣誓证词与内嵌铁盒铭牌"))
                            .font(.system(size: 9.5, weight: .black, design: .monospaced))
                            .foregroundColor(drawerOpen ? w6Phosphor : .white.opacity(0.55))

                        if !drawerOpen {
                            Text(store.L(
                                "🔒 Locked inside the top oak dossier drawer — decode the 4-digit amber neon code on the corkboard to unlock the affidavits!",
                                "🔒 锁在橡木档案柜上层抽屉中 — 请先破解琥珀霓虹光带 4 位密码打开抽屉获取证人证词！"
                            ))
                            .font(.system(size: 10, weight: .bold))
                            .foregroundColor(w6Amber)
                            .padding(6)
                        } else {
                            ForEach(affidavits, id: \.whoEN) { af in
                                VStack(alignment: .leading, spacing: 2) {
                                    Text(store.L(af.whoEN, af.whoZH))
                                        .font(.system(size: 10, weight: .black, design: .monospaced))
                                        .foregroundColor(w6Cyan)
                                    Text(store.L(af.bodyEN, af.bodyZH))
                                        .font(.system(size: 9.5))
                                        .foregroundColor(.white.opacity(0.9))
                                        .fixedSize(horizontal: false, vertical: true)
                                }
                                .frame(maxWidth: .infinity, alignment: .leading)
                                .padding(6)
                                .background(Color.white.opacity(0.05))
                                .clipShape(RoundedRectangle(cornerRadius: 7))
                            }

                            VStack(spacing: 3) {
                                Text("STRONGBOX CODE RULE (4 DIGITS)")
                                    .font(.system(size: 9, weight: .black, design: .monospaced))
                                    .foregroundColor(Color(red: 0.45, green: 0.14, blue: 0.10))
                                Text(store.L(
                                    "Enter the 3 Exhibit Numbers that refute the lying witness in chronological order of their start times, followed by the Liar's Suspect Number.",
                                    "按事件起始时间先后顺序输入揭穿说谎者的 3 份证物编号，第 4 位接说谎嫌疑人的编号。"
                                ))
                                .font(.system(size: 9.5, weight: .black))
                                .foregroundColor(Color(red: 0.16, green: 0.12, blue: 0.08))
                                .multilineTextAlignment(.center)
                            }
                            .frame(maxWidth: .infinity)
                            .padding(8)
                            .background(w6ParchmentGrad)
                            .overlay(RoundedRectangle(cornerRadius: 8).stroke(w6Brass, lineWidth: 1.4))
                            .clipShape(RoundedRectangle(cornerRadius: 8))
                        }
                    }
                    .padding(9)
                    .background(Color(red: 0.09, green: 0.08, blue: 0.07))
                    .overlay(RoundedRectangle(cornerRadius: 10).stroke(drawerOpen ? Color.green.opacity(0.55) : Color.white.opacity(0.14), lineWidth: 1.2))
                    .clipShape(RoundedRectangle(cornerRadius: 10))
                }
            }
            .frame(maxHeight: 370)

            primaryButton(store.L("Step Back from Board", "离开案情板")) { store.closeOverlay() }
        }
    }

    private func w6NoirBandRow(bandNum: Int, amberDigit: String, decoyDigit: String?) -> some View {
        HStack(spacing: 8) {
            Text("B\(bandNum)")
                .font(.system(size: 9, weight: .black, design: .monospaced))
                .foregroundColor(w6Amber)
                .frame(width: 24)

            HStack(spacing: 12) {
                Text(amberDigit)
                    .font(.system(size: 16, weight: .black, design: .monospaced))
                    .foregroundColor(.black)
                    .frame(width: 30, height: 24)
                    .background(w6Amber)
                    .clipShape(RoundedRectangle(cornerRadius: 5))
                Text(store.L("AMBER NEON STRIP", "琥珀霓虹光带"))
                    .font(.system(size: 9, weight: .black, design: .monospaced))
                    .foregroundColor(w6Amber)
                Spacer()
                if let decoy = decoyDigit {
                    HStack(spacing: 4) {
                        Circle().fill(w6Crimson).frame(width: 7, height: 7)
                        Text(decoy)
                            .font(.system(size: 12, weight: .black, design: .monospaced))
                            .foregroundColor(w6Crimson)
                        Text(store.L("RED PIN", "红图钉"))
                            .font(.system(size: 8, weight: .bold))
                            .foregroundColor(w6Crimson.opacity(0.85))
                    }
                    .padding(.horizontal, 6)
                    .padding(.vertical, 3)
                    .background(Color.black.opacity(0.55))
                    .overlay(RoundedRectangle(cornerRadius: 5).stroke(w6Crimson.opacity(0.6), lineWidth: 1))
                    .clipShape(RoundedRectangle(cornerRadius: 5))
                }
            }
            .padding(.horizontal, 8)
            .padding(.vertical, 4)
            .background(w6Amber.opacity(0.16))
            .overlay(RoundedRectangle(cornerRadius: 6).stroke(w6Amber.opacity(0.65), lineWidth: 1))
            .clipShape(RoundedRectangle(cornerRadius: 6))
        }
    }

    // =========================================================================
    // MARK: - ROOM 56: STUDIO B CONTROL ROOM (3 Modals)
    // =========================================================================

    // MARK: - W6.23 Room 56: 8-Channel Walnut Mixing Console & VU Meter Bridge
    var r56MixingConsoleModal: some View {
        let channels: [(idx: Int, num: Int, nameEN: String, nameZH: String, isCarrier: Bool, db: Int)] = [
            (0, 1, "Drums", "鼓组", false, 4),
            (1, 2, "Bass", "贝斯", true, 3),
            (2, 3, "Guitar", "吉他", false, 5),
            (3, 4, "Synth", "合成器", true, 6),
            (4, 5, "Organ", "风琴", false, 3),
            (5, 6, "Vocal", "人声", true, 5),
            (6, 7, "Strings", "弦乐", true, 4),
            (7, 8, "Room Mic", "环境麦", false, 2)
        ]

        let soloStates: [Bool] = (0..<8).map { i in i < store.r56SoloCh.count ? store.r56SoloCh[i] : false }
        let soloedChannels = channels.filter { soloStates[$0.idx] }
        let hasNoiseSoloed = soloedChannels.contains { !$0.isCarrier }
        let carrierDbSum = soloedChannels.filter { $0.isCarrier }.reduce(0) { $0 + $1.db }
        let solved = store.flags.contains("r56_carriers_found") || soloStates == [false, true, false, true, false, true, true, false]

        return modalCard(title: "🎚️ \(store.L("Studio B 8-Channel Mixing Console", "B棚八通道模拟调音台"))", maxWidth: 495) {
            // Tape Deck Engineer Sheet Instructions
            VStack(spacing: 3) {
                Text("STUDIO B · 1974 ANALOG DESK · ENGINEER TRACK SHEET")
                    .font(.system(size: 9, weight: .black, design: .monospaced))
                    .foregroundColor(w6Amber)
                Text(store.L(
                    "Solo channels to read each bus tag (CARRIER vs NOISE) & peak VU gain. Rack Lock = 4 CARRIER channel numbers ascending. Compressor Trigger = sum of all 4 CARRIER dB gains.",
                    "按下 SOLO 查看各通道母线标签（CARRIER 载波 vs NOISE 噪声）与峰值电平。机架锁 = 4 路 CARRIER 通道号升序；压限触发阈值 = 4 路 CARRIER 增益之和 (+dB)。"
                ))
                .font(.system(size: 9.5, weight: .bold))
                .foregroundColor(.white.opacity(0.88))
                .multilineTextAlignment(.center)
            }
            .frame(maxWidth: .infinity)
            .padding(8)
            .background(Color(red: 0.14, green: 0.09, blue: 0.05))
            .overlay(RoundedRectangle(cornerRadius: 9).stroke(w6Copper.opacity(0.65), lineWidth: 1.2))
            .clipShape(RoundedRectangle(cornerRadius: 9))

            // 8 Interactive Walnut Console Channels (2 rows x 4 cols)
            LazyVGrid(columns: Array(repeating: GridItem(.flexible(), spacing: 6), count: 4), spacing: 7) {
                ForEach(channels, id: \.idx) { ch in
                    let isSolo = soloStates[ch.idx]
                    let vuFrac = CGFloat(ch.db) / 6.0

                    Button {
                        store.r56ToggleSolo(ch.idx)
                    } label: {
                        VStack(spacing: 4) {
                            HStack {
                                Text("Ch\(ch.num)")
                                    .font(.system(size: 10.5, weight: .black, design: .monospaced))
                                    .foregroundColor(w6Gold)
                                Spacer()
                                Text(isSolo ? "+\(ch.db)dB" : "—")
                                    .font(.system(size: 9.5, weight: .black, design: .monospaced))
                                    .foregroundColor(isSolo ? w6Amber : .white.opacity(0.35))
                            }

                            Text(store.L(ch.nameEN, ch.nameZH))
                                .font(.system(size: 9.5, weight: .bold))
                                .foregroundColor(.white.opacity(0.88))
                                .lineLimit(1)

                            // Amber VU Meter Bar
                            GeometryReader { geo in
                                ZStack(alignment: .leading) {
                                    RoundedRectangle(cornerRadius: 3)
                                        .fill(Color.black.opacity(0.65))
                                    if isSolo {
                                        RoundedRectangle(cornerRadius: 3)
                                            .fill(ch.isCarrier ? w6Phosphor : w6Crimson)
                                            .frame(width: max(6, geo.size.width * vuFrac))
                                    }
                                }
                            }
                            .frame(height: 8)

                            // Bus Tag Pill
                            Text(isSolo ? (ch.isCarrier ? "CARRIER" : "NOISE") : store.L("MUTED", "静音"))
                                .font(.system(size: 8.5, weight: .black, design: .monospaced))
                                .foregroundColor(
                                    !isSolo ? .white.opacity(0.4) : (ch.isCarrier ? .black : .white)
                                )
                                .frame(maxWidth: .infinity)
                                .padding(.vertical, 3)
                                .background(
                                    !isSolo ? Color.white.opacity(0.06) : (ch.isCarrier ? w6Phosphor : w6Crimson)
                                )
                                .clipShape(RoundedRectangle(cornerRadius: 4))

                            Text(isSolo ? "● SOLO ON" : "○ SOLO")
                                .font(.system(size: 8.5, weight: .black, design: .monospaced))
                                .foregroundColor(isSolo ? w6Amber : .white.opacity(0.55))
                        }
                        .padding(7)
                        .background(isSolo ? Color(red: 0.20, green: 0.13, blue: 0.08) : Color.white.opacity(0.04))
                        .overlay(
                            RoundedRectangle(cornerRadius: 9)
                                .stroke(
                                    isSolo ? (ch.isCarrier ? w6Phosphor : w6Crimson) : w6Copper.opacity(0.35),
                                    lineWidth: isSolo ? 1.6 : 1
                                )
                        )
                        .clipShape(RoundedRectangle(cornerRadius: 9))
                    }
                }
            }

            // Live Master Bus Telemetry Strip
            HStack {
                VStack(alignment: .leading, spacing: 2) {
                    Text(store.L("SOLOED BUS CHANNELS", "当前独奏通道"))
                        .font(.system(size: 8.5, weight: .bold, design: .monospaced))
                        .foregroundColor(.white.opacity(0.6))
                    let chList = soloedChannels.map { "\($0.num)" }.joined(separator: " · ")
                    Text(chList.isEmpty ? "—" : "Ch \(chList)")
                        .font(.system(size: 12, weight: .black, design: .monospaced))
                        .foregroundColor(solved ? w6Phosphor : (hasNoiseSoloed ? w6Crimson : w6Gold))
                }
                Spacer()
                VStack(alignment: .trailing, spacing: 2) {
                    Text(hasNoiseSoloed ? store.L("NOISE DETECTED!", "检测到噪声通道！") : store.L("CARRIER VU SUM", "载波通道增益和"))
                        .font(.system(size: 8.5, weight: .bold, design: .monospaced))
                        .foregroundColor(hasNoiseSoloed ? w6Crimson : w6Amber)
                    Text("+\(carrierDbSum) dB")
                        .font(.system(size: 15, weight: .black, design: .monospaced))
                        .foregroundColor(solved ? w6Phosphor : w6Amber)
                }
            }
            .padding(.horizontal, 12)
            .padding(.vertical, 8)
            .background(Color.black.opacity(0.5))
            .overlay(RoundedRectangle(cornerRadius: 9).stroke(solved ? Color.green : w6Amber.opacity(0.45), lineWidth: 1.2))
            .clipShape(RoundedRectangle(cornerRadius: 9))

            secondaryButton(store.L("Close", "关闭")) { store.closeOverlay() }
        }
    }

    // MARK: - W6.24 Room 56: Shielded Audio Cable + Brass 1/4-Inch TRS Plug Combine
    var inspectAudioCableModal: some View {
        let isSoldered = store.flags.contains("r56_cable_soldered") || store.inv.contains("repairedPatchCable")
        let holdingCompanion = store.selectedItem == "trsPlug" || store.selectedItem == "bareCable"

        return w6CombineCard(
            title: "🔌 \(store.L("Shielded Audio Cable", "屏蔽音频跳线"))",
            baseAsset: "prop_bare_cable",
            combinedAsset: "prop_trs_cable",
            baseSymbol: "cable.connector",
            combinedSymbol: "powerplug.fill",
            isCombined: isSoldered,
            holdingCompanion: holdingCompanion,
            stampLine: store.L("STUDIO B · BALANCED 1/4-INCH TRS PATCH", "B棚控制室 · 6.35mm 平衡跳线"),
            statusReadyEN: "TRS PLUG CRIMPED & LOCKED — READY FOR ANALOG PATCH BAY",
            statusReadyZH: "6.35mm 黄铜插头已压接牢固 — 修复跳线就绪，可接入跳线矩阵板",
            statusPendingEN: "Stripped copper audio leads — needs Brass 1/4-Inch TRS Plug crimped on",
            statusPendingZH: "屏蔽音频线末端铜芯裸露 — 需压接黄铜 6.35mm TRS 插头",
            hintHoldingEN: "✋ Holding Brass 1/4-Inch TRS Plug — tap above to crimp it onto the stripped leads!",
            hintHoldingZH: "✋ 已拿起黄铜 6.35mm 音频插头 — 点击上方屏蔽线压接修复！",
            hintNeedEN: "Select Brass 1/4-Inch TRS Plug (or Shielded Audio Cable) from the toolbox first, then tap above.",
            hintNeedZH: "请先从右侧工具箱选中「黄铜6.35mm音频插头」（或屏蔽音频线），再点击上方修复。",
            buttonEN: "Crimp TRS Patch Plug",
            buttonZH: "压接 6.35mm 插头",
            onCombine: { store.handleAction("r56_combineCable") }
        )
    }

    // MARK: - W6.25 Room 56: Analog TT Patch-Bay Signal Chain & Compressor Threshold
    var r56PatchBayModal: some View {
        let wired = store.flags.contains("r56_cable_wired")
        let tripped = store.flags.contains("r56_relay_tripped")
        let nodes = ["PREAMP", "EQ", "COMP", "REVERB", "BUS"]
        let compDb = max(6, min(24, store.r56CompDb))

        return modalCard(title: "🎛️ \(store.L("Analog Patch-Bay & Compressor", "模拟跳线矩阵板与压限器阈值"))", maxWidth: 485) {
            if !wired {
                w6WarnBanner(
                    "Fourth patch cable is missing — solder the Shielded Audio Cable + TRS Plug and connect it to the patch bay first.",
                    "缺少第四根音频跳线 — 请先修复「6.35mm 跳线」并接入跳线矩阵板。"
                )
            }

            // 5 Signal-Flow Constraints
            VStack(alignment: .leading, spacing: 3) {
                Text(store.L("OUTBOARD RACK SIGNAL-FLOW RULES (4 CABLES = 3 PROCESSORS)", "机架信号流路由规则（4根跳线串联3台处理器）"))
                    .font(.system(size: 9, weight: .black, design: .monospaced))
                    .foregroundColor(w6Amber)
                Text(store.L(
                    "1. Start at TAPE OUT and terminate at LOCK IN.\n2. PREAMP must immediately follow TAPE.\n3. EQ must precede COMP (compress equalized tone).\n4. Bypass REVERB & BUS (wet ambience corrupts trigger).\n5. Set COMP threshold = summed CARRIER VU gain (+dB).",
                    "1. 信号始于 TAPE OUT，终于 LOCK IN。\n2. PREAMP 必须紧接 TAPE 之后。\n3. EQ 必须在 COMP 之前（先均衡后压缩）。\n4. 必须旁路 REVERB 与 BUS（混响会破坏触发音）。\n5. COMP 阈值需等于四路 CARRIER 载波增益之和 (+dB)。"
                ))
                .font(.system(size: 9.5, weight: .bold))
                .foregroundColor(.white.opacity(0.86))
                .fixedSize(horizontal: false, vertical: true)
            }
            .frame(maxWidth: .infinity, alignment: .leading)
            .padding(8)
            .background(w6SteelBg)
            .overlay(RoundedRectangle(cornerRadius: 9).stroke(w6Copper.opacity(0.55), lineWidth: 1.2))
            .clipShape(RoundedRectangle(cornerRadius: 9))

            // Signal Chain Visualizer: TAPE OUT -> [1] -> [2] -> [3] -> LOCK IN
            VStack(spacing: 6) {
                HStack {
                    Text(store.L("ACTIVE PATCH CHAIN", "当前跳线链路"))
                        .font(.system(size: 9, weight: .black, design: .monospaced))
                        .foregroundColor(w6Gold)
                    Spacer()
                    Button { store.r56ClearPatch() } label: {
                        Text(store.L("Clear Chain", "清空链路"))
                            .font(.system(size: 9.5, weight: .bold))
                            .foregroundColor(w6Amber)
                            .padding(.horizontal, 8)
                            .padding(.vertical, 3)
                            .background(Color.white.opacity(0.08))
                            .clipShape(Capsule())
                    }
                }

                HStack(spacing: 4) {
                    w6PatchFixedTerminal("TAPE")
                    Text("→").font(.system(size: 10, weight: .black)).foregroundColor(w6Amber)
                    ForEach(0..<3, id: \.self) { slot in
                        let val = slot < store.r56SignalChain.count ? store.r56SignalChain[slot] : "—"
                        Text(val)
                            .font(.system(size: 9.5, weight: .black, design: .monospaced))
                            .foregroundColor(val == "—" ? .white.opacity(0.35) : (tripped ? w6Phosphor : w6Gold))
                            .frame(maxWidth: .infinity)
                            .padding(.vertical, 6)
                            .background(Color.black.opacity(0.55))
                            .overlay(RoundedRectangle(cornerRadius: 6).stroke(tripped ? Color.green : (val == "—" ? Color.white.opacity(0.18) : w6Gold.opacity(0.75)), lineWidth: 1.1))
                            .clipShape(RoundedRectangle(cornerRadius: 6))
                        Text("→").font(.system(size: 10, weight: .black)).foregroundColor(w6Amber)
                    }
                    w6PatchFixedTerminal("LOCK")
                }

                // 5 Processor Jack Buttons
                HStack(spacing: 5) {
                    ForEach(nodes, id: \.self) { node in
                        let selected = store.r56SignalChain.contains(node)
                        Button { store.r56TapPatchNode(node) } label: {
                            Text(node)
                                .font(.system(size: 9.5, weight: .black, design: .monospaced))
                                .foregroundColor(selected ? .black : .white)
                                .frame(maxWidth: .infinity)
                                .padding(.vertical, 8)
                                .background(selected ? w6Gold : Color.white.opacity(0.09))
                                .overlay(RoundedRectangle(cornerRadius: 7).stroke(selected ? w6Gold : w6Copper.opacity(0.45), lineWidth: 1.2))
                                .clipShape(RoundedRectangle(cornerRadius: 7))
                        }
                    }
                }
            }
            .padding(9)
            .background(Color.white.opacity(0.04))
            .overlay(RoundedRectangle(cornerRadius: 10).stroke(Color.white.opacity(0.16), lineWidth: 1))
            .clipShape(RoundedRectangle(cornerRadius: 10))

            // Compressor Threshold Stepper (+6 .. +24 dB)
            HStack(spacing: 8) {
                VStack(alignment: .leading, spacing: 2) {
                    Text(store.L("COMP THRESHOLD", "压限器触发阈值"))
                        .font(.system(size: 9, weight: .black, design: .monospaced))
                        .foregroundColor(w6Amber)
                    Text("+\(compDb) dB")
                        .font(.system(size: 20, weight: .black, design: .monospaced))
                        .foregroundColor(tripped ? w6Phosphor : w6Gold)
                }
                .frame(width: 112, alignment: .leading)

                HStack(spacing: 5) {
                    w6StepBtn("−3") { store.r56StepCompDb(-3) }
                    w6StepBtn("−1") { store.r56StepCompDb(-1) }
                    w6StepBtn("+1") { store.r56StepCompDb(1) }
                    w6StepBtn("+3") { store.r56StepCompDb(3) }
                }
            }
            .padding(9)
            .background(Color.black.opacity(0.45))
            .overlay(RoundedRectangle(cornerRadius: 9).stroke(tripped ? Color.green : w6Amber.opacity(0.5), lineWidth: 1.2))
            .clipShape(RoundedRectangle(cornerRadius: 9))

            HStack(spacing: 10) {
                if !tripped {
                    primaryButton(store.L("Trigger Acoustic Relay", "触发隔音门继电器")) { store.r56TriggerRelay() }
                } else {
                    Text("✓ \(store.L("ON AIR CLEARED · AIRLOCK KEY RELEASED", "红灯已熄灭 · 气密门钥匙弹出"))")
                        .font(.system(size: 10, weight: .black, design: .monospaced))
                        .foregroundColor(w6Phosphor)
                }
                secondaryButton(store.L("Close", "关闭")) { store.closeOverlay() }
            }
        }
    }

    private func w6PatchFixedTerminal(_ label: String) -> some View {
        Text(label)
            .font(.system(size: 8.5, weight: .black, design: .monospaced))
            .foregroundColor(.black)
            .padding(.horizontal, 6)
            .padding(.vertical, 6)
            .background(w6Amber)
            .clipShape(RoundedRectangle(cornerRadius: 6))
    }

    // =========================================================================
    // MARK: - ROOM 57: ATELIER SAINT-HONORE (4 Modals)
    // =========================================================================

    // MARK: - W6.26 Room 57: Kraft-Paper Dressmaker Pattern Seam-Notch Alignment Table
    var r57PatternTableModal: some View {
        let aligned: [Bool] = (0..<4).map { i in i < store.r57NotchAligned.count ? store.r57NotchAligned[i] : false }
        let allAligned = store.flags.contains("r57_patterns_aligned") || aligned.allSatisfy { $0 }

        let pieces: [(idx: Int, notchCount: Int, isDiamond: Bool, partEN: String, partZH: String, leftD: String, rightD: String, inchVal: String)] = [
            (0, 1, false, "Single Notch · Bust", "单缺口 · 胸围", "3", "7", "37\""),
            (1, 2, false, "Double Notch · Waist", "双缺口 · 腰围", "2", "6", "26\""),
            (2, 3, false, "Triple Notch · Sleeve", "三缺口 · 袖长", "2", "4", "24\""),
            (3, 1, true, "Diamond Dart · Shoulder", "菱形省道 · 肩宽", "1", "5", "15\"")
        ]

        return modalCard(title: "✂️ \(store.L("Couture Pattern Cutting Table", "巴黎高定牛皮纸裁剪台"))", maxWidth: 475) {
            // Cabinet Brass Tag Rule
            VStack(spacing: 3) {
                Text("ATELIER SAINT-HONORÉ · BALANCE NOTCH SEAM ALLOWANCE")
                    .font(.system(size: 9, weight: .black, design: .monospaced))
                    .foregroundColor(w6Gold)
                Text(store.L(
                    "Tap each pair of kraft-paper pattern pieces to align their matching balance notches and join the split imperial digits. Cabinet Code = [Bust in][Waist in].",
                    "点击各组牛皮纸纸样对齐缝份平衡缺口，拼合英寸尺寸。鎏金裁缝柜 4 位密码 = [胸围英寸][腰围英寸]。"
                ))
                .font(.system(size: 9.5, weight: .bold))
                .foregroundColor(.white.opacity(0.88))
                .multilineTextAlignment(.center)
            }
            .frame(maxWidth: .infinity)
            .padding(8)
            .background(Color(red: 0.14, green: 0.11, blue: 0.08))
            .overlay(RoundedRectangle(cornerRadius: 9).stroke(w6Brass.opacity(0.55), lineWidth: 1.2))
            .clipShape(RoundedRectangle(cornerRadius: 9))

            // 4 Interactive Kraft-Paper Seam-Notch Alignment Cards
            VStack(spacing: 7) {
                ForEach(pieces, id: \.idx) { p in
                    let isAligned = aligned[p.idx]
                    Button {
                        store.r57ToggleNotch(p.idx)
                    } label: {
                        HStack(spacing: 10) {
                            // Tailoring Balance Notch Symbol Badge
                            HStack(spacing: 2) {
                                if p.isDiamond {
                                    W6DiamondShape()
                                        .fill(isAligned ? w6Phosphor : w6Gold)
                                        .frame(width: 12, height: 12)
                                } else {
                                    ForEach(0..<p.notchCount, id: \.self) { _ in
                                        W6NotchTriangleShape()
                                            .fill(isAligned ? w6Phosphor : w6Gold)
                                            .frame(width: 9, height: 10)
                                    }
                                }
                            }
                            .frame(width: 38)

                            VStack(alignment: .leading, spacing: 2) {
                                Text(store.L(p.partEN, p.partZH))
                                    .font(.system(size: 11, weight: .black))
                                    .foregroundColor(Color(red: 0.18, green: 0.12, blue: 0.08))
                                Text(
                                    isAligned
                                        ? store.L("SEAM ALIGNED · IMPERIAL READING", "缝份对齐 · 英寸尺寸")
                                        : store.L("TAP TO ALIGN MATCHING SEAM NOTCHES", "点击对齐平衡缺口拼合半幅数字")
                                )
                                .font(.system(size: 8.5, weight: .bold, design: .monospaced))
                                .foregroundColor(isAligned ? Color(red: 0.10, green: 0.45, blue: 0.22) : Color(red: 0.45, green: 0.28, blue: 0.14))
                            }

                            Spacer()

                            // Kraft Paper Split-Seam Join Preview
                            if isAligned {
                                Text(p.inchVal)
                                    .font(.system(size: 18, weight: .black, design: .monospaced))
                                    .foregroundColor(.white)
                                    .padding(.horizontal, 12)
                                    .padding(.vertical, 5)
                                    .background(Color(red: 0.12, green: 0.44, blue: 0.24))
                                    .clipShape(RoundedRectangle(cornerRadius: 7))
                            } else {
                                HStack(spacing: 6) {
                                    Text(p.leftD)
                                        .font(.system(size: 15, weight: .black, design: .monospaced))
                                        .foregroundColor(Color(red: 0.22, green: 0.14, blue: 0.08))
                                        .padding(.horizontal, 7)
                                        .padding(.vertical, 4)
                                        .background(Color.black.opacity(0.1))
                                        .clipShape(RoundedRectangle(cornerRadius: 5))
                                        .rotationEffect(.degrees(-8))
                                    Text("┆")
                                        .font(.system(size: 14, weight: .bold))
                                        .foregroundColor(Color(red: 0.55, green: 0.20, blue: 0.15))
                                    Text(p.rightD)
                                        .font(.system(size: 15, weight: .black, design: .monospaced))
                                        .foregroundColor(Color(red: 0.22, green: 0.14, blue: 0.08))
                                        .padding(.horizontal, 7)
                                        .padding(.vertical, 4)
                                        .background(Color.black.opacity(0.1))
                                        .clipShape(RoundedRectangle(cornerRadius: 5))
                                        .rotationEffect(.degrees(8))
                                }
                            }
                        }
                        .padding(.horizontal, 11)
                        .padding(.vertical, 9)
                        .background(w6ParchmentGrad)
                        .overlay(RoundedRectangle(cornerRadius: 10).stroke(isAligned ? Color.green : w6Brass, lineWidth: isAligned ? 2 : 1.3))
                        .clipShape(RoundedRectangle(cornerRadius: 10))
                    }
                }
            }

            if allAligned {
                Text("✓ \(store.L("ALL 4 COUTURE SEAMS ALIGNED: BUST 37\" · WAIST 26\" · SLEEVE 24\" · SHOULDER 15\"", "四组纸样全部对齐：胸围 37\" · 腰围 26\" · 袖长 24\" · 肩宽 15\""))")
                    .font(.system(size: 9.5, weight: .black, design: .monospaced))
                    .foregroundColor(w6Phosphor)
                    .multilineTextAlignment(.center)
            }

            secondaryButton(store.L("Close", "关闭")) { store.closeOverlay() }
        }
    }

    // MARK: - W6.27 Room 57: Gilded Parisian Maison Vanity Spec Card & Dual-Face Tailor's Tape
    var r57MirrorSpecModal: some View {
        let aligned = store.flags.contains("r57_patterns_aligned") || (store.r57NotchAligned.count >= 4 && store.r57NotchAligned.allSatisfy { $0 })

        return modalCard(title: "🪞 \(store.L("Maison Vanity Metric Spec & Tape", "鎏金试衣镜公制换算卡与皮尺"))", maxWidth: 465) {
            // Gilded Parisian Maison Spec Card
            VStack(spacing: 7) {
                Text("MAISON SAINT-HONORÉ · PARIS HAUTE COUTURE")
                    .font(.system(size: 9.5, weight: .black, design: .monospaced))
                    .tracking(1.2)
                    .foregroundColor(Color(red: 0.48, green: 0.28, blue: 0.10))

                Text(store.L(
                    "“Set the bespoke mannequin’s 4 metric brass tension dials (Bust · Waist · Sleeve · Shoulder) to exact nearest whole centimeters.”",
                    "“请将亚麻人台的四枚黄铜公制张力旋钮（胸围 · 腰围 · 袖长 · 肩宽）精确校准至最接近的整数厘米。”"
                ))
                .font(.custom("Georgia", size: 13.5))
                .foregroundColor(Color(red: 0.16, green: 0.11, blue: 0.08))
                .multilineTextAlignment(.center)
                .fixedSize(horizontal: false, vertical: true)

                Divider().background(w6Brass)

                Text("1 inch = 2.54 cm   ·   cm = round(inches × 2.54)")
                    .font(.system(size: 12.5, weight: .black, design: .monospaced))
                    .foregroundColor(Color(red: 0.45, green: 0.16, blue: 0.08))
            }
            .frame(maxWidth: .infinity)
            .padding(14)
            .background(w6ParchmentGrad)
            .overlay(RoundedRectangle(cornerRadius: 11).stroke(w6Gold, lineWidth: 2))
            .clipShape(RoundedRectangle(cornerRadius: 11))

            // Dual-Face Linen Tailor's Tape Visual
            VStack(spacing: 4) {
                HStack {
                    Text(store.L("DUAL-FACE LINEN TAILOR'S TAPE", "双面亚麻裁缝皮尺对照"))
                        .font(.system(size: 8.5, weight: .black, design: .monospaced))
                        .foregroundColor(w6Gold)
                    Spacer()
                    Text("INCHES ↔ CM")
                        .font(.system(size: 8.5, weight: .black, design: .monospaced))
                        .foregroundColor(w6Cyan)
                }

                VStack(spacing: 0) {
                    // Imperial Inches Row (0..4 in)
                    HStack(spacing: 0) {
                        ForEach(0..<5, id: \.self) { inch in
                            VStack(spacing: 2) {
                                Text("\(inch)\"")
                                    .font(.system(size: 10, weight: .black, design: .monospaced))
                                    .foregroundColor(Color(red: 0.16, green: 0.12, blue: 0.08))
                                Rectangle()
                                    .fill(Color(red: 0.25, green: 0.18, blue: 0.10))
                                    .frame(width: 1.5, height: 8)
                            }
                            .frame(maxWidth: .infinity)
                        }
                    }
                    .padding(.top, 5)

                    Divider().background(Color(red: 0.45, green: 0.30, blue: 0.14))

                    // Metric Centimeters Row (0, 2.54, 5.08, 7.62, 10.16 cm)
                    HStack(spacing: 0) {
                        ForEach(["0 cm", "2.54", "5.08", "7.62", "10.16"], id: \.self) { cm in
                            VStack(spacing: 2) {
                                Rectangle()
                                    .fill(Color(red: 0.50, green: 0.15, blue: 0.12))
                                    .frame(width: 1.5, height: 8)
                                Text(cm)
                                    .font(.system(size: 9, weight: .black, design: .monospaced))
                                    .foregroundColor(Color(red: 0.50, green: 0.15, blue: 0.12))
                            }
                            .frame(maxWidth: .infinity)
                        }
                    }
                    .padding(.bottom, 5)
                }
                .background(Color(red: 0.94, green: 0.88, blue: 0.72))
                .overlay(RoundedRectangle(cornerRadius: 7).stroke(w6Brass, lineWidth: 1.3))
                .clipShape(RoundedRectangle(cornerRadius: 7))
            }
            .padding(9)
            .background(Color.white.opacity(0.05))
            .clipShape(RoundedRectangle(cornerRadius: 10))

            // Imperial Dimensions Reference
            Text(
                aligned
                    ? store.L("Aligned Cutting-Table Pattern Dimensions: Bust 37\" · Waist 26\" · Sleeve 24\" · Shoulder 15\"", "已对齐纸样英寸尺寸：胸围 37\" · 腰围 26\" · 袖长 24\" · 肩宽 15\"")
                    : store.L("Align all 4 kraft pattern pieces on the oak cutting table first to read the exact Imperial dimensions.", "请先前往橡木裁剪台对齐四组牛皮纸样，读取完整的英寸尺寸。")
            )
            .font(.system(size: 10, weight: .bold, design: .monospaced))
            .foregroundColor(aligned ? w6Phosphor : w6Amber)
            .multilineTextAlignment(.center)

            primaryButton(store.L("Step Back from Mirror", "离开鎏金试衣镜")) { store.closeOverlay() }
        }
    }

    // MARK: - W6.28 Room 57: Ivory Clasp Hook Blade + Turned Ebony Ferrule Handle Combine
    var inspectClaspHookModal: some View {
        let isBuilt = store.flags.contains("r57_hook_built") || store.inv.contains("corsetClaspKey")
        let holdingCompanion = store.selectedItem == "ebonyHandle" || store.selectedItem == "ivoryHookTip"

        return w6CombineCard(
            title: "🪡 \(store.L("Ivory Clasp Hook Blade", "象牙暗扣钩头"))",
            baseAsset: "prop_ivory_hook",
            combinedAsset: "prop_clasp_tool",
            baseSymbol: "scissors",
            combinedSymbol: "wrench.and.screwdriver.fill",
            isCombined: isBuilt,
            holdingCompanion: holdingCompanion,
            stampLine: store.L("ATELIER SAINT-HONORÉ · CORSET CLASP FERRULE", "圣奥诺雷高定工坊 · 紧身胸衣暗扣起子"),
            statusReadyEN: "EBONY FERRULE LOCKED — COUTURE BUST CLASP TOOL READY FOR MANNEQUIN",
            statusReadyZH: "黑檀木握柄已锁紧 — 高定胸衣暗扣起子组装完毕，可撬开人台暗扣",
            statusPendingEN: "Delicate curved ivory hook blade lacks leverage — needs Turned Ebony Ferrule Handle",
            statusPendingZH: "象牙钩头缺少着力握柄 — 需装入黑檀木旋纹握柄黄铜套箍",
            hintHoldingEN: "✋ Holding Turned Ebony Ferrule Handle — tap above to lock it onto the brass collar!",
            hintHoldingZH: "✋ 已拿起黑檀木旋纹握柄 — 点击上方钩头套箍组装暗扣起子！",
            hintNeedEN: "Select Turned Ebony Ferrule Handle (or Ivory Clasp Hook Blade) from the toolbox first, then tap above.",
            hintNeedZH: "请先从右侧工具箱选中「黑檀木旋纹握柄」（或象牙暗扣钩头），再点击上方装配。",
            buttonEN: "Fit Ebony Ferrule Handle",
            buttonZH: "装配黑檀木握柄",
            onCombine: { store.handleAction("r57_combineHook") }
        )
    }

    // MARK: - W6.29 Room 57: Bespoke Linen Mannequin 4 Metric Brass Tension Dials
    var r57MannequinDialsModal: some View {
        let dials: [Int] = (0..<4).map { i in i < store.r57MetricDials.count ? store.r57MetricDials[i] : 50 }
        let solved = store.flags.contains("r57_dials_aligned") || dials == [94, 66, 61, 38]
        let patternsAligned = store.flags.contains("r57_patterns_aligned")

        let specs: [(idx: Int, titleEN: String, titleZH: String, inchHint: String)] = [
            (0, "Bust", "胸围", "37\""),
            (1, "Waist", "腰围", "26\""),
            (2, "Sleeve", "袖长", "24\""),
            (3, "Shoulder", "肩宽", "15\"")
        ]

        return modalCard(title: "👗 \(store.L("Mannequin Metric Tension Dials", "高定人台黄铜公制张力旋钮"))", maxWidth: 485) {
            VStack(spacing: 3) {
                Text("BESPOKE LINEN MANNEQUIN · METRIC BRASS TENSION WHEELS (cm)")
                    .font(.system(size: 9, weight: .black, design: .monospaced))
                    .foregroundColor(w6Gold)
                Text(
                    patternsAligned
                        ? store.L("Convert Imperial pattern dimensions (37\" · 26\" · 24\" · 15\") at 1 in = 2.54 cm to nearest whole cm.", "按 1 英寸 = 2.54 厘米将纸样尺寸（37\" · 26\" · 24\" · 15\"）四舍五入至整数厘米。")
                        : store.L("Convert the cutting-table Imperial dimensions using 1 inch = 2.54 cm (nearest whole cm).", "按试衣镜换算卡标准（1 英寸 = 2.54 厘米）将纸样英寸尺寸换算为整数厘米。")
                )
                .font(.system(size: 9.5, weight: .bold))
                .foregroundColor(.white.opacity(0.84))
                .multilineTextAlignment(.center)
            }
            .frame(maxWidth: .infinity)
            .padding(8)
            .background(Color(red: 0.14, green: 0.10, blue: 0.08))
            .overlay(RoundedRectangle(cornerRadius: 9).stroke(solved ? Color.green : w6Brass.opacity(0.55), lineWidth: 1.2))
            .clipShape(RoundedRectangle(cornerRadius: 9))

            // 4 Metric Brass Tension Dials
            HStack(spacing: 7) {
                ForEach(specs, id: \.idx) { s in
                    let val = dials[s.idx]
                    VStack(spacing: 5) {
                        Text(store.L(s.titleEN, s.titleZH))
                            .font(.system(size: 10.5, weight: .black))
                            .foregroundColor(w6Gold)
                        Text(patternsAligned ? s.inchHint : "in → cm")
                            .font(.system(size: 9, weight: .bold, design: .monospaced))
                            .foregroundColor(.white.opacity(0.6))

                        VStack(spacing: 1) {
                            Text("\(val)")
                                .font(.system(size: 22, weight: .black, design: .monospaced))
                                .foregroundColor(solved ? w6Phosphor : w6Gold)
                            Text("cm")
                                .font(.system(size: 9, weight: .bold, design: .monospaced))
                                .foregroundColor(.white.opacity(0.6))
                        }
                        .frame(maxWidth: .infinity)
                        .padding(.vertical, 7)
                        .background(Color(red: 0.18, green: 0.12, blue: 0.08))
                        .overlay(RoundedRectangle(cornerRadius: 8).stroke(solved ? Color.green : w6Brass.opacity(0.6), lineWidth: 1.3))
                        .clipShape(RoundedRectangle(cornerRadius: 8))

                        HStack(spacing: 3) {
                            w6StepBtn("+5") { store.r57StepMetricDial(index: s.idx, delta: 5) }
                            w6StepBtn("+1") { store.r57StepMetricDial(index: s.idx, delta: 1) }
                        }
                        HStack(spacing: 3) {
                            w6StepBtn("−5") { store.r57StepMetricDial(index: s.idx, delta: -5) }
                            w6StepBtn("−1") { store.r57StepMetricDial(index: s.idx, delta: -1) }
                        }
                    }
                    .frame(maxWidth: .infinity)
                    .padding(6)
                    .background(Color.white.opacity(0.05))
                    .overlay(RoundedRectangle(cornerRadius: 10).stroke(solved ? Color.green.opacity(0.75) : Color.white.opacity(0.15), lineWidth: 1.1))
                    .clipShape(RoundedRectangle(cornerRadius: 10))
                }
            }

            if solved {
                Text("✓ \(store.L("TENSION DIALS CALIBRATED — CORSET BUST CLASP FREED FOR CLASP TOOL!", "四枚公制张力旋钮已精准校准 — 胸衣暗扣解锁，可用暗扣起子撬开人台！"))")
                    .font(.system(size: 9.5, weight: .black, design: .monospaced))
                    .foregroundColor(w6Phosphor)
                    .multilineTextAlignment(.center)
            }

            secondaryButton(store.L("Close", "关闭")) { store.closeOverlay() }
        }
    }

    // =========================================================================
    // MARK: - ROOM 58: LA BRIGADE COPPER KITCHEN (3 Modals)
    // =========================================================================

    // MARK: - W6.30 Room 58: Tasting Ledger, 25-Cover Gala Ticket & Molteni Hood Plaque
    var r58RecipeLedgerModal: some View {
        let ingredients: [(nameEN: String, nameZH: String, qty: String)] = [
            ("Clarified Butter", "澄清黄油", "240 g"),
            ("White Burgundy", "白勃艮第白葡萄酒", "150 mL"),
            ("Shallot Reduction", "红葱头浓缩汁", "90 g"),
            ("Black Périgord Truffle", "佩里戈尔黑松露", "18 g")
        ]

        let temps: [(stageEN: String, stageZH: String, fVal: String)] = [
            ("1 · Duck Breast", "1 · 鸭胸", "131.0 °F"),
            ("2 · Custard Egg Yolk", "2 · 流心蛋黄", "149.0 °F"),
            ("3 · Glazed Carrots", "3 · 焦糖胡萝卜", "185.0 °F")
        ]

        return modalCard(title: "📒 \(store.L("Brigade Ledger & Molteni Plaques", "米其林主厨配方账册与炉灶铭牌"))", maxWidth: 485) {
            ScrollView(.vertical, showsIndicators: false) {
                VStack(spacing: 9) {
                    // Card 1: 6-Cover Truffle Jus Ledger
                    VStack(alignment: .leading, spacing: 5) {
                        HStack {
                            Text(store.L("ISLAND TASTING LEDGER · 6 COVERS", "料理岛试菜账册 · 6 人份基准"))
                                .font(.system(size: 9.5, weight: .black, design: .monospaced))
                                .foregroundColor(Color(red: 0.45, green: 0.20, blue: 0.08))
                            Spacer()
                            Text("BEURRE BLANC & TRUFFLE JUS")
                                .font(.system(size: 8.5, weight: .black, design: .monospaced))
                                .foregroundColor(Color(red: 0.40, green: 0.28, blue: 0.16))
                        }

                        ForEach(ingredients, id: \.nameEN) { ing in
                            HStack {
                                Text("• \(store.L(ing.nameEN, ing.nameZH))")
                                    .font(.system(size: 11, weight: .bold))
                                    .foregroundColor(Color(red: 0.16, green: 0.11, blue: 0.08))
                                Spacer()
                                Text(ing.qty)
                                    .font(.system(size: 11.5, weight: .black, design: .monospaced))
                                    .foregroundColor(Color(red: 0.48, green: 0.16, blue: 0.08))
                            }
                            .padding(.vertical, 2)
                        }

                        Text(store.L(
                            "(Note: Side bread rolls are excluded from the sauce base.)",
                            "（注：佐餐面包卷不计入酱汁基底总量。）"
                        ))
                        .font(.system(size: 9, weight: .semibold))
                        .foregroundColor(Color(red: 0.38, green: 0.28, blue: 0.18))
                    }
                    .frame(maxWidth: .infinity, alignment: .leading)
                    .padding(10)
                    .background(w6ParchmentGrad)
                    .overlay(RoundedRectangle(cornerRadius: 9).stroke(w6Brass, lineWidth: 1.5))
                    .clipShape(RoundedRectangle(cornerRadius: 9))

                    // Card 2: Private Gala Order Ticket (25 Covers)
                    VStack(spacing: 4) {
                        Text("★ \(store.L("PRIVATE GALA ORDER TICKET · 25 COVERS", "私人晚宴加单 · 精确 25 人份"))")
                            .font(.system(size: 10, weight: .black, design: .monospaced))
                            .foregroundColor(w6Gold)
                        Text(store.L(
                            "Scale the 6-cover Truffle Jus sauce base proportionally to 25 covers (× 25 / 6). Dry-Store Pantry Safe Code = total summed scaled quantity of all 4 sauce ingredients.",
                            "将 6 人份黑松露酱汁基底按比例精确缩放至 25 人份（× 25 / 6）。干货密码柜 4 位密码 = 4 种缩放后酱汁原料的数值总和。"
                        ))
                        .font(.system(size: 10, weight: .bold))
                        .foregroundColor(.white.opacity(0.9))
                        .multilineTextAlignment(.center)
                    }
                    .frame(maxWidth: .infinity)
                    .padding(9)
                    .background(Color(red: 0.15, green: 0.09, blue: 0.06))
                    .overlay(RoundedRectangle(cornerRadius: 9).stroke(w6Copper, lineWidth: 1.4))
                    .clipShape(RoundedRectangle(cornerRadius: 9))

                    // Card 3: Molteni Range Brass Hood Plaque & Visiting Chef's Fahrenheit Cards
                    VStack(spacing: 6) {
                        Text("MOLTENI BRASS HOOD PLAQUE · °C = (°F − 32) × 5 / 9")
                            .font(.system(size: 9.5, weight: .black, design: .monospaced))
                            .foregroundColor(w6Gold)
                        Text(store.L(
                            "Program the French immersion circulator in ascending Celsius stages (Duck → Egg → Carrots) to safely melt the 62 °C beeswax cylinder:",
                            "按升序摄氏温阶设定法国低温慢煮机（鸭胸 → 蛋黄 → 胡萝卜），安全融化 62 °C 蜂蜡密封筒："
                        ))
                        .font(.system(size: 9.5, weight: .bold))
                        .foregroundColor(.white.opacity(0.84))
                        .multilineTextAlignment(.center)

                        HStack(spacing: 6) {
                            ForEach(temps, id: \.stageEN) { t in
                                VStack(spacing: 3) {
                                    Text(store.L(t.stageEN, t.stageZH))
                                        .font(.system(size: 9, weight: .bold))
                                        .foregroundColor(.white.opacity(0.78))
                                        .multilineTextAlignment(.center)
                                        .lineLimit(1)
                                        .minimumScaleFactor(0.8)
                                    Text(t.fVal)
                                        .font(.system(size: 14, weight: .black, design: .monospaced))
                                        .foregroundColor(w6Amber)
                                }
                                .frame(maxWidth: .infinity)
                                .padding(.vertical, 7)
                                .background(Color.black.opacity(0.5))
                                .overlay(RoundedRectangle(cornerRadius: 7).stroke(w6Amber.opacity(0.55), lineWidth: 1.1))
                                .clipShape(RoundedRectangle(cornerRadius: 7))
                            }
                        }
                    }
                    .frame(maxWidth: .infinity)
                    .padding(9)
                    .background(w6SteelBg)
                    .overlay(RoundedRectangle(cornerRadius: 9).stroke(w6Brass.opacity(0.55), lineWidth: 1.2))
                    .clipShape(RoundedRectangle(cornerRadius: 9))
                }
            }
            .frame(maxHeight: 350)

            primaryButton(store.L("Close Ledger", "合上账册")) { store.closeOverlay() }
        }
    }

    // MARK: - W6.31 Room 58: Stainless Sous-Vide Immersion Circulator 3-Stage Thermal Ramp
    var r58SousVideModal: some View {
        let cordIn = store.flags.contains("r58_cord_in")
        let temps: [Int] = (0..<3).map { i in i < store.r58RampTemps.count ? store.r58RampTemps[i] : 50 }
        let melted = store.flags.contains("r58_wax_melted") || (cordIn && temps == [55, 65, 85])

        let stages: [(idx: Int, titleEN: String, titleZH: String, fCard: String)] = [
            (0, "Stage 1 · Duck", "阶段1 · 鸭胸", "131.0 °F"),
            (1, "Stage 2 · Egg", "阶段2 · 蛋黄", "149.0 °F"),
            (2, "Stage 3 · Carrots", "阶段3 · 胡萝卜", "185.0 °F")
        ]

        return modalCard(title: "♨️ \(store.L("Sous-Vide Thermal Ramp Controller", "低温慢煮三段摄氏温阶仪"))", maxWidth: 475) {
            if !cordIn {
                w6WarnBanner(
                    "Immersion circulator is unpowered — open the Dry-Store Pantry Safe, collect the Waterproof Heater Power Cord, and plug it in first.",
                    "低温慢煮恒温棒尚未通电 — 请先打开干货密码柜取回「防水恒温棒电源线」并插上电源。"
                )
            }

            // Formula & Water-Bath Thermal Status Bar
            HStack {
                Text("°C = (°F − 32) × 5 / 9")
                    .font(.system(size: 10, weight: .black, design: .monospaced))
                    .foregroundColor(w6Gold)
                Spacer()
                Text(
                    melted
                        ? "✓ \(store.L("62 °C BEESWAX MELTED", "62 °C 蜂蜡已融化"))"
                        : (cordIn ? store.L("CIRCULATOR ONLINE", "恒温棒已通电") : store.L("BATH COLD / OFF", "水浴断电冷却"))
                )
                .font(.system(size: 9.5, weight: .black, design: .monospaced))
                .foregroundColor(melted ? w6Phosphor : (cordIn ? w6Amber : w6Cyan))
            }
            .padding(.horizontal, 10)
            .padding(.vertical, 7)
            .background(melted ? Color(red: 0.16, green: 0.11, blue: 0.04) : w6SteelBg)
            .overlay(RoundedRectangle(cornerRadius: 8).stroke(melted ? Color.green : (cordIn ? w6Amber.opacity(0.55) : w6Cyan.opacity(0.45)), lineWidth: 1.2))
            .clipShape(RoundedRectangle(cornerRadius: 8))

            // 3-Stage Celsius Ramp Steppers (40..100 C step 5)
            HStack(spacing: 8) {
                ForEach(stages, id: \.idx) { st in
                    let val = temps[st.idx]
                    VStack(spacing: 5) {
                        Text(store.L(st.titleEN, st.titleZH))
                            .font(.system(size: 10, weight: .black))
                            .foregroundColor(w6Copper)
                            .lineLimit(1)
                            .minimumScaleFactor(0.8)

                        Text(st.fCard)
                            .font(.system(size: 9.5, weight: .black, design: .monospaced))
                            .foregroundColor(w6Amber)

                        Text("\(val) °C")
                            .font(.system(size: 22, weight: .black, design: .monospaced))
                            .foregroundColor(melted ? w6Phosphor : (cordIn ? w6Gold : .white.opacity(0.45)))
                            .frame(maxWidth: .infinity)
                            .padding(.vertical, 9)
                            .background(Color.black.opacity(0.6))
                            .overlay(RoundedRectangle(cornerRadius: 8).stroke(melted ? Color.green : w6Copper.opacity(0.55), lineWidth: 1.2))
                            .clipShape(RoundedRectangle(cornerRadius: 8))

                        HStack(spacing: 4) {
                            w6StepBtn("−5°") { store.r58StepRamp(index: st.idx, delta: -5) }
                            w6StepBtn("+5°") { store.r58StepRamp(index: st.idx, delta: 5) }
                        }
                    }
                    .frame(maxWidth: .infinity)
                    .padding(7)
                    .background(Color.white.opacity(0.05))
                    .overlay(RoundedRectangle(cornerRadius: 10).stroke(melted ? Color.green.opacity(0.7) : Color.white.opacity(0.15), lineWidth: 1.1))
                    .clipShape(RoundedRectangle(cornerRadius: 10))
                }
            }

            if melted {
                Text("✓ \(store.L("THERMAL RAMP COMPLETE — BEESWAX SEAL MELTED TO FREE BRASS LATCH CLEVIS PIN!", "三段温阶校准完成 — 蜂蜡封口融化，黄铜门闩固定销已释放！"))")
                    .font(.system(size: 9.5, weight: .black, design: .monospaced))
                    .foregroundColor(w6Phosphor)
                    .multilineTextAlignment(.center)
            }

            secondaryButton(store.L("Close", "关闭")) { store.closeOverlay() }
        }
    }

    // MARK: - W6.32 Room 58: Cast-Brass Freezer Lever + Brass Latch Clevis Pin Combine
    var inspectFreezerLeverModal: some View {
        let isBuilt = store.flags.contains("r58_latch_built") || store.inv.contains("assembledFreezerLatch")
        let holdingCompanion = store.selectedItem == "latchClevisPin" || store.selectedItem == "brassHandle"

        return w6CombineCard(
            title: "🚪 \(store.L("Cast-Brass Freezer Lever", "铸铜冷库门把手杆"))",
            baseAsset: "prop_freezer_lever",
            combinedAsset: "prop_freezer_latch",
            baseSymbol: "hammer.fill",
            combinedSymbol: "lock.open.fill",
            isCombined: isBuilt,
            holdingCompanion: holdingCompanion,
            stampLine: store.L("LA BRIGADE COLD ROOM · WEIGHTED CAM LATCH", "米其林红铜冷库门 · 重型凸轮门闩"),
            statusReadyEN: "CLEVIS PIN LOCKED — COMPLETE BRASS FREEZER HANDLE READY FOR EXIT DOOR",
            statusReadyZH: "门闩固定销已锁紧 — 完整黄铜冷库门把手就绪，可装上冷库门凸轮轴",
            statusPendingEN: "Heavy cast-brass lever pivot eyelet is empty — needs Brass Latch Clevis Pin",
            statusPendingZH: "铸铜门把手枢轴销孔为空 — 需插入黄铜门闩固定销才能带动冷库门锁舌",
            hintHoldingEN: "✋ Holding Brass Latch Clevis Pin — tap above to lock it through the pivot eyelet!",
            hintHoldingZH: "✋ 已拿起黄铜门闩固定销 — 点击上方枢轴销孔锁紧组装完整门把手！",
            hintNeedEN: "Select Brass Latch Clevis Pin (or Cast-Brass Freezer Lever) from the toolbox first, then tap above.",
            hintNeedZH: "请先从右侧工具箱选中「黄铜门闩固定销」（或铸铜门把手杆），再点击上方装配。",
            buttonEN: "Lock Clevis Pin",
            buttonZH: "装配门闩固定销",
            onCombine: { store.handleAction("r58_combineLatch") }
        )
    }
}

// MARK: - Wave 6 File-Private Geometric Shapes (iOS 16+ Safe)

private struct W6GaugeNeedleShape: Shape {
    func path(in rect: CGRect) -> Path {
        var p = Path()
        p.move(to: CGPoint(x: rect.midX, y: rect.minY))
        p.addLine(to: CGPoint(x: rect.maxX, y: rect.maxY))
        p.addLine(to: CGPoint(x: rect.midX, y: rect.maxY - rect.height * 0.14))
        p.addLine(to: CGPoint(x: rect.minX, y: rect.maxY))
        p.closeSubpath()
        return p
    }
}

private struct W6NotchTriangleShape: Shape {
    func path(in rect: CGRect) -> Path {
        var p = Path()
        p.move(to: CGPoint(x: rect.midX, y: rect.minY))
        p.addLine(to: CGPoint(x: rect.maxX, y: rect.maxY))
        p.addLine(to: CGPoint(x: rect.minX, y: rect.maxY))
        p.closeSubpath()
        return p
    }
}

private struct W6DiamondShape: Shape {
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
