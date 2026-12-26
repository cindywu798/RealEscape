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

    // Puzzle transient states
    @Published var keypadInput: String = ""
    @Published var keypadError: Bool = false
    @Published var uvBeamOn: Bool = false
    @Published var herbSequence: [String] = []
    @Published var breakerSwitches: [Bool] = [false, false, false, false]
    @Published var scaleWeights: [Bool] = [false, false, false, false]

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
        keypadInput = ""
        keypadError = false
        uvBeamOn = false
        herbSequence = []
        breakerSwitches = [false, false, false, false]
        scaleWeights = [false, false, false, false]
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
        } else {
            overlay = .inspectItem(id)
        }
    }

    private func markRoomEscaped() {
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
        default: return L(currentRoom.titleEN, currentRoom.titleZH)
        }
    }

    // MARK: - Current Photo Asset Name (100% Wide-Shot Consistency + Vanishing Items + 2-Step States)
    var currentPhotoName: String {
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
        }
    }

    // MARK: - Invisible Pixel-Verified Hit Zones
    private func hz(_ act: String, _ l: CGFloat, _ t: CGFloat, _ w: CGFloat, _ h: CGFloat) -> HitZone {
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

        default:
            break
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
            default: break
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

    func toggleScaleWeight(_ idx: Int) {
        scaleWeights[idx].toggle()
        SoundManager.shared.playBrassClick(); HapticsManager.shared.brassTap()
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
        }
    }
}
