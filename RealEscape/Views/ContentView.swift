import SwiftUI
import UIKit

struct ContentView: View {
    @EnvironmentObject var store: RealEscapeStore
    @State private var ripplePoint: CGPoint? = nil
    @State private var rippleScale: CGFloat = 0.35
    @State private var rippleOpacity: Double = 0
    @State private var pulseAnim: Bool = false

    private let gold = Color(red: 0.90, green: 0.72, blue: 0.41)

    var body: some View {
        GeometryReader { rootGeo in
            let isCompact = rootGeo.size.width < 680
            VStack(spacing: 0) {
                topBar
                if isCompact {
                    VStack(spacing: 0) {
                        stageArea
                        bottomInventoryRail
                    }
                } else {
                    HStack(spacing: 0) {
                        stageArea
                        rightInventoryRail
                    }
                }
            }
            .background(Color(red: 0.047, green: 0.043, blue: 0.039).ignoresSafeArea())
        }
        .statusBarHidden(true)
    }

    // MARK: - Sleek Top Bar
    private var topBar: some View {
        HStack(spacing: 10) {
            Button {
                store.overlay = .roomMenu
            } label: {
                HStack(spacing: 6) {
                    Text(store.L(store.currentRoom.badgeEN, store.currentRoom.badgeZH))
                        .font(.system(size: 12, weight: .heavy))
                        .tracking(1.0)
                    Text("▾")
                        .font(.system(size: 11, weight: .bold))
                }
                .foregroundColor(gold)
                .padding(.horizontal, 11)
                .padding(.vertical, 5)
                .background(gold.opacity(0.14))
                .overlay(Capsule().stroke(gold.opacity(0.45), lineWidth: 1))
                .clipShape(Capsule())
            }

            VStack(alignment: .leading, spacing: 1) {
                Text(store.currentViewTitle)
                    .font(.system(size: 14, weight: .semibold))
                    .foregroundColor(.white)
                    .lineLimit(1)
                Text("\(store.currentRoom.stars) · \(store.L(store.currentRoom.diffEN, store.currentRoom.diffZH))  (\(store.completedRooms.count)/\(RoomID.allCases.count))")
                    .font(.system(size: 10.5, weight: .medium))
                    .foregroundColor(.white.opacity(0.6))
                    .lineLimit(1)
            }

            Spacer(minLength: 8)

            topIconButton("💡 \(store.L("Hint", "提示"))") {
                store.overlay = .hint
            }
            topIconButton(store.soundEnabled ? "🔊" : "🔇") {
                store.toggleSound()
            }
            topIconButton("↺") {
                store.resetCurrentRoom()
            }
            topIconButton(store.lang == .en ? "EN / 中文" : "中文 / EN") {
                store.toggleLang()
            }
        }
        .padding(.horizontal, 14)
        .frame(height: 50)
        .background(Color(red: 0.055, green: 0.050, blue: 0.046))
        .overlay(Rectangle().frame(height: 1).foregroundColor(.white.opacity(0.12)), alignment: .bottom)
    }

    private func topIconButton(_ title: String, action: @escaping () -> Void) -> some View {
        Button(action: action) {
            Text(title)
                .font(.system(size: 12, weight: .semibold))
                .foregroundColor(.white)
                .padding(.horizontal, 10)
                .frame(height: 31)
                .background(Color.white.opacity(0.08))
                .overlay(RoundedRectangle(cornerRadius: 8).stroke(Color.white.opacity(0.14), lineWidth: 1))
                .clipShape(RoundedRectangle(cornerRadius: 8))
        }
    }

    // MARK: - Photorealistic 16:9 Stage (Zero Dashed Boxes, Scoped Overlays)
    private var stageArea: some View {
        ZStack {
            Color(red: 0.03, green: 0.027, blue: 0.024)

            GeometryReader { outer in
                let stageW = outer.size.width - 16
                let stageH = outer.size.height - 16
                let aspect: CGFloat = 16.0 / 9.0
                let frameW = min(stageW, stageH * aspect)
                let frameH = frameW / aspect

                ZStack {
                    Image(store.currentPhotoName)
                        .resizable()
                        .aspectRatio(16/9, contentMode: .fill)
                        .frame(width: frameW, height: frameH)
                        .clipped()
                        .id(store.currentPhotoName)
                        .transition(.opacity)
                        .animation(.easeInOut(duration: 0.24), value: store.currentPhotoName)

                    // Hybrid Photorealistic Prop Overlays (vanish cleanly on pickup; animate 90° turn on Step 2!)
                    ForEach(store.currentSceneProps) { prop in
                        let isTurning = store.turningPropID == prop.id
                        Image(prop.assetName)
                            .resizable()
                            .aspectRatio(contentMode: .fit)
                            .frame(width: frameW * prop.width, height: frameH * prop.height)
                            .rotationEffect(.degrees(prop.rotation + (isTurning ? prop.turnDegrees : 0)))
                            .scaleEffect(isTurning ? 1.04 : 1.0)
                            .shadow(color: .black.opacity(prop.shadowOpacity), radius: prop.isInsertedLock ? 10 : 6, x: 0, y: 4)
                            .position(x: frameW * prop.x, y: frameH * prop.y)
                            .allowsHitTesting(false)
                            .transition(.scale(scale: prop.isInsertedLock ? 1.22 : 0.85).combined(with: .opacity))
                            .animation(.spring(response: 0.28, dampingFraction: 0.72), value: isTurning)
                    }
                    .animation(.easeOut(duration: 0.20), value: store.currentSceneProps)

                    // Invisible organic hitboxes directly on furniture & locks
                    ForEach(store.currentHitZones) { hz in
                        Color.clear
                            .contentShape(Rectangle())
                            .frame(width: frameW * hz.width, height: frameH * hz.height)
                            .position(
                                x: frameW * (hz.left + hz.width * 0.5),
                                y: frameH * (hz.top + hz.height * 0.5)
                            )
                            .onTapGesture {
                                triggerRipple(at: CGPoint(
                                    x: frameW * (hz.left + hz.width * 0.5),
                                    y: frameH * (hz.top + hz.height * 0.5)
                                ))
                                store.handleAction(hz.action)
                            }
                    }

                    // Optional Hint Spotlight (ONLY shown when player clicks "Show Spot")
                    if let spot = store.hintSpot, spot.view == store.view {
                        Circle()
                            .stroke(gold, lineWidth: 3)
                            .shadow(color: gold.opacity(0.9), radius: 14)
                            .frame(width: 64, height: 64)
                            .scaleEffect(pulseAnim ? 1.18 : 0.85)
                            .opacity(pulseAnim ? 0.45 : 0.95)
                            .position(x: frameW * spot.x, y: frameH * spot.y)
                            .allowsHitTesting(false)
                            .onAppear {
                                withAnimation(.easeInOut(duration: 1.0).repeatForever(autoreverses: true)) {
                                    pulseAnim = true
                                }
                            }
                            .onDisappear { pulseAnim = false }
                    }

                    // Subtle tap ripple ring
                    if let pt = ripplePoint {
                        Circle()
                            .stroke(Color(red: 1.0, green: 0.96, blue: 0.86), lineWidth: 2)
                            .frame(width: 34, height: 34)
                            .scaleEffect(rippleScale)
                            .opacity(rippleOpacity)
                            .position(pt)
                            .allowsHitTesting(false)
                    }

                    // Floating Step-Back Pill when zoomed into a close-up
                    if store.view != "room" {
                        VStack {
                            Spacer()
                            Button {
                                store.goView("room")
                            } label: {
                                Text("↓ \(store.L("Step Back to Room", "退回房间全景"))")
                                    .font(.system(size: 13, weight: .semibold))
                                    .foregroundColor(.white)
                                    .padding(.horizontal, 18)
                                    .padding(.vertical, 9)
                                    .background(Color.black.opacity(0.76))
                                    .overlay(Capsule().stroke(Color.white.opacity(0.24), lineWidth: 1))
                                    .clipShape(Capsule())
                                    .shadow(color: .black.opacity(0.5), radius: 10, y: 4)
                            }
                            .padding(.bottom, 14)
                        }
                    }
                }
                .frame(width: frameW, height: frameH)
                .clipShape(RoundedRectangle(cornerRadius: 8))
                .shadow(color: .black.opacity(0.8), radius: 24, y: 10)
                .position(x: outer.size.width / 2, y: outer.size.height / 2)
            }

            // Stage-scoped Overlays (keeps right toolbox 100% interactive!)
            StageOverlaysView()

            // Floating "Holding: Item" pill (bottom-left, visible above overlays too)
            if let selID = store.selectedItem, let item = ItemCatalog.all[selID] {
                VStack {
                    Spacer()
                    HStack {
                        HStack(spacing: 6) {
                            Text("✋ \(store.L("Holding:", "手持：")) \(item.name(store.lang))")
                                .font(.system(size: 12.5, weight: .bold))
                                .foregroundColor(gold)
                        }
                        .padding(.horizontal, 14)
                        .padding(.vertical, 7)
                        .background(Color(red: 0.09, green: 0.075, blue: 0.05).opacity(0.94))
                        .overlay(Capsule().stroke(gold, lineWidth: 1.5))
                        .clipShape(Capsule())
                        .shadow(color: .black.opacity(0.65), radius: 12, y: 4)
                        Spacer()
                    }
                    .padding(.leading, 16)
                    .padding(.bottom, 16)
                }
                .allowsHitTesting(false)
            }

            // Top-center narration toast (visible above overlays too)
            if !store.narration.isEmpty {
                VStack {
                    Text(store.narration)
                        .font(.system(size: 13, weight: .medium))
                        .foregroundColor(store.narrationOK ? Color(red: 0.86, green: 1.0, blue: 0.92) : Color(red: 0.96, green: 0.95, blue: 0.92))
                        .multilineTextAlignment(.center)
                        .padding(.horizontal, 16)
                        .padding(.vertical, 8)
                        .background(Color(red: 0.06, green: 0.05, blue: 0.04).opacity(0.92))
                        .overlay(
                            Capsule().stroke(
                                store.narrationOK ? Color(red: 0.33, green: 0.82, blue: 0.53).opacity(0.8) : Color.white.opacity(0.2),
                                lineWidth: 1.2
                            )
                        )
                        .clipShape(Capsule())
                        .shadow(color: .black.opacity(0.6), radius: 12, y: 5)
                        .padding(.horizontal, 24)
                        .padding(.top, 14)
                    Spacer()
                }
                .allowsHitTesting(false)
                .transition(.opacity)
            }
        }
        .clipped()
    }

    private func triggerRipple(at point: CGPoint) {
        ripplePoint = point
        rippleScale = 0.35
        rippleOpacity = 0.95
        withAnimation(.easeOut(duration: 0.42)) {
            rippleScale = 1.55
            rippleOpacity = 0
        }
    }

    // MARK: - Classic Right Vertical Toolbox Rail (iPad / Landscape)
    private var rightInventoryRail: some View {
        VStack(spacing: 8) {
            Text(store.L("ITEMS", "道具栏"))
                .font(.system(size: 10, weight: .bold))
                .tracking(1.4)
                .foregroundColor(.white.opacity(0.55))
                .padding(.top, 10)

            ScrollView(showsIndicators: false) {
                VStack(spacing: 8) {
                    ForEach(0..<6, id: \.self) { idx in
                        inventorySlot(index: idx, width: 92, height: 78)
                    }
                }
                .padding(.bottom, 12)
            }
        }
        .frame(width: 114)
        .background(Color(red: 0.08, green: 0.072, blue: 0.065))
        .overlay(Rectangle().frame(width: 1).foregroundColor(.white.opacity(0.13)), alignment: .leading)
    }

    // MARK: - Bottom Horizontal Toolbox Rail (Compact / iPhone Portrait)
    private var bottomInventoryRail: some View {
        HStack(spacing: 8) {
            Text(store.L("ITEMS", "道具"))
                .font(.system(size: 10, weight: .bold))
                .foregroundColor(.white.opacity(0.55))
                .padding(.leading, 10)

            ScrollView(.horizontal, showsIndicators: false) {
                HStack(spacing: 8) {
                    ForEach(0..<6, id: \.self) { idx in
                        inventorySlot(index: idx, width: 78, height: 68)
                    }
                }
                .padding(.trailing, 10)
            }
        }
        .frame(height: 86)
        .background(Color(red: 0.08, green: 0.072, blue: 0.065))
        .overlay(Rectangle().frame(height: 1).foregroundColor(.white.opacity(0.13)), alignment: .top)
    }

    @ViewBuilder
    private func inventorySlot(index: Int, width: CGFloat, height: CGFloat) -> some View {
        if index < store.inv.count, let item = ItemCatalog.all[store.inv[index]] {
            let isSelected = store.selectedItem == item.id
            ZStack(alignment: .topTrailing) {
                Button {
                    store.selectInventoryItem(item.id)
                } label: {
                    VStack(spacing: 5) {
                        if let propAsset = item.propAsset, UIImage(named: propAsset) != nil {
                            Image(propAsset)
                                .resizable()
                                .aspectRatio(contentMode: .fit)
                                .frame(width: 36, height: 34)
                                .shadow(color: .black.opacity(0.45), radius: 3, y: 2)
                        } else {
                            Image(systemName: item.sfSymbol)
                                .font(.system(size: 26))
                                .foregroundColor(item.tint)
                                .frame(height: 30)
                        }
                        Text(item.name(store.lang))
                            .font(.system(size: 10, weight: .semibold))
                            .foregroundColor(.white)
                            .lineLimit(1)
                            .minimumScaleFactor(0.75)
                            .padding(.horizontal, 4)
                    }
                    .frame(width: width, height: height)
                    .background(isSelected ? gold.opacity(0.16) : Color(red: 0.13, green: 0.12, blue: 0.11))
                    .overlay(
                        RoundedRectangle(cornerRadius: 12)
                            .stroke(isSelected ? gold : Color.white.opacity(0.12), lineWidth: isSelected ? 2 : 1.2)
                    )
                    .clipShape(RoundedRectangle(cornerRadius: 12))
                    .shadow(color: isSelected ? gold.opacity(0.35) : .clear, radius: 10)
                }

                Button {
                    store.inspectInventoryItem(item.id)
                } label: {
                    Text("🔍")
                        .font(.system(size: 10))
                        .frame(width: 22, height: 22)
                        .background(Color.black.opacity(0.62))
                        .overlay(RoundedRectangle(cornerRadius: 6).stroke(Color.white.opacity(0.2), lineWidth: 0.8))
                        .clipShape(RoundedRectangle(cornerRadius: 6))
                }
                .padding(3)
            }
        } else {
            RoundedRectangle(cornerRadius: 12)
                .stroke(style: StrokeStyle(lineWidth: 1.2, dash: [4, 4]))
                .foregroundColor(.white.opacity(0.14))
                .background(Color(red: 0.11, green: 0.10, blue: 0.09).opacity(0.35).clipShape(RoundedRectangle(cornerRadius: 12)))
                .frame(width: width, height: height)
        }
    }
}
