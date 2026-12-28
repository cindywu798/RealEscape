import SwiftUI

@MainActor
final class RealEscapeStore: ObservableObject {
    @Published var currentRoom: RoomID = .room1
    @Published var completedRooms: Set<Int> = []
    @Published var lang: AppLang = .en
    @Published var soundEnabled: Bool = true

    @Published var view: String = "room"
    @Published var flags: Set<String> = []
    @Published var inv: [String] = []
    @Published var selectedItem: String? = nil
    @Published var overlay: OverlayType? = nil

    @Published var narration: String = ""
    @Published var narrationOK: Bool = false
    @Published var hintSpot: (view: String, x: CGFloat, y: CGFloat)? = nil

    // Hybrid photorealistic 2-step turn animation state
    @Published var turningPropID: String? = nil

    // Puzzle transient states
    @Published var keypadInput: String = ""
    @Published var keypadError: Bool = false
    @Published var uvBeamOn: Bool = false
    @Published var herbSequence: [String] = []
    @Published var breakerSwitches: [Bool] = [false, false, false, false]
    /// Room 07: 3-gear meshing spindle order (6, 8, 12 teeth)
    @Published var gearOrder: [Int] = []
    /// Room 09: 3x3 rotating copper pipe tiles (rotations in 0,1,2,3 = 0°,90°,180°,270°)
    @Published var pipeRotations: [Int] = [1, 3, 2, 2, 0, 1, 1, 1, 1]
    /// Room 10: Mensa Two-Pan Scale 3-state per weight [7g, 15g, 28g, 47g]: 0 = OFF, -1 = LEFT PAN, 1 = RIGHT PAN
    @Published var scalePanState: [Int] = [0, 0, 0, 0]

    // Wave 2 (Rooms 11–18) transient puzzle states
    @Published var r11SelectedCorner: Int = 0
    @Published var r12RibbonSeq: [String] = []
    @Published var r12Mirrors: [Int] = [-30, 15, 30]
    @Published var r13StripOrder: [Int] = [2, 0, 3, 1]
    @Published var r13StripFlipped: [Bool] = [false, true, false, true]
    @Published var r14BusSwitches: [Int] = [0, 0, 0, 0, 0, 0]
    @Published var r15LetterDials: [Int] = [0, 0, 0, 0]
    @Published var r16HourglassA: Int = 0
    @Published var r16HourglassB: Int = 0
    @Published var r16Elapsed: Int = 0
    @Published var r16Azimuths: [Int] = [0, 0, 0]
    @Published var r17Valves: [Int] = [0, 0, 0]
    @Published var r17SonarChannel: Int = 0
    @Published var r17ProbeX: Int = 5
    @Published var r17ProbeY: Int = 5
    @Published var r18BellSeq: [Int] = []

    // Wave 3 (Rooms 19–28) transient puzzle states
    @Published var r19FocusV: Int = 100
    @Published var r19ExposeSec: Int = 4
    @Published var r19BathStep: Int = 0
    @Published var r20LogicBits: [Bool] = [false, false, false, false]
    @Published var r20GasTurns: [Int] = [0, 0, 0]
    @Published var r21ClampSeq: [String] = []
    @Published var r21ViolinIdx: Int = 0
    @Published var r23BpmIdx: Int = 0
    @Published var r23PianoSeq: [String] = []
    @Published var r24DividerSpan: Int = 8
    @Published var r24LeverNotch: Int = 1
    @Published var r25WheelVal: Int = 0
    @Published var r25WheelDir: String = "R"
    @Published var r25WheelStops: [String] = []
    @Published var r26KilnHours: [Int] = [1, 1, 1]
    @Published var r26PrismBeams: [Bool] = [true, true, true]
    @Published var r27CaesarShift: Int = 0
    @Published var r27LetterDials: [Int] = [0, 0, 0, 0]
    @Published var r28SextantDeg: Int = 60

    // Wave 4 (Rooms 29–38) transient puzzle states
    @Published var r29Valves: [Bool] = [false, false, false, false, false]
    @Published var r29ThrottleSeq: [Int] = []
    @Published var r30Ballast: [Bool] = [false, false, false, false, false]
    @Published var r30Pressures: [Int] = [940, 880, 820]
    @Published var r31TelegraphSeq: [String] = []
    @Published var r31PelorusDeg: Int = 240
    @Published var r32TapeFlipped: Bool = false
    @Published var r32TuneFreqs: [Int] = [980, 1430, 1890]
    @Published var r33Levers: [Bool] = [false, false, false, false, false]
    @Published var r34Penstocks: [Int] = [30, 30, 30]
    @Published var r34SynchroDeg: Int = 360
    @Published var r35RailCm: Int = 20
    @Published var r35PrismDeg: Int = 30
    @Published var r36Crossfeed: [Int] = [0, 0, 0]
    @Published var r36GyroDeg: Int = 90
    @Published var r36MagSeq: [String] = []
    @Published var r37DamperSeq: [String] = []
    @Published var r38GearSlots: [Int] = [0, 0, 0, 0]

    // Wave 5 (Rooms 39–48) transient puzzle states
    @Published var r39Sectors: [Int] = [0, 0, 0, 0]
    @Published var r39DoorDials: [Int] = [5, 5, 5, 5]
    @Published var r40SpiceSeq: [Int] = []
    @Published var r40Weights: [Bool] = [false, false, false, false, false, false]
    @Published var r41Angles: [Int] = [0, 0, 0]
    @Published var r41Charcoal: Int = 0
    @Published var r41WaterTrays: Int = 0
    @Published var r42Wheels: [Bool] = [false, true, false, false, true]
    @Published var r42BowlSeq: [Int] = []
    @Published var r43Shards: [Int] = [0, 90, 180, 270]
    @Published var r43Nilometer: [Int] = [0, 0, 0]
    @Published var r44SunRings: [Int] = [60, 60, 60]
    @Published var r44Weirs: [Int] = [1, 1, 1]
    @Published var r45GridCounts: [Int] = [0, 0, 0]
    @Published var r45AbjadDials: [Int] = [40, 60, 80, 90]
    @Published var r46Azimuths: [Int] = [90, 90, 90]
    @Published var r47GridX: Int = 5
    @Published var r47GridY: Int = 5
    @Published var r48PlugPair: [String] = []
    @Published var r48RotorPos: Int = 5
    @Published var r48BakeliteLetters: [Int] = [0, 0, 0, 0]
    // Wave 6 (Rooms 49-58)
    @Published var r49ParityFlipped: Bool = false
    @Published var r49BootBits: [Bool] = Array(repeating: false, count: 9)
    @Published var r50RegPressure: Int = 2500
    @Published var r50VentOrder: [Int] = []
    @Published var r50BaroHpa: Int = 995
    @Published var r51SelectedCables: [Int] = []
    @Published var r52HeadingDeg: Int = 90
    @Published var r52CpaKm: Int = 20
    @Published var r53TrackTags: [Int] = [0, 0, 0, 0]
    @Published var r54KelvinDials: [Int] = [250, 265, 300]
    @Published var r54SeedGrid: [Int] = [1,0,0,4, 2,0,1,0, 0,0,4,0, 0,2,0,0]
    @Published var r55SlatAngle: Int = 0
    @Published var r56SoloCh: [Bool] = Array(repeating: false, count: 8)
    @Published var r56SignalChain: [String] = []
    @Published var r56CompDb: Int = 10
    @Published var r57NotchAligned: [Bool] = [false, false, false, false]
    @Published var r57MetricDials: [Int] = [90, 60, 55, 35]
    @Published var r58RampTemps: [Int] = [50, 60, 75]
    // Wave 7 (Rooms 59-68) Transient Puzzle State
    @Published var r59Pitch: [Int] = [30, 25, 20, 15]
    @Published var r59Punt: [Int] = [12, 12, 12, 12]
    @Published var r61KeySlots: [Int] = [101, 101, 101, 101]
    @Published var r62KumikoPos: [[Int]] = [[2,0],[1,2],[0,2],[1,4],[4,3],[3,2]]
    @Published var r63CalLeap: Int = 0
    @Published var r63CalMonth: Int = 2
    @Published var r63CalDay: Int = 28
    @Published var r63CalWeekday: Int = 3
    @Published var r64MirrorAngle: Int = 90
    @Published var r65Coils: [Bool] = [false, false, false, false, false]
    @Published var r66Bays: [Bool] = [false, false, false, false, false]
    @Published var r67PrismAngles: [Int] = [20, 25, 32]
    @Published var r67MethanePct: [Int] = [15, 15, 15]
    @Published var r68FumaroleOrder: [String] = []

    private var narrationTask: Task<Void, Never>?
    private let completedKey = "RealEscape.completedRooms"

    init() {
        let saved = UserDefaults.standard.array(forKey: completedKey) as? [Int] ?? []
        self.completedRooms = Set(saved)
        self.soundEnabled = SoundManager.shared.isSoundEnabled
        resetCurrentRoom(silent: true)
    }

    func L(_ en: String, _ zh: String) -> String {
        lang == .en ? en : zh
    }

    func toggleLang() {
        lang = (lang == .en) ? .zh : .en
    }

    func toggleSound() {
        soundEnabled.toggle()
        SoundManager.shared.isSoundEnabled = soundEnabled
    }

    func say(_ en: String, _ zh: String, ok: Bool = false) {
        narration = L(en, zh)
        narrationOK = ok
        narrationTask?.cancel()
        narrationTask = Task {
            try? await Task.sleep(nanoseconds: 4_000_000_000)
            guard !Task.isCancelled else { return }
            self.narration = ""
        }
    }

    /// Plays a smooth 2-step mechanical key/tool turn animation on an inserted prop overlay before transitioning.
    func performPropTurn(propID: String, completion: @escaping @MainActor () -> Void) {
        guard turningPropID == nil else { return }
        turningPropID = propID
        SoundManager.shared.playGearMesh()
        HapticsManager.shared.heavyMechanism()
        Task {
            try? await Task.sleep(nanoseconds: 300_000_000)
            self.turningPropID = nil
            completion()
        }
    }

    // NEVER auto-equip on pickup — player manually taps the toolbox item to hold!
    func addItem(_ id: String) {
        if !inv.contains(id) { inv.append(id) }
        SoundManager.shared.playPickup()
        HapticsManager.shared.brassTap()
        if let it = ItemCatalog.all[id] {
            say(
                "Picked up: \(it.nameEN) — tap it in the right toolbox to hold.",
                "已收入工具箱：\(it.nameZH)（使用时先点右侧工具栏拿在手里）",
                ok: true
            )
        }
    }

    func removeItem(_ id: String) {
        inv.removeAll { $0 == id }
        if selectedItem == id { selectedItem = nil }
    }

    func switchRoom(_ room: RoomID) {
        currentRoom = room
        resetCurrentRoom(silent: false)
    }

    func resetCurrentRoom(silent: Bool = false) {
        view = "room"
        flags = []
        inv = []
        selectedItem = nil
        overlay = nil
        hintSpot = nil
        turningPropID = nil
        keypadInput = ""
        keypadError = false
        uvBeamOn = false
        herbSequence = []
        breakerSwitches = [false, false, false, false]
        gearOrder = []
        pipeRotations = [1, 3, 2, 2, 0, 1, 1, 1, 1]
        scalePanState = [0, 0, 0, 0]
        resetWave2State()
        resetWave3State()
        resetWave4State()
        resetWave5State()
        resetWave6State()
        resetWave7State()
        if !silent {
            HapticsManager.shared.brassTap()
            switch currentRoom {
            case .room1:
                say("Tap anywhere in Suite 408 to zoom in — curtains, pillows, rug, cabinet, or door.", "自由观察 408 套房——直接点击窗帘、抱枕、地毯、矮柜或大门放大搜寻。")
            case .room2:
                say("The Architect's Study — inspect the desk, bookcase, painting, side-table box, mantel clock, and exit door.", "建筑师书房——探索书桌、书架、墙画、边桌木盒、座钟与深色大门。")
            case .room3:
                say("The Apothecary Atelier — explore shutters, herb drawers, workbench, padlocked specimen cabinet, and arched door.", "复古药草工坊——探索百叶窗、药草抽屉、工作台、上锁标本柜与拱门。")
            case .room4:
                say("Midnight Observatory power outage! Restore electricity, assemble the telescope, and unlock the penthouse door.", "午夜观星室停电了！恢复主配电电力、组装望远镜并解开双锁大门。")
            case .room5:
                say("The Tuscan Wine Cellar — decode Roman vintages, uncork the gold-foil bottle, and unlock the secret oak barrel.", "托斯卡纳酒窖——破解罗马数字酒账、拔开金箔酒瓶、打开橡木桶暗格。")
            case .room6:
                say("The Orient Express Dining Car — pull the curtains, punch the first-class ticket, and calculate Alpine arrival times.", "东方快车餐车——拉开雪山窗帘、给头等车票打孔、推算阿尔卑斯时刻表密码。")
            case .room7:
                say("The Horologist's Workshop — mesh the brass gear train, read the mirror-reversed pendulum clock, and calibrate the drift.", "瑞士钟表工坊——啮合黄铜齿轮组、还原水平镜像钟面并校准走时误差。")
            case .room8:
                say("The Parisian Painter's Loft — unveil the geometric canvas, count pigments without numbers, and dissolve the dried oil paint.", "巴黎画室阁楼——揭开几何画布、自行清点色块并结合颜料混合公式，清洗油漆保险箱。")
            case .room9:
                say("The Victorian Conservatory — solve the 4-plant sunlight riddle, crank open the roof vents, and route the copper water pipes.", "维多利亚温室——破解四植日照逻辑谜题、摇开天窗并接通大理石喷泉红铜水管。")
            case .room10:
                say("The Grand Bank Director's Vault — decode Polybius coordinates, balance the Mensa two-pan scale, forge the master key, and open the vault!", "大银行金库密室——查 4×4 矩阵坐标、破解双盘减法天平、拼装总钥匙打开双锁大金库！")
            default:
                if currentRoom.rawValue >= 59 {
                    wave7IntroNarration()
                } else if currentRoom.rawValue >= 49 {
                    wave6IntroNarration()
                } else if currentRoom.rawValue >= 39 {
                    wave5IntroNarration()
                } else if currentRoom.rawValue >= 29 {
                    wave4IntroNarration()
                } else if currentRoom.rawValue >= 19 {
                    wave3IntroNarration()
                } else {
                    wave2IntroNarration()
                }
            }
        }
    }

    func goView(_ target: String) {
        guard view != target else { return }
        view = target
        hintSpot = nil
        SoundManager.shared.playBrassClick()
        HapticsManager.shared.brassTap()
    }

    func closeOverlay() {
        overlay = nil
    }

    func revealHintSpot(_ h: HintResult) {
        overlay = nil
        if let v = h.spotView {
            if view != v { view = v }
            hintSpot = (v, h.spotX, h.spotY)
        }
    }

    func selectInventoryItem(_ id: String) {
        // Holding UV Torch and tapping Navy Card opens card inspection (keeping UV Torch held!)
        if selectedItem == "uvLight" && id == "navyCard" && overlay != .inspectCard {
            overlay = .inspectCard
            SoundManager.shared.playBrassClick()
            say("Inspecting Navy Card — tap the card directly with your UV Torch!", "放大深蓝密纹卡——现在直接点击卡片用紫外线手电照射！")
            return
        }
        // Holding Flint Lighter and tapping unlit Spirit Lamp opens lamp inspection (keeping Lighter held!)
        if selectedItem == "flintLighter" && id == "spiritLamp" && overlay != .inspectLamp {
            overlay = .inspectLamp
            SoundManager.shared.playBrassClick()
            say("Inspecting Spirit Lamp — tap the lamp wick directly with your Flint Lighter!", "放大酒精灯——现在直接点击灯芯用打火机点燃！")
            return
        }
        // Room 06: Holding Ticket Punch and tapping First-Class Ticket opens ticket inspection
        if selectedItem == "ticketPunch" && id == "trainTicket" && overlay != .inspectTicket {
            overlay = .inspectTicket
            SoundManager.shared.playBrassClick()
            say("Inspecting First-Class Ticket — tap directly on the ticket with your Ticket Punch!", "放大头等车票——直接点击车票打孔显影！")
            return
        }
        // Room 10: Holding Key Grip Bow and tapping Titanium Key Blade opens assembly inspection
        if selectedItem == "keyBow" && id == "keyBlade" && overlay != .inspectKeyBlade {
            overlay = .inspectKeyBlade
            SoundManager.shared.playBrassClick()
            say("Inspecting Titanium Key Blade — tap the blade with your Brass Key Bow to forge the Master Key!", "放大钛钢钥匙齿杆——直接点击齿杆装上黄铜握柄！")
            return
        }
        if selectWave2Combine(id) { return }
        if selectWave3Combine(id) { return }
        if selectWave4Combine(id) { return }
        if selectWave5Combine(id) { return }
        if selectWave6Combine(id) { return }
        if selectWave7Combine(id) { return }

        if selectedItem == id {
            selectedItem = nil
            say("Put item back in toolbox.", "已放回道具栏。")
        } else {
            selectedItem = id
            if let it = ItemCatalog.all[id] {
                say("Holding: \(it.nameEN)", "已拿起：\(it.nameZH)")
            }
        }
        SoundManager.shared.playTumblerTick()
        HapticsManager.shared.tumblerTick()
    }

    func inspectInventoryItem(_ id: String) {
        SoundManager.shared.playBrassClick()
        if id == "navyCard" {
            overlay = .inspectCard
        } else if id == "spiritLamp" || id == "litLamp" {
            overlay = .inspectLamp
        } else if id == "trainTicket" {
            overlay = .inspectTicket
        } else if id == "keyBlade" {
            overlay = .inspectKeyBlade
        } else if inspectWave2Item(id) {
            return
        } else if inspectWave3Item(id) {
            return
        } else if inspectWave4Item(id) {
            return
        } else if inspectWave5Item(id) {
            return
        } else if inspectWave6Item(id) {
            return
        } else if inspectWave7Item(id) {
            return
        } else {
            overlay = .inspectItem(id)
        }
    }

    func markRoomEscaped() {
        completedRooms.insert(currentRoom.rawValue)
        UserDefaults.standard.set(Array(completedRooms).sorted(), forKey: completedKey)
        SoundManager.shared.playEscapeFanfare()
        HapticsManager.shared.unlockSuccess()
        Task {
            try? await Task.sleep(nanoseconds: 1_300_000_000)
            if self.overlay == nil {
                self.overlay = .victory
            }
        }
    }

    // MARK: - Current View Title
    var currentViewTitle: String {
        if view == "room" {
            return L(currentRoom.subtitleEN, currentRoom.subtitleZH)
        }
        switch (currentRoom, view) {
        case (.room1, "curtain"): return L("Window & Linen Curtains", "落地窗与亚麻窗帘")
        case (.room1, "sofa"): return L("Sofa & Throw Pillows", "沙发与抱枕近景")
        case (.room1, "rug"): return L("Persian Rug Corner", "波斯地毯边角")
        case (.room1, "cabinet"): return L("Walnut Sideboard & Safe", "胡桃木矮柜与保险箱")
        case (.room1, "door"): return L("Suite Exit Door", "套房入户大门")

        case (.room2, "desk"): return L("Oak Writing Desk", "橡木书桌抽屉")
        case (.room2, "books"): return L("Walnut Bookcase", "胡桃木书架")
        case (.room2, "clock"): return L("Mantel Clock", "壁炉古董座钟")
        case (.room2, "box"): return L("Mahogany Side-Table Box", "边桌红木锁盒")
        case (.room2, "paint"): return L("Wall Painting & Recessed Vault", "挂画与墙内暗保险箱")
        case (.room2, "door"): return L("Mahogany Study Door", "书房红木大门")

        case (.room3, "shelf"): return L("Louvered Window Shutters", "百叶木窗与窗台")
        case (.room3, "drawers"): return L("Apothecary Herb Chest", "四层药草抽屉柜")
        case (.room3, "cab"): return L("Padlocked Specimen Cabinet", "上锁玻璃标本柜")
        case (.room3, "bench"): return L("Apothecary Workbench", "复古药草工作台")
        case (.room3, "door"): return L("Arched Atelier Door", "复古拱形大门")

        case (.room4, "trunk"): return L("Leather Steamer Trunk", "复古皮革旅行箱")
        case (.room4, "breaker"): return L("Wall Electrical Breaker Box", "墙上主配电箱")
        case (.room4, "globe"): return L("Antique Terrestrial Globe", "复古地球仪暗格")
        case (.room4, "scope"): return L("Brass Refracting Telescope", "黄铜折射望远镜")
        case (.room4, "vault"): return L("Observatory Digital Vault", "观星台电子保险箱")
        case (.room4, "door"): return L("Penthouse RFID Exit Door", "观星室门禁大门")

        case (.room5, "crate"): return L("Tuscan Harvest Crate", "葡萄园收获木箱")
        case (.room5, "bottle"): return L("Gold-Foil Reserve Vintage", "金箔年份珍藏酒架")
        case (.room5, "strongbox"): return L("Iron Cellar Strongbox", "锻铁酒窖密码箱")
        case (.room5, "barrel"): return L("Giant Oak Wine Barrel", "橡木大酒桶与暗格")
        case (.room5, "door"): return L("Arched Limestone Cellar Gate", "拱石酒窖铁木大门")

        case (.room6, "curtain"): return L("Alpine Window & Velvet Curtains", "雪山车窗与丝绒窗帘")
        case (.room6, "cloche"): return L("Silver Dining Cloche", "银质餐盖与餐桌")
        case (.room6, "suitcase"): return L("Vintage Leather Suitcase", "复古皮革手提箱")
        case (.room6, "bar"): return L("Art-Deco Mahogany Bar", "红木吧台柜与密码盒")
        case (.room6, "door"): return L("Corridor Exit Door", "车厢走廊大门")

        case (.room7, "bench"): return L("Horologist's Workbench", "钟表匠工作台抽屉")
        case (.room7, "tray"): return L("Glass Bell-Jar Parts Tray", "玻璃钟罩零件盘")
        case (.room7, "clock"): return L("Wall Pendulum Clock", "墙上古董摆钟")
        case (.room7, "chest"): return L("Watchmaker's Tool Chest", "红木钟表工具箱")
        case (.room7, "door"): return L("Swiss Oak Atelier Door", "瑞士橡木工坊大门")

        case (.room8, "cart"): return L("Painter's Taboret Cart", "画家调色推车")
        case (.room8, "easel"): return L("Montmartre Studio Easel", "蒙马特画架")
        case (.room8, "crate"): return L("Wax-Sealed Art Crate", "红蜡封口木箱")
        case (.room8, "lockbox"): return L("Brick Wall Safe", "砖墙暗保险箱")
        case (.room8, "door"): return L("Industrial Steel Loft Door", "黑钢阁楼大门")

        case (.room9, "bench"): return L("Botanical Potting Bench", "温室园艺操作台")
        case (.room9, "pot"): return L("Celadon Orchid Planter", "青釉兰花大花盆")
        case (.room9, "vent"): return L("Iron Pillar Vent Gear", "铁柱天窗齿轮箱")
        case (.room9, "fountain"): return L("Carved Marble Fountain", "雕花大理石喷泉")
        case (.room9, "door"): return L("Wrought-Iron Conservatory Gate", "维多利亚锻铁花门")

        case (.room10, "desk"): return L("Bank Director's Marble Desk", "行长墨绿大理石办公桌")
        case (.room10, "bullion"): return L("Gold Bullion Display Case", "金条防弹展示柜")
        case (.room10, "scale"): return L("Two-Pan Banker's Scale", "银行家双盘黄铜天平")
        case (.room10, "terminal"): return L("Security Shutter Terminal", "安全卷帘门密码终端")
        case (.room10, "door"): return L("Circular Sovereign Vault Door", "圆形大银行核心金库门")
        default: return currentViewTitleW7 ?? currentViewTitleW6 ?? currentViewTitleW5 ?? currentViewTitleW4 ?? currentViewTitleW3 ?? currentViewTitleW2 ?? L(currentRoom.titleEN, currentRoom.titleZH)
        }
    }

    // MARK: - Current Photo Asset Name (100% Wide-Shot Consistency + Vanishing Items + 2-Step States)
    var currentPhotoName: String {
        if let w7 = currentPhotoNameW7 { return w7 }
        if let w6 = currentPhotoNameW6 { return w6 }
        if let w5 = currentPhotoNameW5 { return w5 }
        if let w4 = currentPhotoNameW4 { return w4 }
        if let w3 = currentPhotoNameW3 { return w3 }
        if let w2 = currentPhotoNameW2 { return w2 }
        switch currentRoom {
        case .room1:
            switch view {
            case "room":
                return flags.contains("r1_curtain_open") ? "re_room_main" : "re_room_main_closed"
            case "curtain":
                if !flags.contains("r1_curtain_open") { return "re_curtain_closed" }
                return flags.contains("r1_screw_taken") ? "re_curtain_empty" : "re_curtain_open"
            case "sofa":
                if !flags.contains("r1_pillow_lifted") { return "re_sofa_closed" }
                return flags.contains("r1_dkey_taken") ? "re_sofa_empty" : "re_sofa_lifted"
            case "rug":
                if !flags.contains("r1_rug_lifted") { return "re_rug_flat" }
                if !flags.contains("r1_hatch_unscrewed") { return "re_rug_lifted" }
                if !flags.contains("r1_hatch_open") { return "re_rug_unscrewed" }
                return flags.contains("r1_card_taken") ? "re_rug_hatch_empty" : "re_rug_hatch_open"
            case "cabinet":
                if flags.contains("r1_safe_open") { return flags.contains("r1_mkey_taken") ? "re_safe_empty" : "re_safe_open" }
                if flags.contains("r1_drawer_open") { return flags.contains("r1_uv_taken") ? "re_cabinet_empty" : "re_cabinet_open" }
                if flags.contains("r1_drawer_key_in") { return "re_cabinet_key_in" }
                return "re_cabinet_closeup"
            case "door":
                if flags.contains("r1_door_open") { return "re_door_open" }
                if flags.contains("r1_door_key_in") { return "re_door_key_in" }
                return "re_door_closed"
            default: return "re_room_main_closed"
            }

        case .room2:
            switch view {
            case "room":
                return flags.contains("r2_paint_open") ? "r2_room_painting_open" : "r2_room_main"
            case "desk":
                if !flags.contains("r2_desk_open") { return "r2_desk_closed" }
                return flags.contains("r2_opener_taken") ? "r2_desk_empty" : "r2_desk_open"
            case "books":
                if !flags.contains("r2_books_open") { return "r2_books_closed" }
                return flags.contains("r2_winding_taken") ? "r2_books_empty" : "r2_books_open"
            case "clock":
                if flags.contains("r2_clock_open") { return flags.contains("r2_silver_taken") ? "r2_clock_empty" : "r2_clock_open" }
                if flags.contains("r2_clock_key_in") { return "r2_clock_key_in" }
                return "r2_clock_closed"
            case "box":
                if flags.contains("r2_box_open") { return flags.contains("r2_handle_taken") ? "r2_box_empty" : "r2_box_open" }
                if flags.contains("r2_box_key_in") { return "r2_box_key_in" }
                return "r2_box_closed"
            case "paint":
                if flags.contains("r2_safe_open") { return flags.contains("r2_skey_taken") ? "r2_safe_empty" : "r2_safe_open" }
                if flags.contains("r2_handle_in") { return "r2_safe_handle_in" }
                if flags.contains("r2_paint_open") { return "r2_paint_open" }
                if flags.contains("r2_paint_prying") { return "r2_paint_prying" }
                return "r2_paint_closed"
            case "door":
                if flags.contains("r2_door_open") { return "r2_door_open" }
                if flags.contains("r2_door_key_in") { return "r2_door_key_in" }
                return "r2_door_closed"
            default: return "r2_room_main"
            }

        case .room3:
            switch view {
            case "room":
                return flags.contains("r3_cab_open") ? "r3_room_cabinet_open" : "r3_room_main"
            case "shelf":
                if !flags.contains("r3_shelf_open") { return "r3_shelf_closed" }
                return flags.contains("r3_lighter_taken") ? "r3_shelf_empty" : "r3_shelf_open"
            case "drawers":
                if !flags.contains("r3_drawers_open") { return "r3_drawers_closed" }
                return flags.contains("r3_cutters_taken") ? "r3_drawers_empty" : "r3_drawers_open"
            case "cab":
                if flags.contains("r3_cab_open") { return flags.contains("r3_lamp_taken") ? "r3_cab_empty" : "r3_cab_open" }
                if flags.contains("r3_cab_cutting") { return "r3_cab_cutting" }
                return "r3_cab_locked"
            case "bench":
                if flags.contains("r3_bench_open") { return flags.contains("r3_skel_taken") ? "r3_bench_empty" : "r3_bench_open" }
                if flags.contains("r3_lamp_placed") { return "r3_bench_heating" }
                return "r3_bench_idle"
            case "door":
                if flags.contains("r3_door_open") { return "r3_door_open" }
                if flags.contains("r3_door_key_in") { return "r3_door_key_in" }
                return "r3_door_closed"
            default: return "r3_room_main"
            }

        case .room4:
            switch view {
            case "room":
                return flags.contains("r4_power_on") ? "r4_room_lit" : "r4_room_dark"
            case "trunk":
                if !flags.contains("r4_trunk_open") { return "r4_trunk_closed" }
                return flags.contains("r4_fuse_taken") ? "r4_trunk_empty" : "r4_trunk_open"
            case "breaker":
                if flags.contains("r4_power_on") { return "r4_breaker_powered" }
                if flags.contains("r4_fuse_in") { return "r4_breaker_fuse_in" }
                if flags.contains("r4_breaker_open") { return "r4_breaker_open" }
                return "r4_breaker_closed"
            case "globe":
                if !flags.contains("r4_globe_open") { return "r4_globe_closed" }
                return flags.contains("r4_lens_taken") ? "r4_globe_empty" : "r4_globe_open"
            case "scope":
                return flags.contains("r4_lens_in") ? "r4_scope_lens_in" : "r4_scope_no_lens"
            case "vault":
                if !flags.contains("r4_power_on") { return "r4_vault_dark" }
                if flags.contains("r4_vault_open") { return flags.contains("r4_card_taken") ? "r4_vault_empty" : "r4_vault_open" }
                return "r4_vault_powered"
            case "door":
                if !flags.contains("r4_power_on") { return "r4_door_dark" }
                if flags.contains("r4_door_open") { return "r4_door_open" }
                if flags.contains("r4_card_in") { return "r4_door_card_in" }
                return "r4_door_powered"
            default: return "r4_room_dark"
            }

        case .room5:
            switch view {
            case "room": return flags.contains("r5_barrel_open") ? "r5_room_barrel_open" : "r5_room_main"
            case "crate": return flags.contains("r5_crate_open") ? "r5_crate_open" : "r5_crate_closed"
            case "bottle": return "r5_bottle_closed"
            case "strongbox": return flags.contains("r5_strongbox_open") ? "r5_strongbox_open" : "r5_strongbox_closed"
            case "barrel": return flags.contains("r5_barrel_open") ? "r5_barrel_open" : "r5_barrel_closed"
            case "door": return flags.contains("r5_door_open") ? "r5_door_open" : "r5_door_closed"
            default: return "r5_room_main"
            }

        case .room6:
            switch view {
            case "room": return flags.contains("r6_curtain_open") ? "r6_room_curtain_open" : "r6_room_main"
            case "curtain": return flags.contains("r6_curtain_open") ? "r6_curtain_open" : "r6_curtain_closed"
            case "cloche": return flags.contains("r6_cloche_open") ? "r6_cloche_open" : "r6_cloche_closed"
            case "suitcase": return flags.contains("r6_suitcase_open") ? "r6_suitcase_open" : "r6_suitcase_closed"
            case "bar": return flags.contains("r6_bar_open") ? "r6_bar_open" : "r6_bar_closed"
            case "door": return flags.contains("r6_door_open") ? "r6_door_open" : "r6_door_closed"
            default: return "r6_room_main"
            }

        case .room7:
            switch view {
            case "room": return flags.contains("r7_clock_running") ? "r7_room_clock_open" : "r7_room_main"
            case "bench": return flags.contains("r7_bench_open") ? "r7_bench_open" : "r7_bench_closed"
            case "tray": return flags.contains("r7_tray_open") ? "r7_tray_open" : "r7_tray_closed"
            case "clock": return flags.contains("r7_clock_open") ? "r7_clock_open" : "r7_clock_closed"
            case "chest": return flags.contains("r7_chest_open") ? "r7_chest_open" : "r7_chest_closed"
            case "door": return flags.contains("r7_door_open") ? "r7_door_open" : "r7_door_closed"
            default: return "r7_room_main"
            }

        case .room8:
            switch view {
            case "room": return flags.contains("r8_easel_open") ? "r8_room_easel_open" : "r8_room_main"
            case "cart": return flags.contains("r8_cart_open") ? "r8_cart_open" : "r8_cart_closed"
            case "easel": return flags.contains("r8_easel_open") ? "r8_easel_open" : "r8_easel_covered"
            case "crate": return flags.contains("r8_crate_open") ? "r8_crate_open" : "r8_crate_closed"
            case "lockbox": return flags.contains("r8_box_clean") ? "r8_box_clean" : "r8_box_dirty"
            case "door": return flags.contains("r8_door_open") ? "r8_door_open" : "r8_door_closed"
            default: return "r8_room_main"
            }

        case .room9:
            switch view {
            case "room": return flags.contains("r9_vent_open") ? "r9_room_sunlit" : "r9_room_main"
            case "bench": return "r9_bench_open"
            case "pot": return flags.contains("r9_pot_open") ? "r9_pot_open" : "r9_pot_closed"
            case "vent": return flags.contains("r9_vent_open") ? "r9_vent_open" : "r9_vent_closed"
            case "fountain": return flags.contains("r9_fountain_filled") ? "r9_fountain_filled" : "r9_fountain_dry"
            case "door": return flags.contains("r9_door_open") ? "r9_door_open" : "r9_door_closed"
            default: return "r9_room_main"
            }

        case .room10:
            switch view {
            case "room": return flags.contains("r10_term_open") ? "r10_room_shutter_open" : "r10_room_main"
            case "desk": return flags.contains("r10_desk_open") ? "r10_desk_open" : "r10_desk_closed"
            case "bullion": return "r10_bullion_idle"
            case "scale": return flags.contains("r10_scale_open") ? "r10_scale_open" : "r10_scale_closed"
            case "terminal": return flags.contains("r10_term_open") ? "r10_term_open" : "r10_term_closed"
            case "door": return flags.contains("r10_door_open") ? "r10_door_open" : "r10_door_closed"
            default: return "r10_room_main"
            }

        default:
            return currentRoom.previewImage
        }
    }

    // MARK: - Hybrid Photorealistic Transparent Prop Overlays (Zero _empty / _key_in AI waste!)
    var currentSceneProps: [ScenePropOverlay] {
        var props: [ScenePropOverlay] = []
        switch (currentRoom, view) {
        // === ROOM 05: Tuscan Wine Cellar ===
        case (.room5, "crate"):
            if flags.contains("r5_crate_open") && !flags.contains("r5_corkscrew_taken") {
                props.append(ScenePropOverlay(id: "r5_cork", assetName: "prop_corkscrew", x: 0.56, y: 0.28, width: 0.14, height: 0.18, rotation: -28))
            }
        case (.room5, "bottle"):
            if flags.contains("r5_bottle_corkscrew") && !flags.contains("r5_bottle_open") {
                props.append(ScenePropOverlay(id: "r5_cork_in", assetName: "prop_corkscrew", x: 0.495, y: 0.15, width: 0.13, height: 0.20, rotation: 0, isInsertedLock: true, turnDegrees: 180))
            }
        case (.room5, "strongbox"):
            if flags.contains("r5_strongbox_open") && !flags.contains("r5_wrench_taken") {
                props.append(ScenePropOverlay(id: "r5_wr", assetName: "prop_wrench", x: 0.44, y: 0.30, width: 0.18, height: 0.16, rotation: -10))
            }
        case (.room5, "barrel"):
            if flags.contains("r5_barrel_wrench") && !flags.contains("r5_barrel_open") {
                props.append(ScenePropOverlay(id: "r5_wr_in", assetName: "prop_wrench", x: 0.51, y: 0.74, width: 0.15, height: 0.18, rotation: 35, isInsertedLock: true, turnDegrees: 90))
            }
            if flags.contains("r5_barrel_open") && !flags.contains("r5_key_taken") {
                props.append(ScenePropOverlay(id: "r5_ckey", assetName: "prop_cellar_key", x: 0.50, y: 0.57, width: 0.13, height: 0.18, rotation: 72))
            }
        case (.room5, "door"):
            if flags.contains("r5_door_key_in") && !flags.contains("r5_door_open") {
                props.append(ScenePropOverlay(id: "r5_dkey_in", assetName: "prop_cellar_key", x: 0.385, y: 0.59, width: 0.10, height: 0.16, rotation: 0, isInsertedLock: true, turnDegrees: 90))
            }

        // === ROOM 06: Orient Express ===
        case (.room6, "curtain"):
            if flags.contains("r6_curtain_open") && !flags.contains("r6_punch_taken") {
                props.append(ScenePropOverlay(id: "r6_punch", assetName: "prop_ticket_punch", x: 0.59, y: 0.89, width: 0.14, height: 0.16, rotation: -74))
            }
        case (.room6, "cloche"):
            if flags.contains("r6_cloche_open") && !flags.contains("r6_barkey_taken") {
                props.append(ScenePropOverlay(id: "r6_bkey", assetName: "prop_bar_key", x: 0.55, y: 0.65, width: 0.12, height: 0.15, rotation: 58))
            }
        case (.room6, "suitcase"):
            if flags.contains("r6_suitcase_open") && !flags.contains("r6_ticket_taken") {
                props.append(ScenePropOverlay(id: "r6_tkt", assetName: "prop_train_ticket", x: 0.50, y: 0.61, width: 0.16, height: 0.14, rotation: -6))
            }
        case (.room6, "bar"):
            if flags.contains("r6_bar_key_in") && !flags.contains("r6_bar_open") {
                props.append(ScenePropOverlay(id: "r6_bkey_in", assetName: "prop_bar_key", x: 0.365, y: 0.54, width: 0.09, height: 0.14, rotation: 0, isInsertedLock: true, turnDegrees: 90))
            }
            if flags.contains("r6_lockbox_open") && !flags.contains("r6_ckey_taken") {
                props.append(ScenePropOverlay(id: "r6_ckey", assetName: "prop_carriage_key", x: 0.50, y: 0.68, width: 0.13, height: 0.16, rotation: 76))
            }
        case (.room6, "door"):
            if flags.contains("r6_door_key_in") && !flags.contains("r6_door_open") {
                props.append(ScenePropOverlay(id: "r6_dkey_in", assetName: "prop_carriage_key", x: 0.646, y: 0.36, width: 0.09, height: 0.15, rotation: 0, isInsertedLock: true, turnDegrees: 90))
            }

        // === ROOM 07: Horologist's Workshop ===
        case (.room7, "bench"):
            if flags.contains("r7_bench_open") && !flags.contains("r7_tweezers_taken") {
                props.append(ScenePropOverlay(id: "r7_twz", assetName: "prop_tweezers", x: 0.59, y: 0.77, width: 0.12, height: 0.15, rotation: 72))
            }
        case (.room7, "tray"):
            if flags.contains("r7_tray_open") && !flags.contains("r7_gear_taken") {
                props.append(ScenePropOverlay(id: "r7_gear", assetName: "prop_brass_gear", x: 0.61, y: 0.64, width: 0.12, height: 0.14, rotation: 14))
            }
        case (.room7, "clock"):
            if flags.contains("r7_gear_in") {
                props.append(ScenePropOverlay(id: "r7_gear_in", assetName: "prop_brass_gear", x: 0.58, y: 0.35, width: 0.08, height: 0.11, rotation: 0, isInsertedLock: !flags.contains("r7_clock_running"), turnDegrees: 120))
            }
            if flags.contains("r7_clock_running") && !flags.contains("r7_chestkey_taken") {
                props.append(ScenePropOverlay(id: "r7_chkey", assetName: "prop_chest_key", x: 0.58, y: 0.86, width: 0.10, height: 0.13, rotation: 84))
            }
        case (.room7, "chest"):
            if flags.contains("r7_chest_key_in") && !flags.contains("r7_chest_open") {
                props.append(ScenePropOverlay(id: "r7_chkey_in", assetName: "prop_chest_key", x: 0.50, y: 0.24, width: 0.09, height: 0.14, rotation: 0, isInsertedLock: true, turnDegrees: 90))
            }
            if flags.contains("r7_chrono_open") && !flags.contains("r7_akey_taken") {
                props.append(ScenePropOverlay(id: "r7_akey", assetName: "prop_atelier_key", x: 0.59, y: 0.16, width: 0.12, height: 0.14, rotation: 78))
            }
        case (.room7, "door"):
            if flags.contains("r7_door_key_in") && !flags.contains("r7_door_open") {
                props.append(ScenePropOverlay(id: "r7_dkey_in", assetName: "prop_atelier_key", x: 0.39, y: 0.59, width: 0.09, height: 0.15, rotation: 0, isInsertedLock: true, turnDegrees: 90))
            }

        // === ROOM 08: Parisian Painter's Loft ===
        case (.room8, "cart"):
            if flags.contains("r8_cart_open") && !flags.contains("r8_knife_taken") {
                props.append(ScenePropOverlay(id: "r8_knife", assetName: "prop_palette_knife", x: 0.66, y: 0.65, width: 0.15, height: 0.15, rotation: -32))
            }
        case (.room8, "crate"):
            if flags.contains("r8_crate_prying") && !flags.contains("r8_crate_open") {
                props.append(ScenePropOverlay(id: "r8_knife_in", assetName: "prop_palette_knife", x: 0.50, y: 0.55, width: 0.14, height: 0.17, rotation: -25, isInsertedLock: true, turnDegrees: 48))
            }
            if flags.contains("r8_crate_open") && !flags.contains("r8_turp_taken") {
                props.append(ScenePropOverlay(id: "r8_turp", assetName: "prop_turpentine", x: 0.50, y: 0.44, width: 0.11, height: 0.18, rotation: -8))
            }
        case (.room8, "lockbox"):
            if flags.contains("r8_box_solvent") && !flags.contains("r8_box_clean") {
                props.append(ScenePropOverlay(id: "r8_turp_in", assetName: "prop_turpentine", x: 0.49, y: 0.48, width: 0.12, height: 0.19, rotation: -35, isInsertedLock: true, turnDegrees: -32))
            }
            if flags.contains("r8_box_unlocked") && !flags.contains("r8_lkey_taken") {
                props.append(ScenePropOverlay(id: "r8_lkey", assetName: "prop_loft_key", x: 0.50, y: 0.68, width: 0.13, height: 0.16, rotation: 76))
            }
        case (.room8, "door"):
            if flags.contains("r8_door_key_in") && !flags.contains("r8_door_open") {
                props.append(ScenePropOverlay(id: "r8_dkey_in", assetName: "prop_loft_key", x: 0.39, y: 0.56, width: 0.09, height: 0.15, rotation: 0, isInsertedLock: true, turnDegrees: 90))
            }

        // === ROOM 09: Victorian Conservatory ===
        case (.room9, "bench"):
            if !flags.contains("r9_trowel_taken") {
                props.append(ScenePropOverlay(id: "r9_trowel", assetName: "prop_trowel", x: 0.62, y: 0.56, width: 0.17, height: 0.19, rotation: 28))
            }
        case (.room9, "pot"):
            if flags.contains("r9_pot_digging") && !flags.contains("r9_pot_open") {
                props.append(ScenePropOverlay(id: "r9_trowel_in", assetName: "prop_trowel", x: 0.48, y: 0.62, width: 0.15, height: 0.18, rotation: 35, isInsertedLock: true, turnDegrees: -48))
            }
            if flags.contains("r9_pot_open") && !flags.contains("r9_crank_taken") {
                props.append(ScenePropOverlay(id: "r9_crank", assetName: "prop_vent_crank", x: 0.49, y: 0.64, width: 0.16, height: 0.18, rotation: 18))
            }
        case (.room9, "vent"):
            if flags.contains("r9_crank_in") {
                props.append(ScenePropOverlay(id: "r9_crank_in", assetName: "prop_vent_crank", x: 0.51, y: 0.54, width: 0.15, height: 0.20, rotation: 10, isInsertedLock: !flags.contains("r9_vent_open"), turnDegrees: 180))
            }
            if flags.contains("r9_vent_open") && !flags.contains("r9_valve_taken") {
                props.append(ScenePropOverlay(id: "r9_valve", assetName: "prop_copper_valve", x: 0.48, y: 0.83, width: 0.13, height: 0.18, rotation: 0))
            }
        case (.room9, "fountain"):
            if flags.contains("r9_valve_in") {
                props.append(ScenePropOverlay(id: "r9_valve_in", assetName: "prop_copper_valve", x: 0.56, y: 0.24, width: 0.11, height: 0.15, rotation: 0, isInsertedLock: !flags.contains("r9_fountain_filled"), turnDegrees: 120))
            }
            if flags.contains("r9_capsule_open") && !flags.contains("r9_gkey_taken") {
                props.append(ScenePropOverlay(id: "r9_gkey", assetName: "prop_gate_key", x: 0.52, y: 0.69, width: 0.12, height: 0.15, rotation: 76))
            }
        case (.room9, "door"):
            if flags.contains("r9_door_key_in") && !flags.contains("r9_door_open") {
                props.append(ScenePropOverlay(id: "r9_dkey_in", assetName: "prop_gate_key", x: 0.53, y: 0.64, width: 0.09, height: 0.15, rotation: 0, isInsertedLock: true, turnDegrees: 90))
            }

        // === ROOM 10: Grand Bank Director's Vault ===
        case (.room10, "desk"):
            if flags.contains("r10_desk_open") && !flags.contains("r10_monocle_taken") {
                props.append(ScenePropOverlay(id: "r10_mono", assetName: "prop_monocle", x: 0.64, y: 0.69, width: 0.15, height: 0.16, rotation: -18))
            }
        case (.room10, "bullion"):
            if flags.contains("r10_loupe_in") {
                props.append(ScenePropOverlay(id: "r10_loupe", assetName: "prop_monocle", x: 0.53, y: 0.52, width: 0.18, height: 0.22, rotation: -15, isInsertedLock: true, turnDegrees: 12))
            }
        case (.room10, "scale"):
            if flags.contains("r10_scale_open") && !flags.contains("r10_blade_taken") {
                props.append(ScenePropOverlay(id: "r10_blade", assetName: "prop_key_blade", x: 0.61, y: 0.74, width: 0.13, height: 0.12, rotation: 74))
            }
        case (.room10, "terminal"):
            if flags.contains("r10_term_open") && !flags.contains("r10_card_taken") {
                props.append(ScenePropOverlay(id: "r10_card", assetName: "prop_director_card", x: 0.31, y: 0.78, width: 0.13, height: 0.16, rotation: -8))
            }
            if flags.contains("r10_term_open") && !flags.contains("r10_bow_taken") {
                props.append(ScenePropOverlay(id: "r10_bow", assetName: "prop_key_bow", x: 0.49, y: 0.79, width: 0.13, height: 0.16, rotation: 8))
            }
        case (.room10, "door"):
            if flags.contains("r10_card_in") && !flags.contains("r10_door_open") {
                props.append(ScenePropOverlay(id: "r10_card_in", assetName: "prop_director_card", x: 0.50, y: 0.11, width: 0.09, height: 0.11, rotation: 90, isInsertedLock: false, turnDegrees: 0))
            }
            if flags.contains("r10_key_in") && !flags.contains("r10_door_open") {
                props.append(ScenePropOverlay(id: "r10_vkey_in", assetName: "prop_vault_master_key", x: 0.50, y: 0.90, width: 0.10, height: 0.16, rotation: 0, isInsertedLock: !flags.contains("r10_key_turned"), turnDegrees: 90))
            }
        default:
            if currentRoom.rawValue >= 59 {
                props.append(contentsOf: currentScenePropsW7)
            } else if currentRoom.rawValue >= 49 {
                props.append(contentsOf: currentScenePropsW6)
            } else if currentRoom.rawValue >= 39 {
                props.append(contentsOf: currentScenePropsW5)
            } else if currentRoom.rawValue >= 29 {
                props.append(contentsOf: currentScenePropsW4)
            } else if currentRoom.rawValue >= 19 {
                props.append(contentsOf: currentScenePropsW3)
            } else {
                props.append(contentsOf: currentScenePropsW2)
            }
        }
        return props
    }

    // MARK: - Invisible Pixel-Verified Hit Zones
    func hz(_ act: String, _ l: CGFloat, _ t: CGFloat, _ w: CGFloat, _ h: CGFloat) -> HitZone {
        HitZone(id: "\(currentRoom.rawValue)_\(view)_\(act)", action: act, left: l / 100.0, top: t / 100.0, width: w / 100.0, height: h / 100.0)
    }

    var currentHitZones: [HitZone] {
        switch currentRoom {
        case .room1:
            switch view {
            case "room":
                return [
                    hz("zoom:curtain", 0, 0, 22, 93),
                    hz("zoom:sofa", 22, 52, 33, 25),
                    hz("zoom:rug", 6, 77, 56, 21),
                    hz("zoom:cabinet", 56, 46, 24, 30),
                    hz("zoom:door", 84, 12, 16, 79)
                ]
            case "curtain":
                if !flags.contains("r1_curtain_open") { return [hz("r1_pullCurtain", 7, 0, 86, 92)] }
                var arr = [hz("r1_readNoteCurtain", 6, 79, 13, 18)]
                if !flags.contains("r1_screw_taken") { arr.append(hz("r1_takeScrew", 61, 86, 16, 12)) }
                return arr
            case "sofa":
                if !flags.contains("r1_pillow_lifted") {
                    return [
                        hz("r1_wrongPillow:navy", 6, 12, 27, 72),
                        hz("r1_liftPillow", 33, 16, 31, 68),
                        hz("r1_wrongPillow:cream", 64, 24, 30, 68)
                    ]
                }
                var arr = [hz("r1_readNoteSofa", 44, 74, 14, 19)]
                if !flags.contains("r1_dkey_taken") { arr.append(hz("r1_takeDKey", 36, 78, 10, 14)) }
                return arr
            case "rug":
                if !flags.contains("r1_rug_lifted") { return [hz("r1_liftRug", 6, 12, 74, 84)] }
                if !flags.contains("r1_hatch_unscrewed") { return [hz("r1_unscrewHatch", 56, 42, 26, 34)] }
                if !flags.contains("r1_hatch_open") { return [hz("r1_liftHatch", 56, 42, 26, 34)] }
                if !flags.contains("r1_card_taken") { return [hz("r1_takeCard", 58, 48, 20, 24)] }
                return []
            case "cabinet":
                var arr: [HitZone] = []
                if !flags.contains("r1_drawer_key_in") && !flags.contains("r1_drawer_open") && !flags.contains("r1_safe_open") {
                    arr.append(hz("r1_insertDKey", 0, 24, 46, 38))
                } else if flags.contains("r1_drawer_key_in") && !flags.contains("r1_drawer_open") && !flags.contains("r1_safe_open") {
                    arr.append(hz("r1_turnDKey", 0, 24, 46, 38))
                } else if flags.contains("r1_drawer_open") && !flags.contains("r1_uv_taken") && !flags.contains("r1_safe_open") {
                    arr.append(hz("r1_takeUV", 13, 29, 16, 20))
                }
                if !flags.contains("r1_safe_open") {
                    arr.append(hz("r1_openKeypad", 48, 21, 38, 67))
                } else if !flags.contains("r1_mkey_taken") {
                    arr.append(hz("r1_takeMKey", 52, 54, 24, 22))
                }
                return arr
            case "door":
                if !flags.contains("r1_door_key_in") && !flags.contains("r1_door_open") { return [hz("r1_insertMKey", 45, 40, 28, 46)] }
                if flags.contains("r1_door_key_in") && !flags.contains("r1_door_open") { return [hz("r1_turnMKey", 45, 40, 30, 56)] }
                return [hz("finishEscape", 52, 5, 44, 90)]
            default: return []
            }

        case .room2:
            switch view {
            case "room":
                return [
                    hz("zoom:books", 15, 14, 22, 46),
                    hz("zoom:desk", 0, 48, 21, 50),
                    hz("zoom:paint", 41, 26, 15, 20),
                    hz("zoom:box", 49, 60, 11, 16),
                    hz("zoom:clock", 66, 39, 9, 14),
                    hz("zoom:door", 81, 23, 14, 58)
                ]
            case "desk":
                if !flags.contains("r2_desk_open") { return [hz("r2_openDesk", 22, 52, 38, 24)] }
                var arr = [hz("r2_readMemo", 23, 57, 16, 14)]
                if !flags.contains("r2_opener_taken") { arr.append(hz("r2_takeOpener", 39, 61, 15, 14)) }
                return arr
            case "books":
                if !flags.contains("r2_books_open") { return [hz("r2_pullBook", 41, 28, 20, 54)] }
                var arr = [hz("r2_readBookCard", 46, 51, 10, 14)]
                if !flags.contains("r2_winding_taken") { arr.append(hz("r2_takeWindingKey", 55, 51, 10, 14)) }
                return arr
            case "clock":
                if !flags.contains("r2_clock_key_in") && !flags.contains("r2_clock_open") { return [hz("r2_insertWindingKey", 48, 26, 24, 36)] }
                if flags.contains("r2_clock_key_in") && !flags.contains("r2_clock_open") { return [hz("r2_windClock", 48, 26, 24, 36)] }
                var arr = [hz("r2_readClockPlaque", 54, 34, 9, 20)]
                if !flags.contains("r2_silver_taken") { arr.append(hz("r2_takeSilverKey", 61, 34, 10, 20)) }
                return arr
            case "box":
                if !flags.contains("r2_box_key_in") && !flags.contains("r2_box_open") { return [hz("r2_insertSilverKey", 36, 38, 30, 28)] }
                if flags.contains("r2_box_key_in") && !flags.contains("r2_box_open") { return [hz("r2_turnSilverKey", 36, 38, 30, 28)] }
                var arr = [hz("r2_readBlueprint", 40, 44, 12, 12)]
                if !flags.contains("r2_handle_taken") { arr.append(hz("r2_takeHandle", 50, 44, 14, 12)) }
                return arr
            case "paint":
                if !flags.contains("r2_paint_prying") && !flags.contains("r2_paint_open") { return [hz("r2_pryPainting", 33, 12, 56, 76)] }
                if flags.contains("r2_paint_prying") && !flags.contains("r2_paint_open") { return [hz("r2_swingPainting", 33, 12, 56, 76)] }
                if !flags.contains("r2_handle_in") && !flags.contains("r2_safe_open") { return [hz("r2_attachHandle", 53, 28, 25, 44)] }
                if !flags.contains("r2_safe_open") { return [hz("r2_openVaultKeypad", 53, 28, 25, 48)] }
                if !flags.contains("r2_skey_taken") { return [hz("r2_takeStudyKey", 50, 56, 24, 20)] }
                return []
            case "door":
                if !flags.contains("r2_door_key_in") && !flags.contains("r2_door_open") { return [hz("r2_insertStudyKey", 35, 40, 26, 36)] }
                if flags.contains("r2_door_key_in") && !flags.contains("r2_door_open") { return [hz("r2_turnStudyKey", 35, 40, 26, 36)] }
                return [hz("finishEscape", 30, 0, 35, 100)]
            default: return []
            }

        case .room3:
            switch view {
            case "room":
                return [
                    hz("zoom:shelf", 12, 1, 17, 47),
                    hz("zoom:drawers", 8, 52, 22, 44),
                    hz("zoom:cab", 52, 10, 26, 80),
                    hz("zoom:door", 84, 8, 16, 84),
                    hz("zoom:bench", 26, 41, 32, 58)
                ]
            case "shelf":
                if !flags.contains("r3_shelf_open") { return [hz("r3_openShutters", 28, 10, 44, 80)] }
                var arr = [hz("r3_readHerbCard", 32, 78, 18, 18)]
                if !flags.contains("r3_lighter_taken") { arr.append(hz("r3_takeLighter", 55, 80, 12, 16)) }
                return arr
            case "drawers":
                if !flags.contains("r3_drawers_open") { return [hz("r3_openHerbPuzzle", 22, 28, 56, 65)] }
                if !flags.contains("r3_cutters_taken") { return [hz("r3_takeCutters", 27, 45, 48, 18)] }
                return []
            case "cab":
                if !flags.contains("r3_cab_cutting") && !flags.contains("r3_cab_open") { return [hz("r3_clampCutters", 40, 52, 20, 36)] }
                if flags.contains("r3_cab_cutting") && !flags.contains("r3_cab_open") { return [hz("r3_snapPadlock", 36, 48, 28, 42)] }
                if !flags.contains("r3_lamp_taken") { return [hz("r3_takeLamp", 55, 18, 16, 44)] }
                return []
            case "bench":
                var arr: [HitZone] = []
                if !flags.contains("r3_lamp_placed") {
                    arr.append(hz("r3_placeLamp", 20, 14, 27, 80))
                } else {
                    arr.append(hz("r3_readParchment", 20, 14, 27, 80))
                }
                if !flags.contains("r3_bench_open") {
                    arr.append(hz("r3_openCanisterKeypad", 47, 60, 22, 28))
                } else if !flags.contains("r3_skel_taken") {
                    arr.append(hz("r3_takeSkelKey", 50, 58, 18, 18))
                }
                return arr
            case "door":
                if !flags.contains("r3_door_key_in") && !flags.contains("r3_door_open") { return [hz("r3_insertSkelKey", 30, 44, 18, 26)] }
                if flags.contains("r3_door_key_in") && !flags.contains("r3_door_open") { return [hz("r3_turnSkelKey", 30, 44, 18, 26)] }
                return [hz("finishEscape", 32, 4, 34, 92)]
            default: return []
            }

        case .room4:
            switch view {
            case "room":
                return [
                    hz("zoom:scope", 15, 38, 16.5, 55),
                    hz("zoom:globe", 31.5, 50, 13.5, 37),
                    hz("zoom:breaker", 45.5, 29.5, 8.5, 22.5),
                    hz("zoom:vault", 55.5, 51.5, 9, 11.5),
                    hz("zoom:trunk", 53.5, 72, 20.5, 23),
                    hz("zoom:door", 82.5, 16, 16.5, 78)
                ]
            case "trunk":
                if !flags.contains("r4_trunk_open") { return [hz("r4_openTrunk", 22, 26, 56, 63)] }
                var arr = [hz("r4_readCircuitNote", 31, 43, 21, 16)]
                if !flags.contains("r4_fuse_taken") { arr.append(hz("r4_takeFuse", 52, 48, 19, 16)) }
                return arr
            case "breaker":
                if !flags.contains("r4_breaker_open") { return [hz("r4_openBreaker", 53, 20, 20, 60)] }
                if !flags.contains("r4_fuse_in") { return [hz("r4_insertFuse", 54, 24, 18, 46)] }
                if !flags.contains("r4_power_on") { return [hz("r4_openBreakerPuzzle", 54, 24, 18, 46)] }
                return []
            case "globe":
                if !flags.contains("r4_globe_open") { return [hz("r4_openGlobe", 33, 21, 33, 42)] }
                var arr = [hz("r4_readStarNote", 37, 46, 14, 14)]
                if !flags.contains("r4_lens_taken") { arr.append(hz("r4_takeLens", 50, 45, 13, 14)) }
                return arr
            case "scope":
                if !flags.contains("r4_lens_in") { return [hz("r4_attachLens", 60, 48, 26, 34)] }
                return [hz("r4_peerScope", 60, 48, 30, 36)]
            case "vault":
                if !flags.contains("r4_power_on") { return [hz("r4_tapDeadVault", 42, 40, 24, 28)] }
                if !flags.contains("r4_vault_open") { return [hz("r4_openVaultKeypad", 42, 40, 24, 28)] }
                if !flags.contains("r4_card_taken") { return [hz("r4_takeRfidCard", 52, 43, 18, 17)] }
                return []
            case "door":
                if !flags.contains("r4_power_on") { return [hz("r4_tapDeadDoor", 34, 34, 46, 52)] }
                if !flags.contains("r4_card_in") {
                    return [
                        hz("r4_scanCard", 64, 34, 16, 28),
                        hz("r4_tapLockedDoor", 34, 52, 20, 32)
                    ]
                }
                if !flags.contains("r4_door_open") { return [hz("r4_openPenthouseDoor", 30, 34, 50, 52)] }
                return [hz("finishEscape", 24, 1, 32, 98)]
            default: return []
            }

        case .room5:
            switch view {
            case "room":
                return [
                    hz("zoom:crate", 4, 68, 20, 27),
                    hz("zoom:bottle", 23, 24, 19, 62),
                    hz("zoom:barrel", 43, 48, 20, 36),
                    hz("zoom:strongbox", 63, 56, 15, 28),
                    hz("zoom:door", 80, 24, 19, 63)
                ]
            case "crate":
                if !flags.contains("r5_crate_open") { return [hz("r5_openCrate", 19, 24, 61, 66)] }
                var arr = [hz("r5_readLedger", 30, 22, 18, 16)]
                if !flags.contains("r5_corkscrew_taken") { arr.append(hz("r5_takeCorkscrew", 48, 18, 18, 20)) }
                return arr
            case "bottle":
                if !flags.contains("r5_bottle_corkscrew") && !flags.contains("r5_bottle_open") { return [hz("r5_insertCorkscrew", 42, 8, 16, 42)] }
                if flags.contains("r5_bottle_corkscrew") && !flags.contains("r5_bottle_open") { return [hz("r5_pullCork", 40, 6, 20, 44)] }
                return [hz("r5_readScroll", 40, 12, 20, 66)]
            case "strongbox":
                if !flags.contains("r5_strongbox_open") { return [hz("r5_openStrongbox", 21, 32, 56, 48)] }
                if !flags.contains("r5_wrench_taken") { return [hz("r5_takeWrench", 34, 18, 24, 24)] }
                return []
            case "barrel":
                if !flags.contains("r5_barrel_wrench") && !flags.contains("r5_barrel_open") { return [hz("r5_clampWrench", 40, 62, 22, 26)] }
                if flags.contains("r5_barrel_wrench") && !flags.contains("r5_barrel_open") { return [hz("r5_turnWrench", 40, 62, 22, 26)] }
                if !flags.contains("r5_key_taken") { return [hz("r5_takeCellarKey", 38, 34, 24, 34)] }
                return []
            case "door":
                if !flags.contains("r5_door_key_in") && !flags.contains("r5_door_open") { return [hz("r5_insertCellarKey", 32, 46, 16, 24)] }
                if flags.contains("r5_door_key_in") && !flags.contains("r5_door_open") { return [hz("r5_turnCellarKey", 32, 46, 18, 26)] }
                return [hz("finishEscape", 33, 10, 35, 84)]
            default: return []
            }

        case .room6:
            switch view {
            case "room":
                return [
                    hz("zoom:curtain", 4, 18, 28, 42),
                    hz("zoom:cloche", 14, 56, 26, 28),
                    hz("zoom:suitcase", 39, 53, 17, 26),
                    hz("zoom:bar", 57, 10, 19, 86),
                    hz("zoom:door", 76, 15, 20, 78)
                ]
            case "curtain":
                if !flags.contains("r6_curtain_open") { return [hz("r6_openCurtain", 20, 15, 62, 72)] }
                var arr = [hz("r6_readTimetable", 28, 80, 13, 15)]
                if !flags.contains("r6_punch_taken") { arr.append(hz("r6_takePunch", 51, 80, 17, 17)) }
                return arr
            case "cloche":
                if !flags.contains("r6_cloche_open") { return [hz("r6_liftCloche", 36, 40, 34, 38)] }
                if !flags.contains("r6_barkey_taken") { return [hz("r6_takeBarKey", 44, 54, 22, 22)] }
                return []
            case "suitcase":
                if !flags.contains("r6_suitcase_open") { return [hz("r6_openSuitcase", 21, 20, 58, 70)] }
                if !flags.contains("r6_ticket_taken") { return [hz("r6_takeTicket", 38, 50, 24, 22)] }
                return []
            case "bar":
                if !flags.contains("r6_bar_key_in") && !flags.contains("r6_bar_open") { return [hz("r6_insertBarKey", 30, 38, 20, 32)] }
                if flags.contains("r6_bar_key_in") && !flags.contains("r6_bar_open") { return [hz("r6_turnBarKey", 30, 38, 20, 32)] }
                if !flags.contains("r6_lockbox_open") { return [hz("r6_openLockbox", 40, 66, 20, 20)] }
                if !flags.contains("r6_ckey_taken") { return [hz("r6_takeCarriageKey", 41, 58, 19, 22)] }
                return []
            case "door":
                if !flags.contains("r6_door_key_in") && !flags.contains("r6_door_open") { return [hz("r6_insertCarriageKey", 56, 20, 16, 28)] }
                if flags.contains("r6_door_key_in") && !flags.contains("r6_door_open") { return [hz("r6_turnCarriageKey", 56, 20, 16, 28)] }
                return [hz("finishEscape", 32, 4, 36, 92)]
            default: return []
            }

        case .room7:
            switch view {
            case "room":
                return [
                    hz("zoom:bench", 3, 50, 25, 48),
                    hz("zoom:tray", 33, 40, 15, 48),
                    hz("zoom:clock", 44, 12, 11, 42),
                    hz("zoom:chest", 53, 49, 19, 38),
                    hz("zoom:door", 72, 16, 19, 68)
                ]
            case "bench":
                if !flags.contains("r7_bench_open") { return [hz("r7_openBench", 26, 66, 48, 28)] }
                var arr = [hz("r7_readDriftLog", 32, 70, 15, 13)]
                if !flags.contains("r7_tweezers_taken") { arr.append(hz("r7_takeTweezers", 51, 69, 18, 15)) }
                return arr
            case "tray":
                if !flags.contains("r7_tray_open") { return [hz("r7_liftBellJar", 36, 14, 38, 66)] }
                if !flags.contains("r7_gear_taken") { return [hz("r7_takeGear", 51, 53, 21, 22)] }
                return []
            case "clock":
                if !flags.contains("r7_clock_open") { return [hz("r7_openClockCase", 44, 18, 24, 62)] }
                var arr: [HitZone] = []
                if !flags.contains("r7_gear_in") {
                    arr.append(hz("r7_mountGear", 52, 26, 13, 20))
                } else if !flags.contains("r7_clock_running") {
                    arr.append(hz("r7_openGearTrain", 52, 26, 13, 20))
                } else {
                    arr.append(hz("r7_readMirrorClock", 46, 24, 18, 24))
                    if !flags.contains("r7_chestkey_taken") { arr.append(hz("r7_takeChestKey", 51, 80, 16, 14)) }
                }
                return arr
            case "chest":
                if !flags.contains("r7_chest_key_in") && !flags.contains("r7_chest_open") { return [hz("r7_insertChestKey", 34, 12, 32, 24)] }
                if flags.contains("r7_chest_key_in") && !flags.contains("r7_chest_open") { return [hz("r7_turnChestKey", 34, 12, 32, 24)] }
                if !flags.contains("r7_chrono_open") { return [hz("r7_openChrono", 43, 8, 15, 15)] }
                if !flags.contains("r7_akey_taken") { return [hz("r7_takeAtelierKey", 51, 8, 18, 16)] }
                return []
            case "door":
                if !flags.contains("r7_door_key_in") && !flags.contains("r7_door_open") { return [hz("r7_insertAtelierKey", 34, 46, 14, 24)] }
                if flags.contains("r7_door_key_in") && !flags.contains("r7_door_open") { return [hz("r7_turnAtelierKey", 34, 46, 14, 24)] }
                return [hz("finishEscape", 36, 8, 28, 86)]
            default: return []
            }

        case .room8:
            switch view {
            case "room":
                return [
                    hz("zoom:cart", 6, 50, 21, 46),
                    hz("zoom:easel", 26, 14, 22, 76),
                    hz("zoom:crate", 48, 66, 17, 24),
                    hz("zoom:lockbox", 65, 56, 10, 22),
                    hz("zoom:door", 76, 21, 19, 71)
                ]
            case "cart":
                if !flags.contains("r8_cart_open") { return [hz("r8_openCart", 30, 52, 56, 36)] }
                var arr = [hz("r8_readPigmentLedger", 35, 58, 22, 16)]
                if !flags.contains("r8_knife_taken") { arr.append(hz("r8_takeKnife", 58, 56, 20, 18)) }
                return arr
            case "easel":
                if !flags.contains("r8_easel_open") { return [hz("r8_unveilEasel", 26, 12, 48, 76)] }
                return [hz("r8_inspectCanvas", 28, 12, 44, 68)]
            case "crate":
                if !flags.contains("r8_crate_prying") && !flags.contains("r8_crate_open") { return [hz("r8_wedgeKnife", 28, 34, 44, 42)] }
                if flags.contains("r8_crate_prying") && !flags.contains("r8_crate_open") { return [hz("r8_pryCrate", 28, 34, 44, 42)] }
                if !flags.contains("r8_turp_taken") { return [hz("r8_takeTurpentine", 40, 32, 20, 24)] }
                return []
            case "lockbox":
                if !flags.contains("r8_box_solvent") && !flags.contains("r8_box_clean") { return [hz("r8_pourTurpentine", 34, 14, 32, 74)] }
                if flags.contains("r8_box_solvent") && !flags.contains("r8_box_clean") { return [hz("r8_wipePaint", 34, 14, 32, 74)] }
                if !flags.contains("r8_box_unlocked") { return [hz("r8_openBoxKeypad", 38, 28, 24, 40)] }
                if !flags.contains("r8_lkey_taken") { return [hz("r8_takeLoftKey", 42, 58, 18, 20)] }
                return []
            case "door":
                if !flags.contains("r8_door_key_in") && !flags.contains("r8_door_open") { return [hz("r8_insertLoftKey", 34, 46, 14, 22)] }
                if flags.contains("r8_door_key_in") && !flags.contains("r8_door_open") { return [hz("r8_turnLoftKey", 34, 46, 14, 22)] }
                return [hz("finishEscape", 36, 12, 28, 80)]
            default: return []
            }

        case .room9:
            switch view {
            case "room":
                return [
                    hz("zoom:bench", 0, 48, 25, 51),
                    hz("zoom:pot", 28, 46, 20, 48),
                    hz("zoom:vent", 47, 22, 7, 68),
                    hz("zoom:fountain", 55, 43, 16, 47),
                    hz("zoom:door", 73, 8, 22, 78)
                ]
            case "bench":
                var arr = [hz("r9_readRiddle", 26, 38, 21, 21)]
                if !flags.contains("r9_trowel_taken") { arr.append(hz("r9_takeTrowel", 53, 46, 20, 22)) }
                return arr
            case "pot":
                if !flags.contains("r9_pot_digging") && !flags.contains("r9_pot_open") { return [hz("r9_plungeTrowel", 24, 44, 52, 36)] }
                if flags.contains("r9_pot_digging") && !flags.contains("r9_pot_open") { return [hz("r9_digSoil", 24, 44, 52, 36)] }
                if !flags.contains("r9_crank_taken") { return [hz("r9_takeCrank", 39, 53, 22, 22)] }
                return []
            case "vent":
                if !flags.contains("r9_crank_in") && !flags.contains("r9_vent_open") { return [hz("r9_mountCrank", 40, 32, 22, 36)] }
                if flags.contains("r9_crank_in") && !flags.contains("r9_vent_open") { return [hz("r9_turnCrank", 40, 32, 22, 36)] }
                if !flags.contains("r9_valve_taken") { return [hz("r9_takeValve", 40, 72, 18, 22)] }
                return []
            case "fountain":
                if !flags.contains("r9_valve_in") && !flags.contains("r9_fountain_filled") { return [hz("r9_mountValve", 48, 16, 16, 18)] }
                if flags.contains("r9_valve_in") && !flags.contains("r9_fountain_filled") { return [hz("r9_openPipePuzzle", 46, 16, 20, 22)] }
                if !flags.contains("r9_capsule_open") { return [hz("r9_openCapsuleKeypad", 44, 62, 18, 16)] }
                if !flags.contains("r9_gkey_taken") { return [hz("r9_takeGateKey", 44, 60, 18, 18)] }
                return []
            case "door":
                if !flags.contains("r9_door_key_in") && !flags.contains("r9_door_open") { return [hz("r9_insertGateKey", 45, 53, 14, 18)] }
                if flags.contains("r9_door_key_in") && !flags.contains("r9_door_open") { return [hz("r9_turnGateKey", 45, 53, 14, 18)] }
                return [hz("finishEscape", 32, 12, 36, 84)]
            default: return []
            }

        case .room10:
            switch view {
            case "room":
                return [
                    hz("zoom:desk", 3, 48, 25, 38),
                    hz("zoom:bullion", 27, 46, 14, 46),
                    hz("zoom:scale", 40, 48, 20, 34),
                    hz("zoom:terminal", 50, 26, 18, 32),
                    hz("zoom:door", 68, 20, 31, 66)
                ]
            case "desk":
                if !flags.contains("r10_desk_open") { return [hz("r10_openDesk", 20, 56, 60, 34)] }
                var arr = [hz("r10_readPolybius", 24, 61, 24, 16)]
                if !flags.contains("r10_monocle_taken") { arr.append(hz("r10_takeMonocle", 54, 60, 22, 18)) }
                return arr
            case "bullion":
                if !flags.contains("r10_loupe_in") { return [hz("r10_holdLoupe", 36, 36, 28, 34)] }
                return [hz("r10_inspectBullion", 36, 36, 28, 34)]
            case "scale":
                if !flags.contains("r10_scale_open") { return [hz("r10_openScalePuzzle", 26, 14, 48, 68)] }
                var arr = [hz("r10_readScalePlaque", 44, 72, 11, 10)]
                if !flags.contains("r10_blade_taken") { arr.append(hz("r10_takeKeyBlade", 55, 68, 14, 13)) }
                return arr
            case "terminal":
                if !flags.contains("r10_term_open") { return [hz("r10_openTermKeypad", 68, 46, 20, 42)] }
                var arr: [HitZone] = []
                if !flags.contains("r10_card_taken") { arr.append(hz("r10_takeDirectorCard", 22, 68, 18, 18)) }
                if !flags.contains("r10_bow_taken") { arr.append(hz("r10_takeKeyBow", 41, 68, 18, 18)) }
                return arr
            case "door":
                if flags.contains("r10_door_open") { return [hz("finishEscape", 28, 10, 44, 82)] }
                var arr: [HitZone] = []
                if !flags.contains("r10_card_in") { arr.append(hz("r10_scanDirectorCard", 42, 3, 16, 14)) }
                if !flags.contains("r10_key_in") {
                    arr.append(hz("r10_insertVaultKey", 43, 82, 14, 16))
                } else if !flags.contains("r10_key_turned") {
                    arr.append(hz("r10_turnVaultKey", 43, 82, 14, 16))
                }
                arr.append(hz("r10_turnVaultWheel", 34, 32, 32, 36))
                return arr
            default: return []
            }

        default:
            return currentHitZonesW7 ?? currentHitZonesW6 ?? currentHitZonesW5 ?? currentHitZonesW4 ?? currentHitZonesW3 ?? currentHitZonesW2 ?? []
        }
    }

    // MARK: - Action Dispatcher
    func handleAction(_ act: String) {
        if act.hasPrefix("zoom:") {
            goView(String(act.dropFirst(5)))
            return
        }
        if act == "finishEscape" {
            overlay = .victory
            return
        }

        switch act {
        // === ROOM 01 ===
        case "r1_pullCurtain":
            flags.insert("r1_curtain_open"); hintSpot = nil
            SoundManager.shared.playSteamHiss(); HapticsManager.shared.brassTap()
            say("Pulled the linen curtains open — sunlight fills the room and reveals a tool on the sill!", "拉开亚麻窗帘，阳光照进整个客厅，窗台右侧放着一把工具！", ok: true)
        case "r1_readNoteCurtain":
            SoundManager.shared.playBrassClick()
            overlay = .note(
                titleEN: "Windowsill Card", titleZH: "窗台折卡",
                subEN: "SUITE 408 · HOUSEKEEPING MEMO", subZH: "408 套房 · 维修备忘录",
                bodyEN: "Left the flathead screwdriver on the sill after tightening the brass floor hatch under the Persian rug corner. The blank navy card inside holds the safe code in invisible UV ink.",
                bodyZH: "拧紧波斯地毯角落底下的黄铜地板暗格后，我把一字螺丝刀留在窗台上了。暗格里的深蓝卡片看起来是空白的，但上面用隐形紫外线墨水写着保险箱密码。"
            )
        case "r1_takeScrew":
            flags.insert("r1_screw_taken"); hintSpot = nil; addItem("screwdriver")
        case "r1_wrongPillow:navy":
            SoundManager.shared.playBrassClick()
            say("Checked behind the navy pillow — nothing here. Try another pillow.", "翻了翻藏青色抱枕后面，什么也没有，试试旁边的抱枕。")
        case "r1_wrongPillow:cream":
            SoundManager.shared.playBrassClick()
            say("Checked behind the cream pillow — nothing here. Try another pillow.", "翻了翻米白色抱枕后面，什么也没有，试试旁边的抱枕。")
        case "r1_liftPillow":
            flags.insert("r1_pillow_lifted"); hintSpot = nil
            SoundManager.shared.playSteamHiss(); HapticsManager.shared.brassTap()
            say("Shifted the mustard pillow aside — a small brass key and a note were tucked underneath!", "拨开芥末黄抱枕，下面藏着一把小黄铜钥匙和一张便签！", ok: true)
        case "r1_readNoteSofa":
            SoundManager.shared.playBrassClick()
            overlay = .note(
                titleEN: "Sofa Cushion Note", titleZH: "沙发缝隙便签",
                subEN: "SUITE 408 · NOTE", subZH: "408 套房 · 便签",
                bodyEN: "Hid the walnut sideboard drawer key behind the mustard throw pillow. Keep the pocket UV torch locked inside the top drawer.",
                bodyZH: "把胡桃木矮柜的抽屉钥匙藏在芥末黄抱枕后面了。袖珍紫外线手电筒锁在顶层抽屉里。"
            )
        case "r1_takeDKey":
            flags.insert("r1_dkey_taken"); hintSpot = nil; addItem("drawerKey")
        case "r1_liftRug":
            flags.insert("r1_rug_lifted"); hintSpot = nil
            SoundManager.shared.playSteamHiss(); HapticsManager.shared.brassTap()
            say("Peeled back the Persian rug corner — a brass floor hatch is screwed into the oak boards!", "掀起波斯地毯一角，木地板里嵌着一块用螺丝封死的黄铜暗板！", ok: true)
        case "r1_unscrewHatch":
            if selectedItem == "screwdriver" {
                removeItem("screwdriver"); flags.insert("r1_hatch_unscrewed"); hintSpot = nil
                SoundManager.shared.playGearMesh(); HapticsManager.shared.heavyMechanism()
                say("Unscrewed all 4 brass screws! Tap the loose floor plate to lift it.", "四颗黄铜螺丝已全部拧下放在一旁！再点一下松动的铜板将其掀开。", ok: true)
            } else {
                SoundManager.shared.playErrorThud(); HapticsManager.shared.lockedError()
                say("Held tight by 4 slotted screws. Pick the Screwdriver in your toolbox first.", "四颗一字螺丝拧得很紧，请先点右侧工具箱拿起「一字螺丝刀」。")
            }
        case "r1_liftHatch":
            flags.insert("r1_hatch_open"); hintSpot = nil
            SoundManager.shared.playUnlockChime(); HapticsManager.shared.heavyMechanism()
            say("Lifted the brass floor plate — a glossy navy security card is hidden inside!", "掀开黄铜地板盖，暗格里藏着一张深蓝色密纹卡！", ok: true)
        case "r1_takeCard":
            flags.insert("r1_card_taken"); hintSpot = nil; addItem("navyCard")
        case "r1_insertDKey":
            if selectedItem == "drawerKey" {
                removeItem("drawerKey"); flags.insert("r1_drawer_key_in"); hintSpot = nil
                SoundManager.shared.playBrassClick(); HapticsManager.shared.heavyMechanism()
                say("Inserted the brass key into the drawer keyhole! Tap the key to turn & open.", "黄铜钥匙已插入抽屉锁孔！再点一下钥匙转动拉开抽屉。", ok: true)
            } else {
                SoundManager.shared.playErrorThud(); HapticsManager.shared.lockedError()
                say("The top walnut drawer is locked. Pick the Drawer Key from your toolbox first.", "胡桃木抽屉锁住了，请先点右侧工具箱拿起「黄铜抽屉钥匙」。")
            }
        case "r1_turnDKey":
            flags.insert("r1_drawer_open"); hintSpot = nil
            SoundManager.shared.playUnlockChime(); HapticsManager.shared.unlockSuccess()
            say("Turned the key and slid the walnut drawer open — a pocket UV Torch is inside!", "转动钥匙拉开抽屉，里面放着一支黑色紫外线手电筒！", ok: true)
        case "r1_takeUV":
            flags.insert("r1_uv_taken"); hintSpot = nil; addItem("uvLight")
        case "shineCard":
            if uvBeamOn {
                uvBeamOn = false; SoundManager.shared.playBrassClick()
            } else if selectedItem == "uvLight" {
                uvBeamOn = true; flags.insert("r1_uv_revealed")
                SoundManager.shared.playCraft(); HapticsManager.shared.unlockSuccess()
                say("UV Torch illuminates hidden safe code: 4827!", "紫外线手电照出隐形荧光密码：4827！", ok: true)
            } else {
                SoundManager.shared.playErrorThud(); HapticsManager.shared.lockedError()
                if inv.contains("uvLight") {
                    say("Pick UV Torch in the right toolbox first, then tap the card!", "请先点右侧工具箱选中「紫外线手电」，再点击卡片照射！")
                } else {
                    say("Surface looks completely blank under daylight. Find a UV light source.", "自然光下卡面完全空白，需要先找到紫外线手电。")
                }
            }
        case "r1_openKeypad":
            keypadInput = ""; keypadError = false; SoundManager.shared.playBrassClick()
            overlay = .keypad(id: "r1_safe", targetCode: "4827", digits: 4, titleEN: "Digital Safe Keypad", titleZH: "电子保险箱密码盘", subEN: "Enter the 4-digit suite security code.", subZH: "输入 4 位数字安全密码。", labels: [])
        case "r1_takeMKey":
            flags.insert("r1_mkey_taken"); hintSpot = nil; addItem("masterKey")
        case "r1_insertMKey":
            if selectedItem == "masterKey" {
                removeItem("masterKey"); flags.insert("r1_door_key_in"); hintSpot = nil
                SoundManager.shared.playBrassClick(); HapticsManager.shared.heavyMechanism()
                say("Master Key inserted in the door lock! Tap the key or handle to turn & open.", "总钥匙已插进门锁！再点一下钥匙或门把手转动开门！", ok: true)
            } else {
                SoundManager.shared.playErrorThud(); HapticsManager.shared.lockedError()
                say("The apartment deadbolt is locked solid. Pick the Master Key from your toolbox first.", "入户门反锁得很死，请先点右侧工具箱拿起「公寓总钥匙」。")
            }
        case "r1_turnMKey":
            flags.insert("r1_door_open"); hintSpot = nil
            say("Turned the key and swung the door open! Suite 408 escaped!", "转动钥匙打开房门！408 套房逃脱成功！", ok: true)
            markRoomEscaped()

        // === ROOM 02 ===
        case "r2_openDesk":
            flags.insert("r2_desk_open"); hintSpot = nil
            SoundManager.shared.playGearMesh(); HapticsManager.shared.brassTap()
            say("Pulled the oak desk drawer open — a brass letter opener and architect's memo are inside!", "拉开橡木书桌抽屉，里面放着一把黄铜拆信刀和建筑师备忘录！", ok: true)
        case "r2_readMemo":
            SoundManager.shared.playBrassClick()
            overlay = .note(
                titleEN: "Architect's Memo", titleZH: "建筑师备忘录",
                subEN: "ROOM 204 · VAULT NOTE", subZH: "204 书房 · 暗库手记",
                bodyEN: "My wall vault hides behind the watercolor painting — release the side clasp with a sturdy brass letter opener. Gather the 3 symbol equations (▲, ●, ■, ◆) hidden across the bookcase, mantel clock, and side-table mahogany box.",
                bodyZH: "墙内保险箱藏在水彩挂画后面，用坚固的黄铜拆信刀可以撬开画框右侧暗扣。把书架、壁炉座钟和边桌红木盒里的三组符号等式（▲、●、■、◆）连起来，就能推算出 4 位保险箱密码。"
            )
        case "r2_takeOpener":
            flags.insert("r2_opener_taken"); hintSpot = nil; addItem("letterOpener")
        case "r2_pullBook":
            flags.insert("r2_books_open"); hintSpot = nil
            SoundManager.shared.playGearMesh(); HapticsManager.shared.brassTap()
            say("Pulled out the tilted green hardcover — a secret cubby hides a clock winding key and index card!", "抽出倾斜的绿皮精装书，书架深处暗格露出座钟发条钥匙和索引卡！", ok: true)
        case "r2_readBookCard":
            SoundManager.shared.playBrassClick()
            overlay = .note(
                titleEN: "Library Index Card", titleZH: "书架藏书索引卡",
                subEN: "EQUATION 1 OF 3", subZH: "密码方程 1 / 3",
                bodyEN: "▲ = 6\n▲ + ● = 11\n\n(Check the mantel clock face and side-table mahogany box for ■ and ◆.)",
                bodyZH: "▲ = 6\n▲ + ● = 11\n\n（请继续查看壁炉座钟内部和边桌红木盒获取 ■ 与 ◆ 的关系式。）"
            )
        case "r2_takeWindingKey":
            flags.insert("r2_winding_taken"); hintSpot = nil; addItem("windingKey")
        case "r2_insertWindingKey":
            if selectedItem == "windingKey" {
                removeItem("windingKey"); flags.insert("r2_clock_key_in"); hintSpot = nil
                SoundManager.shared.playBrassClick(); HapticsManager.shared.heavyMechanism()
                say("Inserted the brass winding key into the clock dial! Tap again to wind & chime.", "发条钥匙已插进座钟表盘！再点一次上紧发条触发报时机关。", ok: true)
            } else {
                SoundManager.shared.playErrorThud(); HapticsManager.shared.lockedError()
                say("The mantel clock bezel is latched shut. Pick the Winding Key from your toolbox first.", "壁炉座钟玻璃盖紧闭，请先点右侧工具箱拿起「发条钥匙」。")
            }
        case "r2_windClock":
            flags.insert("r2_clock_open"); hintSpot = nil
            SoundManager.shared.playUnlockChime(); HapticsManager.shared.unlockSuccess()
            say("Wound the clock — the glass face popped open revealing a Silver Key and brass plaque!", "座钟清脆报时，表盘玻璃门弹开，里面藏着银质小钥匙和铜铭牌！", ok: true)
        case "r2_readClockPlaque":
            SoundManager.shared.playBrassClick()
            overlay = .note(
                titleEN: "Engraved Clock Plaque", titleZH: "座钟内部黄铜铭牌",
                subEN: "EQUATION 2 OF 3", subZH: "密码方程 2 / 3",
                bodyEN: "● + ■ = 9\n\n(Use the Silver Key to open the small mahogany box on the side table for Equation 3 and the Vault Crank Handle.)",
                bodyZH: "● + ■ = 9\n\n（用银质小钥匙打开边桌上的红木锁盒，获取第 3 组等式和保险箱转轮。）"
            )
        case "r2_takeSilverKey":
            flags.insert("r2_silver_taken"); hintSpot = nil; addItem("silverKey")
        case "r2_insertSilverKey":
            if selectedItem == "silverKey" {
                removeItem("silverKey"); flags.insert("r2_box_key_in"); hintSpot = nil
                SoundManager.shared.playBrassClick(); HapticsManager.shared.heavyMechanism()
                say("Inserted the Silver Key into the mahogany box! Tap the key to turn & open.", "银质小钥匙已插进红木盒锁孔！再点一下转动开盖。", ok: true)
            } else {
                SoundManager.shared.playErrorThud(); HapticsManager.shared.lockedError()
                say("The mahogany drafting box is locked. Pick the Silver Key from your toolbox first.", "红木盒上锁了，请先点右侧工具箱拿起「银质小钥匙」。")
            }
        case "r2_turnSilverKey":
            flags.insert("r2_box_open"); hintSpot = nil
            SoundManager.shared.playUnlockChime(); HapticsManager.shared.unlockSuccess()
            say("Opened the mahogany box — inside are a Brass Safe Crank Handle and a blueprint slip!", "红木盒打开，里面放着实心黄铜保险箱转轮和一张蓝图便签！", ok: true)
        case "r2_readBlueprint":
            SoundManager.shared.playBrassClick()
            overlay = .note(
                titleEN: "Architect's Blueprint Slip", titleZH: "建筑蓝图密码条",
                subEN: "EQUATION 3 OF 3", subZH: "密码方程 3 / 3",
                bodyEN: "◆ = ■ × 2\n\nWall Vault Dial Order:  ▲   ●   ■   ◆",
                bodyZH: "◆ = ■ × 2\n\n墙内暗保险箱输入顺序：  ▲   ●   ■   ◆"
            )
        case "r2_takeHandle":
            flags.insert("r2_handle_taken"); hintSpot = nil; addItem("crankHandle")
        case "r2_pryPainting":
            if selectedItem == "letterOpener" {
                removeItem("letterOpener"); flags.insert("r2_paint_prying"); hintSpot = nil
                SoundManager.shared.playGearMesh(); HapticsManager.shared.heavyMechanism()
                say("Wedged the Letter Opener into the frame's hidden brass clasp! Tap the painting to swing it open.", "黄铜拆信刀已撬松画框右侧暗扣！再点一次推开挂画。", ok: true)
            } else {
                SoundManager.shared.playErrorThud(); HapticsManager.shared.lockedError()
                say("A concealed brass clasp holds the painting frame tight. Pick the Letter Opener first.", "挂画右侧被隐蔽铜扣锁住了，请先点右侧工具箱拿起「黄铜拆信刀」。")
            }
        case "r2_swingPainting":
            flags.insert("r2_paint_open"); hintSpot = nil
            SoundManager.shared.playUnlockChime(); HapticsManager.shared.heavyMechanism()
            say("Swung the painting wide open — a recessed steel wall vault is hidden behind it!", "挂画缓缓转开，墙内露出隐藏的钢制保险箱（且客厅全景同步更新）！", ok: true)
        case "r2_attachHandle":
            if selectedItem == "crankHandle" {
                removeItem("crankHandle"); flags.insert("r2_handle_in"); hintSpot = nil
                SoundManager.shared.playGearMesh(); HapticsManager.shared.heavyMechanism()
                say("Mounted the 3-spoke brass crank handle onto the vault! Tap the dial to enter ▲ ● ■ ◆.", "黄铜三辐转轮已稳稳装上保险箱主轴！再点转盘输入 ▲ ● ■ ◆ 密码。", ok: true)
            } else {
                SoundManager.shared.playErrorThud(); HapticsManager.shared.lockedError()
                say("The wall vault's central spindle is missing its crank handle! Pick Safe Handle from your toolbox.", "保险箱中心缺少转轮把手！请先找到并点右侧工具箱拿起「保险箱转轮」。")
            }
        case "r2_openVaultKeypad":
            keypadInput = ""; keypadError = false; SoundManager.shared.playBrassClick()
            overlay = .keypad(
                id: "r2_vault", targetCode: "6548", digits: 4,
                titleEN: "Recessed Wall Vault", titleZH: "墙内暗保险箱",
                subEN: "Solve ▲=6, ▲+●=11, ●+■=9, ◆=■×2 to unlock.",
                subZH: "推算 ▲=6、▲+●=11、●+■=9、◆=■×2 得出 4 位密码。",
                labels: ["▲", "●", "■", "◆"]
            )
        case "r2_takeStudyKey":
            flags.insert("r2_skey_taken"); hintSpot = nil; addItem("studyKey")
        case "r2_insertStudyKey":
            if selectedItem == "studyKey" {
                removeItem("studyKey"); flags.insert("r2_door_key_in"); hintSpot = nil
                SoundManager.shared.playBrassClick(); HapticsManager.shared.heavyMechanism()
                say("Inserted the Study Master Key into the mahogany door! Tap again to turn & escape.", "书房总钥匙已插进红木门锁孔！再点一次转动开门！", ok: true)
            } else {
                SoundManager.shared.playErrorThud(); HapticsManager.shared.lockedError()
                say("Heavy mahogany study door is bolted shut. Pick the Study Key from your toolbox first.", "红木书房大门反锁了，请先点右侧工具箱拿起「书房总钥匙」。")
            }
        case "r2_turnStudyKey":
            flags.insert("r2_door_open"); hintSpot = nil
            say("Swung open the mahogany door — Room 02 escaped!", "推开红木大门，第 02 室建筑师书房逃脱成功！", ok: true)
            markRoomEscaped()

        // === ROOM 03 ===
        case "r3_openShutters":
            flags.insert("r3_shelf_open"); hintSpot = nil
            SoundManager.shared.playGearMesh(); HapticsManager.shared.brassTap()
            say("Unlatched the wooden louvered shutters — a Brass Flint Lighter and botanical recipe rest on the sill!", "推开百叶木窗，石窗台上放着一枚黄铜打火机和一张草药配方卡！", ok: true)
        case "r3_readHerbCard":
            SoundManager.shared.playBrassClick()
            overlay = .note(
                titleEN: "Botanical Drawer Recipe", titleZH: "药草抽屉机关配方",
                subEN: "APOTHECARY ATELIER · ROOM 309", subZH: "309 药草工坊 · 配方手记",
                bodyEN: "Pull the 4 apothecary chest drawers in exact distillation order:\n\n1. Clove  →  2. Sage  →  3. Mint  →  4. Lavender\n\nThen cut the specimen cabinet padlock, light the brass spirit lamp with a flint lighter, and warm the blank lemon-ink parchment!",
                bodyZH: "按蒸馏顺序依次拉动四层药草抽屉触发暗锁：\n\n1. 丁香 (Clove) → 2. 鼠尾草 (Sage) → 3. 薄荷 (Mint) → 4. 薰衣草 (Lavender)\n\n取得断线钳剪开标本柜取出酒精灯，用打火机点燃后烘烤工作台上的空白羊皮纸！"
            )
        case "r3_takeLighter":
            flags.insert("r3_lighter_taken"); hintSpot = nil; addItem("flintLighter")
        case "r3_openHerbPuzzle":
            herbSequence = []; SoundManager.shared.playBrassClick(); overlay = .herbDrawers
        case "r3_takeCutters":
            flags.insert("r3_cutters_taken"); hintSpot = nil; addItem("boltCutters")
        case "r3_clampCutters":
            if selectedItem == "boltCutters" {
                removeItem("boltCutters"); flags.insert("r3_cab_cutting"); hintSpot = nil
                SoundManager.shared.playGearMesh(); HapticsManager.shared.heavyMechanism()
                say("Clamped the iron bolt cutters onto the brass padlock shackle! Tap again to snap it open.", "锻铁断线钳已死死咬住黄铜挂锁锁梁！再点一下用力剪断！", ok: true)
            } else {
                SoundManager.shared.playErrorThud(); HapticsManager.shared.lockedError()
                say("Chained shut with a thick brass padlock. Pick Bolt Cutters from your toolbox first.", "标本柜被铁链和黄铜挂锁锁住了，请先点右侧工具箱拿起「铁制断线钳」。")
            }
        case "r3_snapPadlock":
            flags.insert("r3_cab_open"); hintSpot = nil
            SoundManager.shared.playUnlockChime(); HapticsManager.shared.heavyMechanism()
            say("Snapped the brass padlock! The specimen cabinet swings open revealing a Brass Spirit Lamp.", "咔嚓剪断挂锁！玻璃标本柜打开，里面放着一盏未点燃的黄铜酒精灯！", ok: true)
        case "r3_takeLamp":
            flags.insert("r3_lamp_taken"); hintSpot = nil; addItem("spiritLamp")
        case "igniteLamp":
            if flags.contains("r3_lamp_lit") {
                say("Spirit lamp is already burning steadily!", "酒精灯已经点燃啦！")
            } else if selectedItem == "flintLighter" {
                removeItem("flintLighter"); removeItem("spiritLamp")
                flags.insert("r3_lamp_lit")
                if !inv.contains("litLamp") { inv.append("litLamp") }
                SoundManager.shared.playCraft(); HapticsManager.shared.unlockSuccess()
                say("Ignited the Spirit Lamp! Pick Lit Lamp from your toolbox and place it under the workbench parchment.", "成功点燃酒精灯！关闭窗口后点右侧「燃亮酒精灯」，放到工作台羊皮纸下方烘烤！", ok: true)
            } else {
                SoundManager.shared.playErrorThud(); HapticsManager.shared.lockedError()
                say("Pick Flint Lighter from the right toolbox first, then tap the lamp wick!", "请先点右侧工具箱选中「黄铜打火机」，再点击上方灯芯点燃！")
            }
        case "r3_placeLamp":
            if selectedItem == "litLamp" {
                removeItem("litLamp"); flags.insert("r3_lamp_placed"); hintSpot = nil
                SoundManager.shared.playSteamHiss(); HapticsManager.shared.heavyMechanism()
                say("Placed the lit brass spirit lamp beneath the blank parchment! Tap the warming parchment to read the revealed digits.", "燃亮的黄铜酒精灯已放在羊皮纸下方烘烤！再点一下羊皮纸查看显影数字！", ok: true)
            } else if selectedItem == "spiritLamp" {
                SoundManager.shared.playErrorThud(); HapticsManager.shared.lockedError()
                say("The Spirit Lamp is unlit! Tap 🔍 on Spirit Lamp in your toolbox, then use Flint Lighter to ignite it first.", "这盏酒精灯还没点燃！请先点道具栏中酒精灯右上角的 🔍，再用打火机点燃。")
            } else {
                SoundManager.shared.playErrorThud(); HapticsManager.shared.lockedError()
                say("The cream parchment looks completely blank — needs gentle flame heat from a Lit Spirit Lamp.", "空白羊皮纸用隐形柠檬墨水书写，需要拿起「燃亮酒精灯」放在下方烘烤显影。")
            }
        case "r3_readParchment":
            flags.insert("r3_parchment_read"); SoundManager.shared.playBrassClick(); overlay = .parchmentReveal
        case "r3_openCanisterKeypad":
            keypadInput = ""; keypadError = false; SoundManager.shared.playBrassClick()
            overlay = .keypad(
                id: "r3_canister", targetCode: "385", digits: 3,
                titleEN: "Brass Botanical Canister", titleZH: "黄铜圆筒密码罐",
                subEN: "Enter the 3-digit scorched lemon-ink formula from the parchment.",
                subZH: "输入羊皮纸烘烤显影出的 3 位配方数字。",
                labels: []
            )
        case "r3_takeSkelKey":
            flags.insert("r3_skel_taken"); hintSpot = nil; addItem("skeletonKey")
        case "r3_insertSkelKey":
            if selectedItem == "skeletonKey" {
                removeItem("skeletonKey"); flags.insert("r3_door_key_in"); hintSpot = nil
                SoundManager.shared.playBrassClick(); HapticsManager.shared.heavyMechanism()
                say("Inserted the Ornate Skeleton Key into the iron lock! Tap again to turn & escape.", "雕花镂空钥匙已插进铁门锁孔！再点一次转动开门！", ok: true)
            } else {
                SoundManager.shared.playErrorThud(); HapticsManager.shared.lockedError()
                say("The arched atelier door is locked with a heavy wrought-iron bolt. Pick Skeleton Key first.", "拱形木门反锁了，请先点右侧工具箱拿起「复古镂空钥匙」。")
            }
        case "r3_turnSkelKey":
            flags.insert("r3_door_open"); hintSpot = nil
            say("Swung open the emerald atelier door to the sunlit courtyard — Room 03 escaped!", "推开复古拱门走进阳光庭院，第 03 室药草工坊逃脱成功！", ok: true)
            markRoomEscaped()

        // === ROOM 04 ===
        case "r4_openTrunk":
            flags.insert("r4_trunk_open"); hintSpot = nil
            SoundManager.shared.playGearMesh(); HapticsManager.shared.brassTap()
            say("Opened the leather steamer trunk — a Ceramic Power Fuse and electrical diagram are inside!", "打开复古皮革旅行箱，里面放着陶瓷电源保险丝和电路配电图！", ok: true)
        case "r4_readCircuitNote":
            SoundManager.shared.playBrassClick()
            overlay = .note(
                titleEN: "Observatory Circuit Diagram", titleZH: "观星室主配电电路图",
                subEN: "EMERGENCY POWER RESTORATION", subZH: "412 室 · 紧急电力恢复",
                bodyEN: "1. Insert the Ceramic Power Fuse into the top wall breaker clip.\n2. Switch ON circuit breakers whose ratings sum to EXACTLY 15A (available: 2A, 4A, 5A, 8A).\n\nPower restores the chandelier, digital safe, and penthouse RFID door scanner!",
                bodyZH: "1. 先将陶瓷保险丝装入墙上电箱顶部卡槽。\n2. 拨动下方四个开关（2A、4A、5A、8A），使总电流精确等于 15A。\n\n恢复供电后，全室灯光、电子保险箱与大门门禁刷卡器将同步启动！"
            )
        case "r4_takeFuse":
            flags.insert("r4_fuse_taken"); hintSpot = nil; addItem("ceramicFuse")
        case "r4_openBreaker":
            flags.insert("r4_breaker_open"); hintSpot = nil
            SoundManager.shared.playGearMesh(); HapticsManager.shared.brassTap()
            say("Opened the steel breaker panel — the top fuse clip is empty!", "打开不锈钢电箱门，顶部保险丝卡槽空着！", ok: true)
        case "r4_insertFuse":
            if selectedItem == "ceramicFuse" {
                removeItem("ceramicFuse"); flags.insert("r4_fuse_in"); hintSpot = nil
                SoundManager.shared.playBrassClick(); HapticsManager.shared.heavyMechanism()
                say("Snapped the Ceramic Fuse into the breaker clip! Tap the switches to balance 15A load.", "陶瓷保险丝已稳稳卡入电箱卡槽！再点开关调配 15A 电流！", ok: true)
            } else {
                SoundManager.shared.playErrorThud(); HapticsManager.shared.lockedError()
                say("Fuse socket is empty! Pick the Power Fuse from your toolbox first.", "主保险丝卡槽是空的！请先点右侧工具箱拿起「陶瓷保险丝」。")
            }
        case "r4_openBreakerPuzzle":
            SoundManager.shared.playBrassClick(); overlay = .breakerPanel
        case "r4_openGlobe":
            flags.insert("r4_globe_open"); hintSpot = nil
            SoundManager.shared.playGearMesh(); HapticsManager.shared.brassTap()
            say("Lifted the hinged globe hemisphere — a Brass Telescope Eyepiece and Star Chart are tucked inside!", "掀开复古地球仪上半球，里面藏着黄铜望远镜目镜和星图便签！", ok: true)
        case "r4_readStarNote":
            SoundManager.shared.playBrassClick()
            overlay = .note(
                titleEN: "Midnight Star Chart", titleZH: "午夜观星星图便签",
                subEN: "VAULT STAR CIPHER", subZH: "保险箱星等密码",
                bodyEN: "Screw the Brass Eyepiece onto the window telescope barrel.\nPeer through the lens and read the 4 numbered stars in order from BRIGHTEST (largest) to DIMMEST (smallest) for the 4-digit Observatory Safe code.",
                bodyZH: "把黄铜目镜装到窗边望远镜尾端。\n透过目镜观察夜空，将 4 颗带数字的星星按「最亮最大 → 最暗最小」的顺序排列，即为观星室电子保险箱 4 位密码。"
            )
        case "r4_takeLens":
            flags.insert("r4_lens_taken"); hintSpot = nil; addItem("eyepieceLens")
        case "r4_attachLens":
            if selectedItem == "eyepieceLens" {
                removeItem("eyepieceLens"); flags.insert("r4_lens_in"); hintSpot = nil
                SoundManager.shared.playGearMesh(); HapticsManager.shared.heavyMechanism()
                say("Screwed the Brass Eyepiece onto the telescope! Tap the eyepiece to look at the stars.", "黄铜目镜已旋紧装在望远镜上！再点一下目镜观察星空密码！", ok: true)
            } else {
                SoundManager.shared.playErrorThud(); HapticsManager.shared.lockedError()
                say("The brass telescope is missing its rear eyepiece lens! Pick Eyepiece from your toolbox first.", "黄铜望远镜缺少尾端目镜！请先找到并点右侧工具箱拿起「黄铜目镜」。")
            }
        case "r4_peerScope":
            flags.insert("r4_scope_viewed"); SoundManager.shared.playBrassClick(); overlay = .starScope
        case "r4_tapDeadVault":
            SoundManager.shared.playErrorThud(); HapticsManager.shared.lockedError()
            say("The digital vault has no electrical power! Restore the wall breaker panel to 15A first.", "电子保险箱没有通电！请先修复墙上主配电箱恢复 15A 供电。")
        case "r4_openVaultKeypad":
            keypadInput = ""; keypadError = false; SoundManager.shared.playBrassClick()
            overlay = .keypad(
                id: "r4_vault", targetCode: "9163", digits: 4,
                titleEN: "Observatory Digital Vault", titleZH: "观星室电子保险箱",
                subEN: "Enter the 4 star digits from BRIGHTEST to DIMMEST.",
                subZH: "按望远镜中星光从最亮到最暗的顺序输入 4 位数字。",
                labels: ["★1", "★2", "★3", "★4"]
            )
        case "r4_takeRfidCard":
            flags.insert("r4_card_taken"); hintSpot = nil; addItem("rfidCard")
        case "r4_tapDeadDoor":
            SoundManager.shared.playErrorThud(); HapticsManager.shared.lockedError()
            say("The penthouse RFID card scanner is dead (power outage). Restore the wall breaker first!", "顶层观星室电子门禁停电无法启动！请先恢复墙上配电箱供电。")
        case "r4_tapLockedDoor":
            SoundManager.shared.playErrorThud(); HapticsManager.shared.lockedError()
            say("Electronic lock is still engaged (amber LED). Pick RFID Keycard and tap the wall scanner first!", "电子锁仍处于锁定状态（琥珀灯）！请先点右侧工具箱拿起「金黑门禁卡」刷右侧读卡器！")
        case "r4_scanCard":
            if selectedItem == "rfidCard" {
                removeItem("rfidCard"); flags.insert("r4_card_in"); hintSpot = nil
                SoundManager.shared.playUnlockChime(); HapticsManager.shared.unlockSuccess()
                say("RFID Keycard verified — green LED active! Tap the door handle to swing open the penthouse door!", "门禁卡验证通过，绿灯亮起！再点一下门把手推开观星室大门！", ok: true)
            } else {
                SoundManager.shared.playErrorThud(); HapticsManager.shared.lockedError()
                say("Scanner awaits Observatory RFID Keycard. Pick RFID Keycard from your toolbox first!", "刷卡器等待验证门禁卡！请先点右侧工具箱拿起「金黑门禁卡」。")
            }
        case "r4_openPenthouseDoor":
            flags.insert("r4_door_open"); hintSpot = nil
            say("Swung open the penthouse door onto the glittering night terrace — MASTER ESCAPE COMPLETE!", "推开顶层观星室大门步入璀璨夜景露台——大师级关卡完美通关！", ok: true)
            markRoomEscaped()

        // === ROOM 05: The Tuscan Wine Cellar (HARD) ===
        case "r5_openCrate":
            flags.insert("r5_crate_open"); hintSpot = nil
            SoundManager.shared.playGearMesh(); HapticsManager.shared.brassTap()
            say("Lifted the harvest crate lid — a vintage ledger and Brass Corkscrew rest in the straw!", "掀开葡萄园收获木箱盖，稻草里放着一本陈年酒账和黄铜开瓶器！", ok: true)
        case "r5_readLedger":
            SoundManager.shared.playBrassClick()
            overlay = .note(
                titleEN: "Cellar Vintage Ledger", titleZH: "托斯卡纳酒窖陈年酒账",
                subEN: "PRIVATE RESERVE ARCHIVE · CELLAR 501", subZH: "501 窖 · 珍藏年份登记簿",
                bodyEN: "Four reserve casks logged by Roman vintage:\n\n• Barolo — MCMLXXXIV\n• Brunello — MCMXCI\n• Chianti — MCMLXXXVII\n• Amarone — MCMXCIII\n\n(Uncork the gold-foil bottle on the rack for the strongbox cipher rule.)",
                bodyZH: "四批珍藏酒桶的罗马数字年份记录：\n\n• 巴罗洛 — MCMLXXXIV\n• 布鲁奈罗 — MCMXCI\n• 基安蒂 — MCMLXXXVII\n• 阿玛罗尼 — MCMXCIII\n\n（拔开酒架上金箔酒瓶的木塞，查看密码箱解码规则。）"
            )
        case "r5_takeCorkscrew":
            flags.insert("r5_corkscrew_taken"); hintSpot = nil; addItem("corkscrew")
        case "r5_insertCorkscrew":
            if selectedItem == "corkscrew" {
                removeItem("corkscrew"); flags.insert("r5_bottle_corkscrew"); hintSpot = nil
                SoundManager.shared.playBrassClick(); HapticsManager.shared.heavyMechanism()
                say("Screwed the Brass Corkscrew into the gold-foil cork! Tap again to twist & pull it free.", "黄铜开瓶器已旋入软木塞！再点一下旋转拔出木塞。", ok: true)
            } else {
                SoundManager.shared.playErrorThud(); HapticsManager.shared.lockedError()
                say("Sealed tight with wax and cork. Pick the Corkscrew from your toolbox first.", "瓶塞封得很紧，请先点右侧工具箱拿起「黄铜开瓶器」。")
            }
        case "r5_pullCork":
            performPropTurn(propID: "r5_cork_in") {
                self.flags.insert("r5_bottle_open"); self.hintSpot = nil
                SoundManager.shared.playUnlockChime(); HapticsManager.shared.unlockSuccess()
                self.say("Popped the cork! A rolled parchment cipher rule slipped out of the bottle neck!", "啵的一声拔开软木塞！瓶口滑出一张密码规则羊皮纸卷！", ok: true)
                self.handleAction("r5_readScroll")
            }
        case "r5_readScroll":
            SoundManager.shared.playBrassClick()
            overlay = .note(
                titleEN: "Bottle-Neck Cipher Scroll", titleZH: "酒瓶暗藏羊皮纸卷",
                subEN: "STRONGBOX EXTRACTION RULE", subZH: "铁箱解码规则",
                bodyEN: "Sort all four Roman vintages from EARLIEST year to LATEST year.\n\nTake ONLY the final (units) digit of each year — then REVERSE the 4-digit sequence.",
                bodyZH: "将酒账里的四个罗马数字年份按「从最早到最晚」排序。\n\n仅提取每个年份的「个位数字」，再将这 4 位数字「整体倒序」排列，即为铁箱密码。"
            )
        case "r5_openStrongbox":
            keypadInput = ""; keypadError = false; SoundManager.shared.playBrassClick()
            overlay = .keypad(
                id: "r5_strongbox", targetCode: "3174", digits: 4,
                titleEN: "Iron Cellar Strongbox", titleZH: "锻铁酒窖密码箱",
                subEN: "Apply the uncorked scroll rule to the four Roman vintages.",
                subZH: "按羊皮纸规则破解酒账里的四个罗马年份密码。",
                labels: ["IV", "III", "II", "I"]
            )
        case "r5_takeWrench":
            flags.insert("r5_wrench_taken"); hintSpot = nil; addItem("spigotWrench")
        case "r5_clampWrench":
            if selectedItem == "spigotWrench" {
                removeItem("spigotWrench"); flags.insert("r5_barrel_wrench"); hintSpot = nil
                SoundManager.shared.playBrassClick(); HapticsManager.shared.heavyMechanism()
                say("Clamped the Iron Wrench onto the oak barrel's brass spigot! Tap again to crank it open.", "锻铁扳手已卡住橡木酒桶黄铜阀门！再点一下用力扳动。", ok: true)
            } else {
                SoundManager.shared.playErrorThud(); HapticsManager.shared.lockedError()
                say("The brass barrel spigot is seized solid. Pick Iron Wrench from your toolbox first.", "酒桶黄铜阀门锈死了，请先点右侧工具箱拿起「桶阀铁扳手」。")
            }
        case "r5_turnWrench":
            performPropTurn(propID: "r5_wr_in") {
                self.flags.insert("r5_barrel_open"); self.hintSpot = nil
                SoundManager.shared.playUnlockChime(); HapticsManager.shared.unlockSuccess()
                self.say("Cranked the spigot — a hidden hatch in the oak barrel swings wide open (wide cellar view updated)!", "扭动阀门触发内部暗销，橡木桶正面圆门弹开（酒窖全景同步更新）！", ok: true)
            }
        case "r5_takeCellarKey":
            flags.insert("r5_key_taken"); hintSpot = nil; addItem("cellarKey")
        case "r5_insertCellarKey":
            if selectedItem == "cellarKey" {
                removeItem("cellarKey"); flags.insert("r5_door_key_in"); hintSpot = nil
                SoundManager.shared.playBrassClick(); HapticsManager.shared.heavyMechanism()
                say("Inserted the forged-iron Cellar Key into the gate lock! Tap again to turn & escape.", "酒窖铁钥匙已插进锁孔！再点一次转动开门！", ok: true)
            } else {
                SoundManager.shared.playErrorThud(); HapticsManager.shared.lockedError()
                say("Arched cellar gate is bolted shut. Pick Cellar Key from your toolbox first.", "拱石酒窖大门紧锁，请先点右侧工具箱拿起「酒窖铁钥匙」。")
            }
        case "r5_turnCellarKey":
            performPropTurn(propID: "r5_dkey_in") {
                self.flags.insert("r5_door_open"); self.hintSpot = nil
                self.say("Swung open the cellar gate to the sunlit Tuscan vineyard — Room 05 escaped!", "推开酒窖铁门走进金色托斯卡纳葡萄园——第 05 室逃脱成功！", ok: true)
                self.markRoomEscaped()
            }

        // === ROOM 06: The Orient Express Dining Car (HARD+) ===
        case "r6_openCurtain":
            flags.insert("r6_curtain_open"); hintSpot = nil
            SoundManager.shared.playSteamHiss(); HapticsManager.shared.brassTap()
            say("Parted the burgundy velvet curtains — moonlit Alps outside, Timetable & Ticket Punch on the sill!", "拉开丝绒窗帘露出雪山夜色，窗台上放着列车时刻表与检票钳！", ok: true)
        case "r6_readTimetable":
            SoundManager.shared.playBrassClick()
            overlay = .note(
                titleEN: "Alpine Express Timetable", titleZH: "东方快车时刻表",
                subEN: "NIGHT EXPRESS · CARRIAGE 1928", subZH: "1928 车厢 · 夜行特快行程",
                bodyEN: "• Vienna — Depart 20:15\n• Leg 1 to Zurich: + 3h 25m\n• Leg 2 to Milan: + 2h 40m\n• Leg 3 to Venice: + 1h 50m\n\n(Zero stops between legs. Punch a First-Class Ticket to reveal the conductor's cipher mask.)",
                bodyZH: "• 维也纳 — 发车时间 20:15\n• 第 1 段至苏黎世：+ 3 小时 25 分\n• 第 2 段至米兰：+ 2 小时 40 分\n• 第 3 段至威尼斯：+ 1 小时 50 分\n\n（中途不停靠延误。给头等车票打孔即可显现列车长密码提取规则。）"
            )
        case "r6_takePunch":
            flags.insert("r6_punch_taken"); hintSpot = nil; addItem("ticketPunch")
        case "r6_liftCloche":
            flags.insert("r6_cloche_open"); hintSpot = nil
            SoundManager.shared.playBrassClick(); HapticsManager.shared.brassTap()
            say("Lifted the silver dining cloche — a gleaming antique brass Bar Key rests on the china plate!", "掀开银质餐盖，金边瓷盘正中放着一把精致的黄铜吧台钥匙！", ok: true)
        case "r6_takeBarKey":
            flags.insert("r6_barkey_taken"); hintSpot = nil; addItem("barKey")
        case "r6_openSuitcase":
            flags.insert("r6_suitcase_open"); hintSpot = nil
            SoundManager.shared.playGearMesh(); HapticsManager.shared.brassTap()
            say("Unbuckled the leather suitcase — an unpunched Orient Express First-Class Ticket lies inside!", "解开复古皮箱搭扣，丝绸内衬上放着一张尚未打孔的头等车票！", ok: true)
        case "r6_takeTicket":
            flags.insert("r6_ticket_taken"); hintSpot = nil; addItem("trainTicket")
        case "punchTicket":
            if flags.contains("r6_ticket_punched") {
                say("Ticket mask is already punched!", "车票打孔规则已经显影啦！")
            } else if selectedItem == "ticketPunch" {
                removeItem("ticketPunch"); flags.insert("r6_ticket_punched")
                SoundManager.shared.playCraft(); HapticsManager.shared.unlockSuccess()
                say("Punched the ticket! Return order Venice→Milan→Zurich→Vienna: extract each arrival's minutes tens-digit!", "咔嚓打孔成功！按返程顺序读取各站到达时间的「分钟十位数字」！", ok: true)
            } else {
                SoundManager.shared.playErrorThud(); HapticsManager.shared.lockedError()
                say("Pick Ticket Punch from the right toolbox first, then tap directly on the ticket!", "请先点右侧工具箱选中「列车检票钳」，再直接点击上方车票！")
            }
        case "r6_insertBarKey":
            if selectedItem == "barKey" {
                removeItem("barKey"); flags.insert("r6_bar_key_in"); hintSpot = nil
                SoundManager.shared.playBrassClick(); HapticsManager.shared.heavyMechanism()
                say("Inserted the Bar Key into the mahogany cabinet lock! Tap again to turn & open.", "吧台小钥匙已插进红木柜锁孔！再点一下转动开柜。", ok: true)
            } else {
                SoundManager.shared.playErrorThud(); HapticsManager.shared.lockedError()
                say("Art-Deco bar cabinet is locked. Pick Bar Key from your toolbox first.", "红木吧台柜锁住了，请先点右侧工具箱拿起「吧台小钥匙」。")
            }
        case "r6_turnBarKey":
            performPropTurn(propID: "r6_bkey_in") {
                self.flags.insert("r6_bar_open"); self.hintSpot = nil
                SoundManager.shared.playUnlockChime(); HapticsManager.shared.unlockSuccess()
                self.say("Opened the mahogany bar — a brass Conductor's 4-dial Lockbox sits on the lower shelf!", "打开红木吧台门，下层丝绒架上放着列车长的黄铜四位密码盒！", ok: true)
            }
        case "r6_openLockbox":
            keypadInput = ""; keypadError = false; SoundManager.shared.playBrassClick()
            overlay = .keypad(
                id: "r6_lockbox", targetCode: "1241", digits: 4,
                titleEN: "Conductor's Brass Lockbox", titleZH: "列车长黄铜密码盒",
                subEN: "Compute all 4 arrival times from Vienna 20:15, then apply the punched ticket mask.",
                subZH: "从维也纳 20:15 累加算出四站到达时间，再按车票打孔规则提取 4 位数字。",
                labels: ["VEN", "MIL", "ZUR", "VIE"]
            )
        case "r6_takeCarriageKey":
            flags.insert("r6_ckey_taken"); hintSpot = nil; addItem("carriageKey")
        case "r6_insertCarriageKey":
            if selectedItem == "carriageKey" {
                removeItem("carriageKey"); flags.insert("r6_door_key_in"); hintSpot = nil
                SoundManager.shared.playBrassClick(); HapticsManager.shared.heavyMechanism()
                say("Carriage Key inserted in the corridor door! Tap again to turn & step through.", "车厢通行钥匙已插进门锁！再点一次转动开门！", ok: true)
            } else {
                SoundManager.shared.playErrorThud(); HapticsManager.shared.lockedError()
                say("Corridor exit door is bolted. Pick Carriage Key from your toolbox first.", "车厢大门反锁了，请先点右侧工具箱拿起「车厢通行钥匙」。")
            }
        case "r6_turnCarriageKey":
            performPropTurn(propID: "r6_dkey_in") {
                self.flags.insert("r6_door_open"); self.hintSpot = nil
                self.say("Unlocked the Orient Express corridor door — Room 06 escaped!", "推开东方快车走廊大门——第 06 室逃脱成功！", ok: true)
                self.markRoomEscaped()
            }

        // === ROOM 07: The Horologist's Workshop (VERY HARD) ===
        case "r7_openBench":
            flags.insert("r7_bench_open"); hintSpot = nil
            SoundManager.shared.playGearMesh(); HapticsManager.shared.brassTap()
            say("Pulled open the oak workbench drawer — Calibration Drift Log and Steel Tweezers inside!", "拉开橡木工作台抽屉，里面放着走时误差日志和精密钢镊子！", ok: true)
        case "r7_readDriftLog":
            SoundManager.shared.playBrassClick()
            overlay = .note(
                titleEN: "Horologist's Drift Log", titleZH: "瑞士钟表匠误差日志",
                subEN: "CALIBRATION RECORD · ATELIER 707", subZH: "707 工坊 · 走时校准手记",
                bodyEN: "Note on the repaired wall pendulum clock:\n\n• Inspection mirror flips the dial HORIZONTALLY (left ↔ right).\n• True mechanical movement currently runs +18 MINUTES FAST.\n\n(Enter the TRUE calibrated 4-digit HHMM time on the chronometer lockbox.)",
                bodyZH: "墙上古董摆钟校准备注：\n\n• 检修镜会让表盘呈「左右水平镜像」翻转。\n• 机芯实际走时比标准时间「快 18 分钟」。\n\n（在圆形天文台密码盒输入还原并校准后的真实 4 位时间 HHMM。）"
            )
        case "r7_takeTweezers":
            flags.insert("r7_tweezers_taken"); hintSpot = nil; addItem("tweezers")
        case "r7_liftBellJar":
            flags.insert("r7_tray_open"); hintSpot = nil
            SoundManager.shared.playBrassClick(); HapticsManager.shared.brassTap()
            say("Lifted the clear glass bell-jar — a delicate Swiss Brass Escapement Gear sits on the velvet!", "取下玻璃钟罩，天鹅绒托盘上放着一枚极其精密的黄铜擒纵齿轮！", ok: true)
        case "r7_takeGear":
            if selectedItem == "tweezers" {
                removeItem("tweezers"); flags.insert("r7_gear_taken"); hintSpot = nil
                addItem("brassGear")
            } else {
                SoundManager.shared.playErrorThud(); HapticsManager.shared.lockedError()
                say("Too tiny and oily to lift by hand! Pick Steel Tweezers from your toolbox first.", "齿轮太精细怕沾指油！请先点右侧工具箱拿起「精密钢镊子」夹取。")
            }
        case "r7_openClockCase":
            flags.insert("r7_clock_open"); hintSpot = nil
            SoundManager.shared.playGearMesh(); HapticsManager.shared.brassTap()
            say("Swung open the pendulum clock glass bezel — the brass gear train is missing an escapement wheel!", "打开墙上摆钟的玻璃门，铜制齿轮传动组缺了一枚擒纵齿轮！", ok: true)
        case "r7_mountGear":
            if selectedItem == "brassGear" {
                removeItem("brassGear"); flags.insert("r7_gear_in"); hintSpot = nil
                SoundManager.shared.playBrassClick(); HapticsManager.shared.heavyMechanism()
                say("Seated the Brass Escapement Gear! Tap the gear train to set the 3-gear meshing order.", "黄铜擒纵齿轮已就位！再点齿轮组调整三轮传动啮合顺序。", ok: true)
            } else {
                SoundManager.shared.playErrorThud(); HapticsManager.shared.lockedError()
                say("Escapement spindle is empty! Pick Brass Gear from your toolbox first.", "擒纵主轴空着！请先点右侧工具箱拿起「黄铜擒纵齿轮」。")
            }
        case "r7_openGearTrain":
            gearOrder = []; SoundManager.shared.playBrassClick(); overlay = .gearRatio
        case "r7_readMirrorClock":
            flags.insert("r7_clock_inspected"); SoundManager.shared.playBrassClick(); overlay = .mirrorClock
        case "r7_takeChestKey":
            flags.insert("r7_chestkey_taken"); hintSpot = nil; addItem("chestKey")
        case "r7_insertChestKey":
            if selectedItem == "chestKey" {
                removeItem("chestKey"); flags.insert("r7_chest_key_in"); hintSpot = nil
                SoundManager.shared.playBrassClick(); HapticsManager.shared.heavyMechanism()
                say("Inserted the Chest Key into the tool chest! Tap again to turn & lift the lid.", "工具箱钥匙已插进锁孔！再点一次转动开盖。", ok: true)
            } else {
                SoundManager.shared.playErrorThud(); HapticsManager.shared.lockedError()
                say("The mahogany tool chest is locked. Pick Chest Key from your toolbox first.", "红木钟表工具箱锁住了，请先点右侧工具箱拿起「工具箱钥匙」。")
            }
        case "r7_turnChestKey":
            performPropTurn(propID: "r7_chkey_in") {
                self.flags.insert("r7_chest_open"); self.hintSpot = nil
                SoundManager.shared.playUnlockChime(); HapticsManager.shared.unlockSuccess()
                self.say("Opened the tool chest — a brass Marine Chronometer 4-digit Lockbox rests inside!", "打开工具箱，里面放着一只圆形黄铜天文台四位密码盒！", ok: true)
            }
        case "r7_openChrono":
            keypadInput = ""; keypadError = false; SoundManager.shared.playBrassClick()
            overlay = .keypad(
                id: "r7_chrono", targetCode: "0317", digits: 4,
                titleEN: "Brass Chronometer Lockbox", titleZH: "黄铜天文台密码盒",
                subEN: "Un-mirror the clock face horizontally, then adjust for the Drift Log (HHMM).",
                subZH: "先将表盘做水平镜像还原，再按误差日志校准得出真实 4 位时间 HHMM。",
                labels: ["H", "H", "M", "M"]
            )
        case "r7_takeAtelierKey":
            flags.insert("r7_akey_taken"); hintSpot = nil; addItem("atelierKey")
        case "r7_insertAtelierKey":
            if selectedItem == "atelierKey" {
                removeItem("atelierKey"); flags.insert("r7_door_key_in"); hintSpot = nil
                SoundManager.shared.playBrassClick(); HapticsManager.shared.heavyMechanism()
                say("Atelier Key inserted in the oak workshop door! Tap again to turn & escape.", "工坊大门钥匙已插进锁孔！再点一次转动开门！", ok: true)
            } else {
                SoundManager.shared.playErrorThud(); HapticsManager.shared.lockedError()
                say("Swiss oak shop door is locked tight. Pick Atelier Key from your toolbox first.", "工坊大门反锁了，请先点右侧工具箱拿起「工坊大门钥匙」。")
            }
        case "r7_turnAtelierKey":
            performPropTurn(propID: "r7_dkey_in") {
                self.flags.insert("r7_door_open"); self.hintSpot = nil
                self.say("Stepped out into the sunlit Alpine village lane — Room 07 escaped!", "推开瑞士橡木门步入阿尔卑斯阳光石板街——第 07 室逃脱成功！", ok: true)
                self.markRoomEscaped()
            }

        // === ROOM 08: The Parisian Painter's Loft (EXPERT) ===
        case "r8_openCart":
            flags.insert("r8_cart_open"); hintSpot = nil
            SoundManager.shared.playGearMesh(); HapticsManager.shared.brassTap()
            say("Pulled open the taboret cart drawer — Pigment Mixing Ledger and steel Palette Knife inside!", "拉开画家推车抽屉，里面放着颜料混合手记与钢刃调色刮刀！", ok: true)
        case "r8_readPigmentLedger":
            SoundManager.shared.playBrassClick()
            overlay = .note(
                titleEN: "Montmartre Pigment Ledger", titleZH: "蒙马特画室颜料手记",
                subEN: "STUDIO FORMULA · LOFT 814", subZH: "814 阁楼 · 调色配方",
                bodyEN: "Count the exact painted squares of each base pigment on the unveiled geometric canvas (Red, Blue, Yellow, Black):\n\n• 🟠 Orange = Red + Yellow\n• 🟢 Green  = Blue + Yellow\n• 🟣 Purple = Red + Blue\n• ⚫ Slate  = Yellow − Black",
                bodyZH: "仔细数出揭幕油画上红、蓝、黄、黑四种颜料方格的数量（忽略空白画布）：\n\n• 🟠 橙 = 红 + 黄\n• 🟢 绿 = 蓝 + 黄\n• 🟣 紫 = 红 + 蓝\n• ⚫ 灰黑 = 黄 − 黑"
            )
        case "r8_takeKnife":
            flags.insert("r8_knife_taken"); hintSpot = nil; addItem("paletteKnife")
        case "r8_unveilEasel":
            flags.insert("r8_easel_open"); hintSpot = nil
            SoundManager.shared.playSteamHiss(); HapticsManager.shared.brassTap()
            say("Pulled off the dropcloth — a vivid geometric oil canvas appears (wide loft view updated)! Tap to count squares.", "扯下防尘亚麻布，色彩鲜明的几何油画跃然眼前（画室全景同步更新）！点击画布细数色块。", ok: true)
        case "r8_inspectCanvas":
            flags.insert("r8_canvas_viewed"); SoundManager.shared.playBrassClick(); overlay = .easelGuide
        case "r8_wedgeKnife":
            if selectedItem == "paletteKnife" {
                removeItem("paletteKnife"); flags.insert("r8_crate_prying"); hintSpot = nil
                SoundManager.shared.playBrassClick(); HapticsManager.shared.heavyMechanism()
                say("Wedged the steel Palette Knife under the crimson wax crate seal! Tap again to pry it open.", "钢刃调色刮刀已楔入红蜡封口！再点一次撬开木箱。", ok: true)
            } else {
                SoundManager.shared.playErrorThud(); HapticsManager.shared.lockedError()
                say("Sealed shut with hardened crimson wax. Pick Palette Knife from your toolbox first.", "木箱被红火漆封死了，请先点右侧工具箱拿起「调色刮刀」。")
            }
        case "r8_pryCrate":
            performPropTurn(propID: "r8_knife_in") {
                self.flags.insert("r8_crate_open"); self.hintSpot = nil
                SoundManager.shared.playUnlockChime(); HapticsManager.shared.unlockSuccess()
                self.say("Cracked the wax seal and lifted the crate lid — an amber bottle of Turpentine solvent rests inside!", "咔嚓撬开火漆木箱，木屑里放着一瓶琥珀色松节油溶剂！", ok: true)
            }
        case "r8_takeTurpentine":
            flags.insert("r8_turp_taken"); hintSpot = nil; addItem("turpentine")
        case "r8_pourTurpentine":
            if selectedItem == "turpentine" {
                removeItem("turpentine"); flags.insert("r8_box_solvent"); hintSpot = nil
                SoundManager.shared.playSteamHiss(); HapticsManager.shared.heavyMechanism()
                say("Poured pure Turpentine onto the hardened white oil paint! Tap again to wipe the safe clean.", "松节油已泼洒在干涸白油漆上！再点一下擦拭干净。", ok: true)
            } else {
                SoundManager.shared.playErrorThud(); HapticsManager.shared.lockedError()
                say("Keypad is completely buried under dried white oil paint! Pick Turpentine from your toolbox first.", "密码箱表面糊满干涸白油漆！请先点右侧工具箱拿起「松节油溶剂」。")
            }
        case "r8_wipePaint":
            performPropTurn(propID: "r8_turp_in") {
                self.flags.insert("r8_box_clean"); self.hintSpot = nil
                SoundManager.shared.playUnlockChime(); HapticsManager.shared.unlockSuccess()
                self.say("Wiped the paint away — 4 enamel dots (🟠 🟢 🟣 ⚫) and a brass keypad gleam cleanly!", "油漆彻底溶解擦净！露出橙、绿、紫、黑四颗珐琅色点与黄铜密码盘！", ok: true)
            }
        case "r8_openBoxKeypad":
            keypadInput = ""; keypadError = false; SoundManager.shared.playBrassClick()
            overlay = .keypad(
                id: "r8_lockbox", targetCode: "8973", digits: 4,
                titleEN: "Brick Wall Studio Safe", titleZH: "蒙马特砖墙暗保险箱",
                subEN: "Enter the 4 mixed-pigment counts in dot order: 🟠 🟢 🟣 ⚫.",
                subZH: "按珐琅色点顺序 🟠 🟢 🟣 ⚫ 输入颜料混合计算结果。",
                labels: ["🟠", "🟢", "🟣", "⚫"]
            )
        case "r8_takeLoftKey":
            flags.insert("r8_lkey_taken"); hintSpot = nil; addItem("loftKey")
        case "r8_insertLoftKey":
            if selectedItem == "loftKey" {
                removeItem("loftKey"); flags.insert("r8_door_key_in"); hintSpot = nil
                SoundManager.shared.playBrassClick(); HapticsManager.shared.heavyMechanism()
                say("Inserted the forged-iron Loft Key! Tap again to turn & open the steel door.", "阁楼铁钥匙已插进锁孔！再点一次转动打开钢门！", ok: true)
            } else {
                SoundManager.shared.playErrorThud(); HapticsManager.shared.lockedError()
                say("Heavy black steel loft door is bolted. Pick Loft Key from your toolbox first.", "黑色工业钢门反锁了，请先点右侧工具箱拿起「阁楼铁钥匙」。")
            }
        case "r8_turnLoftKey":
            performPropTurn(propID: "r8_dkey_in") {
                self.flags.insert("r8_door_open"); self.hintSpot = nil
                self.say("Swung open the steel door onto the Parisian Montmartre rooftops — Room 08 escaped!", "推开黑钢大门步入巴黎蒙马特阳光露台——第 08 室逃脱成功！", ok: true)
                self.markRoomEscaped()
            }

        // === ROOM 09: The Victorian Conservatory (EXPERT+) ===
        case "r9_readRiddle":
            SoundManager.shared.playBrassClick()
            overlay = .note(
                titleEN: "Botanical Sunlight Ledger", titleZH: "维多利亚温室日照逻辑手记",
                subEN: "GLASSHOUSE 903 · CAPSULE CIPHER", subZH: "903 温室 · 胶囊密码谜题",
                bodyEN: "Daily sunlight hours required by four rare specimens:\n\n• Cactus needs 3 hours MORE than Orchid.\n• Fern needs EXACTLY HALF as many hours as Bonsai.\n• Bonsai sits EXACTLY MIDWAY between Fern and Orchid.\n• All four specimens together require 21 hours.\n\nCapsule Dial Order:  Fern · Bonsai · Orchid · Cactus",
                bodyZH: "温室四种珍稀植物的每日光照时长满足以下条件：\n\n• 仙人掌比兰花多 3 小时。\n• 蕨类恰好是盆景的一半。\n• 盆景恰好位于蕨类与兰花的正中间。\n• 四种植物每日总光照恰好为 21 小时。\n\n黄铜胶囊输入顺序：蕨类 · 盆景 · 兰花 · 仙人掌"
            )
        case "r9_takeTrowel":
            flags.insert("r9_trowel_taken"); hintSpot = nil; addItem("trowel")
        case "r9_plungeTrowel":
            if selectedItem == "trowel" {
                removeItem("trowel"); flags.insert("r9_pot_digging"); hintSpot = nil
                SoundManager.shared.playBrassClick(); HapticsManager.shared.heavyMechanism()
                say("Plunged the Brass Trowel into the orchid soil — hit something metallic! Tap again to excavate.", "黄铜花铲插进兰花盆泥土，碰到了硬金属！再点一次挖出！", ok: true)
            } else {
                SoundManager.shared.playErrorThud(); HapticsManager.shared.lockedError()
                say("Dark soil looks freshly disturbed around the orchids. Pick Trowel from your toolbox first.", "兰花根部泥土有翻动痕迹，请先点右侧工具箱拿起「黄铜花铲」。")
            }
        case "r9_digSoil":
            performPropTurn(propID: "r9_trowel_in") {
                self.flags.insert("r9_pot_open"); self.hintSpot = nil
                SoundManager.shared.playUnlockChime(); HapticsManager.shared.unlockSuccess()
                self.say("Scooped the soil aside — a heavy wrought-iron Roof Vent Crank was buried inside!", "挖开泥土，里面埋着一根重型锻铁天窗摇柄！", ok: true)
            }
        case "r9_takeCrank":
            flags.insert("r9_crank_taken"); hintSpot = nil; addItem("ventCrank")
        case "r9_mountCrank":
            if selectedItem == "ventCrank" {
                removeItem("ventCrank"); flags.insert("r9_crank_in"); hintSpot = nil
                SoundManager.shared.playBrassClick(); HapticsManager.shared.heavyMechanism()
                say("Fitted the Vent Crank onto the iron pillar gearbox! Tap again to crank open the glass roof.", "天窗摇柄已套上铁柱齿轮轴！再点一下摇开玻璃天窗！", ok: true)
            } else {
                SoundManager.shared.playErrorThud(); HapticsManager.shared.lockedError()
                say("Gearbox square shaft is missing its hand crank. Pick Vent Crank from your toolbox first.", "齿轮箱方轴缺少摇柄！请先点右侧工具箱拿起「天窗摇柄」。")
            }
        case "r9_turnCrank":
            performPropTurn(propID: "r9_crank_in") {
                self.flags.insert("r9_vent_open"); self.hintSpot = nil
                SoundManager.shared.playUnlockChime(); HapticsManager.shared.unlockSuccess()
                self.say("Cranked open the glass roof — golden sunbeams flood the conservatory and pop open the pillar hatch!", "摇开温室玻璃天窗，金色阳光倾泻全室，铁柱下方暗格同步弹开！", ok: true)
            }
        case "r9_takeValve":
            flags.insert("r9_valve_taken"); hintSpot = nil; addItem("copperValve")
        case "r9_mountValve":
            if selectedItem == "copperValve" {
                removeItem("copperValve"); flags.insert("r9_valve_in"); hintSpot = nil
                SoundManager.shared.playBrassClick(); HapticsManager.shared.heavyMechanism()
                say("Mounted the Copper Valve wheel onto the fountain pipe stem! Tap again to route the pressurized water pipes.", "红铜水阀轮已装上大理石喷泉阀杆！再点一下接通内部红铜管网！", ok: true)
            } else {
                SoundManager.shared.playErrorThud(); HapticsManager.shared.lockedError()
                say("The fountain's water stem is missing its valve wheel! Pick Copper Valve from your toolbox first.", "大理石喷泉阀杆缺少水阀转轮！请先点右侧工具箱拿起「红铜水阀轮」。")
            }
        case "r9_openPipePuzzle":
            SoundManager.shared.playBrassClick(); overlay = .pipeRouter
        case "r9_openCapsuleKeypad":
            keypadInput = ""; keypadError = false; SoundManager.shared.playBrassClick()
            overlay = .keypad(
                id: "r9_capsule", targetCode: "2469", digits: 4,
                titleEN: "Waterproof Brass Capsule", titleZH: "浮起防水黄铜密码胶囊",
                subEN: "Enter the 4 daily sunlight hours: Fern · Bonsai · Orchid · Cactus.",
                subZH: "输入推算出的四种植物日照时长：蕨类 · 盆景 · 兰花 · 仙人掌。",
                labels: ["🌿", "🪴", "🌸", "🌵"]
            )
        case "r9_takeGateKey":
            flags.insert("r9_gkey_taken"); hintSpot = nil; addItem("gateKey")
        case "r9_insertGateKey":
            if selectedItem == "gateKey" {
                removeItem("gateKey"); flags.insert("r9_door_key_in"); hintSpot = nil
                SoundManager.shared.playBrassClick(); HapticsManager.shared.heavyMechanism()
                say("Inserted the wrought-iron Gate Key! Tap again to turn & open the conservatory doors.", "温室铁门钥匙已插进锁孔！再点一次转动开门！", ok: true)
            } else {
                SoundManager.shared.playErrorThud(); HapticsManager.shared.lockedError()
                say("Ornate Victorian double gates are locked. Pick Gate Key from your toolbox first.", "维多利亚锻铁花门锁住了，请先点右侧工具箱拿起「温室铁门钥匙」。")
            }
        case "r9_turnGateKey":
            performPropTurn(propID: "r9_dkey_in") {
                self.flags.insert("r9_door_open"); self.hintSpot = nil
                self.say("Swung open the conservatory gates to the English rose garden — Room 09 escaped!", "推开玻璃温室铁门步入阳光英式玫瑰园——第 09 室逃脱成功！", ok: true)
                self.markRoomEscaped()
            }

        // === ROOM 10: The Grand Bank Director's Vault (GRANDMASTER) ===
        case "r10_openDesk":
            flags.insert("r10_desk_open"); hintSpot = nil
            SoundManager.shared.playGearMesh(); HapticsManager.shared.brassTap()
            say("Pulled open the marble executive desk drawer — 4×4 Polybius Cipher Matrix and Gold Monocle Loupe inside!", "拉开行长办公桌抽屉，露出 4×4 密码矩阵卡与金框放大镜！", ok: true)
        case "r10_readPolybius":
            SoundManager.shared.playBrassClick(); overlay = .polybiusMatrix
        case "r10_takeMonocle":
            flags.insert("r10_monocle_taken"); hintSpot = nil; addItem("monocle")
        case "r10_holdLoupe":
            if selectedItem == "monocle" {
                removeItem("monocle"); flags.insert("r10_loupe_in"); hintSpot = nil
                SoundManager.shared.playBrassClick(); HapticsManager.shared.heavyMechanism()
                say("Positioned the 10× Gold Loupe over the fine gold bullion bar! Tap the lens to read the micro-engraving.", "10 倍金框放大镜已对准金条微雕处！再点一下目镜读取坐标。", ok: true)
            } else {
                SoundManager.shared.playErrorThud(); HapticsManager.shared.lockedError()
                say("Microscopic characters are etched onto the gold bar — too tiny for the naked eye! Pick Gold Loupe first.", "金条表面有肉眼看不清的微雕字迹！请先点右侧工具箱拿起「金框放大镜」。")
            }
        case "r10_inspectBullion":
            flags.insert("r10_bullion_read"); SoundManager.shared.playBrassClick(); overlay = .bullionMagnify
        case "r10_openScalePuzzle":
            SoundManager.shared.playBrassClick(); overlay = .bankerScale
        case "r10_readScalePlaque":
            SoundManager.shared.playBrassClick()
            overlay = .note(
                titleEN: "Engraved Balance Plaque", titleZH: "天平底座黄铜铭牌",
                subEN: "SECURITY TERMINAL · DIGIT 4", subZH: "安全终端 · 第 4 位密码公式",
                bodyEN: "Digit 4 = (Balanced Weight of ONE Pan in grams) − 67\n\nCombine with Digits 1–3 from the Desk Polybius Matrix to open the Wall Security Shutter.",
                bodyZH: "第 4 位密码 = （单侧托盘平衡后的克数）− 67\n\n结合办公桌 4×4 矩阵查出的前三位数字，输入墙上安全终端卷帘门。"
            )
        case "r10_takeKeyBlade":
            flags.insert("r10_blade_taken"); hintSpot = nil; addItem("keyBlade")
        case "r10_openTermKeypad":
            keypadInput = ""; keypadError = false; SoundManager.shared.playBrassClick()
            overlay = .keypad(
                id: "r10_term", targetCode: "7418", digits: 4,
                titleEN: "Vault Security Terminal", titleZH: "金库安全卷帘门终端",
                subEN: "Enter Polybius Digits 1–3 (B3·D1·A4) + Scale Digit 4.",
                subZH: "输入 4×4 矩阵前三位（B3·D1·A4）与天平算出的第 4 位密码。",
                labels: ["B3", "D1", "A4", "⚖️"]
            )
        case "r10_takeDirectorCard":
            flags.insert("r10_card_taken"); hintSpot = nil; addItem("directorCard")
        case "r10_takeKeyBow":
            flags.insert("r10_bow_taken"); hintSpot = nil; addItem("keyBow")
        case "assembleVaultKey":
            if flags.contains("r10_key_forged") {
                say("Vault Master Key is already forged!", "金库总钥匙已经组装完成！")
            } else if selectedItem == "keyBow" {
                removeItem("keyBow"); removeItem("keyBlade")
                flags.insert("r10_key_forged")
                if !inv.contains("vaultMasterKey") { inv.append("vaultMasterKey") }
                SoundManager.shared.playCraft(); HapticsManager.shared.unlockSuccess()
                say("Forged the complete Titanium-and-Brass Vault Master Key! Added to your toolbox.", "咔嗒一声完美拼装成完整的「金库总钥匙」！已收入右侧工具箱。", ok: true)
            } else {
                SoundManager.shared.playErrorThud(); HapticsManager.shared.lockedError()
                say("Pick Key Grip Bow from the right toolbox first, then tap the Titanium Blade above!", "请先点右侧工具箱选中「雕花钥匙握柄」，再点击上方钛钢齿杆拼装！")
            }
        case "r10_scanDirectorCard":
            if selectedItem == "directorCard" {
                removeItem("directorCard"); flags.insert("r10_card_in"); hintSpot = nil
                SoundManager.shared.playUnlockChime(); HapticsManager.shared.unlockSuccess()
                say("Director RFID Card verified — upper electronic bolt DISENGAGED!", "行长门禁卡验证通过——圆形大金库门顶部电子锁已解除！", ok: true)
            } else {
                SoundManager.shared.playErrorThud(); HapticsManager.shared.lockedError()
                say("Upper vault scanner requires the Silver Director Card. Pick Director Card from your toolbox first.", "金库顶部读卡器需要银色行长门禁卡！请先点右侧工具箱拿起「行长门禁卡」。")
            }
        case "r10_insertVaultKey":
            if selectedItem == "vaultMasterKey" {
                removeItem("vaultMasterKey"); flags.insert("r10_key_in"); hintSpot = nil
                SoundManager.shared.playBrassClick(); HapticsManager.shared.heavyMechanism()
                say("Inserted the assembled Vault Master Key into the lower steel lock! Tap again to turn it.", "金库总钥匙已插进底部重型钢锁！再点一下钥匙转动解开机械栓！", ok: true)
            } else if selectedItem == "keyBlade" || selectedItem == "keyBow" {
                SoundManager.shared.playErrorThud(); HapticsManager.shared.lockedError()
                say("Incomplete key! Tap 🔍 on Key Blade in your toolbox and attach Key Grip Bow to forge the full Vault Master Key first.", "钥匙尚未组装完整！先点道具栏中「钛钢钥匙齿杆」的 🔍，再拿起握柄拼装！")
            } else {
                SoundManager.shared.playErrorThud(); HapticsManager.shared.lockedError()
                say("Lower mechanical vault lock requires the forged Vault Master Key.", "底部重型机械锁需要完整组装的「金库总钥匙」。")
            }
        case "r10_turnVaultKey":
            performPropTurn(propID: "r10_vkey_in") {
                self.flags.insert("r10_key_turned"); self.hintSpot = nil
                SoundManager.shared.playUnlockChime(); HapticsManager.shared.unlockSuccess()
                self.say("Heavy mechanical tumblers retracted! Now tap the grand brass wheel to spin open the bank vault!", "重型机械锁栓全部收回！现在点击中央大黄铜转轮打开金库大门！", ok: true)
            }
        case "r10_turnVaultWheel":
            if flags.contains("r10_card_in") && flags.contains("r10_key_turned") {
                flags.insert("r10_door_open"); hintSpot = nil
                say("The 10-ton circular steel bank vault swings open to the Grand Atrium — GRANDMASTER ESCAPE COMPLETE!", "十吨重的圆形大银行金库门轰然开启——全部 10 间硬核写实密室宗师级通关！", ok: true)
                markRoomEscaped()
            } else if !flags.contains("r10_card_in") && !flags.contains("r10_key_turned") {
                SoundManager.shared.playErrorThud(); HapticsManager.shared.lockedError()
                say("Dual-lock vault wheel won't budge! Disengage BOTH the upper RFID scanner and the lower Master Key lock first.", "双锁大金库转轮纹丝不动！必须先解除顶部行长门禁卡锁 AND 底部金库总钥匙机械锁！")
            } else if !flags.contains("r10_card_in") {
                SoundManager.shared.playErrorThud(); HapticsManager.shared.lockedError()
                say("Lower bolt is clear, but the upper RFID electronic lock is still red! Scan Director Card at the top slot.", "底部机械锁已解开，但顶部电子锁仍是红灯！请用行长门禁卡刷顶部槽位。")
            } else {
                SoundManager.shared.playErrorThud(); HapticsManager.shared.lockedError()
                say("Upper RFID lock is clear, but the lower mechanical bolt is still engaged! Insert & turn Vault Master Key at the bottom.", "顶部电子锁已解除，但底部机械锁仍未打开！请将拼装好的金库总钥匙插进底部锁孔并转动。")
            }

        default:
            if !handleActionW2(act) && !handleActionW3(act) && !handleActionW4(act) && !handleActionW5(act) && !handleActionW6(act) {
                _ = handleActionW7(act)
            }
        }
    }

    // MARK: - Interactive Puzzle Callbacks
    func pressKeypad(id: String, key: String, target: String, digits: Int) {
        keypadError = false
        if key == "clr" {
            keypadInput = ""; SoundManager.shared.playTumblerTick(); return
        }
        if key == "ok" {
            evaluateKeypad(id: id, target: target); return
        }
        if keypadInput.count < digits {
            keypadInput.append(key)
            SoundManager.shared.playTumblerTick()
            HapticsManager.shared.tumblerTick()
            if keypadInput.count == digits {
                evaluateKeypad(id: id, target: target)
            }
        }
    }

    private func evaluateKeypad(id: String, target: String) {
        if keypadInput == target {
            overlay = nil; hintSpot = nil
            SoundManager.shared.playUnlockChime(); HapticsManager.shared.unlockSuccess()
            switch id {
            case "r1_safe":
                flags.insert("r1_safe_open")
                say("Safe unlocked! Heavy brass Master Key revealed inside!", "密码正确！保险箱弹开，里面是沉甸甸的公寓总钥匙！", ok: true)
            case "r2_vault":
                flags.insert("r2_safe_open")
                say("6548 accepted! The recessed wall vault swings open revealing the Study Master Key!", "密码 6548 正确！墙内保险箱弹开，露出雕花书房总钥匙！", ok: true)
            case "r3_canister":
                flags.insert("r3_bench_open")
                say("385 unlocked the brass canister — an Ornate Skeleton Key rests inside!", "密码 385 正确！黄铜密码罐弹开，里面藏着复古镂空大门钥匙！", ok: true)
            case "r4_vault":
                flags.insert("r4_vault_open")
                say("9163 verified! Observatory Digital Vault opens revealing the Gold-and-Black RFID Keycard!", "密码 9163 正确！电子保险箱弹开，露出观星室金黑电子门禁卡！", ok: true)
            case "r5_strongbox":
                flags.insert("r5_strongbox_open")
                say("3174 unlocked the iron strongbox — a heavy forged Iron Spigot Wrench lies on the crimson velvet!", "3174 破解成功！酒窖铁箱弹开，红绒垫上放着桶阀铁扳手！", ok: true)
            case "r6_lockbox":
                flags.insert("r6_lockbox_open")
                say("1241 verified! The brass conductor lockbox clicks open revealing the Carriage Master Key!", "1241 密码正确！列车长密码盒弹开，露出车厢通行总钥匙！", ok: true)
            case "r7_chrono":
                flags.insert("r7_chrono_open")
                say("0317 calibrated! The circular brass chronometer opens revealing the Swiss Atelier Key!", "0317 校准正确！天文台黄铜密码盒弹开，露出工坊大门钥匙！", ok: true)
            case "r8_lockbox":
                flags.insert("r8_box_unlocked")
                say("8973 accepted! The brick wall safe unlatches revealing the forged-iron Loft Key!", "8973 正确！砖墙保险箱弹开，露出锻铁阁楼大门钥匙！", ok: true)
            case "r9_capsule":
                flags.insert("r9_capsule_open")
                say("2469 unlocked the floating waterproof brass capsule — ornate Victorian Gate Key inside!", "2469 破解成功！防水黄铜胶囊旋开，里面藏着温室锻铁花门钥匙！", ok: true)
            case "r10_term":
                flags.insert("r10_term_open")
                say("7418 accepted! The steel security shutter rolls up (wide vault updated) revealing the Silver Director Card & Brass Key Bow!", "7418 密码正确！安全钢卷帘门轰隆升起（金库全景同步更新），露出银色行长门禁卡与雕花钥匙握柄！", ok: true)
            default:
                if !evaluateKeypadW2(id: id) && !evaluateKeypadW3(id: id) && !evaluateKeypadW4(id: id) && !evaluateKeypadW5(id: id) && !evaluateKeypadW6(id: id) {
                    _ = evaluateKeypadW7(id: id)
                }
            }
        } else {
            keypadError = true; keypadInput = ""
            SoundManager.shared.playErrorThud(); HapticsManager.shared.lockedError()
            say("Incorrect code. Double-check your room clues!", "密码不对，请再核对一下房间里的线索！")
        }
    }

    func tapHerbDrawer(_ herb: String) {
        guard !herbSequence.contains(herb) else { return }
        herbSequence.append(herb)
        SoundManager.shared.playTumblerTick(); HapticsManager.shared.tumblerTick()
        if herbSequence.count == 4 {
            if herbSequence == ["clove", "sage", "mint", "lavender"] {
                flags.insert("r3_drawers_open"); overlay = nil; hintSpot = nil
                SoundManager.shared.playUnlockChime(); HapticsManager.shared.unlockSuccess()
                say("Correct botanical order! The secret apothecary drawer slides open revealing Iron Bolt Cutters!", "药草顺序完全正确！隐藏抽屉自动弹出，里面放着重型铁制断线钳！", ok: true)
            } else {
                herbSequence = []
                SoundManager.shared.playErrorThud(); HapticsManager.shared.lockedError()
                say("Wrong drawer order — springs reset! Check the recipe card on the windowsill.", "顺序不对，弹簧自动复位了！请核对窗台上的药草配方卡。")
            }
        }
    }

    func toggleBreaker(_ idx: Int) {
        breakerSwitches[idx].toggle()
        SoundManager.shared.playGearMesh(); HapticsManager.shared.heavyMechanism()
        let amps = [2, 4, 5, 8]
        let total = zip(amps, breakerSwitches).reduce(0) { $0 + ($1.1 ? $1.0 : 0) }
        if total == 15 {
            flags.insert("r4_power_on"); overlay = nil; hintSpot = nil
            SoundManager.shared.playUnlockChime(); HapticsManager.shared.unlockSuccess()
            say("15A balanced! POWER RESTORED — golden chandelier, safe keypad, and door scanner are now ONLINE!", "15A 电流精准平衡！全室电力恢复——吊灯亮起、电子保险箱与门禁刷卡器全部上线！", ok: true)
        }
    }

    // Room 07: 3-Gear Meshing Ratio (6T Small → 8T Medium → 12T Large)
    func tapGear(_ teeth: Int) {
        guard !gearOrder.contains(teeth) else { return }
        gearOrder.append(teeth)
        SoundManager.shared.playGearMesh(); HapticsManager.shared.tumblerTick()
        if gearOrder.count == 3 {
            if gearOrder == [6, 8, 12] {
                flags.insert("r7_clock_running"); overlay = nil; hintSpot = nil
                SoundManager.shared.playUnlockChime(); HapticsManager.shared.unlockSuccess()
                say("6T → 8T → 12T meshed! The pendulum swings to life, revealing a Chest Key and a mirrored dial!", "6齿→8齿→12齿完美啮合！座钟恢复走时，底部弹出工具箱钥匙，表盘呈现镜像时间！", ok: true)
            } else {
                gearOrder = []
                SoundManager.shared.playErrorThud(); HapticsManager.shared.lockedError()
                say("Gears jammed! Ascending torque ratio requires Smallest → Largest tooth count.", "齿轮卡死了！必须按齿数从小到大依次啮合传动。")
            }
        }
    }

    // Room 09: 3x3 Rotating Copper Pipe Router (Bitmask: N=1, E=2, S=4, W=8)
    static let pipeTypes: [String] = ["S", "L", "L", "L", "L", "L", "L", "S", "S"]

    func pipeMask(at idx: Int) -> Int {
        let base = Self.pipeTypes[idx] == "S" ? 10 : 6 // S: W|E (10), L: E|S (6)
        let rot = pipeRotations[idx] % 4
        var m = base
        for _ in 0..<rot {
            // Rotate 90° clockwise: N(1)->E(2), E(2)->S(4), S(4)->W(8), W(8)->N(1)
            var nm = 0
            if (m & 1) != 0 { nm |= 2 }
            if (m & 2) != 0 { nm |= 4 }
            if (m & 4) != 0 { nm |= 8 }
            if (m & 8) != 0 { nm |= 1 }
            m = nm
        }
        return m
    }

    var pressurizedPipes: Set<Int> {
        var visited: Set<Int> = []
        // Inlet enters West (bit 8) of cell 0
        guard (pipeMask(at: 0) & 8) != 0 else { return visited }
        var queue = [0]
        visited.insert(0)
        while !queue.isEmpty {
            let cur = queue.removeFirst()
            let r = cur / 3, c = cur % 3
            let m = pipeMask(at: cur)
            let dirs: [(dr: Int, dc: Int, outBit: Int, inBit: Int)] = [
                (-1, 0, 1, 4), (0, 1, 2, 8), (1, 0, 4, 1), (0, -1, 8, 2)
            ]
            for d in dirs where (m & d.outBit) != 0 {
                let nr = r + d.dr, nc = c + d.dc
                if nr >= 0 && nr < 3 && nc >= 0 && nc < 3 {
                    let ni = nr * 3 + nc
                    if !visited.contains(ni) && (pipeMask(at: ni) & d.inBit) != 0 {
                        visited.insert(ni)
                        queue.append(ni)
                    }
                }
            }
        }
        return visited
    }

    func rotatePipe(_ idx: Int) {
        pipeRotations[idx] = (pipeRotations[idx] + 1) % 4
        SoundManager.shared.playBrassClick(); HapticsManager.shared.tumblerTick()
        let filled = pressurizedPipes
        // Outlet exits East (bit 2) of cell 8
        if filled.contains(8) && (pipeMask(at: 8) & 2) != 0 {
            flags.insert("r9_fountain_filled"); overlay = nil; hintSpot = nil
            SoundManager.shared.playUnlockChime(); HapticsManager.shared.unlockSuccess()
            say("Water surges through the copper pipes! The marble fountain fills and floats a brass code capsule!", "水流贯通红铜管网！大理石喷泉蓄满清水，一枚防水黄铜密码胶囊浮出水面！", ok: true)
        }
    }

    // Room 10: Mensa Two-Pan Subtraction Balance Scale (Fixed 53g Left; weights 7, 15, 28, 47 cycle 0 -> 1(R) -> -1(L))
    func cycleScaleWeight(_ idx: Int) {
        let cur = scalePanState[idx]
        scalePanState[idx] = (cur == 0) ? 1 : (cur == 1 ? -1 : 0)
        SoundManager.shared.playBrassClick(); HapticsManager.shared.brassTap()
        let weights = [7, 15, 28, 47]
        var leftSum = 53
        var rightSum = 0
        for i in 0..<4 {
            if scalePanState[i] == -1 { leftSum += weights[i] }
            else if scalePanState[i] == 1 { rightSum += weights[i] }
        }
        if leftSum == rightSum {
            flags.insert("r10_scale_open"); overlay = nil; hintSpot = nil
            SoundManager.shared.playUnlockChime(); HapticsManager.shared.unlockSuccess()
            say("Balanced at 75g = 75g! The mahogany base drawer pops open revealing a Titanium Key Blade & Digit 4 plaque!", "两盘精确平衡在 75g = 75g！底座暗格弹出钛钢钥匙齿杆与第 4 位密码铭牌！", ok: true)
        }
    }

    // MARK: - Context-Aware Hint Engine
    func nextHint() -> HintResult {
        switch currentRoom {
        case .room1:
            if !flags.contains("r1_curtain_open") {
                return HintResult(textEN: "Tap the closed linen curtains on the left window to zoom in and pull them open.", textZH: "点击左侧紧闭的亚麻窗帘放大并将其拉开。", spotView: "room", spotX: 0.11, spotY: 0.48)
            }
            if !flags.contains("r1_screw_taken") {
                return HintResult(textEN: "Grab the Flathead Screwdriver lying on the sunny right windowsill.", textZH: "拾取右侧阳光窗台上放着的一字螺丝刀。", spotView: "curtain", spotX: 0.69, spotY: 0.91)
            }
            if !flags.contains("r1_pillow_lifted") {
                return HintResult(textEN: "Zoom into the sofa pillows and shift the center mustard pillow aside.", textZH: "点击沙发抱枕放大，拨开中间那只芥末黄抱枕。", spotView: "room", spotX: 0.36, spotY: 0.65)
            }
            if !flags.contains("r1_dkey_taken") {
                return HintResult(textEN: "Pick up the small Brass Drawer Key hidden underneath the mustard pillow.", textZH: "拾取芥末黄抱枕下方露出的黄铜抽屉钥匙。", spotView: "sofa", spotX: 0.41, spotY: 0.85)
            }
            if !flags.contains("r1_rug_lifted") {
                return HintResult(textEN: "Zoom into the Persian rug on the floor and peel back its corner.", textZH: "点击地板上的波斯地毯放大，掀起地毯一角。", spotView: "room", spotX: 0.35, spotY: 0.86)
            }
            if !flags.contains("r1_hatch_unscrewed") {
                return HintResult(textEN: "Pick Screwdriver in the right toolbox first, then tap the brass floor plate to remove its 4 screws.", textZH: "先点右侧工具箱选中「一字螺丝刀」，再点黄铜地板盖拧下 4 颗螺丝。", spotView: "rug", spotX: 0.68, spotY: 0.58)
            }
            if !flags.contains("r1_hatch_open") {
                return HintResult(textEN: "All 4 screws are out! Tap the loose brass floor plate again to lift it open.", textZH: "4 颗螺丝都拧下来了！再点一下松动的黄铜地板盖把它掀开。", spotView: "rug", spotX: 0.68, spotY: 0.58)
            }
            if !flags.contains("r1_card_taken") {
                return HintResult(textEN: "Take the dark Navy Security Card from inside the floor hatch.", textZH: "拾取地板暗格里的深蓝密纹卡。", spotView: "rug", spotX: 0.68, spotY: 0.60)
            }
            if !flags.contains("r1_drawer_key_in") && !flags.contains("r1_drawer_open") {
                return HintResult(textEN: "Zoom into the walnut cabinet, pick Drawer Key in your toolbox, and insert it into the top-left drawer.", textZH: "点右侧胡桃木矮柜放大，选中「黄铜抽屉钥匙」插入左上抽屉锁孔。", spotView: "room", spotX: 0.67, spotY: 0.62)
            }
            if !flags.contains("r1_drawer_open") {
                return HintResult(textEN: "The brass key is in the lock! Tap the drawer key again to turn & open.", textZH: "钥匙已经插在抽屉锁上了！再点一次转动拉开抽屉。", spotView: "cabinet", spotX: 0.22, spotY: 0.42)
            }
            if !flags.contains("r1_uv_taken") {
                return HintResult(textEN: "Pick up the black UV Torch inside the open walnut drawer.", textZH: "拾取打开的抽屉里的紫外线手电。", spotView: "cabinet", spotX: 0.20, spotY: 0.39)
            }
            if !flags.contains("r1_uv_revealed") {
                return HintResult(textEN: "Tap 🔍 on Navy Card in your toolbox, then pick UV Torch in the right toolbox and tap the blank card!", textZH: "点工具箱中「深蓝密纹卡」右上角 🔍，再点右侧「紫外线手电」拿在手里并直接点击卡片！", spotView: nil, spotX: 0.5, spotY: 0.5)
            }
            if !flags.contains("r1_safe_open") {
                return HintResult(textEN: "Tap the digital safe in the walnut cabinet and enter 4827.", textZH: "点胡桃木矮柜里的电子保险箱，输入紫外线密码 4827。", spotView: "cabinet", spotX: 0.67, spotY: 0.54)
            }
            if !flags.contains("r1_mkey_taken") {
                return HintResult(textEN: "Take the heavy brass Master Key from inside the open safe.", textZH: "从打开的保险箱里取出公寓总钥匙。", spotView: "cabinet", spotX: 0.63, spotY: 0.65)
            }
            if !flags.contains("r1_door_key_in") {
                return HintResult(textEN: "Zoom into the exit door on the right, pick Master Key in your toolbox, and tap the lock to insert it.", textZH: "点最右侧入户门放大，先在工具箱选中「公寓总钥匙」，再点门锁插进钥匙。", spotView: "room", spotX: 0.91, spotY: 0.52)
            }
            return HintResult(textEN: "Master Key is inserted in the door! Tap the key or handle again to turn & escape.", textZH: "总钥匙已经插在门锁上了！再点一次钥匙或门把手即可开门逃脱。", spotView: "door", spotX: 0.62, spotY: 0.64)

        case .room2:
            if !flags.contains("r2_desk_open") {
                return HintResult(textEN: "Zoom into the oak writing desk on the left and pull open its center drawer.", textZH: "点击左侧橡木书桌放大，拉开中间抽屉。", spotView: "room", spotX: 0.11, spotY: 0.68)
            }
            if !flags.contains("r2_opener_taken") {
                return HintResult(textEN: "Pick up the Brass Letter Opener inside the open desk drawer (and read the memo!).", textZH: "拾取书桌抽屉里的黄铜拆信刀（并查看左侧备忘录）。", spotView: "desk", spotX: 0.45, spotY: 0.67)
            }
            if !flags.contains("r2_books_open") {
                return HintResult(textEN: "Zoom into the tall walnut bookcase and pull out the tilted dark-green book.", textZH: "点击胡桃木书架放大，抽出那本倾斜的深绿色精装书。", spotView: "room", spotX: 0.25, spotY: 0.36)
            }
            if !flags.contains("r2_winding_taken") {
                return HintResult(textEN: "Grab the Brass Clock Winding Key and read Equation 1 (▲=6, ▲+●=11) inside the bookcase cubby.", textZH: "拾取书架暗格里的发条钥匙，并查看方程 1（▲=6，▲+●=11）。", spotView: "books", spotX: 0.59, spotY: 0.58)
            }
            if !flags.contains("r2_clock_key_in") {
                return HintResult(textEN: "Zoom into the fireplace mantel clock, pick Winding Key in toolbox, and insert it into the dial.", textZH: "点壁炉上的古董座钟放大，选中工具箱的「发条钥匙」插入钟面锁孔。", spotView: "room", spotX: 0.70, spotY: 0.46)
            }
            if !flags.contains("r2_clock_open") {
                return HintResult(textEN: "Tap the inserted winding key on the mantel clock to wind & pop the glass door open.", textZH: "再点一下插在座钟上的发条钥匙，上紧发条弹开玻璃门。", spotView: "clock", spotX: 0.60, spotY: 0.45)
            }
            if !flags.contains("r2_silver_taken") {
                return HintResult(textEN: "Take the Silver Key from inside the open clock and read Equation 2 (●+■=9).", textZH: "取出座钟里的银质小钥匙，并查看铜铭牌方程 2（●+■=9）。", spotView: "clock", spotX: 0.65, spotY: 0.44)
            }
            if !flags.contains("r2_box_key_in") {
                return HintResult(textEN: "Zoom into the small mahogany box on the round side table, pick Silver Key, and insert it.", textZH: "点圆边桌上的红木锁盒放大，选中「银质小钥匙」插入锁孔。", spotView: "room", spotX: 0.54, spotY: 0.66)
            }
            if !flags.contains("r2_box_open") {
                return HintResult(textEN: "Tap the Silver Key in the mahogany box to turn it and lift the lid.", textZH: "再点一下插在木盒上的银钥匙，转动开盖。", spotView: "box", spotX: 0.50, spotY: 0.52)
            }
            if !flags.contains("r2_handle_taken") {
                return HintResult(textEN: "Take the Brass Safe Handle and read Equation 3 (◆=■×2) inside the mahogany box.", textZH: "取出红木盒里的保险箱转轮，并查看蓝图方程 3（◆=■×2）。", spotView: "box", spotX: 0.56, spotY: 0.50)
            }
            if !flags.contains("r2_paint_prying") && !flags.contains("r2_paint_open") {
                return HintResult(textEN: "Zoom into the framed wall painting, pick Letter Opener, and tap to unlatch its right clasp.", textZH: "点墙上的水彩挂画放大，选中「黄铜拆信刀」撬松右侧暗扣。", spotView: "room", spotX: 0.48, spotY: 0.36)
            }
            if !flags.contains("r2_paint_open") {
                return HintResult(textEN: "Tap the unlatched wall painting again to swing it open and reveal the recessed safe!", textZH: "再点一下已经松动的挂画将其推开，露出墙内保险箱！", spotView: "paint", spotX: 0.58, spotY: 0.48)
            }
            if !flags.contains("r2_handle_in") {
                return HintResult(textEN: "Pick Safe Handle in your toolbox and attach it to the recessed wall safe spindle.", textZH: "选中右侧「保险箱转轮」，安装到墙内保险箱的中心主轴上。", spotView: "paint", spotX: 0.63, spotY: 0.52)
            }
            if !flags.contains("r2_safe_open") {
                return HintResult(textEN: "Tap the wall safe dial and enter the deduced code ▲●■◆ = 6548.", textZH: "点保险箱转盘输入推算出的四位密码 ▲●■◆ = 6548。", spotView: "paint", spotX: 0.63, spotY: 0.40)
            }
            if !flags.contains("r2_skey_taken") {
                return HintResult(textEN: "Grab the heavy Study Master Key inside the open wall vault.", textZH: "取出墙内保险箱里的书房总钥匙。", spotView: "paint", spotX: 0.62, spotY: 0.65)
            }
            if !flags.contains("r2_door_key_in") {
                return HintResult(textEN: "Zoom into the mahogany door on the right, pick Study Key, and insert it into the lock.", textZH: "点右侧红木大门放大，选中「书房总钥匙」插进锁孔。", spotView: "room", spotX: 0.88, spotY: 0.52)
            }
            return HintResult(textEN: "Tap the inserted Study Key on the door to turn it and escape Room 02!", textZH: "再点一下门锁上的钥匙转动开门，逃出建筑师书房！", spotView: "door", spotX: 0.46, spotY: 0.58)

        case .room3:
            if !flags.contains("r3_shelf_open") {
                return HintResult(textEN: "Zoom into the closed wooden louvered shutters on the upper-left wall and unlatch them.", textZH: "点左上角紧闭的百叶木窗放大并推开窗扇。", spotView: "room", spotX: 0.20, spotY: 0.25)
            }
            if !flags.contains("r3_lighter_taken") {
                return HintResult(textEN: "Take the Brass Flint Lighter on the sunlit windowsill and read the Herb Recipe card on the left.", textZH: "拾取窗台右侧的黄铜打火机，并查看左侧的药草配方卡。", spotView: "shelf", spotX: 0.61, spotY: 0.88)
            }
            if !flags.contains("r3_drawers_open") {
                return HintResult(textEN: "Zoom into the 4-drawer apothecary chest below the window and pull drawers in order: Clove → Sage → Mint → Lavender.", textZH: "点窗下四层药草柜放大，按配方顺序拉动：丁香 → 鼠尾草 → 薄荷 → 薰衣草。", spotView: "room", spotX: 0.19, spotY: 0.72)
            }
            if !flags.contains("r3_cutters_taken") {
                return HintResult(textEN: "Grab the forged-iron Bolt Cutters inside the opened apothecary drawer.", textZH: "拾取打开的药草抽屉里的铁制断线钳。", spotView: "drawers", spotX: 0.50, spotY: 0.53)
            }
            if !flags.contains("r3_cab_cutting") && !flags.contains("r3_cab_open") {
                return HintResult(textEN: "Zoom into the padlocked glass specimen cabinet, pick Bolt Cutters, and clamp onto the brass padlock.", textZH: "点上锁玻璃标本柜放大，选中「铁制断线钳」夹住黄铜挂锁。", spotView: "room", spotX: 0.63, spotY: 0.55)
            }
            if !flags.contains("r3_cab_open") {
                return HintResult(textEN: "Tap the clamped Bolt Cutters again to snap the padlock and open the cabinet!", textZH: "再点一下已夹住挂锁的断线钳用力剪断开柜！", spotView: "cab", spotX: 0.50, spotY: 0.68)
            }
            if !flags.contains("r3_lamp_taken") {
                return HintResult(textEN: "Take the unlit Brass Spirit Lamp from the open specimen cabinet.", textZH: "从打开的标本柜中取出未点燃的黄铜酒精灯。", spotView: "cab", spotX: 0.63, spotY: 0.38)
            }
            if !flags.contains("r3_lamp_lit") {
                return HintResult(textEN: "Tap 🔍 on Spirit Lamp in your toolbox, then pick Flint Lighter in the right toolbox and tap the lamp wick to light it!", textZH: "点工具箱中「未点燃酒精灯」右上角的 🔍，再点右侧「黄铜打火机」拿在手里并点灯芯点燃！", spotView: nil, spotX: 0.5, spotY: 0.5)
            }
            if !flags.contains("r3_lamp_placed") {
                return HintResult(textEN: "Zoom into the center workbench, pick Lit Lamp in toolbox, and place it under the blank parchment.", textZH: "点中央药草工作台放大，选中「燃亮酒精灯」放到空白羊皮纸下方烘烤。", spotView: "room", spotX: 0.40, spotY: 0.62)
            }
            if !flags.contains("r3_bench_open") {
                return HintResult(textEN: "Tap the heated parchment to see code 385, then tap the round brass canister on the right and enter 385.", textZH: "点羊皮纸读出显影密码 385，再点右侧黄铜圆筒密码罐输入 385。", spotView: "bench", spotX: 0.56, spotY: 0.72)
            }
            if !flags.contains("r3_skel_taken") {
                return HintResult(textEN: "Take the Ornate Skeleton Key from inside the open brass canister.", textZH: "从打开的黄铜密码罐里取出复古镂空大门钥匙。", spotView: "bench", spotX: 0.58, spotY: 0.66)
            }
            if !flags.contains("r3_door_key_in") {
                return HintResult(textEN: "Zoom into the arched green exit door on the right, pick Skeleton Key, and insert it.", textZH: "点最右侧拱形大门放大，选中「复古镂空钥匙」插入铁锁孔。", spotView: "room", spotX: 0.91, spotY: 0.52)
            }
            return HintResult(textEN: "Tap the inserted Skeleton Key to turn it and escape the Apothecary Atelier!", textZH: "再点一下锁孔上的镂空钥匙转动开门，逃出复古药草工坊！", spotView: "door", spotX: 0.39, spotY: 0.55)

        case .room4:
            if !flags.contains("r4_trunk_open") {
                return HintResult(textEN: "Zoom into the brown leather steamer trunk on the floor and unlatch its lid.", textZH: "点地板上的棕色复古皮革旅行箱放大并开盖。", spotView: "room", spotX: 0.63, spotY: 0.82)
            }
            if !flags.contains("r4_fuse_taken") {
                return HintResult(textEN: "Take the Ceramic Power Fuse from the steamer trunk and read the 15A circuit diagram.", textZH: "拾取皮箱里的陶瓷保险丝，并查看左侧 15A 电路配电图。", spotView: "trunk", spotX: 0.60, spotY: 0.55)
            }
            if !flags.contains("r4_breaker_open") {
                return HintResult(textEN: "Zoom into the steel wall electrical breaker box in the center and open its door.", textZH: "点正中间墙上的不锈钢配电箱放大并打开箱门。", spotView: "room", spotX: 0.50, spotY: 0.40)
            }
            if !flags.contains("r4_fuse_in") {
                return HintResult(textEN: "Pick Power Fuse from your toolbox and snap it into the top fuse clip inside the breaker box.", textZH: "选中右侧工具箱的「陶瓷保险丝」，装入电箱顶部卡槽。", spotView: "breaker", spotX: 0.63, spotY: 0.40)
            }
            if !flags.contains("r4_power_on") {
                return HintResult(textEN: "Tap the circuit switches and turn ON 2A + 5A + 8A (= 15A) to restore full Observatory power!", textZH: "点击配电开关，打开 2A + 5A + 8A（总计 15A）恢复全室电力！", spotView: "breaker", spotX: 0.63, spotY: 0.58)
            }
            if !flags.contains("r4_globe_open") {
                return HintResult(textEN: "Zoom into the antique floor globe on the center-left and lift its hinged top hemisphere.", textZH: "点中左侧的复古落地地球仪放大，掀开上半球。", spotView: "room", spotX: 0.38, spotY: 0.64)
            }
            if !flags.contains("r4_lens_taken") {
                return HintResult(textEN: "Take the Brass Telescope Eyepiece and read the Star Chart inside the open globe.", textZH: "拾取地球仪里的黄铜目镜，并查看星图密码提示。", spotView: "globe", spotX: 0.55, spotY: 0.52)
            }
            if !flags.contains("r4_lens_in") {
                return HintResult(textEN: "Zoom into the brass telescope by the window, pick Eyepiece in toolbox, and screw it onto the rear socket.", textZH: "点窗边黄铜望远镜放大，选中「黄铜目镜」旋紧装到尾端接口。", spotView: "room", spotX: 0.23, spotY: 0.60)
            }
            if !flags.contains("r4_scope_viewed") {
                return HintResult(textEN: "Tap the mounted telescope eyepiece to read the 4 numbered stars from brightest to dimmest (9163).", textZH: "再点一下装好的目镜观察星空，按最亮到最暗读出密码 9163。", spotView: "scope", spotX: 0.74, spotY: 0.64)
            }
            if !flags.contains("r4_vault_open") {
                return HintResult(textEN: "Zoom into the powered digital vault on the walnut console desk and enter 9163.", textZH: "点控制台桌上的通电电子保险箱放大，输入星等密码 9163。", spotView: "room", spotX: 0.60, spotY: 0.56)
            }
            if !flags.contains("r4_card_taken") {
                return HintResult(textEN: "Grab the Gold-and-Black RFID Keycard inside the open digital vault.", textZH: "拾取打开的保险箱里的金黑门禁卡。", spotView: "vault", spotX: 0.60, spotY: 0.52)
            }
            if !flags.contains("r4_card_in") {
                return HintResult(textEN: "Zoom into the penthouse exit door on the right, pick RFID Keycard, and tap the glowing wall scanner.", textZH: "点最右侧大门放大，选中「金黑门禁卡」刷墙上的发光读卡器。", spotView: "room", spotX: 0.90, spotY: 0.52)
            }
            return HintResult(textEN: "Green light is ON! Tap the door handle to swing open the penthouse door and escape!", textZH: "绿灯已亮起！再点一下门把手推开大门，完成大师密室逃脱！", spotView: "door", spotX: 0.45, spotY: 0.65)

        case .room5:
            if !flags.contains("r5_crate_open") {
                return HintResult(textEN: "Zoom into the wooden harvest crate on the left floor and lift its lid.", textZH: "点左下角葡萄园木箱放大并掀开箱盖。", spotView: "room", spotX: 0.14, spotY: 0.80)
            }
            if !flags.contains("r5_corkscrew_taken") {
                return HintResult(textEN: "Grab the Brass Corkscrew in the straw and read the Roman vintage ledger on the left.", textZH: "拾取稻草里的黄铜开瓶器，并阅读左侧的罗马年份酒账。", spotView: "crate", spotX: 0.56, spotY: 0.28)
            }
            if !flags.contains("r5_bottle_corkscrew") && !flags.contains("r5_bottle_open") {
                return HintResult(textEN: "Zoom into the tall wine rack, pick Corkscrew in toolbox, and screw it into the gold-foil bottle.", textZH: "点酒架放大，选中「黄铜开瓶器」旋入金色锡箔酒瓶塞。", spotView: "room", spotX: 0.32, spotY: 0.50)
            }
            if !flags.contains("r5_bottle_open") {
                return HintResult(textEN: "Tap the inserted corkscrew again to pull the cork and reveal the extraction rule.", textZH: "再点一下开瓶器旋转拔出软木塞，取出解码规则纸卷。", spotView: "bottle", spotX: 0.50, spotY: 0.22)
            }
            if !flags.contains("r5_strongbox_open") {
                return HintResult(textEN: "Roman years sorted: 1984(4), 1987(7), 1991(1), 1993(3) → units 4713 reversed = 3174! Enter 3174 on the iron strongbox.", textZH: "罗马年份排序：1984(4)、1987(7)、1991(1)、1993(3) → 个位 4713 倒序为 3174！在铁密码箱输入 3174。", spotView: "room", spotX: 0.70, spotY: 0.68)
            }
            if !flags.contains("r5_wrench_taken") {
                return HintResult(textEN: "Take the Iron Spigot Wrench from inside the open strongbox.", textZH: "拾取打开的铁箱里的桶阀铁扳手。", spotView: "strongbox", spotX: 0.44, spotY: 0.30)
            }
            if !flags.contains("r5_barrel_wrench") && !flags.contains("r5_barrel_open") {
                return HintResult(textEN: "Zoom into the giant oak barrel, pick Iron Wrench, and clamp it onto the brass spigot.", textZH: "点橡木大酒桶放大，选中「桶阀铁扳手」卡住底部黄铜龙头。", spotView: "room", spotX: 0.52, spotY: 0.66)
            }
            if !flags.contains("r5_barrel_open") {
                return HintResult(textEN: "Tap the clamped wrench to turn the spigot and swing open the secret barrel hatch!", textZH: "再点一下扳手用力扭动，打开橡木桶正面隐藏圆门！", spotView: "barrel", spotX: 0.51, spotY: 0.74)
            }
            if !flags.contains("r5_key_taken") {
                return HintResult(textEN: "Pick up the forged-iron Cellar Key inside the hollow oak barrel.", textZH: "拾取空心橡木桶里的酒窖铁钥匙。", spotView: "barrel", spotX: 0.50, spotY: 0.57)
            }
            if !flags.contains("r5_door_key_in") {
                return HintResult(textEN: "Zoom into the arched cellar gate on the right, pick Cellar Key, and insert it.", textZH: "点右侧拱石酒窖大门放大，选中「酒窖铁钥匙」插入锁孔。", spotView: "room", spotX: 0.89, spotY: 0.54)
            }
            return HintResult(textEN: "Tap the inserted Cellar Key to turn it and escape into the Tuscan vineyard!", textZH: "再点一次插在锁孔里的钥匙转动开门逃脱！", spotView: "door", spotX: 0.39, spotY: 0.58)

        case .room6:
            if !flags.contains("r6_curtain_open") {
                return HintResult(textEN: "Zoom into the closed burgundy velvet window curtains on the left and pull them open.", textZH: "点左侧丝绒窗帘放大并拉开。", spotView: "room", spotX: 0.16, spotY: 0.40)
            }
            if !flags.contains("r6_punch_taken") {
                return HintResult(textEN: "Grab the Conductor's Ticket Punch on the right sill and read the Alpine Timetable on the left.", textZH: "拾取右侧窗台上的检票钳，并查看左侧时刻表。", spotView: "curtain", spotX: 0.59, spotY: 0.89)
            }
            if !flags.contains("r6_cloche_open") {
                return HintResult(textEN: "Zoom into the silver dining cloche on the white tablecloth and lift it.", textZH: "点白色餐桌上的银质餐盖放大并掀开。", spotView: "room", spotX: 0.27, spotY: 0.68)
            }
            if !flags.contains("r6_barkey_taken") {
                return HintResult(textEN: "Pick up the brass Bar Key resting on the porcelain dinner plate.", textZH: "拾取瓷盘里的黄铜吧台小钥匙。", spotView: "cloche", spotX: 0.55, spotY: 0.65)
            }
            if !flags.contains("r6_suitcase_open") {
                return HintResult(textEN: "Zoom into the vintage leather suitcase on the red velvet banquette and open it.", textZH: "点丝绒卡座上的复古皮箱放大并打开。", spotView: "room", spotX: 0.47, spotY: 0.66)
            }
            if !flags.contains("r6_ticket_taken") {
                return HintResult(textEN: "Take the unpunched First-Class Train Ticket from inside the suitcase.", textZH: "拾取皮箱里的头等车票。", spotView: "suitcase", spotX: 0.50, spotY: 0.61)
            }
            if !flags.contains("r6_ticket_punched") {
                return HintResult(textEN: "Tap 🔍 on 1st Ticket in your toolbox, then pick Ticket Punch in the right rail and tap the ticket!", textZH: "点道具栏「头等车票」右上角 🔍，再选右侧「列车检票钳」直接点击车票打孔！", spotView: nil, spotX: 0.5, spotY: 0.5)
            }
            if !flags.contains("r6_bar_key_in") && !flags.contains("r6_bar_open") {
                return HintResult(textEN: "Zoom into the tall inlaid mahogany bar cabinet, pick Bar Key, and insert it.", textZH: "点高大的红木吧台柜放大，选中「吧台小钥匙」插进锁孔。", spotView: "room", spotX: 0.66, spotY: 0.50)
            }
            if !flags.contains("r6_bar_open") {
                return HintResult(textEN: "Tap the inserted Bar Key again to unlock and open the mahogany bar cabinet.", textZH: "再点一下钥匙转动打开红木吧台柜。", spotView: "bar", spotX: 0.37, spotY: 0.54)
            }
            if !flags.contains("r6_lockbox_open") {
                return HintResult(textEN: "Arrivals: Vienna 20:15, Zurich 23:40, Milan 02:20, Venice 04:10. Return minutes tens-digits = 1241! Enter 1241 on the brass lockbox.", textZH: "各站到达：维也纳20:15、苏黎世23:40、米兰02:20、威尼斯04:10。返程分钟十位为 1241！", spotView: "bar", spotX: 0.50, spotY: 0.74)
            }
            if !flags.contains("r6_ckey_taken") {
                return HintResult(textEN: "Grab the brass Carriage Master Key from the unlocked conductor lockbox.", textZH: "拾取密码盒里弹出的车厢通行钥匙。", spotView: "bar", spotX: 0.50, spotY: 0.68)
            }
            if !flags.contains("r6_door_key_in") {
                return HintResult(textEN: "Zoom into the mahogany corridor door on the right, pick Carriage Key, and insert it.", textZH: "点最右侧车厢走廊门放大，选中「车厢通行钥匙」插入锁孔。", spotView: "room", spotX: 0.85, spotY: 0.52)
            }
            return HintResult(textEN: "Tap the inserted Carriage Key to turn & open the Orient Express corridor door!", textZH: "再点一下钥匙转动打开东方快车走廊门！", spotView: "door", spotX: 0.64, spotY: 0.35)

        case .room7:
            if !flags.contains("r7_bench_open") {
                return HintResult(textEN: "Zoom into the Swiss watchmaker's oak workbench on the left and pull open its drawer.", textZH: "点左侧钟表匠橡木工作台放大并拉开抽屉。", spotView: "room", spotX: 0.15, spotY: 0.72)
            }
            if !flags.contains("r7_tweezers_taken") {
                return HintResult(textEN: "Take the Steel Tweezers on the green felt and read the Drift Log notebook on the left.", textZH: "拾取绿色绒垫上的精密钢镊子，并阅读左侧走时误差日志。", spotView: "bench", spotX: 0.59, spotY: 0.77)
            }
            if !flags.contains("r7_tray_open") {
                return HintResult(textEN: "Zoom into the glass bell-jar on the center-left table and lift the dome.", textZH: "点中左侧桌上的玻璃钟罩放大并揭开。", spotView: "room", spotX: 0.40, spotY: 0.60)
            }
            if !flags.contains("r7_gear_taken") {
                return HintResult(textEN: "Pick Steel Tweezers in your toolbox first, then tap the tiny Brass Escapement Gear to lift it.", textZH: "先在右侧选中「精密钢镊子」，再点击绒垫上的黄铜擒纵齿轮夹取。", spotView: "tray", spotX: 0.61, spotY: 0.64)
            }
            if !flags.contains("r7_clock_open") {
                return HintResult(textEN: "Zoom into the wall pendulum clock and swing open its glass door.", textZH: "点墙上的古董摆钟放大并打开玻璃门。", spotView: "room", spotX: 0.50, spotY: 0.32)
            }
            if !flags.contains("r7_gear_in") {
                return HintResult(textEN: "Pick Brass Gear in your toolbox and seat it into the exposed brass gear movement.", textZH: "选中「黄铜擒纵齿轮」装入表盘右侧裸露的机芯中。", spotView: "clock", spotX: 0.58, spotY: 0.35)
            }
            if !flags.contains("r7_clock_running") {
                return HintResult(textEN: "Tap the gear movement and mount the 3 gears in ascending tooth order: 6T → 8T → 12T.", textZH: "点齿轮机芯，按齿数从小到大依次装入：6T → 8T → 12T。", spotView: "clock", spotX: 0.58, spotY: 0.35)
            }
            if !flags.contains("r7_chestkey_taken") {
                return HintResult(textEN: "Take the Chest Key from the popped-open bottom drawer (and tap the clock face to inspect the mirror dial!).", textZH: "拾取摆钟底部弹出的工具箱钥匙（并点击钟面查看镜像时间）。", spotView: "clock", spotX: 0.58, spotY: 0.86)
            }
            if !flags.contains("r7_chest_key_in") && !flags.contains("r7_chest_open") {
                return HintResult(textEN: "Zoom into the multi-drawer mahogany tool chest, pick Chest Key, and insert it.", textZH: "点红木多屉工具箱放大，选中「工具箱钥匙」插入顶锁孔。", spotView: "room", spotX: 0.62, spotY: 0.66)
            }
            if !flags.contains("r7_chest_open") {
                return HintResult(textEN: "Tap the inserted Chest Key to open the tool chest lid.", textZH: "再点一下钥匙转动掀开工具箱盖。", spotView: "chest", spotX: 0.50, spotY: 0.22)
            }
            if !flags.contains("r7_chrono_open") {
                return HintResult(textEN: "Mirrored dial reads 08:25 → horizontally un-mirrored = 03:35 → minus +18 min fast drift = 03:17! Enter 0317.", textZH: "镜像表盘显示 08:25 → 左右翻转还原为 03:35 → 减去快走的 18 分钟 = 03:17！输入 0317。", spotView: "chest", spotX: 0.50, spotY: 0.16)
            }
            if !flags.contains("r7_akey_taken") {
                return HintResult(textEN: "Take the ornate Swiss Atelier Key from the unlocked chronometer box.", textZH: "拾取天文台密码盒弹出的工坊大门钥匙。", spotView: "chest", spotX: 0.59, spotY: 0.16)
            }
            if !flags.contains("r7_door_key_in") {
                return HintResult(textEN: "Zoom into the oak workshop door on the right, pick Atelier Key, and insert it.", textZH: "点右侧橡木大门放大，选中「工坊大门钥匙」插入锁孔。", spotView: "room", spotX: 0.82, spotY: 0.52)
            }
            return HintResult(textEN: "Tap the inserted Atelier Key to turn & step out into the Swiss Alpine lane!", textZH: "再点一下钥匙转动打开瑞士工坊大门！", spotView: "door", spotX: 0.39, spotY: 0.58)

        case .room8:
            if !flags.contains("r8_easel_open") {
                return HintResult(textEN: "Zoom into the cloth-draped easel in the center and pull off the dropcloth.", textZH: "点中央盖布画架放大，扯下防尘亚麻布。", spotView: "room", spotX: 0.36, spotY: 0.48)
            }
            if !flags.contains("r8_cart_open") {
                return HintResult(textEN: "Zoom into the painter's wooden taboret cart on the left and pull open its drawer.", textZH: "点左侧画家调色推车放大并拉开抽屉。", spotView: "room", spotX: 0.16, spotY: 0.72)
            }
            if !flags.contains("r8_knife_taken") {
                return HintResult(textEN: "Grab the steel Palette Knife inside the cart drawer and read the Pigment Ledger on the left.", textZH: "拾取抽屉里的调色刮刀，并阅读左侧颜料调配手记。", spotView: "cart", spotX: 0.66, spotY: 0.65)
            }
            if !flags.contains("r8_crate_prying") && !flags.contains("r8_crate_open") {
                return HintResult(textEN: "Zoom into the wooden shipping crate on the floor, pick Palette Knife, and wedge its wax seal.", textZH: "点地板上的蜡封木箱放大，选中「调色刮刀」楔入红蜡封口。", spotView: "room", spotX: 0.56, spotY: 0.76)
            }
            if !flags.contains("r8_crate_open") {
                return HintResult(textEN: "Tap the wedged Palette Knife again to pry open the shipping crate.", textZH: "再点一下调色刮刀撬开木箱盖。", spotView: "crate", spotX: 0.50, spotY: 0.55)
            }
            if !flags.contains("r8_turp_taken") {
                return HintResult(textEN: "Pick up the amber bottle of Turpentine solvent inside the open crate.", textZH: "拾取木箱木屑里的琥珀瓶松节油溶剂。", spotView: "crate", spotX: 0.50, spotY: 0.44)
            }
            if !flags.contains("r8_box_solvent") && !flags.contains("r8_box_clean") {
                return HintResult(textEN: "Zoom into the paint-splattered brick wall safe, pick Turpentine, and pour it over the dried white paint.", textZH: "点砖墙上沾满白漆的保险箱放大，选中「松节油溶剂」浇在上面。", spotView: "room", spotX: 0.70, spotY: 0.66)
            }
            if !flags.contains("r8_box_clean") {
                return HintResult(textEN: "Tap the solvent-soaked wall safe again to wipe off all the dried paint!", textZH: "再点一下保险箱把溶解的白油漆擦拭干净！", spotView: "lockbox", spotX: 0.50, spotY: 0.48)
            }
            if !flags.contains("r8_box_unlocked") {
                return HintResult(textEN: "Canvas counts: 3 Red, 4 Blue, 5 Yellow, 2 Black → 🟠3+5=8, 🟢4+5=9, 🟣3+4=7, ⚫5-2=3 → Enter 8973!", textZH: "画布统计：红3、蓝4、黄5、黑2 → 🟠3+5=8、🟢4+5=9、🟣3+4=7、⚫5-2=3 → 输入 8973！", spotView: "lockbox", spotX: 0.50, spotY: 0.48)
            }
            if !flags.contains("r8_lkey_taken") {
                return HintResult(textEN: "Grab the black forged-iron Loft Key from the unlocked brick wall safe.", textZH: "拾取墙上保险箱弹出的阁楼铁钥匙。", spotView: "lockbox", spotX: 0.50, spotY: 0.68)
            }
            if !flags.contains("r8_door_key_in") {
                return HintResult(textEN: "Zoom into the matte-black steel loft door on the right, pick Loft Key, and insert it.", textZH: "点右侧黑钢阁楼大门放大，选中「阁楼铁钥匙」插进锁孔。", spotView: "room", spotX: 0.85, spotY: 0.56)
            }
            return HintResult(textEN: "Tap the inserted Loft Key to swing open the steel door onto Montmartre rooftops!", textZH: "再点一下钥匙转动打开黑钢大门！", spotView: "door", spotX: 0.39, spotY: 0.55)

        case .room9:
            if !flags.contains("r9_trowel_taken") {
                return HintResult(textEN: "Zoom into the wooden potting bench on the left to grab the Garden Trowel and read the 4-Plant Sunlight Riddle.", textZH: "点左侧园艺台放大，拾取黄铜花铲并阅读四植日照逻辑手记。", spotView: "room", spotX: 0.14, spotY: 0.72)
            }
            if !flags.contains("r9_pot_digging") && !flags.contains("r9_pot_open") {
                return HintResult(textEN: "Zoom into the large white orchid ceramic planter, pick Trowel, and plunge it into the soil.", textZH: "点大白兰花陶盆放大，选中「黄铜花铲」插进盆土。", spotView: "room", spotX: 0.38, spotY: 0.68)
            }
            if !flags.contains("r9_pot_open") {
                return HintResult(textEN: "Tap the trowel again to excavate the buried wrought-iron crank!", textZH: "再点一下花铲挖出土里埋着的铁摇柄！", spotView: "pot", spotX: 0.49, spotY: 0.62)
            }
            if !flags.contains("r9_crank_taken") {
                return HintResult(textEN: "Pick up the heavy Vent Crank from the excavated soil hollow.", textZH: "拾取泥土洞里的天窗摇柄。", spotView: "pot", spotX: 0.49, spotY: 0.64)
            }
            if !flags.contains("r9_crank_in") && !flags.contains("r9_vent_open") {
                return HintResult(textEN: "Zoom into the center iron pillar gearbox, pick Vent Crank, and mount it on the square shaft.", textZH: "点中央铁柱齿轮箱放大，选中「天窗摇柄」装上方轴。", spotView: "room", spotX: 0.50, spotY: 0.56)
            }
            if !flags.contains("r9_vent_open") {
                return HintResult(textEN: "Tap the mounted Vent Crank to crank open the glass roof vents & pop the lower hatch!", textZH: "再点一下摇柄摇开天窗，同时弹开下方暗格！", spotView: "vent", spotX: 0.50, spotY: 0.54)
            }
            if !flags.contains("r9_valve_taken") {
                return HintResult(textEN: "Grab the round Copper Valve wheel inside the opened lower pillar hatch.", textZH: "拾取铁柱暗格里的红铜水阀轮。", spotView: "vent", spotX: 0.48, spotY: 0.83)
            }
            if !flags.contains("r9_valve_in") && !flags.contains("r9_fountain_filled") {
                return HintResult(textEN: "Zoom into the dry marble wall fountain, pick Copper Valve, and mount it onto the upper brass stem.", textZH: "点干涸大理石喷泉放大，选中「红铜水阀轮」装上阀杆。", spotView: "room", spotX: 0.62, spotY: 0.66)
            }
            if !flags.contains("r9_fountain_filled") {
                return HintResult(textEN: "Tap the mounted Copper Valve to rotate the 3×3 copper pipes into a continuous path from top-left IN to bottom-right SPOUT!", textZH: "点红铜水阀打开 3×3 管网，旋转水管从左上进水口一路连到右下出水口！", spotView: "fountain", spotX: 0.56, spotY: 0.24)
            }
            if !flags.contains("r9_capsule_open") {
                return HintResult(textEN: "Algebra: Fern=F, Bonsai=2F, Orchid=3F, Cactus=3F+3; sum 9F+3=21 → F=2, B=4, O=6, C=9 → Enter 2469 on the floating capsule!", textZH: "设蕨=F，盆景=2F，兰=3F，仙人掌=3F+3，总和 9F+3=21 → 2、4、6、9 → 胶囊输入 2469！", spotView: "fountain", spotX: 0.53, spotY: 0.70)
            }
            if !flags.contains("r9_gkey_taken") {
                return HintResult(textEN: "Take the Victorian Gate Key from the opened floating brass capsule.", textZH: "拾取黄铜胶囊里弹出的温室铁门钥匙。", spotView: "fountain", spotX: 0.52, spotY: 0.69)
            }
            if !flags.contains("r9_door_key_in") {
                return HintResult(textEN: "Zoom into the wrought-iron double conservatory gates, pick Gate Key, and insert it.", textZH: "点右侧维多利亚锻铁花门放大，选中「温室铁门钥匙」插进锁孔。", spotView: "room", spotX: 0.84, spotY: 0.54)
            }
            return HintResult(textEN: "Tap the inserted Gate Key to swing open the conservatory gates!", textZH: "再点一下钥匙转动推开温室花门！", spotView: "door", spotX: 0.53, spotY: 0.64)

        case .room10:
            if !flags.contains("r10_desk_open") {
                return HintResult(textEN: "Zoom into the Bank Director's marble desk on the left and open its center drawer.", textZH: "点左侧银行行长办公桌放大，拉开中间抽屉。", spotView: "room", spotX: 0.15, spotY: 0.68)
            }
            if !flags.contains("r10_monocle_taken") {
                return HintResult(textEN: "Take the Gold Monocle Loupe on the right and inspect the 4×4 Polybius Matrix on the left.", textZH: "拾取右侧金框放大镜，并查看左侧 4×4 密码矩阵。", spotView: "desk", spotX: 0.64, spotY: 0.69)
            }
            if !flags.contains("r10_loupe_in") {
                return HintResult(textEN: "Zoom into the gold bullion display case, pick Gold Loupe, and hold it over the gold bar.", textZH: "点金条展示柜放大，选中「金框放大镜」对准金条。", spotView: "room", spotX: 0.34, spotY: 0.66)
            }
            if !flags.contains("r10_bullion_read") {
                return HintResult(textEN: "Tap the positioned 10× Loupe to read micro-coordinates B3 · D1 · A4 (Matrix lookup: 7 · 4 · 1).", textZH: "再点一下放大镜读取微雕坐标 B3 · D1 · A4（对照矩阵得 7 · 4 · 1）。", spotView: "bullion", spotX: 0.50, spotY: 0.52)
            }
            if !flags.contains("r10_scale_open") {
                return HintResult(textEN: "Zoom into the brass two-pan balance scale. Balance BOTH pans at 75g: put 7g + 15g on LEFT (53+7+15=75g) and 28g + 47g on RIGHT (75g)!", textZH: "点黄铜天平放大！利用双盘对冲：7g+15g 放左盘（53+7+15=75g），28g+47g 放右盘（75g）！", spotView: "room", spotX: 0.49, spotY: 0.62)
            }
            if !flags.contains("r10_blade_taken") {
                return HintResult(textEN: "Take the Titanium Key Blade from the scale drawer and read the plaque (Digit 4 = 75 − 67 = 8).", textZH: "拾取天平暗格里的钛钢钥匙齿杆，并看左侧铭牌（第 4 位 = 75 − 67 = 8）。", spotView: "scale", spotX: 0.61, spotY: 0.74)
            }
            if !flags.contains("r10_term_open") {
                return HintResult(textEN: "Zoom into the wall security shutter terminal and enter 7418 (B3=7, D1=4, A4=1, Scale=8).", textZH: "点墙上安全卷帘门终端放大，输入 7418。", spotView: "room", spotX: 0.59, spotY: 0.42)
            }
            if !flags.contains("r10_card_taken") || !flags.contains("r10_bow_taken") {
                return HintResult(textEN: "Collect BOTH the Silver Director Card and the Brass Key Grip Bow from the open velvet security alcove!", textZH: "从打开的丝绒安全暗格里拿走「行长门禁卡」和「雕花钥匙握柄」！", spotView: "terminal", spotX: 0.40, spotY: 0.78)
            }
            if !flags.contains("r10_key_forged") {
                return HintResult(textEN: "Tap 🔍 on Key Blade in your toolbox, then pick Key Grip Bow in the right toolbox and tap the blade to forge the Vault Master Key!", textZH: "点道具栏「钛钢钥匙齿杆」右上角 🔍，再选右侧「雕花钥匙握柄」点击齿杆拼装完整金库总钥匙！", spotView: nil, spotX: 0.5, spotY: 0.5)
            }
            if !flags.contains("r10_card_in") {
                return HintResult(textEN: "Zoom into the circular bank vault door, pick Director Card, and scan the glowing top slot!", textZH: "点圆形大金库门放大，选中「行长门禁卡」刷最顶部红灯读卡槽！", spotView: "room", spotX: 0.83, spotY: 0.52)
            }
            if !flags.contains("r10_key_in") {
                return HintResult(textEN: "Pick your forged Vault Key in the right toolbox and insert it into the heavy bottom keyhole!", textZH: "选中拼装好的「金库总钥匙」插进圆形大门最底部的重型锁孔！", spotView: "door", spotX: 0.50, spotY: 0.90)
            }
            if !flags.contains("r10_key_turned") {
                return HintResult(textEN: "Tap the inserted Vault Master Key at the bottom to turn & retract the heavy mechanical bolts!", textZH: "再点一下底部的金库总钥匙转动收回机械锁栓！", spotView: "door", spotX: 0.50, spotY: 0.90)
            }
            return HintResult(textEN: "Both locks are clear! Tap the grand spoked brass wheel in the center of the vault door to swing it open!", textZH: "上下双锁已全部解除！点击大金库门正中央的黄铜转轮推开大门通关！", spotView: "door", spotX: 0.50, spotY: 0.50)

        default:
            return nextHintW7() ?? nextHintW6() ?? nextHintW5() ?? nextHintW4() ?? nextHintW3() ?? nextHintW2() ?? HintResult(textEN: "Explore every fixture closely!", textZH: "仔细观察房间的每一处机关！", spotView: nil, spotX: 0.5, spotY: 0.5)
        }
    }
}
