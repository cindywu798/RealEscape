import SwiftUI
import UIKit

struct StageOverlaysView: View {
    @EnvironmentObject var store: RealEscapeStore

    var body: some View {
        if let overlay = store.overlay {
            ZStack {
                Color.black.opacity(0.76)
                    .ignoresSafeArea()
                    .onTapGesture {
                        if overlay != .victory {
                            store.closeOverlay()
                        }
                    }

                overlayContent(for: overlay)
                    .padding(18)
            }
            .transition(.opacity)
        }
    }

    // Type-erased O(1)-depth dispatcher avoids SwiftUI _ConditionalContent generic explosion across 60+ modals
    private func overlayContent(for overlay: OverlayType) -> AnyView {
        switch overlay {
        case let .note(titleEN, titleZH, subEN, subZH, bodyEN, bodyZH):
            return AnyView(noteModal(
                title: store.L(titleEN, titleZH),
                subtitle: store.L(subEN, subZH),
                text: store.L(bodyEN, bodyZH)
            ))
        case let .keypad(id, target, digits, titleEN, titleZH, subEN, subZH, labels):
            return AnyView(keypadModal(
                id: id,
                target: target,
                digits: digits,
                title: store.L(titleEN, titleZH),
                subtitle: store.L(subEN, subZH),
                labels: labels
            ))
        case .inspectCard: return AnyView(inspectCardModal)
        case .inspectLamp: return AnyView(inspectLampModal)
        case .inspectTicket: return AnyView(inspectTicketModal)
        case .inspectKeyBlade: return AnyView(inspectKeyBladeModal)
        case let .inspectItem(itemID): return AnyView(inspectItemModal(itemID: itemID))
        case .herbDrawers: return AnyView(herbDrawersModal)
        case .parchmentReveal: return AnyView(parchmentRevealModal)
        case .breakerPanel: return AnyView(breakerPanelModal)
        case .starScope: return AnyView(starScopeModal)
        case .gearRatio: return AnyView(gearRatioModal)
        case .mirrorClock: return AnyView(mirrorClockModal)
        case .easelGuide: return AnyView(easelGuideModal)
        case .pipeRouter: return AnyView(pipeRouterModal)
        case .polybiusMatrix: return AnyView(polybiusMatrixModal)
        case .bullionMagnify: return AnyView(bullionMagnifyModal)
        case .bankerScale: return AnyView(bankerScaleModal)
        case .r11Goban: return AnyView(r11GobanModal)
        case .r12Corset: return AnyView(r12CorsetModal)
        case .r12VanityMirrors: return AnyView(r12VanityMirrorsModal)
        case .r12AriaScore: return AnyView(r12AriaScoreModal)
        case .inspectFilmReel: return AnyView(inspectFilmReelModal)
        case .r13PortholeSlates: return AnyView(r13PortholeSlatesModal)
        case .r14DualBus: return AnyView(r14DualBusModal)
        case .r14MorseWindow: return AnyView(r14MorseWindowModal)
        case .r15LeadType: return AnyView(r15LeadTypeModal)
        case .r15LetterLock: return AnyView(r15LetterLockModal)
        case .inspectBrayer: return AnyView(inspectBrayerModal)
        case .r15ProofGauge: return AnyView(r15ProofGaugeModal)
        case .r16Hourglass: return AnyView(r16HourglassModal)
        case .r16Hieroglyphs: return AnyView(r16HieroglyphsModal)
        case .r16AzimuthLock: return AnyView(r16AzimuthLockModal)
        case .r17Manifold: return AnyView(r17ManifoldModal)
        case .r17SonarGrid: return AnyView(r17SonarGridModal)
        case .inspectHatchWheel: return AnyView(inspectHatchWheelModal)
        case .r18Sundial: return AnyView(r18SundialModal)
        case .r18BellRopes: return AnyView(r18BellRopesModal)
        case .r19Switchboard: return AnyView(r19SwitchboardModal)
        case .r19Enlarger: return AnyView(r19EnlargerModal)
        case .r19ChemicalTrays: return AnyView(r19ChemicalTraysModal)
        case .r20LogicBoard: return AnyView(r20LogicBoardModal)
        case .r20GasPanel: return AnyView(r20GasPanelModal)
        case .r21Clamps: return AnyView(r21ClampsModal)
        case .r21CaliperRack: return AnyView(r21CaliperRackModal)
        case .r21Strings: return AnyView(r21StringsModal)
        case .r22LitmusLab: return AnyView(r22LitmusLabModal)
        case .r22Pharmacopoeia: return AnyView(r22PharmacopoeiaModal)
        case .r23Metronome: return AnyView(r23MetronomeModal)
        case .r23Keyboard: return AnyView(r23KeyboardModal)
        case .r24StatueUV: return AnyView(r24StatueUVModal)
        case .r24GoldenDividers: return AnyView(r24GoldenDividersModal)
        case .r24TorqueLever: return AnyView(r24TorqueLeverModal)
        case .inspectEggKey: return AnyView(inspectEggKeyModal)
        case .r25AlloySlips: return AnyView(r25AlloySlipsModal)
        case .r25KaratWheel: return AnyView(r25KaratWheelModal)
        case .r26AnnealingKiln: return AnyView(r26AnnealingKilnModal)
        case .r26MuranoPrisms: return AnyView(r26MuranoPrismsModal)
        case .r27IlluminatedFolio: return AnyView(r27IlluminatedFolioModal)
        case .r27CaesarDisk: return AnyView(r27CaesarDiskModal)
        case .r27ReliquaryLock: return AnyView(r27ReliquaryLockModal)
        case .r28BlaeuChart: return AnyView(r28BlaeuChartModal)
        case .r28Sextant: return AnyView(r28SextantModal)
        case .inspectTinPlate: return AnyView(inspectTinPlateModal)
        case .r29IndicatorCard: return AnyView(r29IndicatorCardModal)
        case .r29BoilerManifold: return AnyView(r29BoilerManifoldModal)
        case .r29ThrottleQuadrant: return AnyView(r29ThrottleQuadrantModal)
        case .r30BallastRack: return AnyView(r30BallastRackModal)
        case .r30BarographLock: return AnyView(r30BarographLockModal)
        case .inspectRudderKey: return AnyView(inspectRudderKeyModal)
        case .r31SignalBook: return AnyView(r31SignalBookModal)
        case .r31Telegraph: return AnyView(r31TelegraphModal)
        case .inspectKelvinBall: return AnyView(inspectKelvinBallModal)
        case .r31BinnacleDial: return AnyView(r31BinnacleDialModal)
        case .inspectTapeSplice: return AnyView(inspectTapeSpliceModal)
        case .r32SuperhetConsole: return AnyView(r32SuperhetConsoleModal)
        case .r33MimicBoard: return AnyView(r33MimicBoardModal)
        case .r33LeverFrame: return AnyView(r33LeverFrameModal)
        case .inspectDeadmanKey: return AnyView(inspectDeadmanKeyModal)
        case .r34PenstockValves: return AnyView(r34PenstockValvesModal)
        case .r34Synchroscope: return AnyView(r34SynchroscopeModal)
        case .inspectBreakerArm: return AnyView(inspectBreakerArmModal)
        case .inspectArgandBurner: return AnyView(inspectArgandBurnerModal)
        case .r35FresnelOptics: return AnyView(r35FresnelOpticsModal)
        case .r35FlashList: return AnyView(r35FlashListModal)
        case .r36FuelCrossfeed: return AnyView(r36FuelCrossfeedModal)
        case .inspectMagnetoKey: return AnyView(inspectMagnetoKeyModal)
        case .r36CockpitDash: return AnyView(r36CockpitDashModal)
        case .r37SmeltingChart: return AnyView(r37SmeltingChartModal)
        case .r37DamperRack: return AnyView(r37DamperRackModal)
        case .inspectCrucible: return AnyView(inspectCrucibleModal)
        case .inspectPinion16: return AnyView(inspectPinion16Modal)
        case .r38Gearbox: return AnyView(r38GearboxModal)
        case .r39ZelligeWall: return AnyView(r39ZelligeWallModal)
        case .inspectCopperEwer: return AnyView(inspectCopperEwerModal)
        case .r39MirrorCipher: return AnyView(r39MirrorCipherModal)
        case .r40SpiceMatrix: return AnyView(r40SpiceMatrixModal)
        case .r40OttomanScale: return AnyView(r40OttomanScaleModal)
        case .inspectOttomanKey: return AnyView(inspectOttomanKeyModal)
        case .inspectFunzutsu: return AnyView(inspectFunzutsuModal)
        case .r41MakieStencil: return AnyView(r41MakieStencilModal)
        case .r41MuroBox: return AnyView(r41MuroBoxModal)
        case .r42PrayerWheels: return AnyView(r42PrayerWheelsModal)
        case .inspectSingingMallet: return AnyView(inspectSingingMalletModal)
        case .r42SingingBowls: return AnyView(r42SingingBowlsModal)
        case .inspectPapyrusShard: return AnyView(inspectPapyrusShardModal)
        case .r43LightTable: return AnyView(r43LightTableModal)
        case .r43Nilometer: return AnyView(r43NilometerModal)
        case .r44EquinoxDial: return AnyView(r44EquinoxDialModal)
        case .inspectSluicePlug: return AnyView(inspectSluicePlugModal)
        case .r44CisternCascade: return AnyView(r44CisternCascadeModal)
        case .r45AlicatadoGrid: return AnyView(r45AlicatadoGridModal)
        case .inspectChannelPin: return AnyView(inspectChannelPinModal)
        case .r45AbjadFountain: return AnyView(r45AbjadFountainModal)
        case .r46QuipuReader: return AnyView(r46QuipuReaderModal)
        case .r46Intihuatana: return AnyView(r46IntihuatanaModal)
        case .inspectIncaPin: return AnyView(inspectIncaPinModal)
        case .r47SeismoDrum: return AnyView(r47SeismoDrumModal)
        case .inspectDividersW5: return AnyView(inspectDividersW5Modal)
        case .r47TriangulationMap: return AnyView(r47TriangulationMapModal)
        case .r48Plugboard: return AnyView(r48PlugboardModal)
        case .r48EnigmaRotor: return AnyView(r48EnigmaRotorModal)
        case .inspectHutKey: return AnyView(inspectHutKeyModal)
        case .r49PunchCard: return AnyView(r49PunchCardModal)
        case .inspectTapeReel: return AnyView(inspectTapeReelModal)
        case .r49BootSwitches: return AnyView(r49BootSwitchesModal)
        case .r50IsobarChart: return AnyView(r50IsobarChartModal)
        case .inspectValveWheel: return AnyView(inspectValveWheelModal)
        case .r50HeliumManifold: return AnyView(r50HeliumManifoldModal)
        case .r50Barometer: return AnyView(r50BarometerModal)
        case .inspectGlassCarrier: return AnyView(inspectGlassCarrierModal)
        case .r51MicroficheViewer: return AnyView(r51MicroficheViewerModal)
        case .r51ProtocolBook: return AnyView(r51ProtocolBookModal)
        case .r52RadarPlot: return AnyView(r52RadarPlotModal)
        case .inspectLaunchKeyB: return AnyView(inspectLaunchKeyBModal)
        case .r52DualConsole: return AnyView(r52DualConsoleModal)
        case .r53GeigerLog: return AnyView(r53GeigerLogModal)
        case .inspectCoilFuse: return AnyView(inspectCoilFuseModal)
        case .r53CloudChamber: return AnyView(r53CloudChamberModal)
        case .r54Thermostat: return AnyView(r54ThermostatModal)
        case .inspectDeicer: return AnyView(inspectDeicerModal)
        case .r54SeedGrid: return AnyView(r54SeedGridModal)
        case .inspectNotepad: return AnyView(inspectNotepadModal)
        case .r55BlindsControl: return AnyView(r55BlindsControlModal)
        case .r55CaseBoard: return AnyView(r55CaseBoardModal)
        case .r56MixingConsole: return AnyView(r56MixingConsoleModal)
        case .inspectAudioCable: return AnyView(inspectAudioCableModal)
        case .r56PatchBay: return AnyView(r56PatchBayModal)
        case .r57PatternTable: return AnyView(r57PatternTableModal)
        case .r57MirrorSpec: return AnyView(r57MirrorSpecModal)
        case .inspectClaspHook: return AnyView(inspectClaspHookModal)
        case .r57MannequinDials: return AnyView(r57MannequinDialsModal)
        case .r58RecipeLedger: return AnyView(r58RecipeLedgerModal)
        case .r58SousVide: return AnyView(r58SousVideModal)
        case .inspectFreezerLever: return AnyView(inspectFreezerLeverModal)
        case .r59ChalkLedger: return AnyView(r59ChalkLedgerView)
        case .r59PupitreRack: return AnyView(r59PupitreRackView)
        case .inspectSabreBlade: return AnyView(inspectSabreBladeView)
        case .r60HouseRules: return AnyView(r60HouseRulesView)
        case .r60RouletteWheel: return AnyView(r60RouletteWheelView)
        case .r60PokerTable: return AnyView(r60PokerTableView)
        case .inspectRakeHead: return AnyView(inspectRakeHeadView)
        case .r61GuestLedger: return AnyView(r61GuestLedgerView)
        case .r61PigeonholeRack: return AnyView(r61PigeonholeRackView)
        case .inspectPulleyShaft: return AnyView(inspectPulleyShaftView)
        case .r62TokonomaScroll: return AnyView(r62TokonomaScrollView)
        case .r62KumikoBox: return AnyView(r62KumikoBoxView)
        case .inspectJoinerySpline: return AnyView(inspectJoinerySplineView)
        case .r63PerpetualCal: return AnyView(r63PerpetualCalView)
        case .r63TourbillonScope: return AnyView(r63TourbillonScopeView)
        case .inspectWatchCrystal: return AnyView(inspectWatchCrystalView)
        case .r64WoolSwatches: return AnyView(r64WoolSwatchesView)
        case .r64TriptychMirror: return AnyView(r64TriptychMirrorView)
        case .inspectHingePin: return AnyView(inspectHingePinView)
        case .r65CoreTrough: return AnyView(r65CoreTroughView)
        case .r65ThermalExtractor: return AnyView(r65ThermalExtractorView)
        case .inspectLanceBarrel: return AnyView(inspectLanceBarrelView)
        case .r66ManifoldControl: return AnyView(r66ManifoldControlView)
        case .r66PressureLog: return AnyView(r66PressureLogView)
        case .inspectWheelRim: return AnyView(inspectWheelRimView)
        case .r67HalitePrism: return AnyView(r67HalitePrismView)
        case .r67DavyChimney: return AnyView(r67DavyChimneyView)
        case .inspectBrakeBar: return AnyView(inspectBrakeBarView)
        case .r68FlirSpectra: return AnyView(r68FlirSpectraView)
        case .r68SulfurChart: return AnyView(r68SulfurChartView)
        case .inspectKeyHousing: return AnyView(inspectKeyHousingView)
        case .hint: return AnyView(hintModal)
        case .roomMenu: return AnyView(roomMenuModal)
        case .victory: return AnyView(victoryModal)
        }
    }

    // MARK: - Modal Card Shell
    func modalCard<Content: View>(title: String, maxWidth: CGFloat = 450, showClose: Bool = true, @ViewBuilder content: () -> Content) -> some View {
        VStack(spacing: 0) {
            HStack {
                Text(title)
                    .font(.system(size: 16, weight: .bold))
                    .foregroundColor(.white)
                Spacer()
                if showClose {
                    Button {
                        store.closeOverlay()
                    } label: {
                        Image(systemName: "xmark")
                            .font(.system(size: 12, weight: .bold))
                            .foregroundColor(.white.opacity(0.85))
                            .frame(width: 28, height: 28)
                            .background(Color.white.opacity(0.1))
                            .clipShape(RoundedRectangle(cornerRadius: 8))
                    }
                }
            }
            .padding(.horizontal, 16)
            .padding(.vertical, 12)
            .background(Color.white.opacity(0.04))

            Divider().background(Color.white.opacity(0.12))

            VStack(spacing: 14) {
                content()
            }
            .padding(18)
        }
        .frame(maxWidth: maxWidth)
        .background(Color(red: 0.10, green: 0.09, blue: 0.08))
        .overlay(
            RoundedRectangle(cornerRadius: 16)
                .stroke(Color.white.opacity(0.18), lineWidth: 1)
        )
        .clipShape(RoundedRectangle(cornerRadius: 16))
        .shadow(color: .black.opacity(0.82), radius: 28, y: 12)
    }

    // MARK: - 1. Tactile Paper Note
    private func noteModal(title: String, subtitle: String, text: String) -> some View {
        modalCard(title: "📄 \(title)") {
            VStack(alignment: .leading, spacing: 10) {
                if !subtitle.isEmpty {
                    Text(subtitle)
                        .font(.system(size: 11, weight: .bold))
                        .tracking(1.4)
                        .foregroundColor(Color(red: 0.35, green: 0.28, blue: 0.20).opacity(0.75))
                }
                Text(text)
                    .font(.custom("Georgia", size: 15.5))
                    .lineSpacing(5)
                    .foregroundColor(Color(red: 0.17, green: 0.14, blue: 0.11))
                    .fixedSize(horizontal: false, vertical: true)
            }
            .frame(maxWidth: .infinity, alignment: .leading)
            .padding(20)
            .background(
                LinearGradient(
                    colors: [Color(red: 0.97, green: 0.95, blue: 0.89), Color(red: 0.90, green: 0.86, blue: 0.77)],
                    startPoint: .topLeading, endPoint: .bottomTrailing
                )
            )
            .clipShape(RoundedRectangle(cornerRadius: 8))
            .shadow(color: .black.opacity(0.4), radius: 10, y: 5)

            primaryButton(store.L("Put Down", "放回原处")) { store.closeOverlay() }
        }
    }

    // MARK: - 2. Safe Keypad / Brass Code Lock
    private func keypadModal(id: String, target: String, digits: Int, title: String, subtitle: String, labels: [String]) -> some View {
        modalCard(title: "🔐 \(title)", maxWidth: 365) {
            VStack(spacing: 12) {
                if !labels.isEmpty {
                    HStack(spacing: 12) {
                        ForEach(Array(labels.enumerated()), id: \.offset) { _, sym in
                            Text(sym)
                                .font(.system(size: 13, weight: .bold))
                                .foregroundColor(Color(red: 0.90, green: 0.72, blue: 0.41))
                                .frame(maxWidth: .infinity)
                        }
                    }
                    .padding(.horizontal, 8)
                }

                let padded = store.keypadInput + String(repeating: "_", count: max(0, digits - store.keypadInput.count))
                let spaced = padded.map { String($0) }.joined(separator: " ")

                Text(spaced)
                    .font(.system(size: 28, weight: .heavy, design: .monospaced))
                    .foregroundColor(store.keypadError ? Color(red: 1.0, green: 0.42, blue: 0.42) : Color(red: 0.37, green: 0.95, blue: 0.65))
                    .frame(maxWidth: .infinity)
                    .frame(height: 52)
                    .background(Color(red: 0.04, green: 0.08, blue: 0.06))
                    .overlay(RoundedRectangle(cornerRadius: 8).stroke(Color.white.opacity(0.16), lineWidth: 1.2))
                    .clipShape(RoundedRectangle(cornerRadius: 8))

                LazyVGrid(columns: Array(repeating: GridItem(.flexible(), spacing: 8), count: 3), spacing: 8) {
                    ForEach(1...9, id: \.self) { n in
                        kpButton("\(n)", isFn: false) { store.pressKeypad(id: id, key: "\(n)", target: target, digits: digits) }
                    }
                    kpButton(store.L("CLR", "清除"), isFn: true) { store.pressKeypad(id: id, key: "clr", target: target, digits: digits) }
                    kpButton("0", isFn: false) { store.pressKeypad(id: id, key: "0", target: target, digits: digits) }
                    kpButton("OK", isFn: true) { store.pressKeypad(id: id, key: "ok", target: target, digits: digits) }
                }
            }
            .padding(16)
            .background(Color(red: 0.14, green: 0.15, blue: 0.16))
            .overlay(RoundedRectangle(cornerRadius: 12).stroke(Color.white.opacity(0.2), lineWidth: 1.5))
            .clipShape(RoundedRectangle(cornerRadius: 12))

            Text(subtitle)
                .font(.system(size: 12.5))
                .foregroundColor(.white.opacity(0.68))
                .multilineTextAlignment(.center)
        }
    }

    private func kpButton(_ label: String, isFn: Bool, action: @escaping () -> Void) -> some View {
        Button(action: action) {
            Text(label)
                .font(.system(size: isFn ? 13 : 18, weight: .bold))
                .foregroundColor(isFn ? Color(red: 0.90, green: 0.72, blue: 0.41) : .white)
                .frame(maxWidth: .infinity)
                .frame(height: 46)
                .background(
                    LinearGradient(
                        colors: [Color(red: 0.24, green: 0.25, blue: 0.27), Color(red: 0.15, green: 0.16, blue: 0.18)],
                        startPoint: .top, endPoint: .bottom
                    )
                )
                .overlay(RoundedRectangle(cornerRadius: 9).stroke(Color.white.opacity(0.2), lineWidth: 1))
                .clipShape(RoundedRectangle(cornerRadius: 9))
        }
    }

    // MARK: - 3. Room 01 Navy Card + Manual UV Torch Inspection
    private var inspectCardModal: some View {
        let holdingUV = store.selectedItem == "uvLight"
        let hasUV = store.inv.contains("uvLight")
        return modalCard(title: "🔍 \(store.L("Navy Security Card", "深蓝密纹卡"))") {
            ZStack {
                RoundedRectangle(cornerRadius: 14)
                    .fill(
                        LinearGradient(
                            colors: [Color(red: 0.06, green: 0.11, blue: 0.20), Color(red: 0.10, green: 0.17, blue: 0.30), Color(red: 0.05, green: 0.08, blue: 0.16)],
                            startPoint: .topLeading, endPoint: .bottomTrailing
                        )
                    )
                    .overlay(
                        RoundedRectangle(cornerRadius: 14)
                            .stroke(holdingUV && !store.uvBeamOn ? Color.purple.opacity(0.9) : Color.blue.opacity(0.35), lineWidth: holdingUV ? 2.2 : 1.4)
                    )

                VStack {
                    HStack {
                        Text("SUITE 408 · SECURITY")
                            .font(.system(size: 10, weight: .bold))
                            .tracking(2)
                            .foregroundColor(.white.opacity(0.55))
                        Spacer()
                        RoundedRectangle(cornerRadius: 4)
                            .fill(LinearGradient(colors: [Color(red: 0.91, green: 0.78, blue: 0.49), Color(red: 0.65, green: 0.50, blue: 0.22)], startPoint: .topLeading, endPoint: .bottomTrailing))
                            .frame(width: 36, height: 26)
                    }
                    Spacer()
                    HStack {
                        Text(store.uvBeamOn ? store.L("UV-A 365nm FLUORESCENCE ACTIVE", "紫外线荧光已显影") : store.L("Surface appears completely blank...", "卡面看起来空无一物……"))
                            .font(.system(size: 11))
                            .foregroundColor(.white.opacity(0.45))
                        Spacer()
                    }
                }
                .padding(18)

                if store.uvBeamOn {
                    RadialGradient(colors: [Color.purple.opacity(0.55), Color.purple.opacity(0.18), Color.clear], center: .center, startRadius: 10, endRadius: 170)
                        .clipShape(RoundedRectangle(cornerRadius: 14))
                    VStack(spacing: 4) {
                        Text("SAFE CODE").font(.system(size: 10, weight: .bold)).tracking(2.5).foregroundColor(Color(red: 0.91, green: 0.84, blue: 1.0))
                        Text("4827").font(.system(size: 38, weight: .black, design: .monospaced)).tracking(8).foregroundColor(Color(red: 0.86, green: 0.72, blue: 1.0)).shadow(color: .purple, radius: 12)
                    }
                }
            }
            .frame(maxWidth: 360)
            .aspectRatio(1.58, contentMode: .fit)
            .onTapGesture { store.handleAction("shineCard") }

            Text(
                store.uvBeamOn ? store.L("🔦 UV-A 365nm active — tap card to switch off.", "🔦 紫外线手电照射中 — 再次点击卡片可关闭。")
                : holdingUV ? store.L("✋ Holding UV Torch — tap directly on the card above!", "✋ 已手持紫外线手电 — 直接点击上方卡片即可照射显影！")
                : hasUV ? store.L("Pick UV Torch in the right toolbox first, then tap the card.", "请先点击右侧工具箱的「紫外线手电」，再点击上方卡片照射。")
                : store.L("Looks blank under daylight. Find a UV light source!", "自然光下什么也看不见，需要找一支紫外线手电照照看！")
            )
            .font(.system(size: 12.5, weight: holdingUV ? .bold : .regular))
            .foregroundColor(holdingUV ? Color(red: 0.90, green: 0.72, blue: 0.41) : .white.opacity(0.75))
            .multilineTextAlignment(.center)

            secondaryButton(store.L("Close", "关闭")) { store.closeOverlay() }
        }
    }

    // MARK: - 4. Room 03 Spirit Lamp Ignition (Manual Toolbox Combine)
    private var inspectLampModal: some View {
        let isLit = store.flags.contains("r3_lamp_lit")
        let holdingLighter = store.selectedItem == "flintLighter"
        let hasLighter = store.inv.contains("flintLighter")
        return modalCard(title: "🔍 \(store.L("Brass Spirit Oil Lamp", "黄铜酒精油灯"))") {
            ZStack {
                RoundedRectangle(cornerRadius: 16)
                    .fill(
                        RadialGradient(
                            colors: isLit
                                ? [Color.orange.opacity(0.42), Color(red: 0.14, green: 0.10, blue: 0.06)]
                                : [Color.white.opacity(0.08), Color(red: 0.08, green: 0.08, blue: 0.08)],
                            center: .center, startRadius: 8, endRadius: 150
                        )
                    )
                    .overlay(
                        RoundedRectangle(cornerRadius: 16)
                            .stroke(holdingLighter && !isLit ? Color.orange.opacity(0.9) : Color.white.opacity(0.18), lineWidth: holdingLighter ? 2.2 : 1.2)
                    )

                VStack(spacing: 10) {
                    Image(systemName: isLit ? "flame.fill" : "lamp.desk.fill")
                        .font(.system(size: 56))
                        .foregroundColor(isLit ? Color.orange : Color(red: 0.85, green: 0.72, blue: 0.44))
                        .shadow(color: isLit ? .orange : .clear, radius: 18)
                    Text(isLit ? store.L("BURNING STEADILY", "火苗已稳定燃亮") : store.L("Unlit cotton wick — dry & ready", "灯芯尚未点燃"))
                        .font(.system(size: 12, weight: .bold))
                        .tracking(1.2)
                        .foregroundColor(isLit ? Color(red: 1.0, green: 0.82, blue: 0.48) : .white.opacity(0.65))
                }
            }
            .frame(maxWidth: 320, minHeight: 165)
            .onTapGesture { store.handleAction("igniteLamp") }

            Text(
                isLit ? store.L("🔥 Spirit lamp is lit! Pick Lit Lamp in toolbox to heat the parchment.", "🔥 酒精灯已点燃！在右侧选中「燃亮酒精灯」放到羊皮纸下方烘烤。")
                : holdingLighter ? store.L("✋ Holding Flint Lighter — tap the lamp wick above to ignite!", "✋ 已手持黄铜打火机 — 直接点击上方灯芯点燃！")
                : hasLighter ? store.L("Pick Flint Lighter from the right toolbox first, then tap the lamp!", "请先点击右侧工具箱的「黄铜打火机」，再点击上方油灯点燃！")
                : store.L("Needs a flame source to ignite the wick. Search behind the shutters!", "需要火源才能点燃灯芯，去百叶窗那边找找打火机！")
            )
            .font(.system(size: 12.5, weight: holdingLighter ? .bold : .regular))
            .foregroundColor(isLit ? Color(red: 0.40, green: 0.90, blue: 0.58) : (holdingLighter ? .orange : .white.opacity(0.75)))
            .multilineTextAlignment(.center)

            secondaryButton(store.L("Close", "关闭")) { store.closeOverlay() }
        }
    }

    // MARK: - 5. Room 06 First-Class Train Ticket + Manual Ticket Punch (HARDCORE Route Mask)
    private var inspectTicketModal: some View {
        let punched = store.flags.contains("r6_ticket_punched")
        let holdingPunch = store.selectedItem == "ticketPunch"
        let hasPunch = store.inv.contains("ticketPunch")
        return modalCard(title: "🎫 \(store.L("Orient Express First-Class Ticket", "东方快车头等车票"))") {
            VStack(spacing: 12) {
                HStack {
                    Text("ORIENT EXPRESS · 1928")
                        .font(.system(size: 10.5, weight: .heavy))
                        .tracking(2)
                        .foregroundColor(Color(red: 0.45, green: 0.25, blue: 0.12))
                    Spacer()
                    Text(punched ? store.L("MASK PUNCHED ★", "已打孔显影 ★") : store.L("UNPUNCHED", "未打孔"))
                        .font(.system(size: 10, weight: .heavy))
                        .padding(.horizontal, 8).padding(.vertical, 3)
                        .background(punched ? Color.green.opacity(0.25) : Color.brown.opacity(0.18))
                        .foregroundColor(punched ? Color(red: 0.12, green: 0.45, blue: 0.20) : Color(red: 0.45, green: 0.25, blue: 0.12))
                        .clipShape(Capsule())
                }

                Divider().background(Color.brown.opacity(0.35))

                HStack(spacing: 8) {
                    ForEach(["VENICE", "MILAN", "ZURICH", "VIENNA"], id: \.self) { stop in
                        VStack(spacing: 4) {
                            Text(stop)
                                .font(.system(size: 9, weight: .heavy))
                                .foregroundColor(Color(red: 0.40, green: 0.24, blue: 0.12))
                            ZStack {
                                Circle()
                                    .fill(punched ? Color(red: 0.14, green: 0.11, blue: 0.09) : Color.brown.opacity(0.14))
                                    .frame(width: 44, height: 44)
                                if punched {
                                    Text("HH:M•")
                                        .font(.system(size: 9.5, weight: .black, design: .monospaced))
                                        .foregroundColor(Color(red: 0.96, green: 0.82, blue: 0.44))
                                } else {
                                    Text("•")
                                        .font(.system(size: 20, weight: .bold))
                                        .foregroundColor(Color.brown.opacity(0.5))
                                }
                            }
                        }
                        .frame(maxWidth: .infinity)
                    }
                }

                Text(punched
                     ? store.L("RETURN ORDER (Venice → Milan → Zurich → Vienna)\nExtract the MINUTES TENS-DIGIT of each station's arrival time!", "返程顺序（威尼斯 → 米兰 → 苏黎世 → 维也纳）\n读取每站到达时间的「分钟十位数字」作为 4 位密码！")
                     : store.L("Punch this ticket with a Conductor's Ticket Punch to reveal the hidden cipher mask!", "用列车长检票钳打孔，显影隐藏的时刻表密码提取规则！"))
                    .font(.custom("Georgia", size: 12.5))
                    .foregroundColor(Color(red: 0.32, green: 0.20, blue: 0.10))
                    .multilineTextAlignment(.center)
            }
            .padding(18)
            .background(
                LinearGradient(
                    colors: [Color(red: 0.98, green: 0.94, blue: 0.84), Color(red: 0.91, green: 0.83, blue: 0.67)],
                    startPoint: .topLeading, endPoint: .bottomTrailing
                )
            )
            .overlay(
                RoundedRectangle(cornerRadius: 10)
                    .stroke(holdingPunch && !punched ? Color.orange : Color(red: 0.65, green: 0.48, blue: 0.22), lineWidth: holdingPunch ? 2.5 : 1.5)
            )
            .clipShape(RoundedRectangle(cornerRadius: 10))
            .onTapGesture { store.handleAction("punchTicket") }

            Text(
                punched ? store.L("✓ Mask punched! Cross-reference with the Alpine Window Timetable to compute the 4 digits.", "✓ 规则已显现！结合车窗时刻表算出各站到达时间，提取 4 位密码。")
                : holdingPunch ? store.L("✋ Holding Ticket Punch — tap directly on the ticket above!", "✋ 已手持检票钳 — 直接点击上方车票打孔！")
                : hasPunch ? store.L("Pick Ticket Punch from the right toolbox first, then tap the ticket!", "请先点右侧工具箱选中「列车检票钳」，再点击上方车票！")
                : store.L("Find the Conductor's Ticket Punch behind the burgundy window curtains first.", "先去拉开车窗绒布窗帘寻找列车长检票钳。")
            )
            .font(.system(size: 12.5, weight: holdingPunch ? .bold : .regular))
            .foregroundColor(punched ? Color(red: 0.40, green: 0.90, blue: 0.58) : (holdingPunch ? Color(red: 0.95, green: 0.78, blue: 0.40) : .white.opacity(0.75)))
            .multilineTextAlignment(.center)

            secondaryButton(store.L("Close", "关闭")) { store.closeOverlay() }
        }
    }

    // MARK: - 6. Room 10 2-Part Master Key Assembly (Blade + Bow)
    private var inspectKeyBladeModal: some View {
        let forged = store.flags.contains("r10_key_forged")
        let holdingBow = store.selectedItem == "keyBow"
        let hasBow = store.inv.contains("keyBow")
        return modalCard(title: "🔑 \(store.L("Titanium Key Blade Assembly", "金库总钥匙拼装"))") {
            ZStack {
                RoundedRectangle(cornerRadius: 16)
                    .fill(Color.white.opacity(0.06))
                    .overlay(
                        RoundedRectangle(cornerRadius: 16)
                            .stroke(holdingBow && !forged ? Color(red: 0.96, green: 0.80, blue: 0.36) : Color.white.opacity(0.18), lineWidth: holdingBow ? 2.4 : 1.2)
                    )

                VStack(spacing: 12) {
                    Image(systemName: forged ? "key.horizontal.fill" : "hammer.fill")
                        .font(.system(size: 56))
                        .foregroundColor(forged ? Color(red: 0.98, green: 0.82, blue: 0.36) : Color(red: 0.78, green: 0.84, blue: 0.92))
                        .shadow(color: forged ? Color.yellow.opacity(0.55) : .clear, radius: 16)
                    Text(forged
                         ? store.L("COMPLETE VAULT MASTER KEY FORGED!", "钛钢黄铜金库总钥匙已拼装完成！")
                         : store.L("Machined Titanium Blade — Missing Brass Grip Bow", "精密钛钢钥匙齿杆 — 缺少黄铜雕花握柄"))
                        .font(.system(size: 12.5, weight: .bold))
                        .foregroundColor(forged ? Color(red: 0.42, green: 0.92, blue: 0.62) : .white.opacity(0.75))
                        .multilineTextAlignment(.center)
                }
                .padding(20)
            }
            .frame(maxWidth: 340, minHeight: 160)
            .onTapGesture { store.handleAction("assembleVaultKey") }

            Text(
                forged ? store.L("✓ Vault Master Key added to your toolbox! Ready for the circular bank vault door.", "✓ 金库总钥匙已收入右侧工具箱！可以去开圆形大金库门了。")
                : holdingBow ? store.L("✋ Holding Key Grip Bow — tap the Titanium Blade above to lock together!", "✋ 已手持雕花钥匙握柄 — 直接点击上方钛钢齿杆合体组装！")
                : hasBow ? store.L("Pick Key Grip Bow in the right toolbox first, then tap the blade above!", "请先点右侧工具箱选中「雕花钥匙握柄」，再点击上方齿杆拼装！")
                : store.L("Unlock the wall security shutter terminal first to find the matching Brass Key Grip Bow.", "先输入密码打开墙上的安全卷帘门，找到配套的黄铜钥匙握柄。")
            )
            .font(.system(size: 12.5, weight: holdingBow ? .bold : .regular))
            .foregroundColor(forged ? Color(red: 0.42, green: 0.92, blue: 0.62) : (holdingBow ? Color(red: 0.96, green: 0.80, blue: 0.36) : .white.opacity(0.75)))
            .multilineTextAlignment(.center)

            secondaryButton(store.L("Close", "关闭")) { store.closeOverlay() }
        }
    }

    // MARK: - 7. Room 03 4-Drawer Herb Sequence Puzzle
    private var herbDrawersModal: some View {
        let herbs: [(id: String, en: String, zh: String, sym: String)] = [
            ("sage", "Sage", "鼠尾草", "leaf.fill"),
            ("lavender", "Lavender", "薰衣草", "sparkles"),
            ("clove", "Clove", "丁香", "staroflife.fill"),
            ("mint", "Mint", "薄荷", "drop.fill")
        ]
        return modalCard(title: "🌿 \(store.L("Apothecary Herb Drawers", "药草柜机关抽屉"))", maxWidth: 420) {
            Text(store.L("Pull the 4 brass herb drawers in the exact sequence from the windowsill recipe.", "按窗台配方卡上的精确顺序依次拉动 4 个药草抽屉，触发隐藏机械锁。"))
                .font(.system(size: 12.5))
                .foregroundColor(.white.opacity(0.75))
                .multilineTextAlignment(.center)

            HStack(spacing: 8) {
                ForEach(0..<4, id: \.self) { idx in
                    let chosen = idx < store.herbSequence.count ? store.herbSequence[idx] : nil
                    let label = herbs.first(where: { $0.id == chosen }).map { store.L($0.en, $0.zh) } ?? "—"
                    Text("\(idx + 1). \(label)")
                        .font(.system(size: 11.5, weight: .bold))
                        .foregroundColor(chosen != nil ? Color(red: 0.90, green: 0.72, blue: 0.41) : .white.opacity(0.4))
                        .padding(.horizontal, 8).padding(.vertical, 5)
                        .background(Color.white.opacity(0.06))
                        .clipShape(Capsule())
                }
            }

            VStack(spacing: 10) {
                ForEach(herbs, id: \.id) { herb in
                    let picked = store.herbSequence.contains(herb.id)
                    Button { store.tapHerbDrawer(herb.id) } label: {
                        HStack {
                            Image(systemName: herb.sym)
                                .foregroundColor(picked ? Color(red: 0.40, green: 0.90, blue: 0.58) : Color(red: 0.90, green: 0.72, blue: 0.41))
                                .frame(width: 24)
                            Text(store.L(herb.en, herb.zh))
                                .font(.system(size: 15, weight: .bold))
                                .foregroundColor(.white)
                            Spacer()
                            RoundedRectangle(cornerRadius: 6)
                                .fill(Color(red: 0.74, green: 0.58, blue: 0.30))
                                .frame(width: 44, height: 14)
                                .overlay(Text(picked ? "✓" : "").font(.system(size: 10, weight: .bold)).foregroundColor(.black))
                        }
                        .padding(.horizontal, 16).padding(.vertical, 13)
                        .background(LinearGradient(colors: [Color(red: 0.25, green: 0.16, blue: 0.10), Color(red: 0.18, green: 0.11, blue: 0.07)], startPoint: .top, endPoint: .bottom))
                        .overlay(RoundedRectangle(cornerRadius: 10).stroke(picked ? Color(red: 0.40, green: 0.90, blue: 0.58) : Color(red: 0.65, green: 0.48, blue: 0.26).opacity(0.55), lineWidth: 1.5))
                        .clipShape(RoundedRectangle(cornerRadius: 10))
                    }
                    .disabled(picked)
                }
            }

            HStack(spacing: 12) {
                secondaryButton(store.L("Reset Pulls", "重置顺序")) { store.herbSequence = [] }
                secondaryButton(store.L("Close", "关闭")) { store.closeOverlay() }
            }
        }
    }

    // MARK: - 8. Room 03 Heated Parchment Reveal
    private var parchmentRevealModal: some View {
        modalCard(title: "📜 \(store.L("Heated Lemon-Ink Parchment", "烘烤显影羊皮纸"))") {
            VStack(spacing: 12) {
                Text(store.L("APOTHECARY CANISTER FORMULA", "药草密码罐配方"))
                    .font(.system(size: 10.5, weight: .bold)).tracking(2)
                    .foregroundColor(Color(red: 0.45, green: 0.26, blue: 0.10).opacity(0.75))
                Text("3  8  5")
                    .font(.system(size: 40, weight: .black, design: .serif)).tracking(6)
                    .foregroundColor(Color(red: 0.38, green: 0.18, blue: 0.06))
                Text(store.L("Warm flame scorched the invisible citrus ink into crisp dark-brown digits!", "酒精灯的温热让隐形柠檬汁墨水显影成清晰的焦糖色数字！"))
                    .font(.custom("Georgia", size: 13.5))
                    .foregroundColor(Color(red: 0.28, green: 0.18, blue: 0.10))
                    .multilineTextAlignment(.center)
            }
            .frame(maxWidth: .infinity).padding(22)
            .background(LinearGradient(colors: [Color(red: 0.96, green: 0.91, blue: 0.78), Color(red: 0.87, green: 0.77, blue: 0.58)], startPoint: .top, endPoint: .bottom))
            .clipShape(RoundedRectangle(cornerRadius: 8))

            primaryButton(store.L("Got the Code (385)", "记住密码 385")) { store.closeOverlay() }
        }
    }

    // MARK: - 9. Room 04 15A Circuit Breaker Switchboard
    private var breakerPanelModal: some View {
        let amps = [2, 4, 5, 8]
        let total = zip(amps, store.breakerSwitches).reduce(0) { $0 + ($1.1 ? $1.0 : 0) }
        return modalCard(title: "⚡ \(store.L("Observatory Circuit Breakers", "观星室主配电闸"))", maxWidth: 420) {
            Text(store.L("Toggle the breakers so total load equals exactly 15A to restore Observatory power.", "拨动下方四个配电开关，使总电流精确等于 15A 即可恢复全室电力。"))
                .font(.system(size: 12.5)).foregroundColor(.white.opacity(0.75)).multilineTextAlignment(.center)

            HStack {
                Text(store.L("CURRENT LOAD:", "当前电流：")).font(.system(size: 12, weight: .bold)).foregroundColor(.white.opacity(0.7))
                Text("\(total) A / 15 A")
                    .font(.system(size: 20, weight: .heavy, design: .monospaced))
                    .foregroundColor(total == 15 ? Color(red: 0.35, green: 0.92, blue: 0.58) : (total > 15 ? .red : Color(red: 0.94, green: 0.75, blue: 0.38)))
            }
            .padding(.horizontal, 18).padding(.vertical, 10)
            .background(Color.black.opacity(0.45)).clipShape(RoundedRectangle(cornerRadius: 10))

            HStack(spacing: 12) {
                ForEach(0..<4, id: \.self) { i in
                    let isOn = store.breakerSwitches[i]
                    Button { store.toggleBreaker(i) } label: {
                        VStack(spacing: 10) {
                            Text("\(amps[i])A").font(.system(size: 16, weight: .black, design: .monospaced)).foregroundColor(.white)
                            RoundedRectangle(cornerRadius: 6)
                                .fill(isOn ? Color(red: 0.32, green: 0.84, blue: 0.52) : Color(red: 0.25, green: 0.26, blue: 0.28))
                                .frame(width: 40, height: 58)
                                .overlay(
                                    VStack {
                                        if !isOn { Spacer() }
                                        RoundedRectangle(cornerRadius: 4).fill(Color.white.opacity(0.9)).frame(width: 30, height: 22)
                                        if isOn { Spacer() }
                                    }.padding(4)
                                )
                            Text(isOn ? "ON" : "OFF").font(.system(size: 11, weight: .bold)).foregroundColor(isOn ? Color(red: 0.38, green: 0.92, blue: 0.58) : .white.opacity(0.45))
                        }
                        .frame(maxWidth: .infinity).padding(.vertical, 14)
                        .background(Color.white.opacity(0.06))
                        .overlay(RoundedRectangle(cornerRadius: 12).stroke(isOn ? Color.green.opacity(0.75) : Color.white.opacity(0.15), lineWidth: 1.5))
                        .clipShape(RoundedRectangle(cornerRadius: 12))
                    }
                }
            }

            secondaryButton(store.L("Close", "关闭")) { store.closeOverlay() }
        }
    }

    // MARK: - 10. Room 04 Brass Telescope Starfield Eyepiece
    private var starScopeModal: some View {
        let stars: [(digit: String, x: CGFloat, y: CGFloat, size: CGFloat, glow: CGFloat)] = [
            ("9", 0.30, 0.34, 24, 18),
            ("1", 0.68, 0.28, 17, 12),
            ("6", 0.58, 0.68, 12, 8),
            ("3", 0.26, 0.66, 8, 4)
        ]
        return modalCard(title: "🔭 \(store.L("Telescope Eyepiece View", "黄铜望远镜目镜视野"))", maxWidth: 400) {
            ZStack {
                Circle().fill(RadialGradient(colors: [Color(red: 0.05, green: 0.09, blue: 0.22), Color(red: 0.01, green: 0.02, blue: 0.06)], center: .center, startRadius: 10, endRadius: 150))
                Path { p in
                    p.move(to: CGPoint(x: 130, y: 12)); p.addLine(to: CGPoint(x: 130, y: 248))
                    p.move(to: CGPoint(x: 12, y: 130)); p.addLine(to: CGPoint(x: 248, y: 130))
                }.stroke(Color(red: 0.85, green: 0.72, blue: 0.42).opacity(0.24), lineWidth: 1)

                ForEach(stars, id: \.digit) { s in
                    VStack(spacing: 3) {
                        Image(systemName: "sparkle")
                            .font(.system(size: s.size, weight: .bold))
                            .foregroundColor(Color(red: 0.98, green: 0.95, blue: 0.78))
                            .shadow(color: Color(red: 0.70, green: 0.86, blue: 1.0), radius: s.glow)
                        Text(s.digit).font(.system(size: 13, weight: .heavy, design: .monospaced)).foregroundColor(Color(red: 0.90, green: 0.82, blue: 0.56))
                    }
                    .position(x: 260 * s.x, y: 260 * s.y)
                }
            }
            .frame(width: 260, height: 260)
            .overlay(Circle().stroke(Color(red: 0.72, green: 0.56, blue: 0.28), lineWidth: 6))

            Text(store.L("Read the 4 labeled stars from BRIGHTEST (largest) to DIMMEST (smallest) for the vault code.", "按星光从「最亮最大」到「最暗最小」的顺序读取 4 位数字，即为保险箱密码。"))
                .font(.system(size: 12.5)).foregroundColor(.white.opacity(0.75)).multilineTextAlignment(.center)

            primaryButton(store.L("Step Back", "离开目镜")) { store.closeOverlay() }
        }
    }

    // MARK: - 11. Room 07 Interactive 3-Gear Meshing Ratio (6T → 8T → 12T)
    private var gearRatioModal: some View {
        let gears: [(teeth: Int, en: String, zh: String, sz: CGFloat)] = [
            (12, "12T Large Wheel", "12 齿大主轮", 42),
            (6, "6T Small Pinion", "6 齿小主动轮", 28),
            (8, "8T Medium Idler", "8 齿中过渡轮", 35)
        ]
        return modalCard(title: "⚙️ \(store.L("Escapement Gear Train", "座钟擒纵齿轮传动组"))", maxWidth: 420) {
            Text(store.L("Mount the 3 brass gears onto drive spindles 1 → 2 → 3 in ascending torque order (fewest teeth → most teeth).", "按扭矩传动比（齿数由少到多）将 3 枚黄铜齿轮依次装上 1 → 2 → 3 号主轴。"))
                .font(.system(size: 12.5)).foregroundColor(.white.opacity(0.76)).multilineTextAlignment(.center)

            HStack(spacing: 10) {
                ForEach(0..<3, id: \.self) { idx in
                    let val = idx < store.gearOrder.count ? "\(store.gearOrder[idx])T" : "—"
                    Text("\(idx + 1): \(val)")
                        .font(.system(size: 13, weight: .heavy, design: .monospaced))
                        .foregroundColor(idx < store.gearOrder.count ? Color(red: 0.94, green: 0.77, blue: 0.36) : .white.opacity(0.4))
                        .padding(.horizontal, 14).padding(.vertical, 6)
                        .background(Color.white.opacity(0.07))
                        .clipShape(Capsule())
                }
            }

            HStack(spacing: 12) {
                ForEach(gears, id: \.teeth) { g in
                    let used = store.gearOrder.contains(g.teeth)
                    Button { store.tapGear(g.teeth) } label: {
                        VStack(spacing: 8) {
                            Image(systemName: "gearshape.fill")
                                .font(.system(size: g.sz))
                                .foregroundColor(used ? Color.green : Color(red: 0.94, green: 0.77, blue: 0.36))
                            Text("\(g.teeth)T")
                                .font(.system(size: 15, weight: .black, design: .monospaced))
                                .foregroundColor(.white)
                            Text(store.L(g.en, g.zh))
                                .font(.system(size: 10, weight: .medium))
                                .foregroundColor(.white.opacity(0.68))
                                .multilineTextAlignment(.center)
                        }
                        .frame(maxWidth: .infinity, minHeight: 112)
                        .padding(8)
                        .background(Color.white.opacity(used ? 0.04 : 0.08))
                        .overlay(RoundedRectangle(cornerRadius: 12).stroke(used ? Color.green : Color(red: 0.90, green: 0.72, blue: 0.36).opacity(0.55), lineWidth: 1.5))
                        .clipShape(RoundedRectangle(cornerRadius: 12))
                    }
                    .disabled(used)
                }
            }

            HStack(spacing: 12) {
                secondaryButton(store.L("Reset Gears", "重置齿轮")) { store.gearOrder = [] }
                secondaryButton(store.L("Close", "关闭")) { store.closeOverlay() }
            }
        }
    }

    // MARK: - 12. Room 07 Horizontally Mirrored Clock Dial (Shows 08:25 → Un-mirrored 03:35 → -18m = 03:17)
    private var mirrorClockModal: some View {
        modalCard(title: "🕰️ \(store.L("Mirrored Pendulum Clock Face", "水平镜像古董座钟表盘"))", maxWidth: 400) {
            ZStack {
                Circle()
                    .fill(RadialGradient(colors: [Color(red: 0.98, green: 0.95, blue: 0.87), Color(red: 0.86, green: 0.80, blue: 0.67)], center: .center, startRadius: 10, endRadius: 125))
                    .overlay(Circle().stroke(Color(red: 0.65, green: 0.48, blue: 0.22), lineWidth: 8))

                // 12 unmarked brass hour ticks (classic mirror-clock puzzle: no Arabic numerals!)
                ForEach(0..<12, id: \.self) { h in
                    Rectangle()
                        .fill(Color(red: 0.20, green: 0.14, blue: 0.08))
                        .frame(width: h % 3 == 0 ? 4 : 2, height: h % 3 == 0 ? 16 : 9)
                        .offset(y: -96)
                        .rotationEffect(.degrees(Double(h) * 30))
                }

                // Visually reads 08:25 (Hour hand at 8 + 25/60 = 252.5°, Minute hand at 25m = 150°)
                // When horizontally reflected across 12-6 axis: real time = 03:35! Minus 18m fast drift = 03:17!
                Rectangle()
                    .fill(Color(red: 0.15, green: 0.11, blue: 0.07))
                    .frame(width: 6, height: 56)
                    .cornerRadius(3)
                    .offset(y: -26)
                    .rotationEffect(.degrees(252.5))

                Rectangle()
                    .fill(Color(red: 0.15, green: 0.11, blue: 0.07))
                    .frame(width: 3.5, height: 82)
                    .cornerRadius(2)
                    .offset(y: -38)
                    .rotationEffect(.degrees(150.0))

                Circle()
                    .fill(Color(red: 0.72, green: 0.54, blue: 0.22))
                    .frame(width: 12, height: 12)
            }
            .frame(width: 224, height: 224)
            .shadow(color: .black.opacity(0.6), radius: 14, y: 6)

            Text(store.L("Viewed through the brass inspection mirror! Un-mirror the hands horizontally, then apply the Workbench Drift Log.", "这是透过黄铜检修镜看到的镜像表盘！请先做左右水平翻转还原真实读数，再结合工作台走时误差日志校准。"))
                .font(.system(size: 12.5)).foregroundColor(.white.opacity(0.78)).multilineTextAlignment(.center)

            primaryButton(store.L("Step Back", "收回检修镜")) { store.closeOverlay() }
        }
    }

    // MARK: - 13. Room 08 Unveiled Unnumbered Geometric Canvas (3 Red, 4 Blue, 5 Yellow, 2 Black)
    private var easelGuideModal: some View {
        let cells: [Color] = [
            Color(red: 0.85, green: 0.22, blue: 0.20), Color(red: 0.94, green: 0.78, blue: 0.18), Color(red: 0.18, green: 0.42, blue: 0.78), Color(red: 0.14, green: 0.14, blue: 0.16),
            Color(red: 0.18, green: 0.42, blue: 0.78), Color(red: 0.94, green: 0.78, blue: 0.18), Color(red: 0.85, green: 0.22, blue: 0.20), Color(red: 0.94, green: 0.78, blue: 0.18),
            Color(red: 0.94, green: 0.78, blue: 0.18), Color(red: 0.18, green: 0.42, blue: 0.78), Color(red: 0.14, green: 0.14, blue: 0.16), Color(red: 0.85, green: 0.22, blue: 0.20),
            Color(red: 0.18, green: 0.42, blue: 0.78), Color(red: 0.94, green: 0.78, blue: 0.18), Color(red: 0.93, green: 0.90, blue: 0.84), Color(red: 0.93, green: 0.90, blue: 0.84)
        ] // Exactly: 3 Red, 4 Blue, 5 Yellow, 2 Black (+ 2 blank cream canvas) -> Orange=8, Green=9, Purple=7, Slate=3 => 8973!
        return modalCard(title: "🎨 \(store.L("Unveiled Montmartre Canvas", "揭幕的蒙马特几何油画"))", maxWidth: 400) {
            LazyVGrid(columns: Array(repeating: GridItem(.flexible(), spacing: 5), count: 4), spacing: 5) {
                ForEach(0..<cells.count, id: \.self) { i in
                    RoundedRectangle(cornerRadius: 4)
                        .fill(cells[i])
                        .frame(height: 46)
                        .overlay(RoundedRectangle(cornerRadius: 4).stroke(Color.black.opacity(0.85), lineWidth: 2.2))
                }
            }
            .padding(10)
            .background(Color(red: 0.95, green: 0.92, blue: 0.85))
            .overlay(RoundedRectangle(cornerRadius: 10).stroke(Color(red: 0.45, green: 0.30, blue: 0.16), lineWidth: 6))
            .clipShape(RoundedRectangle(cornerRadius: 10))

            Text(store.L("Count the painted Red, Blue, Yellow, and Black squares (ignore bare cream linen), then apply the Pigment Ledger!", "仔细数清红、蓝、黄、黑四色油彩方格的数量（忽略空白亚麻底布），再结合画车里的颜料调配手记计算！"))
                .font(.system(size: 12.5)).foregroundColor(.white.opacity(0.78)).multilineTextAlignment(.center)

            primaryButton(store.L("Close Canvas", "收起画布")) { store.closeOverlay() }
        }
    }

    // MARK: - 14. Room 09 Interactive 3x3 Rotating Copper Pipe Router
    private var pipeRouterModal: some View {
        let filled = store.pressurizedPipes
        return modalCard(title: "🔧 \(store.L("Conservatory Copper Pipe Grid", "温室大理石喷泉红铜管网"))", maxWidth: 420) {
            Text(store.L("Tap copper pipe tiles to rotate them 90° and route pressurized water from INLET (top-left) to SPOUT (bottom-right)!", "点击红铜水管旋转 90°，将左上角进水口与右下角喷泉出水口连通！"))
                .font(.system(size: 12.5)).foregroundColor(.white.opacity(0.76)).multilineTextAlignment(.center)

            HStack {
                Text("💧 IN →").font(.system(size: 11, weight: .black)).foregroundColor(Color(red: 0.35, green: 0.82, blue: 1.0))
                Spacer()
                Text("→ SPOUT ⛲").font(.system(size: 11, weight: .black)).foregroundColor(Color(red: 0.35, green: 0.92, blue: 0.65))
            }
            .padding(.horizontal, 12)

            LazyVGrid(columns: Array(repeating: GridItem(.flexible(), spacing: 6), count: 3), spacing: 6) {
                ForEach(0..<9, id: \.self) { idx in
                    let mask = store.pipeMask(at: idx)
                    let isWet = filled.contains(idx)
                    Button { store.rotatePipe(idx) } label: {
                        ZStack {
                            RoundedRectangle(cornerRadius: 8)
                                .fill(Color(red: 0.14, green: 0.12, blue: 0.10))
                                .overlay(RoundedRectangle(cornerRadius: 8).stroke(isWet ? Color(red: 0.30, green: 0.78, blue: 0.98) : Color.white.opacity(0.18), lineWidth: isWet ? 2 : 1))

                            // Draw copper arms for N(1), E(2), S(4), W(8)
                            let pipeColor = isWet ? Color(red: 0.32, green: 0.82, blue: 1.0) : Color(red: 0.82, green: 0.50, blue: 0.30)
                            if (mask & 1) != 0 { Rectangle().fill(pipeColor).frame(width: 14, height: 38).offset(y: -19) }
                            if (mask & 4) != 0 { Rectangle().fill(pipeColor).frame(width: 14, height: 38).offset(y: 19) }
                            if (mask & 8) != 0 { Rectangle().fill(pipeColor).frame(width: 38, height: 14).offset(x: -19) }
                            if (mask & 2) != 0 { Rectangle().fill(pipeColor).frame(width: 38, height: 14).offset(x: 19) }
                            Circle().fill(pipeColor).frame(width: 18, height: 18)
                        }
                        .frame(height: 76)
                    }
                }
            }
            .frame(maxWidth: 264)

            secondaryButton(store.L("Close", "关闭")) { store.closeOverlay() }
        }
    }

    // MARK: - 15. Room 10 4x4 Polybius Cipher Matrix (Desk Ledger)
    private var polybiusMatrixModal: some View {
        let rows: [(String, [String])] = [
            ("A", ["5", "9", "2", "1"]),
            ("B", ["3", "8", "7", "6"]),
            ("C", ["0", "6", "4", "9"]),
            ("D", ["4", "2", "5", "3"])
        ]
        return modalCard(title: "📊 \(store.L("Bank Director's Polybius Matrix", "银行行长 4×4 密码对照矩阵"))", maxWidth: 400) {
            VStack(spacing: 6) {
                HStack(spacing: 6) {
                    Text("").frame(width: 34)
                    ForEach(["1", "2", "3", "4"], id: \.self) { col in
                        Text(col)
                            .font(.system(size: 13, weight: .black, design: .monospaced))
                            .foregroundColor(Color(red: 0.94, green: 0.78, blue: 0.38))
                            .frame(maxWidth: .infinity)
                    }
                }
                ForEach(rows, id: \.0) { row in
                    HStack(spacing: 6) {
                        Text(row.0)
                            .font(.system(size: 13, weight: .black, design: .monospaced))
                            .foregroundColor(Color(red: 0.94, green: 0.78, blue: 0.38))
                            .frame(width: 34)
                        ForEach(row.1, id: \.self) { val in
                            Text(val)
                                .font(.system(size: 18, weight: .heavy, design: .monospaced))
                                .foregroundColor(.white)
                                .frame(maxWidth: .infinity, minHeight: 40)
                                .background(Color.white.opacity(0.08))
                                .overlay(RoundedRectangle(cornerRadius: 6).stroke(Color(red: 0.85, green: 0.70, blue: 0.36).opacity(0.35), lineWidth: 1))
                                .clipShape(RoundedRectangle(cornerRadius: 6))
                        }
                    }
                }
            }
            .padding(14)
            .background(Color(red: 0.08, green: 0.14, blue: 0.11))
            .overlay(RoundedRectangle(cornerRadius: 10).stroke(Color(red: 0.85, green: 0.70, blue: 0.36).opacity(0.55), lineWidth: 1.5))
            .clipShape(RoundedRectangle(cornerRadius: 10))

            Text(store.L("Cross-reference Row (A–D) and Column (1–4) coordinates engraved on the gold bullion bar.", "用金框放大镜读取金条上的行列坐标（A–D 行，1–4 列），在本矩阵中查出前三位终端密码。"))
                .font(.system(size: 12.5)).foregroundColor(.white.opacity(0.75)).multilineTextAlignment(.center)

            primaryButton(store.L("Put Down Matrix", "收起矩阵")) { store.closeOverlay() }
        }
    }

    // MARK: - 16. Room 10 Gold Bullion Monocle Micro-Coordinates (B3 · D1 · A4)
    private var bullionMagnifyModal: some View {
        modalCard(title: "🧐 \(store.L("10× Loupe · Bullion Coordinates", "10 倍放大镜 · 金条微雕坐标"))", maxWidth: 390) {
            ZStack {
                Circle()
                    .fill(
                        RadialGradient(
                            colors: [Color(red: 0.96, green: 0.82, blue: 0.38), Color(red: 0.68, green: 0.50, blue: 0.16), Color(red: 0.25, green: 0.18, blue: 0.06)],
                            center: .center, startRadius: 10, endRadius: 130
                        )
                    )
                VStack(spacing: 6) {
                    Text("FINE GOLD 999.9").font(.system(size: 10, weight: .heavy)).tracking(2).foregroundColor(Color(red: 0.30, green: 0.20, blue: 0.05).opacity(0.8))
                    Text("B3 · D1 · A4")
                        .font(.system(size: 32, weight: .black, design: .monospaced))
                        .foregroundColor(Color(red: 0.22, green: 0.14, blue: 0.03))
                    Text("MATRIX COORDS (DIGITS 1–3)").font(.system(size: 9.5, weight: .bold)).tracking(1.4).foregroundColor(Color(red: 0.30, green: 0.20, blue: 0.05).opacity(0.75))
                }
            }
            .frame(width: 240, height: 240)
            .overlay(Circle().stroke(Color(red: 0.88, green: 0.72, blue: 0.32), lineWidth: 8))
            .shadow(color: Color.yellow.opacity(0.28), radius: 18)

            Text(store.L("Micro-engraved coordinates: B3 · D1 · A4. Look them up in the Desk Polybius Matrix, then solve the Two-Pan Scale for Digit 4!", "金条微雕坐标：B3 · D1 · A4！对照行长办公桌的 4×4 矩阵查出前三位密码，再平衡黄铜天平获取第 4 位！"))
                .font(.system(size: 12.5)).foregroundColor(.white.opacity(0.78)).multilineTextAlignment(.center)

            primaryButton(store.L("Put Down Loupe", "移开放大镜")) { store.closeOverlay() }
        }
    }

    // MARK: - 17. Room 10 Mensa Two-Pan Subtraction Balance Scale (53+7+15 = 47+28 = 75g)
    private var bankerScaleModal: some View {
        let weights = [7, 15, 28, 47]
        let leftSum = 53 + zip(weights, store.scalePanState).reduce(0) { $0 + ($1.1 == -1 ? $1.0 : 0) }
        let rightSum = zip(weights, store.scalePanState).reduce(0) { $0 + ($1.1 == 1 ? $1.0 : 0) }
        let tiltAngle: Double = leftSum == rightSum ? 0 : (rightSum < leftSum ? -11 : 11)

        return modalCard(title: "⚖️ \(store.L("Mensa Two-Pan Banker's Scale", "银行家双盘减法黄铜天平"))", maxWidth: 450) {
            Text(store.L("Left pan holds a fixed 53g bullion ingot. Tap each weight to cycle: OFF → RIGHT PAN → LEFT PAN. Balance BOTH pans equally!", "左盘固定放着一块 53g 金锭。点击下方砝码在「空置 → 右盘 → 左盘」之间切换，利用双盘对冲使左右精确平衡！"))
                .font(.system(size: 12.5)).foregroundColor(.white.opacity(0.76)).multilineTextAlignment(.center)

            VStack(spacing: 8) {
                HStack(spacing: 40) {
                    VStack(spacing: 4) {
                        Text(store.L("LEFT PAN (53g+)", "左盘 (53g+)")).font(.system(size: 9.5, weight: .bold)).foregroundColor(.white.opacity(0.6))
                        Text("\(leftSum)g").font(.system(size: 22, weight: .black, design: .monospaced))
                            .foregroundColor(leftSum == rightSum ? Color(red: 0.36, green: 0.92, blue: 0.60) : Color(red: 0.96, green: 0.80, blue: 0.38))
                    }
                    .frame(width: 112, height: 64)
                    .background(Color.white.opacity(0.06))
                    .overlay(RoundedRectangle(cornerRadius: 10).stroke(leftSum == rightSum ? Color.green : Color(red: 0.88, green: 0.72, blue: 0.36).opacity(0.55), lineWidth: 1.6))
                    .clipShape(RoundedRectangle(cornerRadius: 10))

                    VStack(spacing: 4) {
                        Text(store.L("RIGHT PAN", "右盘")).font(.system(size: 9.5, weight: .bold)).foregroundColor(.white.opacity(0.6))
                        Text("\(rightSum)g").font(.system(size: 22, weight: .black, design: .monospaced))
                            .foregroundColor(leftSum == rightSum ? Color(red: 0.36, green: 0.92, blue: 0.60) : .white)
                    }
                    .frame(width: 112, height: 64)
                    .background(Color.white.opacity(0.06))
                    .overlay(RoundedRectangle(cornerRadius: 10).stroke(leftSum == rightSum ? Color.green : Color.white.opacity(0.22), lineWidth: 1.6))
                    .clipShape(RoundedRectangle(cornerRadius: 10))
                }
                .rotationEffect(.degrees(tiltAngle))
                .animation(.spring(response: 0.35, dampingFraction: 0.65), value: tiltAngle)

                Rectangle()
                    .fill(Color(red: 0.86, green: 0.70, blue: 0.34))
                    .frame(width: 230, height: 5)
                    .rotationEffect(.degrees(tiltAngle))
                    .animation(.spring(response: 0.35, dampingFraction: 0.65), value: tiltAngle)
            }
            .padding(.vertical, 8)

            HStack(spacing: 10) {
                ForEach(0..<weights.count, id: \.self) { i in
                    let st = store.scalePanState[i]
                    let badge = st == 1 ? store.L("RIGHT →", "右盘 →") : (st == -1 ? store.L("← LEFT", "← 左盘") : store.L("OFF", "未放"))
                    let bg = st == 1 ? Color(red: 0.94, green: 0.78, blue: 0.40) : (st == -1 ? Color(red: 0.40, green: 0.68, blue: 0.95) : Color.white.opacity(0.07))
                    Button {
                        store.cycleScaleWeight(i)
                    } label: {
                        VStack(spacing: 4) {
                            Text("\(weights[i])g")
                                .font(.system(size: 16, weight: .heavy, design: .monospaced))
                                .foregroundColor(st == 0 ? Color(red: 0.95, green: 0.80, blue: 0.42) : .black)
                            Text(badge)
                                .font(.system(size: 9.5, weight: .black))
                                .foregroundColor(st == 0 ? .white.opacity(0.55) : .black.opacity(0.8))
                        }
                        .frame(maxWidth: .infinity)
                        .padding(.vertical, 12)
                        .background(bg)
                        .overlay(RoundedRectangle(cornerRadius: 10).stroke(Color(red: 0.90, green: 0.72, blue: 0.36).opacity(0.6), lineWidth: 1.4))
                        .clipShape(RoundedRectangle(cornerRadius: 10))
                    }
                }
            }

            secondaryButton(store.L("Close", "关闭")) { store.closeOverlay() }
        }
    }

    // MARK: - 18. Generic Item Inspect
    private func inspectItemModal(itemID: String) -> some View {
        let item = ItemCatalog.all[itemID]
        return modalCard(title: "🔍 \(item?.name(store.lang) ?? itemID)", maxWidth: 360) {
            ZStack {
                RoundedRectangle(cornerRadius: 16).fill(Color.white.opacity(0.06)).frame(width: 106, height: 106)
                if let propAsset = item?.propAsset, UIImage(named: propAsset) != nil {
                    Image(propAsset).resizable().aspectRatio(contentMode: .fit).frame(width: 82, height: 82)
                } else {
                    Image(systemName: item?.sfSymbol ?? "cube.fill").font(.system(size: 42)).foregroundColor(item?.tint ?? .white)
                }
            }
            .padding(.top, 6)

            Text(item?.desc(store.lang) ?? "")
                .font(.system(size: 13.5)).foregroundColor(.white.opacity(0.75)).multilineTextAlignment(.center).lineSpacing(4)

            secondaryButton(store.L("Close", "关闭")) { store.closeOverlay() }
        }
    }

    // MARK: - 19. Hint Modal
    private var hintModal: some View {
        let h = store.nextHint()
        return modalCard(title: "💡 \(store.L("Field Hint", "线索提示"))") {
            Text(h.text(store.lang))
                .font(.system(size: 14.5)).foregroundColor(.white.opacity(0.92)).multilineTextAlignment(.center).lineSpacing(5)

            HStack(spacing: 12) {
                if h.spotView != nil {
                    primaryButton(store.L("Show Spot", "标出位置")) { store.revealHintSpot(h) }
                }
                secondaryButton(store.L("Got it", "知道了")) { store.closeOverlay() }
            }
        }
    }

    // MARK: - 20. Scrollable Room Selector Menu
    private var roomMenuModal: some View {
        modalCard(title: "🚪 \(store.L("Escalating Realistic Rooms", "递增难度写实密室")) (\(store.completedRooms.count)/\(RoomID.allCases.count))", maxWidth: 580) {
            ScrollView {
                LazyVGrid(columns: [GridItem(.flexible(), spacing: 12), GridItem(.flexible(), spacing: 12)], spacing: 12) {
                    ForEach(RoomID.allCases) { rm in
                        let isDone = store.completedRooms.contains(rm.rawValue)
                        let isCurrent = store.currentRoom == rm
                        Button {
                            store.switchRoom(rm)
                        } label: {
                            VStack(alignment: .leading, spacing: 6) {
                                ZStack(alignment: .topTrailing) {
                                    Image(rm.previewImage)
                                        .resizable()
                                        .aspectRatio(16/9, contentMode: .fill)
                                        .frame(height: 92)
                                        .clipped()
                                        .clipShape(RoundedRectangle(cornerRadius: 8))

                                    if isDone {
                                        Text("✓ \(store.L("ESCAPED", "已通关"))")
                                            .font(.system(size: 9, weight: .heavy))
                                            .padding(.horizontal, 7).padding(.vertical, 3)
                                            .background(Color.green.opacity(0.9))
                                            .foregroundColor(.black)
                                            .clipShape(Capsule())
                                            .padding(5)
                                    }
                                }
                                HStack {
                                    Text(store.L(rm.badgeEN, rm.badgeZH))
                                        .font(.system(size: 10.5, weight: .heavy))
                                        .foregroundColor(Color(red: 0.90, green: 0.72, blue: 0.41))
                                    Spacer()
                                    Text("\(rm.stars) \(store.L(rm.diffEN, rm.diffZH))")
                                        .font(.system(size: 9.5, weight: .bold))
                                        .foregroundColor(.white.opacity(0.7))
                                }
                                Text(store.L(rm.titleEN, rm.titleZH))
                                    .font(.system(size: 13.5, weight: .bold))
                                    .foregroundColor(.white)
                                    .lineLimit(1)
                            }
                            .padding(9)
                            .background(isCurrent ? Color(red: 0.90, green: 0.72, blue: 0.41).opacity(0.15) : Color.white.opacity(0.05))
                            .overlay(
                                RoundedRectangle(cornerRadius: 12)
                                    .stroke(isCurrent ? Color(red: 0.90, green: 0.72, blue: 0.41) : Color.white.opacity(0.14), lineWidth: isCurrent ? 2 : 1)
                            )
                            .clipShape(RoundedRectangle(cornerRadius: 12))
                        }
                    }
                }
                .padding(.vertical, 2)
            }
            .frame(maxHeight: 380)
        }
    }

    // MARK: - 21. Room Escaped Victory Modal
    private var victoryModal: some View {
        let rm = store.currentRoom
        let hasNext = rm.next != nil
        return modalCard(title: "✨ \(store.L("\(rm.badgeEN) ESCAPED", "\(rm.badgeZH) 逃脱成功"))", maxWidth: 430, showClose: false) {
            Text(hasNext ? "🚪✨" : "🏆🔑")
                .font(.system(size: 46))
            Text(store.L(rm.titleEN, rm.titleZH))
                .font(.system(size: 22, weight: .bold)).foregroundColor(.white)
            Text("\(rm.stars) · \(store.L(rm.diffEN, rm.diffZH))")
                .font(.system(size: 12, weight: .bold)).foregroundColor(Color(red: 0.90, green: 0.72, blue: 0.41))
            Text(hasNext
                 ? store.L("Brilliant deduction! Step into the next photorealistic room with brand-new puzzles and higher difficulty.", "精彩解谜！准备进入下一间难度升级、全新机关的写实密室吗？")
                 : store.L("Grandmaster Escapist! You conquered all \(RoomID.allCases.count) photorealistic rooms!", "密室宗师！你已成功通关全部 \(RoomID.allCases.count) 间递增难度写实密室！"))
                .font(.system(size: 13.5)).foregroundColor(.white.opacity(0.75)).multilineTextAlignment(.center).lineSpacing(4)

            HStack(spacing: 10) {
                if let nextRoom = rm.next {
                    primaryButton(store.L("Next: \(nextRoom.badgeEN) →", "下一关：\(nextRoom.badgeZH) →")) {
                        store.switchRoom(nextRoom)
                    }
                }
                secondaryButton(store.L("Replay", "重玩")) { store.resetCurrentRoom() }
                secondaryButton(store.L("Rooms", "选关")) { store.overlay = .roomMenu }
            }
        }
    }

    func primaryButton(_ title: String, action: @escaping () -> Void) -> some View {
        Button(action: action) {
            Text(title)
                .font(.system(size: 13.5, weight: .bold))
                .foregroundColor(Color(red: 0.09, green: 0.07, blue: 0.05))
                .padding(.horizontal, 18).padding(.vertical, 10)
                .background(LinearGradient(colors: [Color(red: 0.93, green: 0.77, blue: 0.48), Color(red: 0.78, green: 0.60, blue: 0.27)], startPoint: .top, endPoint: .bottom))
                .clipShape(RoundedRectangle(cornerRadius: 10))
        }
    }

    func secondaryButton(_ title: String, action: @escaping () -> Void) -> some View {
        Button(action: action) {
            Text(title)
                .font(.system(size: 13, weight: .semibold))
                .foregroundColor(.white)
                .padding(.horizontal, 14).padding(.vertical, 10)
                .background(Color.white.opacity(0.10))
                .overlay(RoundedRectangle(cornerRadius: 10).stroke(Color.white.opacity(0.16), lineWidth: 1))
                .clipShape(RoundedRectangle(cornerRadius: 10))
        }
    }
}
