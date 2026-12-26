import SwiftUI

// MARK: - Wave 2 (Rooms 11–18) Hardcore Photorealistic Escape Engine
extension RealEscapeStore {

    func resetWave2State() {
        r11SelectedCorner = 0
        r12RibbonSeq = []
        r12Mirrors = [-30, 15, 30]
        r13StripOrder = [2, 0, 3, 1]
        r13StripFlipped = [false, true, false, true]
        r14BusSwitches = [0, 0, 0, 0, 0, 0]
        r15LetterDials = [0, 0, 0, 0]
        r16HourglassA = 0
        r16HourglassB = 0
        r16Elapsed = 0
        r16Azimuths = [0, 0, 0]
        r17Valves = [0, 0, 0]
        r17SonarChannel = 0
        r17ProbeX = 5
        r17ProbeY = 5
        r18BellSeq = []
    }

    func wave2IntroNarration() {
        switch currentRoom {
        case .room11:
            say("Kyoto Zen Tea Room — slide the shoji shutter, boil the iron kettle, and solve the 9×9 Go atari captures.", "京都禅意茶室——推开障子木窗、拨炭煮沸铁壶，破解 9×9 围棋提子密码。")
        case .room12:
            say("Venice Opera Dressing Room — untangle the silk corset, align the 3-wing vanity mirrors, and decode the aria intervals.", "威尼斯歌剧院化妆间——解开束身衣丝带结、校准三折镜光路，并破译乐谱音程密码。")
        case .room13:
            say("1950s Cinema Projection Booth — splice the snapped 35mm film reel by Keykode & soundtrack, then compute slate runtimes.", "1950年代电影放映室——按光学声轨与边码剪接修复 35mm 胶片，推算放映秒数密码。")
        case .room14:
            say("Alpine Cable-Car Control Room — balance the 220V/110V dual-bus switchboard, decode the Morse beacon, and thaw the hatch.", "阿尔卑斯缆车控制室——配平 220V/110V 双母线配电屏、破译雪峰摩斯灯塔并吹化冰封门锁。")
        case .room15:
            say("Victorian Letterpress Printshop — spot the upside-down mirrored lead sorts, ink the Albion press, and compute the 36 PT proof.", "维多利亚活字印刷坊——辨认水平镜像中的倒置铅字、滚墨打样并换算 36 PT 排版字号。")
        case .room16:
            say("Sahara Cartographer's Tent — measure exactly 9 minutes on dual hourglasses, decode Egyptian numerals, and adjust for magnetic declination.", "撒哈拉测绘师帐篷——用 7 分与 4 分沙漏精准计时 9 分钟，破译古埃及数字并修正磁偏角。")
        case .room17:
            say("Deep-Sea Bathysphere Pod — solve the coupled 3-valve pressure system, trilaterate dual sonar beacons, and assemble the hatch wheel.", "深海潜水球声呐舱——解开三联耦合压力阀、通过三圆交汇定位双声呐信标并装配舱门手轮。")
        case .room18:
            say("Gothic Cathedral Bell Tower — open the stained-glass louvre, compute modular sundial angles, and ring the 5 bronze bells by diameter.", "哥特教堂钟楼——摇开玫瑰花窗防风百叶、推算五角日晷模运算，按铜钟口径音高拉响钟绳。")
        default:
            break
        }
    }

    func selectWave2Combine(_ id: String) -> Bool {
        // Room 13: Holding Splice Kit and tapping Snapped Reel opens 35mm Film Splicer
        if selectedItem == "spliceKit" && id == "tornReel" && overlay != .inspectFilmReel {
            overlay = .inspectFilmReel
            SoundManager.shared.playBrassClick()
            say("Inspecting Snapped 35mm Reel — align all optical stripes LEFT in ascending Keykode order, then splice!", "放大断裂 35mm 胶片——将光学声轨全部翻至左侧并按边码递增排序后粘接！")
            return true
        }
        // Room 15: Holding Black Ink Tin and tapping Dry Brayer opens Brayer Inking bench
        if selectedItem == "inkTin" && id == "dryBrayer" && overlay != .inspectBrayer {
            overlay = .inspectBrayer
            SoundManager.shared.playBrassClick()
            say("Inspecting Dry Brayer — tap the rubber roller with Black Ink Tin to coat it!", "放大干橡胶滚筒——直接点击滚筒蘸满黑色印刷油墨！")
            return true
        }
        // Room 17: Holding Steel Shear Pin and tapping Cast-Iron Hatch Wheel opens Wheel Assembly
        if selectedItem == "shearPin" && id == "hatchWheel" && overlay != .inspectHatchWheel {
            overlay = .inspectHatchWheel
            SoundManager.shared.playBrassClick()
            say("Inspecting Hatch Wheel — tap the splined center hub with Shear Pin to lock it!", "放大铸铁手轮——直接点击中心花键轴孔插入剪切销锁死！")
            return true
        }
        return false
    }

    func inspectWave2Item(_ id: String) -> Bool {
        if id == "tornReel" {
            overlay = .inspectFilmReel
            return true
        }
        if id == "dryBrayer" {
            overlay = .inspectBrayer
            return true
        }
        if id == "hatchWheel" {
            overlay = .inspectHatchWheel
            return true
        }
        return false
    }

    // MARK: - Wave 2 View Titles
    var currentViewTitleW2: String? {
        switch (currentRoom, view) {
        case (.room11, "alcove"): return L("Tokonoma Alcove Shelf", "床之间挂轴壁龛")
        case (.room11, "shoji"): return L("Kumiko Shoji & Amado Shutter", "组子障子窗与防风木门")
        case (.room11, "hearth"): return L("Sunken Ro Charcoal Hearth", "桧木地炉与铁壶")
        case (.room11, "goban"): return L("Kaya 9×9 Go Table", "榧木 9×9 围棋盘")
        case (.room11, "door"): return L("Cedar Fusuma Exit Door", "铁栓杉木推拉大门")

        case (.room12, "costume"): return L("Corset Mannequin & Aria Stand", "束身衣人台与歌剧乐谱架")
        case (.room12, "vanity"): return L("3-Wing Baroque Vanity Mirror", "三折巴洛克水晶梳妆镜")
        case (.room12, "mask"): return L("Gilded Venetian Wall Mask", "威尼斯镀金面具暗格")
        case (.room12, "door"): return L("Gilded Backstage Opera Door", "歌剧院镀金后台大门")

        case (.room13, "bench"): return L("35mm Rewind & Splicer Bench", "35mm 倒片与接片台")
        case (.room13, "projector"): return L("Simplex Carbon-Arc Projector", "Simplex 碳弧电影放映机")
        case (.room13, "porthole"): return L("Cinema Projection Porthole", "玻璃放映观察窗")
        case (.room13, "door"): return L("Fireproof Steel Booth Door", "放映室防火钢门")

        case (.room14, "gear"): return L("Utility Rack & Steel Locker", "工具挂架与应急钢柜")
        case (.room14, "panel"): return L("Dual-Bus Analog Switchboard", "双母线电压配电屏")
        case (.room14, "window"): return L("Alpine Panorama & Ridge Pylon", "雪峰全景窗与信号塔")
        case (.room14, "door"): return L("Ice-Sealed Station Hatch", "冰封雪山缆车站舱门")

        case (.room15, "bench"): return L("Imposing Stone & Ink Slab", "大理石铅字拼版台与墨板")
        case (.room15, "typecase"): return L("California Job Typecase", "加州活字木柜")
        case (.room15, "press"): return L("Cast-Iron Albion Proof Press", "铸铁阿尔比恩打样机")
        case (.room15, "door"): return L("Fleet Street Carriage Door", "舰队街包铁木大门")

        case (.room16, "table"): return L("Surveyor's Field Table", "测绘师双沙漏与石碑拓片台")
        case (.room16, "trunk"): return L("Expedition Leather Trunk", "探险皮质科考箱")
        case (.room16, "compass"): return L("Brass Azimuth Compass Tripod", "黄铜方位罗盘三脚架")
        case (.room16, "door"): return L("Oasis Pavilion Timber Door", "绿洲石屋铁栓木门")

        case (.room17, "manifold"): return L("3-Tank Ballast Pressure Manifold", "三罐压载耦合压力阀组")
        case (.room17, "sonar"): return L("Emerald CRT Polar Sonar Scope", "深海荧光极坐标声呐屏")
        case (.room17, "console"): return L("Chart Desk & Bolted Locker", "海图工作台与螺栓工具柜")
        case (.room17, "hatch"): return L("Hydraulic Pressure Hatch", "圆形水密液压舱门")

        case (.room18, "shutter"): return L("Rose Window & Louvre Gearbox", "彩绘玫瑰花窗与百叶齿轮箱")
        case (.room18, "sundial"): return L("Pentagonal Floor Sundial", "地面石刻五角日晷盘")
        case (.room18, "ropes"): return L("Five-Bell Belfry Carillon", "钟楼五口铜钟拉绳阵")
        case (.room18, "trapdoor"): return L("Counterweight Oak Trapdoor", "滑轮配重橡木活板门")
        default: return nil
        }
    }

    // MARK: - Wave 2 Photo Assets (100% Wide-Shot Consistency)
    var currentPhotoNameW2: String? {
        switch currentRoom {
        case .room11:
            switch view {
            case "room": return flags.contains("r11_shoji_open") ? "r11_room_changed" : "r11_room_main"
            case "alcove": return "r11_alcove_open"
            case "shoji": return flags.contains("r11_shoji_open") ? "r11_shoji_open" : "r11_shoji_closed"
            case "hearth": return flags.contains("r11_hearth_steam") ? "r11_hearth_steam" : "r11_hearth_idle"
            case "goban": return "r11_goban_idle"
            case "door": return flags.contains("r11_door_open") ? "r11_door_open" : "r11_door_closed"
            default: return "r11_room_main"
            }

        case .room12:
            switch view {
            case "room": return flags.contains("r12_mirrors_aligned") ? "r12_room_changed" : "r12_room_main"
            case "costume": return "r12_costume_corner"
            case "vanity": return flags.contains("r12_mirrors_aligned") ? "r12_vanity_aligned" : "r12_vanity_idle"
            case "mask": return flags.contains("r12_mirrors_aligned") ? "r12_mask_open" : "r12_mask_closed"
            case "door": return flags.contains("r12_door_open") ? "r12_door_open" : "r12_door_closed"
            default: return "r12_room_main"
            }

        case .room13:
            switch view {
            case "room": return flags.contains("r13_proj_running") ? "r13_room_changed" : "r13_room_main"
            case "bench": return "r13_splicer_bench"
            case "projector": return flags.contains("r13_proj_running") ? "r13_projector_running" : "r13_projector_idle"
            case "porthole": return flags.contains("r13_proj_running") ? "r13_porthole_lit" : "r13_porthole_dark"
            case "door": return flags.contains("r13_door_open") ? "r13_door_open" : "r13_door_closed"
            default: return "r13_room_main"
            }

        case .room14:
            switch view {
            case "room": return flags.contains("r14_power_on") ? "r14_room_lit" : "r14_room_dark"
            case "gear": return "r14_gear_wall"
            case "panel": return flags.contains("r14_power_on") ? "r14_panel_powered" : "r14_panel_dark"
            case "window": return flags.contains("r14_power_on") ? "r14_window_lit" : "r14_window_dark"
            case "door":
                if flags.contains("r14_door_open") { return "r14_door_open" }
                if flags.contains("r14_door_thawed") { return "r14_door_thawed" }
                return "r14_door_closed"
            default: return "r14_room_dark"
            }

        case .room15:
            switch view {
            case "room": return flags.contains("r15_press_pulled") ? "r15_room_changed" : "r15_room_main"
            case "bench": return "r15_bench_idle"
            case "typecase": return flags.contains("r15_typecase_open") ? "r15_typecase_open" : "r15_typecase_closed"
            case "press": return flags.contains("r15_press_pulled") ? "r15_press_pulled" : "r15_press_idle"
            case "door": return flags.contains("r15_door_open") ? "r15_door_open" : "r15_door_closed"
            default: return "r15_room_main"
            }

        case .room16:
            switch view {
            case "room": return flags.contains("r16_hourglass_solved") ? "r16_room_changed" : "r16_room_main"
            case "table": return "r16_field_table"
            case "trunk": return flags.contains("r16_hourglass_solved") ? "r16_trunk_open" : "r16_trunk_closed"
            case "compass": return flags.contains("r16_hourglass_solved") ? "r16_compass_sunlit" : "r16_compass_idle"
            case "door": return flags.contains("r16_door_open") ? "r16_door_open" : "r16_door_closed"
            default: return "r16_room_main"
            }

        case .room17:
            switch view {
            case "room": return flags.contains("r17_pressure_ok") ? "r17_room_safe" : "r17_room_alarm"
            case "manifold": return flags.contains("r17_pressure_ok") ? "r17_manifold_safe" : "r17_manifold_alarm"
            case "sonar": return flags.contains("r17_pressure_ok") ? "r17_sonar_live" : "r17_sonar_dark"
            case "console": return flags.contains("r17_pressure_ok") ? "r17_console_idle" : "r17_console_alarm"
            case "hatch": return flags.contains("r17_hatch_open") ? "r17_hatch_open" : "r17_hatch_closed"
            default: return "r17_room_alarm"
            }

        case .room18:
            switch view {
            case "room": return flags.contains("r18_shutter_open") ? "r18_room_changed" : "r18_room_main"
            case "shutter": return flags.contains("r18_shutter_open") ? "r18_shutter_wall" : "r18_shutter_closed"
            case "sundial": return flags.contains("r18_shutter_open") ? "r18_sundial_sunlit" : "r18_sundial_idle"
            case "ropes": return "r18_ropes_idle"
            case "trapdoor": return flags.contains("r18_trapdoor_open") ? "r18_trapdoor_open" : "r18_trapdoor_closed"
            default: return "r18_room_main"
            }

        default: return nil
        }
    }

    // MARK: - Wave 2 Transparent PNG Prop Overlays
    var currentScenePropsW2: [ScenePropOverlay] {
        var props: [ScenePropOverlay] = []
        switch (currentRoom, view) {
        // === ROOM 11: Kyoto Zen Tea Room ===
        case (.room11, "alcove"):
            if !flags.contains("r11_tongs_taken") {
                props.append(ScenePropOverlay(id: "r11_tongs", assetName: "prop_hibashi_tongs", x: 0.52, y: 0.83, width: 0.16, height: 0.20, rotation: 58))
            }
        case (.room11, "hearth"):
            if flags.contains("r11_tongs_in") && !flags.contains("r11_hearth_steam") {
                props.append(ScenePropOverlay(id: "r11_tongs_in", assetName: "prop_hibashi_tongs", x: 0.50, y: 0.74, width: 0.16, height: 0.22, rotation: -22, isInsertedLock: true, turnDegrees: 42))
            }
        case (.room11, "goban"):
            if flags.contains("r11_goban_open") && !flags.contains("r11_key_taken") {
                props.append(ScenePropOverlay(id: "r11_fkey", assetName: "prop_fusuma_key", x: 0.62, y: 0.62, width: 0.13, height: 0.16, rotation: 72))
            }
        case (.room11, "door"):
            if flags.contains("r11_door_key_in") && !flags.contains("r11_door_open") {
                props.append(ScenePropOverlay(id: "r11_dkey_in", assetName: "prop_fusuma_key", x: 0.155, y: 0.48, width: 0.10, height: 0.16, rotation: 0, isInsertedLock: true, turnDegrees: 90))
            }

        // === ROOM 12: Venice Opera Dressing Room ===
        case (.room12, "costume"):
            if flags.contains("r12_corset_open") && !flags.contains("r12_wrench_taken") {
                props.append(ScenePropOverlay(id: "r12_wr", assetName: "prop_mirror_wrench", x: 0.25, y: 0.56, width: 0.14, height: 0.18, rotation: -24))
            }
        case (.room12, "vanity"):
            if flags.contains("r12_wrench_in") && !flags.contains("r12_vanity_freed") {
                props.append(ScenePropOverlay(id: "r12_wr_in", assetName: "prop_mirror_wrench", x: 0.35, y: 0.44, width: 0.14, height: 0.19, rotation: 25, isInsertedLock: true, turnDegrees: 90))
            }
        case (.room12, "mask"):
            if flags.contains("r12_mask_unlocked") && !flags.contains("r12_key_taken") {
                props.append(ScenePropOverlay(id: "r12_skey", assetName: "prop_stage_key", x: 0.65, y: 0.56, width: 0.12, height: 0.16, rotation: 76))
            }
        case (.room12, "door"):
            if flags.contains("r12_door_key_in") && !flags.contains("r12_door_open") {
                props.append(ScenePropOverlay(id: "r12_dkey_in", assetName: "prop_stage_key", x: 0.40, y: 0.55, width: 0.10, height: 0.16, rotation: 0, isInsertedLock: true, turnDegrees: 90))
            }

        // === ROOM 13: 1950s Cinema Projection Booth ===
        case (.room13, "bench"):
            if !flags.contains("r13_reel_taken") {
                props.append(ScenePropOverlay(id: "r13_treel", assetName: "prop_torn_reel", x: 0.27, y: 0.57, width: 0.18, height: 0.22, rotation: -12))
            }
            if !flags.contains("r13_kit_taken") {
                props.append(ScenePropOverlay(id: "r13_skit", assetName: "prop_splice_kit", x: 0.74, y: 0.62, width: 0.16, height: 0.20, rotation: 8))
            }
        case (.room13, "projector"):
            if flags.contains("r13_reel_in") {
                props.append(ScenePropOverlay(id: "r13_reel_in", assetName: "prop_repaired_reel", x: 0.47, y: 0.16, width: 0.15, height: 0.22, rotation: 0, isInsertedLock: !flags.contains("r13_proj_running"), turnDegrees: 180))
            }
            if flags.contains("r13_proj_running") && !flags.contains("r13_key_taken") {
                props.append(ScenePropOverlay(id: "r13_bkey", assetName: "prop_silver_key", x: 0.52, y: 0.78, width: 0.11, height: 0.15, rotation: 78))
            }
        case (.room13, "door"):
            if flags.contains("r13_door_key_in") && !flags.contains("r13_door_open") {
                props.append(ScenePropOverlay(id: "r13_dkey_in", assetName: "prop_silver_key", x: 0.68, y: 0.72, width: 0.09, height: 0.14, rotation: 0, isInsertedLock: true, turnDegrees: 90))
            }

        // === ROOM 14: Alpine Cable-Car Control Room ===
        case (.room14, "gear"):
            if !flags.contains("r14_heatgun_taken") {
                props.append(ScenePropOverlay(id: "r14_hgun", assetName: "prop_heat_gun", x: 0.26, y: 0.38, width: 0.17, height: 0.22, rotation: 14))
            }
            if flags.contains("r14_locker_open") && !flags.contains("r14_key_taken") {
                props.append(ScenePropOverlay(id: "r14_skey", assetName: "prop_padlock_key", x: 0.70, y: 0.56, width: 0.11, height: 0.14, rotation: 74))
            }
        case (.room14, "door"):
            if flags.contains("r14_heatgun_in") && !flags.contains("r14_door_thawed") {
                props.append(ScenePropOverlay(id: "r14_hgun_in", assetName: "prop_heat_gun", x: 0.62, y: 0.56, width: 0.19, height: 0.23, rotation: -18, isInsertedLock: true, turnDegrees: -20))
            }
            if flags.contains("r14_door_key_in") && !flags.contains("r14_door_open") {
                props.append(ScenePropOverlay(id: "r14_dkey_in", assetName: "prop_padlock_key", x: 0.49, y: 0.58, width: 0.10, height: 0.16, rotation: 0, isInsertedLock: true, turnDegrees: 90))
            }

        // === ROOM 15: Victorian Letterpress Printshop ===
        case (.room15, "bench"):
            if !flags.contains("r15_ink_taken") {
                props.append(ScenePropOverlay(id: "r15_ink", assetName: "prop_ink_tin", x: 0.74, y: 0.49, width: 0.15, height: 0.20, rotation: 0))
            }
        case (.room15, "typecase"):
            if flags.contains("r15_typecase_open") && !flags.contains("r15_brayer_taken") {
                props.append(ScenePropOverlay(id: "r15_bray", assetName: "prop_dry_brayer", x: 0.50, y: 0.54, width: 0.17, height: 0.20, rotation: -22))
            }
        case (.room15, "press"):
            if flags.contains("r15_press_inked") && !flags.contains("r15_press_pulled") {
                props.append(ScenePropOverlay(id: "r15_bray_in", assetName: "prop_inked_brayer", x: 0.53, y: 0.74, width: 0.16, height: 0.19, rotation: -14, isInsertedLock: true, turnDegrees: 38))
            }
            if flags.contains("r15_press_pulled") && !flags.contains("r15_key_taken") {
                props.append(ScenePropOverlay(id: "r15_skey", assetName: "prop_loft_key", x: 0.53, y: 0.76, width: 0.13, height: 0.16, rotation: 78))
            }
        case (.room15, "door"):
            if flags.contains("r15_door_key_in") && !flags.contains("r15_door_open") {
                props.append(ScenePropOverlay(id: "r15_dkey_in", assetName: "prop_loft_key", x: 0.65, y: 0.62, width: 0.09, height: 0.15, rotation: 0, isInsertedLock: true, turnDegrees: 90))
            }

        // === ROOM 16: Sahara Cartographer's Tent ===
        case (.room16, "trunk"):
            if flags.contains("r16_hourglass_solved") && !flags.contains("r16_needle_taken") {
                props.append(ScenePropOverlay(id: "r16_ndl", assetName: "prop_compass_needle", x: 0.52, y: 0.56, width: 0.16, height: 0.18, rotation: -28))
            }
        case (.room16, "compass"):
            if flags.contains("r16_needle_in") {
                props.append(ScenePropOverlay(id: "r16_ndl_in", assetName: "prop_compass_needle", x: 0.49, y: 0.34, width: 0.13, height: 0.15, rotation: 13, isInsertedLock: !flags.contains("r16_compass_open"), turnDegrees: 45))
            }
            if flags.contains("r16_compass_open") && !flags.contains("r16_key_taken") {
                props.append(ScenePropOverlay(id: "r16_ckey", assetName: "prop_chest_key", x: 0.57, y: 0.74, width: 0.12, height: 0.15, rotation: 74))
            }
        case (.room16, "door"):
            if flags.contains("r16_door_key_in") && !flags.contains("r16_door_open") {
                props.append(ScenePropOverlay(id: "r16_dkey_in", assetName: "prop_chest_key", x: 0.65, y: 0.59, width: 0.09, height: 0.15, rotation: 0, isInsertedLock: true, turnDegrees: 90))
            }

        // === ROOM 17: Deep-Sea Bathysphere Pod ===
        case (.room17, "console"):
            if !flags.contains("r17_pin_taken") {
                props.append(ScenePropOverlay(id: "r17_pin", assetName: "prop_shear_pin", x: 0.26, y: 0.56, width: 0.14, height: 0.16, rotation: 34))
            }
            if flags.contains("r17_locker_open") && !flags.contains("r17_wheel_taken") {
                props.append(ScenePropOverlay(id: "r17_whl", assetName: "prop_hatch_wheel", x: 0.68, y: 0.56, width: 0.16, height: 0.20, rotation: 0))
            }
        case (.room17, "hatch"):
            if flags.contains("r17_wheel_in") && !flags.contains("r17_hatch_open") {
                props.append(ScenePropOverlay(id: "r17_whl_in", assetName: "prop_assembled_wheel", x: 0.50, y: 0.50, width: 0.22, height: 0.30, rotation: 0, isInsertedLock: true, turnDegrees: -180))
            }

        // === ROOM 18: Gothic Cathedral Bell Tower ===
        case (.room18, "shutter"):
            if !flags.contains("r18_crank_taken") {
                props.append(ScenePropOverlay(id: "r18_crk", assetName: "prop_vent_crank", x: 0.26, y: 0.74, width: 0.15, height: 0.19, rotation: -24))
            }
            if flags.contains("r18_crank_in") {
                props.append(ScenePropOverlay(id: "r18_crk_in", assetName: "prop_vent_crank", x: 0.50, y: 0.65, width: 0.14, height: 0.19, rotation: 0, isInsertedLock: !flags.contains("r18_shutter_open"), turnDegrees: 180))
            }
        case (.room18, "ropes"):
            if flags.contains("r18_bells_solved") && !flags.contains("r18_weight_taken") {
                props.append(ScenePropOverlay(id: "r18_wgt", assetName: "prop_counterweight", x: 0.50, y: 0.78, width: 0.13, height: 0.19, rotation: 0))
            }
        case (.room18, "trapdoor"):
            if flags.contains("r18_weight_in") && !flags.contains("r18_trapdoor_open") {
                props.append(ScenePropOverlay(id: "r18_wgt_in", assetName: "prop_counterweight", x: 0.50, y: 0.54, width: 0.14, height: 0.20, rotation: 0, isInsertedLock: true, turnDegrees: 24))
            }

        default:
            break
        }
        return props
    }

    // MARK: - Wave 2 Invisible Pixel-Verified Hit Zones
    var currentHitZonesW2: [HitZone]? {
        switch currentRoom {
        case .room11:
            switch view {
            case "room":
                return [
                    hz("zoom:alcove", 2, 11, 35, 65),
                    hz("zoom:shoji", 40, 18, 22, 39),
                    hz("zoom:hearth", 28, 70, 26, 29),
                    hz("zoom:goban", 54, 64, 24, 25),
                    hz("zoom:door", 80, 8, 20, 76)
                ]
            case "alcove":
                if !flags.contains("r11_tongs_taken") { return [hz("r11_takeTongs", 34, 70, 36, 24)] }
                return []
            case "shoji":
                if !flags.contains("r11_shoji_open") { return [hz("r11_openShoji", 16, 12, 68, 72)] }
                return [hz("r11_readShadows", 20, 8, 60, 76)]
            case "hearth":
                if !flags.contains("r11_tongs_in") && !flags.contains("r11_hearth_steam") { return [hz("r11_placeTongs", 30, 56, 40, 34)] }
                if flags.contains("r11_tongs_in") && !flags.contains("r11_hearth_steam") { return [hz("r11_rakeCoals", 30, 56, 40, 34)] }
                return [hz("r11_readScroll", 32, 0, 36, 36)]
            case "goban":
                var arr = [hz("r11_inspectGoban", 8, 4, 84, 44)]
                if !flags.contains("r11_goban_open") {
                    arr.append(hz("r11_openGobanLock", 48, 50, 28, 26))
                } else if !flags.contains("r11_key_taken") {
                    arr.append(hz("r11_takeFusumaKey", 50, 50, 26, 26))
                }
                return arr
            case "door":
                if !flags.contains("r11_door_key_in") && !flags.contains("r11_door_open") { return [hz("r11_insertFusumaKey", 8, 36, 18, 28)] }
                if flags.contains("r11_door_key_in") && !flags.contains("r11_door_open") { return [hz("r11_turnFusumaKey", 8, 36, 18, 28)] }
                return [hz("finishEscape", 20, 8, 50, 86)]
            default: return []
            }

        case .room12:
            switch view {
            case "room":
                return [
                    hz("zoom:costume", 1, 34, 26, 62),
                    hz("zoom:vanity", 30, 32, 28, 60),
                    hz("zoom:mask", 60, 26, 12, 22),
                    hz("zoom:door", 73, 14, 25, 82)
                ]
            case "costume":
                var arr: [HitZone] = []
                if !flags.contains("r12_corset_open") {
                    arr.append(hz("r12_openCorset", 10, 14, 38, 74))
                } else if !flags.contains("r12_wrench_taken") {
                    arr.append(hz("r12_takeWrench", 16, 44, 24, 28))
                }
                arr.append(hz("r12_readScore", 54, 18, 38, 72))
                return arr
            case "vanity":
                if !flags.contains("r12_wrench_in") && !flags.contains("r12_vanity_freed") { return [hz("r12_clampWrench", 26, 22, 48, 56)] }
                if flags.contains("r12_wrench_in") && !flags.contains("r12_vanity_freed") { return [hz("r12_freeHinges", 26, 22, 48, 56)] }
                return [hz("r12_openMirrors", 18, 12, 64, 72)]
            case "mask":
                if !flags.contains("r12_mirrors_aligned") { return [hz("r12_tapSealedMask", 16, 12, 66, 74)] }
                var arr = [hz("r12_readMaskRuler", 15, 12, 32, 74)]
                if !flags.contains("r12_mask_unlocked") {
                    arr.append(hz("r12_openMaskLock", 52, 20, 28, 56))
                } else if !flags.contains("r12_key_taken") {
                    arr.append(hz("r12_takeStageKey", 54, 42, 24, 28))
                }
                return arr
            case "door":
                if !flags.contains("r12_door_key_in") && !flags.contains("r12_door_open") { return [hz("r12_insertStageKey", 32, 42, 18, 28)] }
                if flags.contains("r12_door_key_in") && !flags.contains("r12_door_open") { return [hz("r12_turnStageKey", 32, 42, 18, 28)] }
                return [hz("finishEscape", 30, 8, 40, 86)]
            default: return []
            }

        case .room13:
            switch view {
            case "room":
                return [
                    hz("zoom:bench", 1, 52, 30, 46),
                    hz("zoom:projector", 31, 20, 25, 76),
                    hz("zoom:porthole", 57, 26, 15, 36),
                    hz("zoom:door", 75, 14, 24, 82)
                ]
            case "bench":
                var arr: [HitZone] = []
                if !flags.contains("r13_reel_taken") { arr.append(hz("r13_takeReel", 12, 40, 32, 36)) }
                if !flags.contains("r13_kit_taken") { arr.append(hz("r13_takeKit", 56, 44, 34, 38)) }
                return arr
            case "projector":
                var arr: [HitZone] = []
                if !flags.contains("r13_reel_in") {
                    arr.append(hz("r13_mountReel", 32, 2, 34, 42))
                } else if !flags.contains("r13_proj_running") {
                    arr.append(hz("r13_igniteArc", 32, 2, 34, 42))
                } else if !flags.contains("r13_key_taken") {
                    arr.append(hz("r13_takeBoothKey", 42, 66, 22, 24))
                }
                return arr
            case "porthole":
                if !flags.contains("r13_proj_running") { return [hz("r13_tapDarkScreen", 40, 26, 36, 44)] }
                return [hz("r13_readSlates", 44, 28, 30, 38)]
            case "door":
                if flags.contains("r13_door_open") { return [hz("finishEscape", 26, 8, 48, 86)] }
                if !flags.contains("r13_guard_open") { return [hz("r13_openGuard", 50, 46, 24, 18)] }
                if !flags.contains("r13_door_key_in") { return [hz("r13_insertBoothKey", 60, 62, 18, 24)] }
                return [hz("r13_turnBoothKey", 60, 62, 18, 24)]
            default: return []
            }

        case .room14:
            switch view {
            case "room":
                return [
                    hz("zoom:gear", 1, 24, 29, 44),
                    hz("zoom:panel", 30, 32, 18, 56),
                    hz("zoom:window", 49, 16, 32, 62),
                    hz("zoom:door", 82, 10, 18, 86)
                ]
            case "gear":
                var arr: [HitZone] = []
                if !flags.contains("r14_heatgun_taken") { arr.append(hz("r14_takeHeatGun", 12, 22, 30, 32)) }
                if !flags.contains("r14_locker_open") {
                    arr.append(hz("r14_openLocker", 56, 16, 36, 70))
                } else if !flags.contains("r14_key_taken") {
                    arr.append(hz("r14_takeStationKey", 60, 44, 22, 24))
                }
                return arr
            case "panel":
                return [hz("r14_openDualBus", 12, 10, 76, 82)]
            case "window":
                if !flags.contains("r14_power_on") { return [hz("r14_tapDeadWindow", 20, 14, 66, 70)] }
                return [hz("r14_openMorseWindow", 20, 14, 66, 70)]
            case "door":
                if flags.contains("r14_door_open") { return [hz("finishEscape", 26, 12, 48, 78)] }
                if !flags.contains("r14_power_on") { return [hz("r14_tapDeadDoor", 32, 20, 64, 62)] }
                if !flags.contains("r14_heatgun_in") && !flags.contains("r14_door_thawed") { return [hz("r14_plugHeatGun", 34, 20, 62, 62)] }
                if flags.contains("r14_heatgun_in") && !flags.contains("r14_door_thawed") { return [hz("r14_thawIce", 34, 20, 62, 62)] }
                if !flags.contains("r14_door_key_in") { return [hz("r14_insertStationKey", 38, 32, 24, 42)] }
                return [hz("r14_turnStationKey", 38, 32, 24, 42)]
            default: return []
            }

        case .room15:
            switch view {
            case "room":
                return [
                    hz("zoom:bench", 0, 54, 34, 44),
                    hz("zoom:typecase", 34, 34, 17, 52),
                    hz("zoom:press", 51, 24, 26, 68),
                    hz("zoom:door", 79, 20, 20, 66)
                ]
            case "bench":
                var arr = [hz("r15_inspectLeadType", 4, 8, 44, 82)]
                if !flags.contains("r15_ink_taken") { arr.append(hz("r15_takeInk", 56, 26, 36, 48)) }
                return arr
            case "typecase":
                if !flags.contains("r15_typecase_open") { return [hz("r15_openLetterLock", 18, 12, 64, 74)] }
                if !flags.contains("r15_brayer_taken") { return [hz("r15_takeBrayer", 34, 36, 32, 36)] }
                return []
            case "press":
                if !flags.contains("r15_press_inked") && !flags.contains("r15_press_pulled") { return [hz("r15_inkPlate", 32, 60, 42, 28)] }
                if flags.contains("r15_press_inked") && !flags.contains("r15_press_pulled") { return [hz("r15_pullPress", 24, 38, 52, 48)] }
                var arr = [hz("r15_inspectProof", 54, 12, 34, 48)]
                if !flags.contains("r15_key_taken") { arr.append(hz("r15_takeShopKey", 40, 64, 26, 24)) }
                return arr
            case "door":
                if flags.contains("r15_door_open") { return [hz("finishEscape", 34, 6, 34, 88)] }
                if !flags.contains("r15_shield_open") { return [hz("r15_openDoorShield", 54, 36, 22, 18)] }
                if !flags.contains("r15_door_key_in") { return [hz("r15_insertShopKey", 54, 52, 22, 24)] }
                return [hz("r15_turnShopKey", 54, 52, 22, 24)]
            default: return []
            }

        case .room16:
            switch view {
            case "room":
                return [
                    hz("zoom:table", 2, 50, 29, 48),
                    hz("zoom:trunk", 33, 62, 21, 26),
                    hz("zoom:compass", 55, 36, 19, 60),
                    hz("zoom:door", 75, 24, 23, 56)
                ]
            case "table":
                return [
                    hz("r16_openHourglass", 14, 8, 30, 68),
                    hz("r16_openRubbing", 54, 28, 40, 56)
                ]
            case "trunk":
                if !flags.contains("r16_hourglass_solved") { return [hz("r16_tapLockedTrunk", 16, 18, 68, 66)] }
                if !flags.contains("r16_needle_taken") { return [hz("r16_takeNeedle", 34, 38, 36, 36)] }
                return []
            case "compass":
                var arr: [HitZone] = []
                if !flags.contains("r16_needle_in") {
                    arr.append(hz("r16_mountNeedle", 30, 14, 38, 36))
                } else if !flags.contains("r16_compass_open") {
                    arr.append(hz("r16_openAzimuth", 30, 14, 38, 36))
                } else if !flags.contains("r16_key_taken") {
                    arr.append(hz("r16_takeCampKey", 44, 62, 28, 28))
                }
                return arr
            case "door":
                if !flags.contains("r16_door_key_in") && !flags.contains("r16_door_open") { return [hz("r16_insertCampKey", 56, 46, 18, 26)] }
                if flags.contains("r16_door_key_in") && !flags.contains("r16_door_open") { return [hz("r16_turnCampKey", 56, 46, 18, 26)] }
                return [hz("finishEscape", 30, 8, 40, 86)]
            default: return []
            }

        case .room17:
            switch view {
            case "room":
                return [
                    hz("zoom:console", 2, 27, 26, 57),
                    hz("zoom:manifold", 29, 26, 14, 48),
                    hz("zoom:sonar", 43, 28, 24, 60),
                    hz("zoom:hatch", 68, 22, 30, 64)
                ]
            case "manifold":
                return [hz("r17_openManifold", 12, 12, 76, 78)]
            case "sonar":
                if !flags.contains("r17_pressure_ok") { return [hz("r17_tapDeadSonar", 24, 12, 52, 76)] }
                return [hz("r17_openSonar", 24, 12, 52, 76)]
            case "console":
                var arr: [HitZone] = []
                if !flags.contains("r17_pin_taken") { arr.append(hz("r17_takePin", 8, 38, 38, 42)) }
                if !flags.contains("r17_locker_open") {
                    arr.append(hz("r17_openLocker", 50, 20, 42, 70))
                } else if !flags.contains("r17_wheel_taken") {
                    arr.append(hz("r17_takeWheel", 54, 40, 28, 32))
                }
                return arr
            case "hatch":
                if !flags.contains("r17_wheel_in") && !flags.contains("r17_hatch_open") { return [hz("r17_mountWheel", 34, 28, 32, 44)] }
                if flags.contains("r17_wheel_in") && !flags.contains("r17_hatch_open") { return [hz("r17_spinWheel", 34, 28, 32, 44)] }
                return [hz("finishEscape", 24, 10, 52, 80)]
            default: return []
            }

        case .room18:
            switch view {
            case "room":
                return [
                    hz("zoom:shutter", 6, 12, 22, 54),
                    hz("zoom:sundial", 22, 64, 38, 28),
                    hz("zoom:ropes", 36, 12, 58, 52),
                    hz("zoom:trapdoor", 62, 66, 36, 30)
                ]
            case "shutter":
                var arr: [HitZone] = []
                if !flags.contains("r18_crank_taken") { arr.append(hz("r18_takeCrank", 14, 62, 26, 26)) }
                if !flags.contains("r18_crank_in") && !flags.contains("r18_shutter_open") {
                    arr.append(hz("r18_mountCrank", 40, 52, 20, 26))
                } else if flags.contains("r18_crank_in") && !flags.contains("r18_shutter_open") {
                    arr.append(hz("r18_turnCrank", 40, 52, 20, 26))
                } else {
                    arr.append(hz("r18_readRimAngles", 30, 6, 42, 46))
                }
                return arr
            case "sundial":
                if !flags.contains("r18_shutter_open") { return [hz("r18_tapDimSundial", 24, 8, 52, 84)] }
                return [hz("r18_openSundial", 24, 8, 52, 84)]
            case "ropes":
                var arr = [hz("r18_openBells", 14, 12, 72, 52)]
                if flags.contains("r18_bells_solved") && !flags.contains("r18_weight_taken") {
                    arr.append(hz("r18_takeWeight", 38, 66, 24, 24))
                }
                return arr
            case "trapdoor":
                if !flags.contains("r18_weight_in") && !flags.contains("r18_trapdoor_open") { return [hz("r18_hookWeight", 38, 36, 24, 34)] }
                if flags.contains("r18_weight_in") && !flags.contains("r18_trapdoor_open") { return [hz("r18_releaseCleat", 38, 36, 24, 34)] }
                return [hz("finishEscape", 26, 12, 48, 78)]
            default: return []
            }

        default: return nil
        }
    }

    // MARK: - Wave 2 Action Dispatcher
    func handleActionW2(_ act: String) -> Bool {
        switch act {
        // === ROOM 11: Kyoto Zen Tea Room ===
        case "r11_takeTongs":
            flags.insert("r11_tongs_taken"); hintSpot = nil; addItem("hibashiTongs")
        case "r11_openShoji":
            flags.insert("r11_shoji_open"); hintSpot = nil
            SoundManager.shared.playSteamHiss(); HapticsManager.shared.brassTap()
            say("Slid open the wooden amado storm shutter — morning sun casts 4 kumiko crest shadows across the sill (wide view updated)!", "推开防风木板窗——朝阳斜射组子木格，在窗台投下四枚家纹光影（全景已同步）！", ok: true)
        case "r11_readShadows":
            SoundManager.shared.playBrassClick()
            overlay = .note(
                titleEN: "Kumiko Transom Shadows", titleZH: "组子木格朝阳投影",
                subEN: "LEFT → RIGHT ACROSS CEDAR SILL", subZH: "自左向右投影顺序",
                bodyEN: "Crisp morning sun projects four carved wooden crests left-to-right across the cedar windowsill:\n\n1. 🌲 PINE (Matsu)\n2. 🦢 CRANE (Tsuru)\n3. 🌸 PLUM (Ume)\n4. 🎋 BAMBOO (Take)",
                bodyZH: "清晨斜阳穿过雕花窗格，在杉木窗台从左到右清晰投下四枚家纹剪影：\n\n1. 🌲 松 (Pine)\n2. 🦢 鹤 (Crane)\n3. 🌸 梅 (Plum)\n4. 🎋 竹 (Bamboo)"
            )
        case "r11_placeTongs":
            if selectedItem == "hibashiTongs" {
                removeItem("hibashiTongs"); flags.insert("r11_tongs_in"); hintSpot = nil
                SoundManager.shared.playBrassClick(); HapticsManager.shared.heavyMechanism()
                say("Positioned Iron Hibashi Tongs into the ash hearth! Tap again to rake the glowing binchotan coals.", "锻铁火箸已探入地炉灰炭！再点一次拨起备长炭烧沸铁壶。", ok: true)
            } else {
                SoundManager.shared.playErrorThud(); HapticsManager.shared.lockedError()
                say("Embers lie buried deep under cold ash. Pick Hibashi Tongs from your toolbox first.", "炭火深埋在灰烬底下，请先点右侧工具箱拿起「铁制火箸」。")
            }
        case "r11_rakeCoals":
            performPropTurn(propID: "r11_tongs_in") {
                self.flags.insert("r11_hearth_steam"); self.hintSpot = nil
                SoundManager.shared.playSteamHiss(); HapticsManager.shared.unlockSuccess()
                self.say("Kettle boils! Dense steam reveals hidden sumi-e Go diagrams on the overhead washi scroll — tap the scroll!", "铁壶沸腾蒸汽升腾，上方空白挂轴显出墨绘围棋提子图——点击挂轴查看！", ok: true)
            }
        case "r11_readScroll":
            SoundManager.shared.playBrassClick()
            overlay = .note(
                titleEN: "Steamed Washi Hanging Scroll", titleZH: "蒸汽显影和纸挂轴",
                subEN: "ALUM-INK SUMI-E · AGEHAMA", subZH: "明矾水墨 · 提子示意",
                bodyEN: "Moisture-reactive ink reveals a black stone falling into the sole remaining liberty beside an agehama (captured-stone bowl) seal.\n\nEach crest corner on the 9×9 kaya Go board holds one White group in atari (1 liberty left). Count exact White stones captured in each crest sector.",
                bodyZH: "水蒸气在挂轴上显出墨绘：一枚黑子落入最后一口气，旁边绘有盛放提子的棋盒盖印记。\n\n榧木 9×9 棋盘四个角落各有一块仅剩一气的白棋。分别数出黑棋落子提掉的白子枚数。"
            )
        case "r11_inspectGoban":
            SoundManager.shared.playBrassClick(); overlay = .r11Goban
        case "r11_openGobanLock":
            keypadInput = ""; keypadError = false; SoundManager.shared.playBrassClick()
            overlay = .keypad(
                id: "r11_goban", targetCode: "7453", digits: 4,
                titleEN: "Kaya Go Table Tumbler", titleZH: "榧木棋盘侧边四轮锁",
                subEN: "Enter captured White stone counts in Shoji shadow crest order.",
                subZH: "按障子窗台家纹投影顺序，输入各角提掉的白子数量。",
                labels: ["🌲", "🦢", "🌸", "🎋"]
            )
        case "r11_takeFusumaKey":
            flags.insert("r11_key_taken"); hintSpot = nil; addItem("fusumaKey")
        case "r11_insertFusumaKey":
            if selectedItem == "fusumaKey" {
                removeItem("fusumaKey"); flags.insert("r11_door_key_in"); hintSpot = nil
                SoundManager.shared.playBrassClick(); HapticsManager.shared.heavyMechanism()
                say("Inserted Hinoki Mortise Key into the iron fusuma bolt! Tap again to throw the bolt & slide open.", "桧木暗锁匙已插入铁栓凹槽！再点一次转动滑开障子门！", ok: true)
            } else {
                SoundManager.shared.playErrorThud(); HapticsManager.shared.lockedError()
                say("Cedar fusuma sliding door is iron-bolted shut. Pick Fusuma Key from your toolbox first.", "杉木推拉门被铁栓锁住了，请先点右侧工具箱拿起「桧木暗锁匙」。")
            }
        case "r11_turnFusumaKey":
            performPropTurn(propID: "r11_dkey_in") {
                self.flags.insert("r11_door_open"); self.hintSpot = nil
                self.say("Slid open the cedar fusuma onto the misty Kyoto moss garden — Room 11 escaped!", "推开杉木障子门步入京都苔藓竹庭——第 11 室逃脱成功！", ok: true)
                self.markRoomEscaped()
            }

        // === ROOM 12: Venice Opera Dressing Room ===
        case "r12_openCorset":
            SoundManager.shared.playBrassClick(); overlay = .r12Corset
        case "r12_takeWrench":
            flags.insert("r12_wrench_taken"); hintSpot = nil; addItem("mirrorWrench")
        case "r12_readScore":
            SoundManager.shared.playBrassClick(); overlay = .r12AriaScore
        case "r12_clampWrench":
            if selectedItem == "mirrorWrench" {
                removeItem("mirrorWrench"); flags.insert("r12_wrench_in"); hintSpot = nil
                SoundManager.shared.playBrassClick(); HapticsManager.shared.heavyMechanism()
                say("Clamped Brass Mirror Wrench onto the seized triptych hinge nut! Tap again to loosen.", "黄铜镜铰扳手已卡住锈死螺母！再点一次拧松三折镜铰链。", ok: true)
            } else {
                SoundManager.shared.playErrorThud(); HapticsManager.shared.lockedError()
                say("The 3-wing vanity mirror hinges are seized tight! Pick Mirror Wrench from your toolbox first.", "三折梳妆镜铜铰链卡死了！请先点右侧工具箱拿起「黄铜镜铰扳手」。")
            }
        case "r12_freeHinges":
            performPropTurn(propID: "r12_wr_in") {
                self.flags.insert("r12_vanity_freed"); self.hintSpot = nil
                SoundManager.shared.playUnlockChime(); HapticsManager.shared.unlockSuccess()
                self.say("Hinges freed! Angle the 3 vanity wings to bounce the stage spotlight onto the gilded wall mask.", "铰链已彻底松开！调节三面镜翼角度，把聚光灯反射到威尼斯金面具上。", ok: true)
                self.overlay = .r12VanityMirrors
            }
        case "r12_openMirrors":
            SoundManager.shared.playBrassClick(); overlay = .r12VanityMirrors
        case "r12_tapSealedMask":
            SoundManager.shared.playErrorThud(); HapticsManager.shared.lockedError()
            say("The Venetian wall mask is sealed flush with crimson wax. Focus the vanity spotlight beam onto it!", "威尼斯金面具被红火漆封死在墙上，需要用三折镜把强光反射汇聚过来融化！")
        case "r12_readMaskRuler":
            SoundManager.shared.playBrassClick()
            overlay = .note(
                titleEN: "Mask Chromatic Semitone Caliper", titleZH: "面具内刻半音游标尺",
                subEN: "TEATRO LA FENICE · 12-SEMITONE OCTAVE", subZH: "凤凰剧院 · 十二平均律半音尺",
                bodyEN: "Engraved inside the popped-open gold mask is a two-note slurred caliper spanning a 12-key chromatic octave:\n\nC(0) · C#(1) · D(2) · D#(3) · E(4) · F(5) · F#(6) · G(7) · G#(8) · A(9) · A#(10) · B(11)\n\nMeasure the exact semitone distance of each slurred dyad in the Prima Donna's C-major treble-clef aria.",
                bodyZH: "金面具内壁刻着一把连音线游标卡尺与十二半音刻度：\n\nC(0) · C#(1) · D(2) · D#(3) · E(4) · F(5) · F#(6) · G(7) · G#(8) · A(9) · A#(10) · B(11)\n\n量出乐谱架上高音谱号 C 大调四组连音双音的精确半音跨度。"
            )
        case "r12_openMaskLock":
            keypadInput = ""; keypadError = false; SoundManager.shared.playBrassClick()
            overlay = .keypad(
                id: "r12_mask", targetCode: "7356", digits: 4,
                titleEN: "Venetian Mask Wall Safe", titleZH: "威尼斯面具暗格密码锁",
                subEN: "Enter the 4 treble-clef dyad chromatic semitone widths (Bars I–IV).",
                subZH: "输入歌剧谱四小节连音双音对应的半音数（I–IV）。",
                labels: ["I", "II", "III", "IV"]
            )
        case "r12_takeStageKey":
            flags.insert("r12_key_taken"); hintSpot = nil; addItem("stageKey")
        case "r12_insertStageKey":
            if selectedItem == "stageKey" {
                removeItem("stageKey"); flags.insert("r12_door_key_in"); hintSpot = nil
                SoundManager.shared.playBrassClick(); HapticsManager.shared.heavyMechanism()
                say("Inserted Gilded Stage Key into the baroque filigree lock! Tap again to turn & escape.", "歌剧舞台金钥匙已插入巴洛克锁孔！再点一次转动开门！", ok: true)
            } else {
                SoundManager.shared.playErrorThud(); HapticsManager.shared.lockedError()
                say("Gilded backstage opera door is locked. Pick Stage Key from your toolbox first.", "歌剧院镀金后台门锁住了，请先点右侧工具箱拿起「歌剧舞台金钥匙」。")
            }
        case "r12_turnStageKey":
            performPropTurn(propID: "r12_dkey_in") {
                self.flags.insert("r12_door_open"); self.hintSpot = nil
                self.say("Stepped out into the illuminated Venetian opera wings — Room 12 escaped!", "推开镀金大门步入灯火辉煌的威尼斯歌剧舞台侧幕——第 12 室逃脱成功！", ok: true)
                self.markRoomEscaped()
            }

        // === ROOM 13: 1950s Cinema Projection Booth ===
        case "r13_takeReel":
            flags.insert("r13_reel_taken"); hintSpot = nil; addItem("tornReel")
        case "r13_takeKit":
            flags.insert("r13_kit_taken"); hintSpot = nil; addItem("spliceKit")
        case "r13_spliceFilm":
            if flags.contains("r13_film_repaired") {
                say("35mm feature reel is already spliced!", "35mm 电影胶片已经剪接修复好了！")
            } else if selectedItem != "spliceKit" {
                SoundManager.shared.playErrorThud(); HapticsManager.shared.lockedError()
                say("Pick Splice Kit from the right toolbox first, then tap Cement Splice!", "请先点右侧工具箱选中「胶水剪接器」，再点击粘接胶片！")
            } else if r13StripOrder == [0, 1, 2, 3] && r13StripFlipped.allSatisfy({ !$0 }) {
                removeItem("spliceKit"); removeItem("tornReel")
                flags.insert("r13_film_repaired")
                if !inv.contains("repairedReel") { inv.append("repairedReel") }
                overlay = nil; hintSpot = nil
                SoundManager.shared.playCraft(); HapticsManager.shared.unlockSuccess()
                say("Cemented K+0048→0064→0080→0096 (16 frames/ft, optical track left)! Spliced Reel added to toolbox.", "完美对齐左声轨与边码（每英尺 16 帧）并粘接完成！「修复放映胶片盘」已入工具箱。", ok: true)
            } else {
                SoundManager.shared.playErrorThud(); HapticsManager.shared.lockedError()
                say("Misaligned splice! Flip every strip so the optical audio track runs unbroken on the LEFT, and sort ascending K+0048→0096.", "胶片未对齐！请确保每段光学声轨都在左侧，且边码按 K+0048→0096 递增排列。")
            }
        case "r13_mountReel":
            if selectedItem == "repairedReel" {
                removeItem("repairedReel"); flags.insert("r13_reel_in"); hintSpot = nil
                SoundManager.shared.playBrassClick(); HapticsManager.shared.heavyMechanism()
                say("Mounted Spliced 35mm Feature Reel onto the Simplex upper spindle! Tap again to ignite the carbon arc.", "修复胶片盘已装上放映机主轴！再点一次点燃碳弧灯开映！", ok: true)
            } else if selectedItem == "tornReel" {
                SoundManager.shared.playErrorThud(); HapticsManager.shared.lockedError()
                say("Snapped reel will jam the gate! Tap 🔍 on Snapped Reel in toolbox & repair it with Splice Kit first.", "断裂胶片会卡死片门！先点道具栏「断裂胶片盘」的 🔍，用胶水剪接器修补！")
            } else {
                SoundManager.shared.playErrorThud(); HapticsManager.shared.lockedError()
                say("Simplex upper spindle is empty. Pick Spliced Reel from your toolbox first.", "放映机上主轴空着，请先点右侧工具箱拿起「修复放映胶片盘」。")
            }
        case "r13_igniteArc":
            performPropTurn(propID: "r13_reel_in") {
                self.flags.insert("r13_proj_running"); self.hintSpot = nil
                SoundManager.shared.playUnlockChime(); HapticsManager.shared.unlockSuccess()
                self.say("Carbon-arc ignited! Beam illuminates the cinema screen (wide view updated) & drops a Fire-Door Key into the lower tray!", "碳弧强光穿透放映窗点亮银幕（全景同步更新），一枚防火门钥匙掉进下方收片槽！", ok: true)
            }
        case "r13_takeBoothKey":
            flags.insert("r13_key_taken"); hintSpot = nil; addItem("boothKey")
        case "r13_tapDarkScreen":
            SoundManager.shared.playErrorThud(); HapticsManager.shared.lockedError()
            say("The theater screen beyond the glass porthole is pitch dark. Thread & start the 35mm projector first.", "放映窗外的银幕漆黑一片，需要先修复并启动 35mm 碳弧放映机。")
        case "r13_readSlates":
            SoundManager.shared.playBrassClick(); overlay = .r13PortholeSlates
        case "r13_openGuard":
            keypadInput = ""; keypadError = false; SoundManager.shared.playBrassClick()
            overlay = .keypad(
                id: "r13_guard", targetCode: "8365", digits: 4,
                titleEN: "Stopwatch Keyhole Guard", titleZH: "秒表黄铜锁孔护盖",
                subEN: "Enter exact projection runtime in SECONDS for Slates I–IV (use 16 frames/ft).",
                subZH: "结合每英尺 16 帧，换算银幕四组片头（I–IV）的精确放映秒数。",
                labels: ["⏱I", "⏱II", "⏱III", "⏱IV"]
            )
        case "r13_insertBoothKey":
            if selectedItem == "boothKey" {
                removeItem("boothKey"); flags.insert("r13_door_key_in"); hintSpot = nil
                SoundManager.shared.playBrassClick(); HapticsManager.shared.heavyMechanism()
                say("Inserted Fire-Door Deadbolt Key into the steel booth mortise! Tap again to unlock & escape.", "防火门钥匙已插进钢门锁孔！再点一次转动开门！", ok: true)
            } else {
                SoundManager.shared.playErrorThud(); HapticsManager.shared.lockedError()
                say("Keyhole cover is open! Pick Booth Key from your toolbox first.", "锁孔护盖已打开！请先点右侧工具箱拿起「放映室防火门钥匙」。")
            }
        case "r13_turnBoothKey":
            performPropTurn(propID: "r13_dkey_in") {
                self.flags.insert("r13_door_open"); self.hintSpot = nil
                self.say("Swung open the fireproof steel door onto the vintage theater balcony — Room 13 escaped!", "推开防火铁门步入复古影院二楼看台——第 13 室逃脱成功！", ok: true)
                self.markRoomEscaped()
            }

        // === ROOM 14: Alpine Cable-Car Control Room ===
        case "r14_takeHeatGun":
            flags.insert("r14_heatgun_taken"); hintSpot = nil; addItem("heatGun")
        case "r14_openDualBus":
            SoundManager.shared.playBrassClick(); overlay = .r14DualBus
        case "r14_tapDeadWindow":
            SoundManager.shared.playErrorThud(); HapticsManager.shared.lockedError()
            say("Mountain ridge signal pylon is dead in the blizzard. Balance BOTH voltage buses (220V & 110V) first!", "风雪中的雪峰信号塔熄灭了！请先配平配电屏 220V 与 110V 双母线恢复供电！")
        case "r14_openMorseWindow":
            SoundManager.shared.playBrassClick(); overlay = .r14MorseWindow
        case "r14_openLocker":
            keypadInput = ""; keypadError = false; SoundManager.shared.playBrassClick()
            overlay = .keypad(
                id: "r14_locker", targetCode: "4927", digits: 4,
                titleEN: "Alpine Utility Locker", titleZH: "雪山应急钢柜密码锁",
                subEN: "Enter the 4-digit International Morse code broadcast by the mountain pylon.",
                subZH: "输入雪峰信号塔循环闪烁的 4 位国际摩斯数字密码。",
                labels: ["•1", "•2", "•3", "•4"]
            )
        case "r14_takeStationKey":
            flags.insert("r14_key_taken"); hintSpot = nil; addItem("stationKey")
        case "r14_tapDeadDoor":
            SoundManager.shared.playErrorThud(); HapticsManager.shared.lockedError()
            say("Exit padlock is encased in solid glacier ice — and the 220V wall socket is DEAD! Balance the control panel first.", "门锁被厚冰完全封死，而且右侧 220V 插座没电！先配平双母线配电屏！")
        case "r14_plugHeatGun":
            if selectedItem == "heatGun" {
                removeItem("heatGun"); flags.insert("r14_heatgun_in"); hintSpot = nil
                SoundManager.shared.playBrassClick(); HapticsManager.shared.heavyMechanism()
                say("Plugged 220V Heat Gun into the live outlet and aimed at the frozen padlock! Tap again to melt the ice.", "220V 工业热风枪已接电对准冰封挂锁！再点一次猛吹融冰！", ok: true)
            } else {
                SoundManager.shared.playErrorThud(); HapticsManager.shared.lockedError()
                say("220V socket is live, but the padlock is trapped in solid ice! Pick 220V Heat Gun from your toolbox first.", "220V 插座已通电，但挂锁仍被厚冰封死！请先点右侧工具箱拿起「220V 工业热风枪」。")
            }
        case "r14_thawIce":
            performPropTurn(propID: "r14_hgun_in") {
                self.flags.insert("r14_door_thawed"); self.hintSpot = nil
                SoundManager.shared.playSteamHiss(); HapticsManager.shared.unlockSuccess()
                self.say("Glacial ice melted cleanly off the heavy brass storm padlock! Now unlock it with the Hatch Key.", "滚烫热风彻底吹化坚冰，露出干燥的黄铜挂锁孔！现在可以用舱门钥匙开锁了。", ok: true)
            }
        case "r14_insertStationKey":
            if selectedItem == "stationKey" {
                removeItem("stationKey"); flags.insert("r14_door_key_in"); hintSpot = nil
                SoundManager.shared.playBrassClick(); HapticsManager.shared.heavyMechanism()
                say("Inserted Hatch Key into the thawed storm padlock! Tap again to turn & open the station hatch.", "缆车站舱门钥匙已插进挂锁！再点一次转动开门！", ok: true)
            } else {
                SoundManager.shared.playErrorThud(); HapticsManager.shared.lockedError()
                say("Thawed storm padlock requires the Hatch Key from the steel locker.", "融冰后的防风挂锁需要钢柜里的「缆车站舱门钥匙」。")
            }
        case "r14_turnStationKey":
            performPropTurn(propID: "r14_dkey_in") {
                self.flags.insert("r14_door_open"); self.hintSpot = nil
                self.say("Swung open the steel hatch onto the sunlit Swiss Alpine cable-car platform — Room 14 escaped!", "推开钢门步入阳光灿烂的阿尔卑斯雪峰缆车站台——第 14 室逃脱成功！", ok: true)
                self.markRoomEscaped()
            }

        // === ROOM 15: Victorian Letterpress Printshop ===
        case "r15_inspectLeadType":
            SoundManager.shared.playBrassClick(); overlay = .r15LeadType
        case "r15_takeInk":
            flags.insert("r15_ink_taken"); hintSpot = nil; addItem("inkTin")
        case "r15_openLetterLock":
            SoundManager.shared.playBrassClick(); overlay = .r15LetterLock
        case "r15_takeBrayer":
            flags.insert("r15_brayer_taken"); hintSpot = nil; addItem("dryBrayer")
        case "r15_coatBrayer":
            if flags.contains("r15_brayer_inked") {
                say("Brayer roller is already coated in black ink!", "橡胶滚筒已经均匀蘸满黑色油墨啦！")
            } else if selectedItem == "inkTin" {
                removeItem("inkTin"); removeItem("dryBrayer")
                flags.insert("r15_brayer_inked")
                if !inv.contains("inkedBrayer") { inv.append("inkedBrayer") }
                overlay = nil; hintSpot = nil
                SoundManager.shared.playCraft(); HapticsManager.shared.unlockSuccess()
                say("Coated the rubber roller in glossy Fleet Street black ink! Inked Brayer added to toolbox.", "橡胶滚筒均匀裹满乌黑铅印油墨！「蘸墨滚筒」已收入工具箱。", ok: true)
            } else {
                SoundManager.shared.playErrorThud(); HapticsManager.shared.lockedError()
                say("Pick Black Ink Tin from the right toolbox first, then tap the dry roller above!", "请先点右侧工具箱选中「印刷黑墨盒」，再点击上方干滚筒蘸墨！")
            }
        case "r15_inkPlate":
            if selectedItem == "inkedBrayer" {
                removeItem("inkedBrayer"); flags.insert("r15_press_inked"); hintSpot = nil
                SoundManager.shared.playBrassClick(); HapticsManager.shared.heavyMechanism()
                say("Rolled glossy black ink across the engraved copper forme! Tap again to pull the iron Albion lever.", "铜版已均匀滚满油墨！再点一下拉动阿尔比恩铸铁压印手柄！", ok: true)
            } else if selectedItem == "dryBrayer" {
                SoundManager.shared.playErrorThud(); HapticsManager.shared.lockedError()
                say("That roller is bone dry! Tap 🔍 on Dry Brayer in toolbox & coat it with Black Ink Tin first.", "滚筒是干的印不出字！先点道具栏「干橡胶滚筒」的 🔍，用黑墨盒蘸墨！")
            } else {
                SoundManager.shared.playErrorThud(); HapticsManager.shared.lockedError()
                say("Copper press forme is dry. Pick Inked Brayer from your toolbox first.", "印刷机铜版没有油墨，请先点右侧工具箱拿起「蘸墨滚筒」。")
            }
        case "r15_pullPress":
            performPropTurn(propID: "r15_bray_in") {
                self.flags.insert("r15_press_pulled"); self.hintSpot = nil
                SoundManager.shared.playUnlockChime(); HapticsManager.shared.unlockSuccess()
                self.say("Pulled the Albion press! A crisp 36 PT broadsheet proof prints (wide view updated) & releases the Carriage Door Key!", "咔哒拉下铸铁手柄！印出清晰 36 PT 清样（全景已同步）并弹出印刷坊铁门钥匙！", ok: true)
            }
        case "r15_inspectProof":
            SoundManager.shared.playBrassClick(); overlay = .r15ProofGauge
        case "r15_takeShopKey":
            flags.insert("r15_key_taken"); hintSpot = nil; addItem("shopKey")
        case "r15_openDoorShield":
            keypadInput = ""; keypadError = false; SoundManager.shared.playBrassClick()
            overlay = .keypad(
                id: "r15_door", targetCode: "4936", digits: 4,
                titleEN: "Printer's Mark Door Shield", titleZH: "排版符号黄铜锁盖",
                subEN: "Enter the calculated point size for each mark in embossed door order: †  ¶  ‡  §",
                subZH: "按门锁铭刻顺序 † · ¶ · ‡ · § 输入换算出的铅字磅值。",
                labels: ["†", "¶", "‡", "§"]
            )
        case "r15_insertShopKey":
            if selectedItem == "shopKey" {
                removeItem("shopKey"); flags.insert("r15_door_key_in"); hintSpot = nil
                SoundManager.shared.playBrassClick(); HapticsManager.shared.heavyMechanism()
                say("Inserted heavy Victorian Shop Key! Tap again to turn & swing open the carriage door.", "印刷坊大铁钥匙已插进锁孔！再点一次转动开门！", ok: true)
            } else {
                SoundManager.shared.playErrorThud(); HapticsManager.shared.lockedError()
                say("Keyhole shield is open! Pick Shop Key from your toolbox first.", "锁孔护盖已弹开！请先点右侧工具箱拿起「印刷坊铁门钥匙」。")
            }
        case "r15_turnShopKey":
            performPropTurn(propID: "r15_dkey_in") {
                self.flags.insert("r15_door_open"); self.hintSpot = nil
                self.say("Stepped onto the cobbled gaslit lane of Victorian Fleet Street — Room 15 escaped!", "推开包铁木门步入维多利亚舰队街鹅卵石小巷——第 15 室逃脱成功！", ok: true)
                self.markRoomEscaped()
            }

        // === ROOM 16: Sahara Cartographer's Tent ===
        case "r16_openHourglass":
            SoundManager.shared.playBrassClick(); overlay = .r16Hourglass
        case "r16_openRubbing":
            SoundManager.shared.playBrassClick(); overlay = .r16Hieroglyphs
        case "r16_tapLockedTrunk":
            SoundManager.shared.playErrorThud(); HapticsManager.shared.lockedError()
            say("Cable-locked to the brass hourglass counterweight! Measure exactly IX (9 minutes) on the field table.", "皮箱钢缆连着沙漏配重开关！先在测绘台用双沙漏精准计出 IX（9 分钟）。")
        case "r16_takeNeedle":
            flags.insert("r16_needle_taken"); hintSpot = nil; addItem("compassNeedle")
        case "r16_mountNeedle":
            if selectedItem == "compassNeedle" {
                removeItem("compassNeedle"); flags.insert("r16_needle_in"); hintSpot = nil
                SoundManager.shared.playBrassClick(); HapticsManager.shared.heavyMechanism()
                say("Seated Magnetized Compass Needle onto the sapphire pivot! Tap the compass to set all 3 magnetic bearings.", "磁化罗盘指针已稳妥落入宝石轴！再点罗盘设定三组磁方位角。", ok: true)
            } else {
                SoundManager.shared.playErrorThud(); HapticsManager.shared.lockedError()
                say("The brass azimuth compass is missing its magnetized needle! Pick Compass Needle first.", "黄铜方位罗盘缺少中心磁针！请先点右侧工具箱拿起「磁化罗盘指针」。")
            }
        case "r16_openAzimuth":
            SoundManager.shared.playBrassClick(); overlay = .r16AzimuthLock
        case "r16_takeCampKey":
            flags.insert("r16_key_taken"); hintSpot = nil; addItem("campKey")
        case "r16_insertCampKey":
            if selectedItem == "campKey" {
                removeItem("campKey"); flags.insert("r16_door_key_in"); hintSpot = nil
                SoundManager.shared.playBrassClick(); HapticsManager.shared.heavyMechanism()
                say("Inserted Oasis Key into the timber pavilion mortise! Tap again to turn & escape.", "绿洲营门钥匙已插进锁孔！再点一次转动开门！", ok: true)
            } else {
                SoundManager.shared.playErrorThud(); HapticsManager.shared.lockedError()
                say("Oasis timber door is iron-bolted. Pick Oasis Key from your toolbox first.", "绿洲木门反锁了，请先点右侧工具箱拿起「绿洲营门钥匙」。")
            }
        case "r16_turnCampKey":
            performPropTurn(propID: "r16_dkey_in") {
                self.flags.insert("r16_door_open"); self.hintSpot = nil
                self.say("Swung open the pavilion door onto the sunlit Sahara oasis palms — Room 16 escaped!", "推开木门步入阳光棕榈绿洲与金色撒哈拉沙丘——第 16 室逃脱成功！", ok: true)
                self.markRoomEscaped()
            }

        // === ROOM 17: Deep-Sea Bathysphere Pod ===
        case "r17_openManifold":
            SoundManager.shared.playBrassClick(); overlay = .r17Manifold
        case "r17_tapDeadSonar":
            SoundManager.shared.playErrorThud(); HapticsManager.shared.lockedError()
            say("CRT sonar scope is offline under hull-pressure alarm! Equalize all 3 ballast tanks to 15 bar first.", "船体压力警报期间声呐屏断电！请先将三座压载压力罐全部平衡至 15 bar。")
        case "r17_openSonar":
            SoundManager.shared.playBrassClick(); overlay = .r17SonarGrid
        case "r17_takePin":
            flags.insert("r17_pin_taken"); hintSpot = nil; addItem("shearPin")
        case "r17_openLocker":
            keypadInput = ""; keypadError = false; SoundManager.shared.playBrassClick()
            overlay = .keypad(
                id: "r17_locker", targetCode: "5746", digits: 4,
                titleEN: "Bathysphere Equipment Locker", titleZH: "潜水球设备钢柜密码锁",
                subEN: "Enter trilaterated sonar coordinates (XA, YA, XB, YB) from Channels A & B.",
                subZH: "输入声呐通道 A 与 B 三圆交汇定位出的坐标数字（XA, YA, XB, YB）。",
                labels: ["XA", "YA", "XB", "YB"]
            )
        case "r17_takeWheel":
            flags.insert("r17_wheel_taken"); hintSpot = nil; addItem("hatchWheel")
        case "r17_pinWheel":
            if flags.contains("r17_wheel_pinned") {
                say("Hatch Wheel is already pinned and ready!", "铸铁手轮剪切销已经装配完成！")
            } else if selectedItem == "shearPin" {
                removeItem("shearPin"); removeItem("hatchWheel")
                flags.insert("r17_wheel_pinned")
                if !inv.contains("assembledWheel") { inv.append("assembledWheel") }
                overlay = nil; hintSpot = nil
                SoundManager.shared.playCraft(); HapticsManager.shared.unlockSuccess()
                say("Locked Steel Shear Pin through the wheel hub! Pinned Wheel added to your toolbox.", "不锈钢剪切销严丝合缝锁穿轮毂！「装销水密手轮」已收入工具箱。", ok: true)
            } else {
                SoundManager.shared.playErrorThud(); HapticsManager.shared.lockedError()
                say("Pick Shear Pin from the right toolbox first, then tap the center collar above!", "请先点右侧工具箱选中「高强钢剪切销」，再点击上方手轮轴孔锁紧！")
            }
        case "r17_mountWheel":
            if selectedItem == "assembledWheel" {
                removeItem("assembledWheel"); flags.insert("r17_wheel_in"); hintSpot = nil
                SoundManager.shared.playBrassClick(); HapticsManager.shared.heavyMechanism()
                say("Mounted Pinned Hydraulic Wheel onto the splined bulkhead spindle! Tap again to spin open the hatch.", "装销水密手轮已套上舱门花键轴！再点一次逆时针旋转开舱！", ok: true)
            } else if selectedItem == "hatchWheel" {
                SoundManager.shared.playErrorThud(); HapticsManager.shared.lockedError()
                say("Unpinned wheel slips freely on the spindle! Tap 🔍 on Hatch Wheel & lock Shear Pin through its hub first.", "缺少剪切销的手轮在花键轴上空转！先点道具栏「铸铁手轮」的 🔍，用剪切销锁紧！")
            } else {
                SoundManager.shared.playErrorThud(); HapticsManager.shared.lockedError()
                say("Hydraulic hatch spindle is missing its wheel. Pick Pinned Wheel from your toolbox first.", "水密舱门花键轴缺少手轮，请先点右侧工具箱拿起「装销水密手轮」。")
            }
        case "r17_spinWheel":
            performPropTurn(propID: "r17_whl_in") {
                self.flags.insert("r17_hatch_open"); self.hintSpot = nil
                self.say("Retracted all 6 hydraulic dogs and swung open the bathysphere hatch to the bright docking bell — Room 17 escaped!", "六道液压门栓收回，圆形水密舱门轰然打开通向光明接驳舱——第 17 室逃脱成功！", ok: true)
                self.markRoomEscaped()
            }

        // === ROOM 18: Gothic Cathedral Bell Tower ===
        case "r18_takeCrank":
            flags.insert("r18_crank_taken"); hintSpot = nil; addItem("louvreCrank")
        case "r18_mountCrank":
            if selectedItem == "louvreCrank" {
                removeItem("louvreCrank"); flags.insert("r18_crank_in"); hintSpot = nil
                SoundManager.shared.playBrassClick(); HapticsManager.shared.heavyMechanism()
                say("Fitted Iron Louvre Crank onto the limestone drive spindle! Tap again to crank open the rose window.", "锻铁百叶摇柄已套上方轴！再点一次摇开彩绘玫瑰花窗防风百叶。", ok: true)
            } else {
                SoundManager.shared.playErrorThud(); HapticsManager.shared.lockedError()
                say("Storm louvre gearbox is missing its crank handle! Pick Louvre Crank from your toolbox first.", "玫瑰花窗百叶齿轮箱缺少摇柄！请先点右侧工具箱拿起「锻铁百叶摇柄」。")
            }
        case "r18_turnCrank":
            performPropTurn(propID: "r18_crk_in") {
                self.flags.insert("r18_shutter_open"); self.hintSpot = nil
                SoundManager.shared.playUnlockChime(); HapticsManager.shared.unlockSuccess()
                self.say("Stained-glass noon rays flood the belfry (wide view updated) — check the chiseled window rim & sunlit floor sundial!", "绚烂正午阳光透过玫瑰花窗倾泻而下（全景同步更新）——查看石窗边框刻纹与地面日晷！", ok: true)
            }
        case "r18_readRimAngles":
            SoundManager.shared.playBrassClick()
            overlay = .note(
                titleEN: "Chiseled Stone Mullion Rim", titleZH: "玫瑰花窗石框刻纹",
                subEN: "BELFRY 18 · MODULAR SUNDIAL PROGRESSION", subZH: "18 钟楼 · 日晷圆周角步进",
                bodyEN: "Deeply chiseled into the sunlit limestone arch beside a sun-wheel icon:\n\n☀  ➔  +144°   ·   −72°   ·   +144°   ·   +72°\n\nStart at the iron gnomon's current sunlit shadow medallion on the floor sundial, and step sequentially modulo 360°.",
                bodyZH: "阳光照亮的石灰岩窗框深处刻着太阳轮与四组带符号角度：\n\n☀  ➔  +144°   ·   −72°   ·   +144°   ·   +72°\n\n从地面五角日晷铁针阴影所指的起始音符出发，按圆周 360° 模运算依次步进得出五音序列。"
            )
        case "r18_tapDimSundial":
            SoundManager.shared.playErrorThud(); HapticsManager.shared.lockedError()
            say("Too dim inside the shuttered belfry to cast a gnomon shadow! Crank open the rose-window storm louvre first.", "铁百叶紧闭，钟楼太暗投不出日晷影针！先摇开玫瑰花窗防风百叶。")
        case "r18_openSundial":
            SoundManager.shared.playBrassClick(); overlay = .r18Sundial
        case "r18_openBells":
            SoundManager.shared.playBrassClick(); overlay = .r18BellRopes
        case "r18_takeWeight":
            flags.insert("r18_weight_taken"); hintSpot = nil; addItem("counterweight")
        case "r18_hookWeight":
            if selectedItem == "counterweight" {
                removeItem("counterweight"); flags.insert("r18_weight_in"); hintSpot = nil
                SoundManager.shared.playBrassClick(); HapticsManager.shared.heavyMechanism()
                say("Hooked Lead Counterweight Block onto the taut overhead pulley cleat! Tap again to release the cleat.", "八角铅配重块已挂上头顶滑轮铁钩！再点一次松开卡销拉起活板门！", ok: true)
            } else {
                SoundManager.shared.playErrorThud(); HapticsManager.shared.lockedError()
                say("Oak floor trapdoor is far too heavy to lift by hand! Hang a heavy counterweight on the pulley cleat.", "厚重橡木活板门徒手根本抬不动！需要先在上方滑轮钩挂上「八角铅配重块」。")
            }
        case "r18_releaseCleat":
            performPropTurn(propID: "r18_wgt_in") {
                self.flags.insert("r18_trapdoor_open"); self.hintSpot = nil
                self.say("The cast-lead block drops, hoisting the heavy oak trapdoor open onto the sunlit spire stairs — Room 18 escaped!", "重铅坠落带动滑轮拉起厚重橡木活板门，通往阳光尖塔旋梯——第 18 室专家级通关！", ok: true)
                self.markRoomEscaped()
            }

        default:
            return false
        }
        return true
    }

    // MARK: - Wave 2 Keypad Evaluation
    func evaluateKeypadW2(id: String) -> Bool {
        switch id {
        case "r11_goban":
            flags.insert("r11_goban_open")
            say("7453 accepted! The recessed kaya Go table drawer glides open revealing the Hinoki Mortise Key!", "7453 正确！榧木棋盘侧边暗屉滑开，露出桧木铁栓门钥！", ok: true)
            return true
        case "r12_mask":
            flags.insert("r12_mask_unlocked")
            say("7356 verified! The gilded Venetian mask safe opens revealing the Baroque Stage Key!", "7356 密码正确！威尼斯金面具暗格打开，里面藏着镀金舞台钥匙！", ok: true)
            return true
        case "r13_guard":
            flags.insert("r13_guard_open")
            say("8365 unlocked the brass stopwatch guard — exposing the heavy steel fire-door keyhole!", "8365 秒表密码正确！黄铜锁孔护盖滑开，露出重型防火门锁孔！", ok: true)
            return true
        case "r14_locker":
            flags.insert("r14_locker_open")
            say("4927 decoded! The steel Alpine locker swings open revealing the Cable-Car Hatch Key!", "4927 破译成功！雪山应急钢柜弹开，露出缆车站舱门钥匙！", ok: true)
            return true
        case "r15_door":
            flags.insert("r15_shield_open")
            say("4936 unlocked the printer's-mark shield — exposing the Victorian iron carriage keyhole!", "4936 磅值密码正确！排版符号铜盖弹开，露出维多利亚锻铁锁孔！", ok: true)
            return true
        case "r17_locker":
            flags.insert("r17_locker_open")
            say("5746 trilaterated! The bolted submarine locker opens revealing the Cast-Iron Hatch Wheel!", "5746 声呐定位正确！螺栓工具柜打开，里面放着重型铸铁舱门手轮！", ok: true)
            return true
        default:
            return false
        }
    }

    // MARK: - Wave 2 Interactive Puzzle Callbacks
    // Room 12: Corset Ribbon Untangling (R1 -> L2 -> L1 -> R2)
    func r12TapRibbon(_ tag: String) {
        guard !r12RibbonSeq.contains(tag) else { return }
        let expected = ["R1", "L2", "L1", "R2"]
        let step = r12RibbonSeq.count
        if tag == expected[step] {
            r12RibbonSeq.append(tag)
            SoundManager.shared.playBrassClick(); HapticsManager.shared.tumblerTick()
            if r12RibbonSeq.count == 4 {
                flags.insert("r12_corset_open"); overlay = nil; hintSpot = nil
                SoundManager.shared.playUnlockChime(); HapticsManager.shared.unlockSuccess()
                say("Silk corset knot unlaced cleanly — a Brass Mirror Wrench drops free!", "丝带结自上而下完美解开，一把黄铜镜铰扳手从束腰下脱落出来！", ok: true)
            }
        } else {
            r12RibbonSeq = []
            SoundManager.shared.playErrorThud(); HapticsManager.shared.lockedError()
            say("Buried ribbon jammed the weave! Always pull the topmost unobstructed strand first.", "压在底下的丝带拉紧卡死了！必须始终先抽出最上方无遮挡的那一股。")
        }
    }

    // Room 12: 3-Wing Vanity Mirror Reflection (+30 / 0 / -30)
    func r12StepMirror(index: Int, delta: Int) {
        let next = max(-45, min(45, r12Mirrors[index] + delta))
        r12Mirrors[index] = next
        SoundManager.shared.playTumblerTick(); HapticsManager.shared.tumblerTick()
        if r12Mirrors == [30, 0, -30] {
            flags.insert("r12_mirrors_aligned"); overlay = nil; hintSpot = nil
            SoundManager.shared.playUnlockChime(); HapticsManager.shared.unlockSuccess()
            say("Spotlight focused across +30° / 0° / -30° directly onto the Venetian mask — melting its wax seal open (wide view updated)!", "三面镜翼形成 +30° / 0° / -30° 完美反射光路，强光直射威尼斯金面具融化蜡封（全景已同步）！", ok: true)
        }
    }

    // Room 13: 35mm Film Strip Flip & Swap
    func r13FlipStrip(slot: Int) {
        r13StripFlipped[slot].toggle()
        SoundManager.shared.playTumblerTick(); HapticsManager.shared.tumblerTick()
    }

    func r13SwapStrips(slotA: Int, slotB: Int) {
        guard slotA >= 0, slotB >= 0, slotA < 4, slotB < 4 else { return }
        r13StripOrder.swapAt(slotA, slotB)
        r13StripFlipped.swapAt(slotA, slotB)
        SoundManager.shared.playBrassClick(); HapticsManager.shared.brassTap()
    }

    // Room 14: Dual-Bus 6-Switch Partition (Bus A: 25+80+115=220V, Bus B: 15+40+55=110V)
    func r14CycleBus(_ idx: Int) {
        let cur = r14BusSwitches[idx]
        r14BusSwitches[idx] = (cur == 0) ? 1 : (cur == 1 ? -1 : 0)
        SoundManager.shared.playGearMesh(); HapticsManager.shared.heavyMechanism()
        let ratings = [15, 25, 40, 55, 80, 115]
        let busA = zip(ratings, r14BusSwitches).reduce(0) { $0 + ($1.1 == 1 ? $1.0 : 0) }
        let busB = zip(ratings, r14BusSwitches).reduce(0) { $0 + ($1.1 == -1 ? $1.0 : 0) }
        if busA == 220 && busB == 110 {
            flags.insert("r14_power_on"); overlay = nil; hintSpot = nil
            SoundManager.shared.playUnlockChime(); HapticsManager.shared.unlockSuccess()
            say("220V & 110V DUAL BUSES BALANCED! Cabin lights, 220V door outlet, and crimson ridge beacon are ONLINE!", "220V 与 110V 双母线精准配平！控制室照明、大门 220V 插座与雪峰红灯塔全部通电上线！", ok: true)
        }
    }

    // Room 15: 4-Ring Rotating A-Z Brass Cylinder (KERN)
    func r15StepLetter(index: Int, delta: Int) {
        r15LetterDials[index] = (r15LetterDials[index] + delta + 26) % 26
        SoundManager.shared.playTumblerTick(); HapticsManager.shared.tumblerTick()
        if r15LetterDials == [10, 4, 17, 13] { // K=10, E=4, R=17, N=13
            flags.insert("r15_typecase_open"); overlay = nil; hintSpot = nil
            SoundManager.shared.playUnlockChime(); HapticsManager.shared.unlockSuccess()
            say("KERN unlocked the California job typecase! A clean Dry Rubber Brayer lies on the green felt.", "KERN 解锁加州活字木柜！绿绒抽屉里躺着一根干橡胶油墨滚筒。", ok: true)
        }
    }

    // Room 16: Dual 7m + 4m Hourglass State Machine (Exact 9m)
    func r16FlipA() {
        r16HourglassA = 7 - r16HourglassA
        SoundManager.shared.playBrassClick(); HapticsManager.shared.brassTap()
    }

    func r16FlipB() {
        r16HourglassB = 4 - r16HourglassB
        SoundManager.shared.playBrassClick(); HapticsManager.shared.brassTap()
    }

    func r16FlipBoth() {
        r16HourglassA = 7 - r16HourglassA
        r16HourglassB = 4 - r16HourglassB
        SoundManager.shared.playBrassClick(); HapticsManager.shared.heavyMechanism()
    }

    func r16AdvanceSand() {
        let active = [r16HourglassA, r16HourglassB].filter { $0 > 0 }
        guard let dt = active.min() else {
            SoundManager.shared.playErrorThud()
            say("Both hourglasses are empty — flip at least one glass first!", "两只沙漏都流尽了，请先翻转至少一只沙漏！")
            return
        }
        if r16HourglassA > 0 { r16HourglassA -= dt }
        if r16HourglassB > 0 { r16HourglassB -= dt }
        r16Elapsed += dt
        SoundManager.shared.playSteamHiss(); HapticsManager.shared.tumblerTick()
        if r16Elapsed == 9 {
            flags.insert("r16_hourglass_solved"); overlay = nil; hintSpot = nil
            SoundManager.shared.playUnlockChime(); HapticsManager.shared.unlockSuccess()
            say("Exact IX (9 minutes) tripped the escapement! Roof sun-flap drops open (wide view updated) & expedition trunk unlatches!", "精准 9 分钟触发配重机关！帐篷顶采光帘拉开（全景同步更新），探险皮箱同步解锁！", ok: true)
        } else if r16Elapsed > 9 {
            r16ResetHourglass()
            SoundManager.shared.playErrorThud(); HapticsManager.shared.lockedError()
            say("Overshot 9 minutes — escapement reset! Remember you can flip an unfinished glass at any event.", "超过 9 分钟触发复位！记住可以在任意沙漏流尽瞬间立即翻转另一只未流完的沙漏。")
        }
    }

    func r16ResetHourglass() {
        r16HourglassA = 0; r16HourglassB = 0; r16Elapsed = 0
        SoundManager.shared.playTumblerTick()
    }

    // Room 16: 3-Vane Azimuth Lock (235° / 120° / 305°)
    func r16StepAzimuth(index: Int, delta: Int) {
        r16Azimuths[index] = (r16Azimuths[index] + delta + 360) % 360
        SoundManager.shared.playTumblerTick(); HapticsManager.shared.tumblerTick()
        if r16Azimuths == [235, 120, 305] {
            flags.insert("r16_compass_open"); overlay = nil; hintSpot = nil
            SoundManager.shared.playUnlockChime(); HapticsManager.shared.unlockSuccess()
            say("Magnetic bearings 235° · 120° · 305° locked! The brass compass pedestal drawer pops open revealing the Oasis Key!", "三组磁方位角 235° · 120° · 305° 精准锁定！罗盘底座抽屉弹开，露出绿洲营门钥匙！", ok: true)
        }
    }

    // Room 17: Coupled 3-Valve Pressure Equalization (V1=3, V2=4, V3=2 -> 15/15/15 bar)
    func r17StepValve(index: Int, delta: Int) {
        r17Valves[index] = max(0, min(6, r17Valves[index] + delta))
        SoundManager.shared.playGearMesh(); HapticsManager.shared.heavyMechanism()
        let v1 = r17Valves[0], v2 = r17Valves[1], v3 = r17Valves[2]
        let pA = 5 + 2 * v1 + v2
        let pB = 2 + v1 + 2 * v2 + v3
        let pC = 7 + v2 + 2 * v3
        if pA == 15 && pB == 15 && pC == 15 {
            flags.insert("r17_pressure_ok"); overlay = nil; hintSpot = nil
            SoundManager.shared.playUnlockChime(); HapticsManager.shared.unlockSuccess()
            say("ALL 3 BALLAST TANKS EQUALIZED AT 15 BAR! Red hull alarm cleared & emerald CRT sonar is LIVE!", "三座压载罐全部稳定在 15 bar 绿区！红色警报解除，深海荧光声呐屏正式上线！", ok: true)
        }
    }

    // Room 18: 5-Bell Acoustic Rope Sequence (4-1-5-3-2 = D-G-E-A-C)
    func r18PullBell(_ ropeNumber: Int) {
        // Acoustic pitch index by bell diameter: R2=C(0), R4=D(1), R5=E(2), R1=G(3), R3=A(4)
        let pitchMap = [1: 3, 2: 0, 3: 4, 4: 1, 5: 2]
        SoundManager.shared.playOrganPipe(index: pitchMap[ropeNumber] ?? 0)
        HapticsManager.shared.heavyMechanism()
        r18BellSeq.append(ropeNumber)
        if r18BellSeq.count == 5 {
            if r18BellSeq == [4, 1, 5, 3, 2] {
                flags.insert("r18_bells_solved"); overlay = nil; hintSpot = nil
                SoundManager.shared.playUnlockChime(); HapticsManager.shared.unlockSuccess()
                say("D → G → E → A → C resonated through the belfry! The ratchet chute drops a heavy Lead Counterweight Block!", "D → G → E → A → C 五音共鸣回荡钟楼！棘轮滑槽轰然落下一块八角铅配重块！", ok: true)
            } else {
                r18BellSeq = []
                SoundManager.shared.playErrorThud(); HapticsManager.shared.lockedError()
                say("Discordant chime — ratchet reset! Match larger bronze bells to lower pitches (C=Largest … A=Smallest).", "钟声失谐，棘轮复位！记住铜钟口径越大音高越低（最大=C … 最小=A）。")
            }
        }
    }

    // MARK: - Wave 2 Context-Aware Progressive Hints
    func nextHintW2() -> HintResult? {
        switch currentRoom {
        case .room11:
            if !flags.contains("r11_tongs_taken") {
                return HintResult(textEN: "Zoom into the left tokonoma alcove and pick up the Iron Hibashi Tongs.", textZH: "点左侧床之间壁龛放大，拾取锻铁火箸。", spotView: "room", spotX: 0.19, spotY: 0.44)
            }
            if !flags.contains("r11_shoji_open") {
                return HintResult(textEN: "Zoom into the closed shoji shutter in the center and slide it open to reveal the 4 kumiko crest shadows (Pine → Crane → Plum → Bamboo).", textZH: "点中央紧闭的障子木窗放大并推开，读出从左到右的四枚家纹光影（松→鹤→梅→竹）。", spotView: "room", spotX: 0.50, spotY: 0.36)
            }
            if !flags.contains("r11_tongs_in") && !flags.contains("r11_hearth_steam") {
                return HintResult(textEN: "Zoom into the sunken charcoal hearth, pick Hibashi Tongs, and place them in the ash pit.", textZH: "点下方地炉放大，选中「铁制火箸」放入炭灰中。", spotView: "room", spotX: 0.41, spotY: 0.84)
            }
            if !flags.contains("r11_hearth_steam") {
                return HintResult(textEN: "Tap the Hibashi Tongs again to rake glowing coals and steam the overhead scroll!", textZH: "再点一下火箸拨旺炭火烧沸铁壶，熏出上方挂轴的围棋提子规则！", spotView: "hearth", spotX: 0.50, spotY: 0.74)
            }
            if !flags.contains("r11_goban_open") {
                return HintResult(textEN: "Zoom into the kaya Go table, count each corner's captured White stones (Pine=7, Crane=4, Plum=5, Bamboo=3), and dial 7453 on the side lock!", textZH: "点榧木围棋盘放大，按松、鹤、梅、竹顺序数出各角提子数（7、4、5、3），在侧锁输入 7453！", spotView: "room", spotX: 0.66, spotY: 0.76)
            }
            if !flags.contains("r11_key_taken") {
                return HintResult(textEN: "Take the Hinoki Mortise Key from the opened kaya table drawer.", textZH: "拾取棋盘抽屉弹出的桧木暗锁匙。", spotView: "goban", spotX: 0.52, spotY: 0.78)
            }
            if !flags.contains("r11_door_key_in") {
                return HintResult(textEN: "Zoom into the far-right cedar fusuma door, pick Fusuma Key, and insert it.", textZH: "点最右侧杉木推拉门放大，选中「桧木暗锁匙」插进铁栓槽。", spotView: "room", spotX: 0.90, spotY: 0.46)
            }
            return HintResult(textEN: "Tap the inserted Fusuma Key to slide open the Kyoto tea house door!", textZH: "再点一下钥匙滑开障子门逃离京都茶室！", spotView: "door", spotX: 0.50, spotY: 0.56)

        case .room12:
            if !flags.contains("r12_corset_open") {
                return HintResult(textEN: "Zoom into the left corset mannequin and untangle the silk ribbons strictly top-to-bottom: R1 → L2 → L1 → R2.", textZH: "点左侧束身衣人台放大，按从最表层到最底层顺序解开丝带：R1 → L2 → L1 → R2。", spotView: "room", spotX: 0.14, spotY: 0.64)
            }
            if !flags.contains("r12_wrench_taken") {
                return HintResult(textEN: "Grab the Brass Mirror Wrench freed from the unlaced corset (and study the treble-clef aria on the right!).", textZH: "拾取脱落的黄铜镜铰扳手（顺便查看右侧高音谱号乐谱）。", spotView: "costume", spotX: 0.28, spotY: 0.58)
            }
            if !flags.contains("r12_wrench_in") && !flags.contains("r12_vanity_freed") {
                return HintResult(textEN: "Zoom into the 3-wing vanity mirror, pick Mirror Wrench, and clamp it onto the seized hinge.", textZH: "点中央三折梳妆镜放大，选中「黄铜镜铰扳手」卡住锈死铰链。", spotView: "room", spotX: 0.44, spotY: 0.60)
            }
            if !flags.contains("r12_vanity_freed") {
                return HintResult(textEN: "Tap the clamped Mirror Wrench again to loosen the vanity mirror wings.", textZH: "再点一下扳手拧松三折镜翼铰链。", spotView: "vanity", spotX: 0.38, spotY: 0.48)
            }
            if !flags.contains("r12_mirrors_aligned") {
                return HintResult(textEN: "Set the 3 mirror wings to +30° / 0° / -30° to bounce the spotlight straight onto the gilded wall mask!", textZH: "将三面镜翼角度调为 +30° / 0° / -30°，把强光反射到威尼斯面具上融化蜡封！", spotView: "vanity", spotX: 0.50, spotY: 0.48)
            }
            if !flags.contains("r12_mask_unlocked") {
                return HintResult(textEN: "Zoom into the glowing Venetian mask! Chromatic semitone widths of C4-G4(7), D4-F4(3), E4-A4(5), F4-B4(6) → Enter 7356!", textZH: "点发光的威尼斯金面具放大！四组连音双音半音跨度为 C-G(7)、D-F(3)、E-A(5)、F-B(6) → 输入 7356！", spotView: "room", spotX: 0.66, spotY: 0.36)
            }
            if !flags.contains("r12_key_taken") {
                return HintResult(textEN: "Grab the Baroque Gilded Stage Key inside the unlocked Venetian mask safe.", textZH: "拾取打开的面具暗格里的歌剧舞台金钥匙。", spotView: "mask", spotX: 0.65, spotY: 0.56)
            }
            if !flags.contains("r12_door_key_in") {
                return HintResult(textEN: "Zoom into the gilded ivory backstage door on the right, pick Stage Key, and insert it.", textZH: "点右侧镀金后台大门放大，选中「歌剧舞台金钥匙」插进锁孔。", spotView: "room", spotX: 0.85, spotY: 0.54)
            }
            return HintResult(textEN: "Tap the inserted Stage Key to unlock the Venetian opera backstage door!", textZH: "再点一下钥匙打开威尼斯歌剧院后台大门！", spotView: "door", spotX: 0.40, spotY: 0.55)

        case .room13:
            if !flags.contains("r13_reel_taken") || !flags.contains("r13_kit_taken") {
                return HintResult(textEN: "Zoom into the lower-left steel rewind bench and collect BOTH the Snapped 35mm Reel and Acetone Splice Kit.", textZH: "点左下角接片台放大，拾取「断裂 35mm 胶片盘」与「胶水剪接器」。", spotView: "room", spotX: 0.16, spotY: 0.75)
            }
            if !flags.contains("r13_film_repaired") {
                return HintResult(textEN: "Tap 🔍 on Snapped Reel, flip every strip so the optical track is on the LEFT, order K+0048→0064→0080→0096, pick Splice Kit, and tap Cement Splice!", textZH: "点道具栏「断裂胶片盘」的 🔍，将四段声轨全翻至左侧并按 K+0048→0096 排序，再选中「胶水剪接器」粘接！", spotView: nil, spotX: 0.5, spotY: 0.5)
            }
            if !flags.contains("r13_reel_in") {
                return HintResult(textEN: "Zoom into the Simplex 35mm projector, pick Spliced Reel, and mount it on the upper spindle.", textZH: "点中央放映机放大，选中「修复放映胶片盘」装到上方主轴。", spotView: "room", spotX: 0.44, spotY: 0.52)
            }
            if !flags.contains("r13_proj_running") {
                return HintResult(textEN: "Tap the mounted 35mm reel again to ignite the carbon arc and start projection!", textZH: "再点一下主轴上的胶片盘点燃碳弧灯开映！", spotView: "projector", spotX: 0.47, spotY: 0.16)
            }
            if !flags.contains("r13_key_taken") {
                return HintResult(textEN: "Pick up the Fire-Door Booth Key dropped into the projector's lower take-up tray.", textZH: "拾取掉进放映机下方收片槽里的防火门钥匙。", spotView: "projector", spotX: 0.52, spotY: 0.78)
            }
            if !flags.contains("r13_guard_open") {
                return HintResult(textEN: "Using 16 frames/ft on the porthole slates: (12×16)/24=8, (3×16)/16=3, (9×16)/24=6, (5×16)/16=5 → Enter 8365 on the door guard!", textZH: "按每英尺 16 帧换算观察窗四组片头：(12×16)/24=8、(3×16)/16=3、(9×16)/24=6、(5×16)/16=5 → 门锁输入 8365！", spotView: "room", spotX: 0.86, spotY: 0.54)
            }
            if !flags.contains("r13_door_key_in") {
                return HintResult(textEN: "Pick Booth Key from your toolbox and insert it into the exposed fire-door keyhole.", textZH: "选中「放映室防火门钥匙」插进露出的钢门锁孔。", spotView: "door", spotX: 0.68, spotY: 0.72)
            }
            return HintResult(textEN: "Tap the inserted Booth Key to swing open the steel cinema booth door!", textZH: "再点一下钥匙推开放映室防火铁门！", spotView: "door", spotX: 0.68, spotY: 0.72)

        case .room14:
            if !flags.contains("r14_heatgun_taken") {
                return HintResult(textEN: "Zoom into the left steel utility rack and grab the red 220V Industrial Heat Gun.", textZH: "点左侧钢壁挂架放大，取下红色 220V 工业热风枪。", spotView: "room", spotX: 0.16, spotY: 0.46)
            }
            if !flags.contains("r14_power_on") {
                return HintResult(textEN: "Zoom into the dual-bus control panel and partition all 6 switches: Bus A = 25+80+115 (220V), Bus B = 15+40+55 (110V)!", textZH: "点双母线电压配电屏放大，精确分配 6 个开关：Bus A = 25+80+115 (220V)，Bus B = 15+40+55 (110V)！", spotView: "room", spotX: 0.39, spotY: 0.58)
            }
            if !flags.contains("r14_locker_open") {
                return HintResult(textEN: "Check the flashing crimson pylon through the window: International Morse ....- / ----. / ..--- / --... = 4927! Enter 4927 on the left wall steel locker.", textZH: "查看窗外闪烁的雪峰红灯塔：国际摩斯码 ....- / ----. / ..--- / --... = 4927！在左侧钢柜输入 4927。", spotView: "room", spotX: 0.16, spotY: 0.46)
            }
            if !flags.contains("r14_key_taken") {
                return HintResult(textEN: "Grab the brass Cable-Car Hatch Key inside the unlocked steel locker.", textZH: "拾取打开的应急钢柜里的缆车站舱门钥匙。", spotView: "gear", spotX: 0.70, spotY: 0.56)
            }
            if !flags.contains("r14_heatgun_in") && !flags.contains("r14_door_thawed") {
                return HintResult(textEN: "Zoom into the ice-encased exit hatch, pick 220V Heat Gun, and plug it in to aim at the frozen padlock.", textZH: "点右侧冰封舱门放大，选中「220V 工业热风枪」接电对准冰封挂锁。", spotView: "room", spotX: 0.90, spotY: 0.52)
            }
            if !flags.contains("r14_door_thawed") {
                return HintResult(textEN: "Tap the plugged-in Heat Gun again to blast hot air and melt the glacial ice block!", textZH: "再点一下热风枪吹化挂锁上的厚冰块！", spotView: "door", spotX: 0.58, spotY: 0.56)
            }
            if !flags.contains("r14_door_key_in") {
                return HintResult(textEN: "Pick Hatch Key in your toolbox and insert it into the thawed brass storm padlock.", textZH: "选中「缆车站舱门钥匙」插进融冰后的挂锁孔。", spotView: "door", spotX: 0.49, spotY: 0.58)
            }
            return HintResult(textEN: "Tap the inserted Hatch Key to open the Alpine cable-car station door!", textZH: "再点一下钥匙打开雪山缆车站舱门！", spotView: "door", spotX: 0.49, spotY: 0.58)

        case .room15:
            if !flags.contains("r15_ink_taken") {
                return HintResult(textEN: "Zoom into the left imposing stone & ink slab — grab Black Ink Tin and spot the 4 upside-down mirrored lead sorts (K·E·R·N).", textZH: "点左侧大理石拼版台放大——拾取「印刷黑墨盒」，并辨认镜像铅字中每行倒置的字母（K·E·R·N）。", spotView: "room", spotX: 0.16, spotY: 0.74)
            }
            if !flags.contains("r15_typecase_open") {
                return HintResult(textEN: "Zoom into the oak California typecase and dial KERN on the 4-ring brass letter cylinder!", textZH: "点加州活字木柜放大，在四环字母密码锁拨出 KERN！", spotView: "room", spotX: 0.42, spotY: 0.58)
            }
            if !flags.contains("r15_brayer_taken") {
                return HintResult(textEN: "Take the clean Dry Rubber Brayer from the unlocked typecase drawer.", textZH: "拾取活字柜绿绒抽屉里的干橡胶油墨滚筒。", spotView: "typecase", spotX: 0.50, spotY: 0.54)
            }
            if !flags.contains("r15_brayer_inked") {
                return HintResult(textEN: "Tap 🔍 on Dry Brayer in toolbox, then pick Black Ink Tin and tap the rubber roller to ink it!", textZH: "点道具栏「干橡胶滚筒」的 🔍，再选中「印刷黑墨盒」点击滚筒蘸墨！", spotView: nil, spotX: 0.5, spotY: 0.5)
            }
            if !flags.contains("r15_press_inked") && !flags.contains("r15_press_pulled") {
                return HintResult(textEN: "Zoom into the Albion proof press, pick Inked Brayer, and roll ink over the copper printing bed.", textZH: "点阿尔比恩打样机放大，选中「蘸墨滚筒」涂黑铜版。", spotView: "room", spotX: 0.64, spotY: 0.58)
            }
            if !flags.contains("r15_press_pulled") {
                return HintResult(textEN: "Tap the press lever again to pull a crisp 36 PT proof sheet & release the Shop Key!", textZH: "再点一下拉动铸铁打样手柄，印出 36 PT 清样并弹出大门钥匙！", spotView: "press", spotX: 0.53, spotY: 0.74)
            }
            if !flags.contains("r15_key_taken") {
                return HintResult(textEN: "Grab the Victorian Shop Key on the press tray (and inspect the 36 PT broadsheet proof above!).", textZH: "拾取印刷机托盘里的铁门钥匙（并点击上方白纸查看 36 PT 清样）。", spotView: "press", spotX: 0.53, spotY: 0.76)
            }
            if !flags.contains("r15_shield_open") {
                return HintResult(textEN: "36 PT ÷ lines: ¶=9, §=6, †=4, ‡=3. Remap to door order † ¶ ‡ § → Enter 4936 on the carriage door!", textZH: "36 PT 除以行数：¶=9、§=6、†=4、‡=3，按门锁顺序 † ¶ ‡ § 重排输入 4936！", spotView: "room", spotX: 0.88, spotY: 0.54)
            }
            if !flags.contains("r15_door_key_in") {
                return HintResult(textEN: "Pick Shop Key from your toolbox and insert it into the carriage door keyhole.", textZH: "选中「印刷坊铁门钥匙」插进露出的锁孔。", spotView: "door", spotX: 0.65, spotY: 0.62)
            }
            return HintResult(textEN: "Tap the inserted Shop Key to step out onto Victorian Fleet Street!", textZH: "再点一下钥匙步出维多利亚舰队街印刷坊！", spotView: "door", spotX: 0.65, spotY: 0.62)

        case .room16:
            if !flags.contains("r16_hourglass_solved") {
                return HintResult(textEN: "Zoom into the left field table & dual hourglasses: t=0 Flip Both → Advance(4m) → Flip 4m → Advance(3m, total 7m) → Flip 7m → Advance(1m, total 8m) → Flip 7m → Advance(1m = 9m)!", textZH: "点左侧测绘台双沙漏：t=0 双翻→推进(4分)→翻4分→推进(7分)→翻7分→推进(8分)→翻7分→推进(精准9分)！", spotView: "room", spotX: 0.16, spotY: 0.72)
            }
            if !flags.contains("r16_needle_taken") {
                return HintResult(textEN: "Zoom into the unlatched leather expedition trunk and take the Magnetized Compass Needle.", textZH: "点已解锁的探险皮箱放大，拾取磁化罗盘指针。", spotView: "room", spotX: 0.43, spotY: 0.74)
            }
            if !flags.contains("r16_needle_in") {
                return HintResult(textEN: "Zoom into the sunlit brass azimuth compass tripod, pick Compass Needle, and seat it on the center pivot.", textZH: "点阳光照射的黄铜方位罗盘放大，选中「磁化罗盘指针」装上中心宝石轴。", spotView: "room", spotX: 0.64, spotY: 0.64)
            }
            if !flags.contains("r16_compass_open") {
                return HintResult(textEN: "Egyptian rubbing bearings: Obelisk 248°, Oasis 133°, Sphinx 318°. Subtract +13° E magnetic declination → Set compass vanes to 235° / 120° / 305°!", textZH: "石碑拓片古埃及真方位角：方尖碑 248°、绿洲 133°、狮身人面像 318°。减去东偏 13° 磁偏角 → 调至 235° / 120° / 305°！", spotView: "compass", spotX: 0.49, spotY: 0.34)
            }
            if !flags.contains("r16_key_taken") {
                return HintResult(textEN: "Take the brass Oasis Key from the popped-open compass pedestal drawer.", textZH: "拾取罗盘底座弹出的绿洲营门钥匙。", spotView: "compass", spotX: 0.57, spotY: 0.74)
            }
            if !flags.contains("r16_door_key_in") {
                return HintResult(textEN: "Zoom into the right timber oasis door, pick Oasis Key, and insert it.", textZH: "点右侧绿洲木门放大，选中「绿洲营门钥匙」插进锁孔。", spotView: "room", spotX: 0.86, spotY: 0.52)
            }
            return HintResult(textEN: "Tap the inserted Oasis Key to step out into the sunlit Sahara oasis!", textZH: "再点一下钥匙推开木门步入撒哈拉阳光绿洲！", spotView: "door", spotX: 0.65, spotY: 0.59)

        case .room17:
            if !flags.contains("r17_pin_taken") {
                return HintResult(textEN: "Zoom into the far-left chart console and pick up the stainless Steel Shear Pin.", textZH: "点最左侧海图工作台放大，拾取高强钢剪切销。", spotView: "room", spotX: 0.17, spotY: 0.56)
            }
            if !flags.contains("r17_pressure_ok") {
                return HintResult(textEN: "Zoom into the center-left 3-tank pressure manifold and solve the linear valve system: V1=3, V2=4, V3=2 (all gauges = 15 bar)!", textZH: "点中左侧三罐压力阀组放大，解三元线性方程调至 V1=3、V2=4、V3=2（三表全达 15 bar）！", spotView: "room", spotX: 0.35, spotY: 0.46)
            }
            if !flags.contains("r17_locker_open") {
                return HintResult(textEN: "Check the live emerald CRT sonar! 3-circle trilateration gives A=(5,7) and B=(4,6) → Enter 5746 on the far-left console steel locker!", textZH: "查看通电的荧光声呐屏！三圆交汇定位 A=(5,7)、B=(4,6) → 在最左侧工作台钢柜输入 5746！", spotView: "room", spotX: 0.54, spotY: 0.52)
            }
            if !flags.contains("r17_wheel_taken") {
                return HintResult(textEN: "Take the heavy Cast-Iron Hatch Wheel from the opened equipment locker.", textZH: "拾取设备柜里的重型铸铁舱门手轮。", spotView: "console", spotX: 0.68, spotY: 0.56)
            }
            if !flags.contains("r17_wheel_pinned") {
                return HintResult(textEN: "Tap 🔍 on Hatch Wheel in toolbox, then pick Shear Pin and tap the center hub to assemble the Pinned Wheel!", textZH: "点道具栏「铸铁手轮」的 🔍，再选中「高强钢剪切销」点击轮毂组装成「装销水密手轮」！", spotView: nil, spotX: 0.5, spotY: 0.5)
            }
            if !flags.contains("r17_wheel_in") {
                return HintResult(textEN: "Zoom into the right circular pressure hatch, pick Pinned Wheel, and mount it on the center spindle.", textZH: "点右侧圆形水密舱门放大，选中「装销水密手轮」装上中央花键轴。", spotView: "room", spotX: 0.80, spotY: 0.54)
            }
            return HintResult(textEN: "Tap the mounted Pinned Wheel to spin retract the hydraulic dogs & escape the abyssal pod!", textZH: "再点一下手轮逆时针旋转收回液压门栓，逃出深海潜水球！", spotView: "hatch", spotX: 0.50, spotY: 0.50)

        case .room18:
            if !flags.contains("r18_crank_taken") {
                return HintResult(textEN: "Zoom into the left stained-glass rose window wall and pick up the Iron Louvre Crank on the stone ledge.", textZH: "点左侧玫瑰花窗墙放大，拾取石台上的锻铁百叶摇柄。", spotView: "room", spotX: 0.17, spotY: 0.38)
            }
            if !flags.contains("r18_crank_in") && !flags.contains("r18_shutter_open") {
                return HintResult(textEN: "Pick Louvre Crank in toolbox and fit it onto the square iron gearbox directly under the rose window.", textZH: "选中「锻铁百叶摇柄」套上玫瑰花窗正下方的方形齿轮箱。", spotView: "shutter", spotX: 0.50, spotY: 0.65)
            }
            if !flags.contains("r18_shutter_open") {
                return HintResult(textEN: "Tap the mounted Louvre Crank again to swing open the stained-glass storm shutters!", textZH: "再点一下摇柄摇开彩绘花窗防风百叶，引阳光照亮日晷！", spotView: "shutter", spotX: 0.50, spotY: 0.65)
            }
            if !flags.contains("r18_bells_solved") {
                return HintResult(textEN: "Sundial modular angles from 72°(D) with +144°,-72°,+144°,+72° → D-G-E-A-C! By bell diameter (Largest=C..Smallest=A), pull ropes 4 → 1 → 5 → 3 → 2!", textZH: "地面日晷从 72°(D) 按 +144°、-72°、+144°、+72° 模运算得 D-G-E-A-C！按铜钟口径音高依次拉动钟绳 4 → 1 → 5 → 3 → 2！", spotView: "room", spotX: 0.62, spotY: 0.36)
            }
            if !flags.contains("r18_weight_taken") {
                return HintResult(textEN: "Pick up the heavy octagonal Lead Counterweight Block dropped below the bell ropes.", textZH: "拾取钟绳下方落出的八角铅配重块。", spotView: "ropes", spotX: 0.50, spotY: 0.78)
            }
            if !flags.contains("r18_weight_in") {
                return HintResult(textEN: "Zoom into the bottom-right oak floor trapdoor, pick Lead Weight, and hook it onto the overhead pulley cleat.", textZH: "点右下角橡木地窖活板门放大，选中「八角铅配重块」挂上头顶滑轮铁钩。", spotView: "room", spotX: 0.80, spotY: 0.80)
            }
            return HintResult(textEN: "Tap the hooked Lead Counterweight to release the cleat and hoist open the cathedral trapdoor!", textZH: "再点一下铅配重块松开卡销拉起活板门，通关哥特教堂钟楼！", spotView: "trapdoor", spotX: 0.50, spotY: 0.36)

        default:
            return nil
        }
    }
}
