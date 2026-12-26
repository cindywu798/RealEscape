import SwiftUI

// MARK: - Wave 3 (Rooms 19–28) Expert & Grandmaster Photorealistic Escape Engine
extension RealEscapeStore {

    func resetWave3State() {
        r19FocusV = 100
        r19ExposeSec = 4
        r19BathStep = 0
        r20LogicBits = [false, false, false, false]
        r20GasTurns = [0, 0, 0]
        r21ClampSeq = []
        r21ViolinIdx = 0
        r23BpmIdx = 0
        r23PianoSeq = []
        r24DividerSpan = 8
        r24LeverNotch = 1
        r25WheelVal = 0
        r25WheelDir = "R"
        r25WheelStops = []
        r26KilnHours = [1, 1, 1]
        r26PrismBeams = [true, true, true]
        r27CaesarShift = 0
        r27LetterDials = [0, 0, 0, 0]
        r28SextantDeg = 60
    }

    func wave3IntroNarration() {
        switch currentRoom {
        case .room19:
            say("Analog Photo Darkroom — switch between white light and ruby safelight, focus the 50mm enlarger, fix the silver-halide contact sheet, and unlock the light-trap door.", "胶片冲洗暗房——在白光与红光安全灯间切换滤色、校准 50mm 放大机曝光并定影相纸，破解旋转遮光门。")
        case .room20:
            say("Orbital Airlock Chamber — solve the 4-gate IEEE Boolean circuit, balance the 3-gas Dalton partial-pressure manifold to 100 kPa, and turn both flight keys.", "轨道空间站气闸舱——解开四门 IEEE 布尔逻辑电路、配平三气路 100 kPa 道尔顿分压，并转动双指令钥匙开舱。")
        case .room21:
            say("Florentine Violin Luthier Workshop — release the hide-glue clamps in balanced order, gauge all four F-hole ratios with the caliper, and rank the strings by pitch.", "佛罗伦萨小提琴制琴工坊——按应力平衡顺序松开木胶夹、用游标卡尺测量四琴 F 孔比例，并按琴弦音高排定密码。")
        case .room22:
            say("Royal Apothecary Poison Archive — test the four colorless poisons with universal litmus reagent and convert the 1742 Latin pharmacopoeia dosages into scruples.", "皇家药剂毒物档案室——用通用石蕊试剂测出四瓶无色毒液的酸碱色谱，并将 1742 拉丁药典处方换算为吩。")
        case .room23:
            say("Vienna Grand Piano Salon — calibrate the Maelzel pyramid metronome to the 3/4 waltz plaque, step chromatically across the Bösendorfer keys, and unlatch the soundboard.", "维也纳三角钢琴沙龙——按华尔兹铭牌校准梅尔采尔节拍器、在贝森朵夫琴键上按半音步进弹奏，并钩开音板暗格。")
        case .room24:
            say("Baroque Marble Restoration Studio — illuminate the Carrara torso under conservation UV light, measure fracture spans with the Golden Dividers, and balance the 18 kg pedestal lever.", "巴洛克大理石修复工作室——用紫外灯显影卡拉拉雕像荧光裂纹、以黄金比例规换算刻度，并用杠杆平衡 18 kg 底座。")
        case .room25:
            say("Imperial Goldsmith Fabergé Studio — assemble the platinum-and-gold winding key, bloom open the ruby guilloché egg, and compute the 24K alloy purity wheel.", "帝国金匠法贝热工坊——拼装铂金纯金上链匙、绽放红宝石珐琅彩蛋，并计算四组加权 K 金纯度解开丝绒保险箱。")
        case .room26:
            say("Venetian Murano Glassblowing Studio — program the 3-stage soda-lime annealing ramp, fish the iron key from the cooled flue, and mix sunlit RGB Murano prisms.", "威尼斯穆拉诺玻璃吹制工坊——按降温斜率设定三段退火曲线、用铁吹管从冷却烟道钩出钥匙，并混合 RGB 棱镜光解码。")
        case .room27:
            say("Oxford Rare Manuscripts Scriptorium — unchain the illuminated medieval folio, extract the gilded marginalia acrostic, and decrypt it on the brass Caesar disk.", "牛津古籍抄本室——拔销解开铁链羊皮巨典、提取泥金首字母藏头密文，并用同心黄铜凯撒盘破译圣物匣。")
        case .room28:
            say("Dutch Maritime Cartography Hall — mount the brass sextant arm to sight the equinox noon sun, combine with 14:20 GMT and Blaeu dead-reckoning to unlock the VOC cryptex.", "荷兰航海制图厅——装配黄铜六分仪观测春分正午太阳高度，结合 14:20 GMT 与布劳海图航迹推算解开东印度密码筒。")
        default:
            break
        }
    }

    func selectWave3Combine(_ id: String) -> Bool {
        // Room 25: Holding Gold Pinion and tapping Egg Key Stem opens Fabergé Gear-Key Assembly
        if selectedItem == "eggPinion" && id == "eggStem" && overlay != .inspectEggKey {
            overlay = .inspectEggKey
            SoundManager.shared.playBrassClick()
            say("Inspecting Egg Key Stem — tap the jeweled square arbor directly with Gold Pinion to assemble the Egg Wind Key!", "放大蛋钥匙主轴——直接点击方轴末端装上法贝热金齿轮！")
            return true
        }
        return false
    }

    func inspectWave3Item(_ id: String) -> Bool {
        if id == "eggStem" {
            overlay = .inspectEggKey
            return true
        }
        return false
    }

    // MARK: - Wave 3 View Titles
    var currentViewTitleW3: String? {
        switch (currentRoom, view) {
        case (.room19, "bench"): return L("Safelight Switchboard & Paper Box", "安全灯配电盒与相纸台")
        case (.room19, "enlarger"): return L("Beseler 50mm Photo Enlarger", "Beseler 50mm 垂直放大机")
        case (.room19, "trays"): return L("3-Tray Stainless Chemical Sink", "三联不锈钢显影冲洗槽")
        case (.room19, "door"): return L("Revolving Darkroom Light-Trap Door", "旋转遮光暗房门")

        case (.room20, "locker"): return L("EVA Suit Locker & IEEE Logic Board", "宇航服柜与布尔逻辑电路板")
        case (.room20, "gas"): return L("3-Axis Life-Support Gas Manifold", "三气路生命维持混气面板")
        case (.room20, "cupola"): return L("Armored Earth Cupola & Mag-Vault", "弧形观地穹顶窗与磁力暗格")
        case (.room20, "airlock"): return L("Dual-Key Orbital Bulkhead Airlock", "双钥匙圆形气闸舱门")

        case (.room21, "bench"): return L("Clamped Spruce Luthier Workbench", "木胶夹紧云杉制琴工作台")
        case (.room21, "rack"): return L("Suspended Master Violins Rack", "悬挂大师提琴面板架")
        case (.room21, "pegbox"): return L("4-String Tuning Cradle & Case Lock", "四弦调音琴头座与琴盒锁")
        case (.room21, "door"): return L("Carved Walnut Workshop Door", "雕花胡桃木琴坊大门")

        case (.room22, "table"): return L("Marble Slab & 4 Crystal Poison Phials", "大理石研钵台与四支毒液瓶")
        case (.room22, "ledger"): return L("1742 Latin Pharmacopoeia Lectern", "1742 哈布斯堡拉丁药典架")
        case (.room22, "leadcab"): return L("Wax-Sealed Lead Specimen Cabinet", "红蜡铅封防毒标本铁柜")
        case (.room22, "door"): return L("Iron-Banded Imperial Archive Door", "包铁皇家档案室大门")

        case (.room23, "mantel"): return L("Marble Mantel & Maelzel Metronome", "大理石壁炉与梅尔采尔节拍器")
        case (.room23, "keyboard"): return L("Bösendorfer Concert Grand Keyboard", "贝森朵夫三角钢琴琴键")
        case (.room23, "soundboard"): return L("Golden Cast-Iron Harp & Soundboard", "金色铸铁琴弦与音板暗格")
        case (.room23, "door"): return L("Gilded Viennese Double Salon Doors", "维也纳镀金双开沙龙门")

        case (.room24, "statue"): return L("Carrara Marble Torso & UV Hood", "卡拉拉大理石雕像与紫外灯罩")
        case (.room24, "dividers"): return L("Drafting Slab & Golden Dividers", "大理石绘图台与黄金比例规")
        case (.room24, "pedestal"): return L("Travertine Pedestal Torque Lever", "洞石雕像底座与杠杆舱")
        case (.room24, "door"): return L("Arched Travertine Atelier Doors", "拱形洞石雕塑庭院门")

        case (.room25, "bench"): return L("Goldsmith Bench & 24K Alloy Slips", "法贝热金匠台与纯度熔金单")
        case (.room25, "egg"): return L("Ruby Guilloché Imperial Egg", "红宝石珐琅皇家彩蛋")
        case (.room25, "safe"): return L("Velvet-Framed 24K Karat Safe", "暗壁 24K 纯度转轮丝绒保险箱")
        case (.room25, "door"): return L("Gilded Mahogany Imperial Salon Door", "圣彼得堡镀金红木沙龙门")

        case (.room26, "kiln"): return L("Brick Annealing Kiln (Lehr)", "砖砌三段程序退火窑")
        case (.room26, "prisms"): return L("Lagoon Window RGB Murano Prisms", "临海彩玻 RGB 三原色棱镜窗")
        case (.room26, "furnace"): return L("Glory-Hole Brick Furnace Flue", "炽热熔炉砖砌烟道")
        case (.room26, "door"): return L("Murano Canal Warehouse Door", "威尼斯运河畔铁栓木门")

        case (.room27, "codex"): return L("Iron-Chained Illuminated Folio", "铁链锁闭泥金羊皮巨典")
        case (.room27, "wheel"): return L("Scholar's Desk & Brass Caesar Disk", "抄写台与同心黄铜凯撒盘")
        case (.room27, "reliquary"): return L("Brass 4-Ring Letter Reliquary", "四环黄铜字母圣物匣")
        case (.room27, "door"): return L("Gothic Oak Cloister Door", "哥特式橡木修道院大门")

        case (.room28, "chart"): return L("VOC Blaeu Chart Table & Chronometer", "东印度布劳海图桌与天文钟")
        case (.room28, "window"): return L("Harbor Window & Brass Marine Sextant", "临港铅框窗与黄铜六分仪")
        case (.room28, "maptube"): return L("Cylindrical Brass Map-Tube Cryptex", "黄铜圆柱密码海图筒")
        case (.room28, "door"): return L("Amsterdam VOC Harbor-Hall Doors", "阿姆斯特丹航海大厅铜钉门")
        default: return nil
        }
    }

    // MARK: - Wave 3 Photo Assets (100% Wide-Shot Consistency)
    var currentPhotoNameW3: String? {
        switch currentRoom {
        case .room19:
            switch view {
            case "room": return flags.contains("r19_red_light") ? "r19_room_red" : "r19_room_white"
            case "bench": return flags.contains("r19_red_light") ? "r19_bench_red" : "r19_bench_white"
            case "enlarger": return flags.contains("r19_red_light") ? "r19_enlarger_red" : "r19_enlarger_white"
            case "trays": return flags.contains("r19_red_light") ? "r19_trays_red" : "r19_trays_white"
            case "door": return flags.contains("r19_door_open") ? "r19_door_open" : "r19_door_closed"
            default: return flags.contains("r19_red_light") ? "r19_room_red" : "r19_room_white"
            }

        case .room20:
            switch view {
            case "room": return flags.contains("r20_gas_ok") ? "r20_room_safe" : "r20_room_alarm"
            case "locker": return flags.contains("r20_gas_ok") ? "r20_locker_safe" : "r20_locker_alarm"
            case "gas": return flags.contains("r20_gas_ok") ? "r20_gas_safe" : "r20_gas_alarm"
            case "cupola": return flags.contains("r20_gas_ok") ? "r20_cupola_safe" : "r20_cupola_alarm"
            case "airlock": return flags.contains("r20_door_open") ? "r20_airlock_open" : "r20_airlock_closed"
            default: return flags.contains("r20_gas_ok") ? "r20_room_safe" : "r20_room_alarm"
            }

        case .room21:
            switch view {
            case "room": return flags.contains("r21_bench_open") ? "r21_room_changed" : "r21_room_main"
            case "bench": return flags.contains("r21_bench_open") ? "r21_bench_open" : "r21_bench_clamped"
            case "rack": return "r21_rack_idle"
            case "pegbox": return flags.contains("r21_pegbox_open") ? "r21_pegbox_open" : "r21_pegbox_idle"
            case "door": return flags.contains("r21_door_open") ? "r21_door_open" : "r21_door_closed"
            default: return "r21_room_main"
            }

        case .room22:
            switch view {
            case "room": return flags.contains("r22_leadcab_open") ? "r22_room_changed" : "r22_room_main"
            case "table": return flags.contains("r22_litmus_done") ? "r22_table_litmus" : "r22_table_idle"
            case "ledger": return "r22_ledger_idle"
            case "leadcab": return flags.contains("r22_leadcab_open") ? "r22_leadcab_open" : "r22_leadcab_closed"
            case "door": return flags.contains("r22_door_open") ? "r22_door_open" : "r22_door_closed"
            default: return "r22_room_main"
            }

        case .room23:
            switch view {
            case "room": return flags.contains("r23_lid_open") ? "r23_room_changed" : "r23_room_main"
            case "mantel": return flags.contains("r23_metro_ok") ? "r23_mantel_active" : "r23_mantel_idle"
            case "keyboard": return "r23_keyboard_idle"
            case "soundboard": return flags.contains("r23_soundboard_open") ? "r23_soundboard_open" : "r23_soundboard_idle"
            case "door": return flags.contains("r23_door_open") ? "r23_door_open" : "r23_door_closed"
            default: return "r23_room_main"
            }

        case .room24:
            switch view {
            case "room": return flags.contains("r24_uv_on") ? "r24_room_uv" : "r24_room_main"
            case "statue": return flags.contains("r24_uv_on") ? "r24_statue_uv" : "r24_statue_day"
            case "dividers": return "r24_dividers_idle"
            case "pedestal": return flags.contains("r24_pedestal_lifted") ? "r24_pedestal_open" : "r24_pedestal_locked"
            case "door": return flags.contains("r24_door_open") ? "r24_door_open" : "r24_door_closed"
            default: return "r24_room_main"
            }

        case .room25:
            switch view {
            case "room": return flags.contains("r25_egg_open") ? "r25_room_changed" : "r25_room_main"
            case "bench": return "r25_bench_idle"
            case "egg": return flags.contains("r25_egg_open") ? "r25_egg_open" : "r25_egg_closed"
            case "safe": return flags.contains("r25_safe_open") ? "r25_safe_open" : "r25_safe_closed"
            case "door": return flags.contains("r25_door_open") ? "r25_door_open" : "r25_door_closed"
            default: return "r25_room_main"
            }

        case .room26:
            switch view {
            case "room": return flags.contains("r26_kiln_cooled") ? "r26_room_cool" : "r26_room_hot"
            case "kiln": return flags.contains("r26_kiln_cooled") ? "r26_kiln_cool" : "r26_kiln_hot"
            case "prisms": return flags.contains("r26_kiln_cooled") ? "r26_prisms_lit" : "r26_prisms_idle"
            case "furnace": return "r26_furnace_idle"
            case "door": return flags.contains("r26_door_open") ? "r26_door_open" : "r26_door_closed"
            default: return flags.contains("r26_kiln_cooled") ? "r26_room_cool" : "r26_room_hot"
            }

        case .room27:
            switch view {
            case "room": return flags.contains("r27_codex_open") ? "r27_room_changed" : "r27_room_main"
            case "codex": return flags.contains("r27_codex_open") ? "r27_codex_open" : "r27_codex_chained"
            case "wheel": return "r27_desk_wheel"
            case "reliquary": return flags.contains("r27_reliquary_open") ? "r27_reliquary_open" : "r27_reliquary_closed"
            case "door": return flags.contains("r27_door_open") ? "r27_door_open" : "r27_door_closed"
            default: return "r27_room_main"
            }

        case .room28:
            switch view {
            case "room": return flags.contains("r28_window_open") ? "r28_room_changed" : "r28_room_main"
            case "chart": return "r28_chart_idle"
            case "window": return flags.contains("r28_window_open") ? "r28_window_open" : "r28_window_closed"
            case "maptube": return flags.contains("r28_maptube_open") ? "r28_maptube_open" : "r28_maptube_closed"
            case "door": return flags.contains("r28_door_open") ? "r28_door_open" : "r28_door_closed"
            default: return "r28_room_main"
            }

        default: return nil
        }
    }

    // MARK: - Wave 3 Transparent PNG Prop Overlays
    var currentScenePropsW3: [ScenePropOverlay] {
        var props: [ScenePropOverlay] = []
        switch (currentRoom, view) {
        // === ROOM 19: Analog Photo Darkroom ===
        case (.room19, "bench"):
            if flags.contains("r19_red_light") && !flags.contains("r19_paper_taken") {
                props.append(ScenePropOverlay(id: "r19_bpaper", assetName: "prop_blank_paper", x: 0.69, y: 0.82, width: 0.20, height: 0.14, rotation: -4))
            }
        case (.room19, "enlarger"):
            if flags.contains("r19_paper_in") && !flags.contains("r19_exposed") {
                props.append(ScenePropOverlay(id: "r19_epaper_in", assetName: "prop_blank_paper", x: 0.49, y: 0.80, width: 0.22, height: 0.13, rotation: 0, isInsertedLock: true, turnDegrees: 0))
            }
        case (.room19, "trays"):
            if flags.contains("r19_print_in_bath") {
                let trayX: CGFloat = r19BathStep >= 3 ? 0.79 : (r19BathStep == 2 ? 0.50 : 0.21)
                props.append(ScenePropOverlay(id: "r19_print_bath", assetName: "prop_exposed_paper", x: trayX, y: 0.61, width: 0.15, height: 0.18, rotation: -4, isInsertedLock: !flags.contains("r19_print_fixed"), turnDegrees: 8))
            }

        // === ROOM 20: Orbital Airlock Chamber ===
        case (.room20, "locker"):
            if flags.contains("r20_logic_ok") && !flags.contains("r20_blue_taken") {
                props.append(ScenePropOverlay(id: "r20_bkey", assetName: "prop_blue_key", x: 0.71, y: 0.66, width: 0.12, height: 0.16, rotation: 72))
            }
        case (.room20, "cupola"):
            if flags.contains("r20_gas_ok") && !flags.contains("r20_gold_taken") {
                props.append(ScenePropOverlay(id: "r20_gkey", assetName: "prop_gold_key", x: 0.68, y: 0.80, width: 0.12, height: 0.16, rotation: 76))
            }
        case (.room20, "airlock"):
            if flags.contains("r20_blue_in") && !flags.contains("r20_door_open") {
                props.append(ScenePropOverlay(id: "r20_bkey_in", assetName: "prop_blue_key", x: 0.35, y: 0.50, width: 0.10, height: 0.16, rotation: 0, isInsertedLock: true, turnDegrees: 90))
            }
            if flags.contains("r20_gold_in") && !flags.contains("r20_door_open") {
                props.append(ScenePropOverlay(id: "r20_gkey_in", assetName: "prop_gold_key", x: 0.65, y: 0.50, width: 0.10, height: 0.16, rotation: 0, isInsertedLock: true, turnDegrees: -90))
            }

        // === ROOM 21: Florentine Violin Luthier Workshop ===
        case (.room21, "bench"):
            if flags.contains("r21_bench_open") && !flags.contains("r21_caliper_taken") {
                props.append(ScenePropOverlay(id: "r21_cal", assetName: "prop_brass_caliper", x: 0.63, y: 0.59, width: 0.22, height: 0.24, rotation: 20))
            }
        case (.room21, "rack"):
            if flags.contains("r21_caliper_in") {
                props.append(ScenePropOverlay(id: "r21_cal_in", assetName: "prop_brass_caliper", x: 0.50, y: 0.68, width: 0.16, height: 0.18, rotation: 12))
            }
        case (.room21, "pegbox"):
            if flags.contains("r21_pegbox_open") && !flags.contains("r21_key_taken") {
                props.append(ScenePropOverlay(id: "r21_lkey", assetName: "prop_atelier_key", x: 0.72, y: 0.57, width: 0.14, height: 0.18, rotation: 78))
            }
        case (.room21, "door"):
            if flags.contains("r21_door_key_in") && !flags.contains("r21_door_open") {
                props.append(ScenePropOverlay(id: "r21_dkey_in", assetName: "prop_atelier_key", x: 0.30, y: 0.52, width: 0.09, height: 0.15, rotation: 0, isInsertedLock: true, turnDegrees: 90))
            }

        // === ROOM 22: Royal Apothecary Poison Archive ===
        case (.room22, "ledger"):
            if !flags.contains("r22_litmus_taken") {
                props.append(ScenePropOverlay(id: "r22_lit", assetName: "prop_litmus_vial", x: 0.68, y: 0.68, width: 0.13, height: 0.19, rotation: 24))
            }
        case (.room22, "table"):
            if flags.contains("r22_litmus_in") && !flags.contains("r22_litmus_done") {
                props.append(ScenePropOverlay(id: "r22_vial_in", assetName: "prop_litmus_vial", x: 0.50, y: 0.28, width: 0.13, height: 0.19, rotation: -34, isInsertedLock: true, turnDegrees: -48))
            }
        case (.room22, "leadcab"):
            if flags.contains("r22_leadcab_open") && !flags.contains("r22_key_taken") {
                props.append(ScenePropOverlay(id: "r22_akey", assetName: "prop_cellar_key", x: 0.50, y: 0.60, width: 0.13, height: 0.17, rotation: 84))
            }
        case (.room22, "door"):
            if flags.contains("r22_door_key_in") && !flags.contains("r22_door_open") {
                props.append(ScenePropOverlay(id: "r22_dkey_in", assetName: "prop_cellar_key", x: 0.37, y: 0.70, width: 0.09, height: 0.15, rotation: 0, isInsertedLock: true, turnDegrees: 90))
            }

        // === ROOM 23: Vienna Grand Piano Salon ===
        case (.room23, "mantel"):
            if flags.contains("r23_metro_ok") && !flags.contains("r23_hook_taken") {
                props.append(ScenePropOverlay(id: "r23_hook", assetName: "prop_tuning_hook", x: 0.65, y: 0.67, width: 0.16, height: 0.18, rotation: -18))
            }
        case (.room23, "soundboard"):
            if flags.contains("r23_hook_in") && !flags.contains("r23_soundboard_open") {
                props.append(ScenePropOverlay(id: "r23_hook_in", assetName: "prop_tuning_hook", x: 0.50, y: 0.53, width: 0.16, height: 0.20, rotation: -20, isInsertedLock: true, turnDegrees: 54))
            }
            if flags.contains("r23_soundboard_open") && !flags.contains("r23_key_taken") {
                props.append(ScenePropOverlay(id: "r23_skey", assetName: "prop_stage_key", x: 0.50, y: 0.47, width: 0.12, height: 0.16, rotation: 74))
            }
        case (.room23, "door"):
            if flags.contains("r23_door_key_in") && !flags.contains("r23_door_open") {
                props.append(ScenePropOverlay(id: "r23_dkey_in", assetName: "prop_stage_key", x: 0.48, y: 0.43, width: 0.09, height: 0.15, rotation: 0, isInsertedLock: true, turnDegrees: 90))
            }

        // === ROOM 24: Baroque Marble Restoration Studio ===
        case (.room24, "dividers"):
            if !flags.contains("r24_bar_taken") {
                props.append(ScenePropOverlay(id: "r24_bar", assetName: "prop_counter_bar", x: 0.79, y: 0.76, width: 0.16, height: 0.18, rotation: -16))
            }
        case (.room24, "pedestal"):
            if flags.contains("r24_bar_in") && !flags.contains("r24_pedestal_lifted") {
                props.append(ScenePropOverlay(id: "r24_bar_in", assetName: "prop_counter_bar", x: 0.85, y: 0.41, width: 0.14, height: 0.16, rotation: -18, isInsertedLock: true, turnDegrees: 22))
            }
            if flags.contains("r24_pedestal_lifted") && !flags.contains("r24_key_taken") {
                props.append(ScenePropOverlay(id: "r24_skey", assetName: "prop_gate_key", x: 0.71, y: 0.83, width: 0.12, height: 0.16, rotation: 72))
            }
        case (.room24, "door"):
            if flags.contains("r24_door_key_in") && !flags.contains("r24_door_open") {
                props.append(ScenePropOverlay(id: "r24_dkey_in", assetName: "prop_gate_key", x: 0.455, y: 0.605, width: 0.09, height: 0.15, rotation: 0, isInsertedLock: true, turnDegrees: 90))
            }

        // === ROOM 25: Imperial Goldsmith Fabergé Studio ===
        case (.room25, "bench"):
            if !flags.contains("r25_pinion_taken") {
                props.append(ScenePropOverlay(id: "r25_pin", assetName: "prop_egg_pinion", x: 0.555, y: 0.575, width: 0.13, height: 0.16, rotation: 14))
            }
            if !flags.contains("r25_stem_taken") {
                props.append(ScenePropOverlay(id: "r25_stm", assetName: "prop_egg_stem", x: 0.805, y: 0.460, width: 0.15, height: 0.18, rotation: -22))
            }
        case (.room25, "egg"):
            if flags.contains("r25_egg_key_in") && !flags.contains("r25_egg_open") {
                props.append(ScenePropOverlay(id: "r25_ekey_in", assetName: "prop_egg_gear_key", x: 0.50, y: 0.785, width: 0.12, height: 0.18, rotation: 0, isInsertedLock: true, turnDegrees: 180))
            }
        case (.room25, "safe"):
            if flags.contains("r25_safe_open") && !flags.contains("r25_key_taken") {
                props.append(ScenePropOverlay(id: "r25_fkey", assetName: "prop_faberge_key", x: 0.50, y: 0.67, width: 0.12, height: 0.16, rotation: 74))
            }
        case (.room25, "door"):
            if flags.contains("r25_door_key_in") && !flags.contains("r25_door_open") {
                props.append(ScenePropOverlay(id: "r25_dkey_in", assetName: "prop_faberge_key", x: 0.398, y: 0.582, width: 0.09, height: 0.15, rotation: 0, isInsertedLock: true, turnDegrees: 90))
            }

        // === ROOM 26: Venetian Murano Glassblowing Studio ===
        case (.room26, "kiln"):
            if !flags.contains("r26_blowpipe_taken") {
                props.append(ScenePropOverlay(id: "r26_pipe", assetName: "prop_blowpipe", x: 0.745, y: 0.69, width: 0.22, height: 0.22, rotation: 48))
            }
        case (.room26, "furnace"):
            if flags.contains("r26_pipe_in") && !flags.contains("r26_flue_pulled") {
                props.append(ScenePropOverlay(id: "r26_pipe_in", assetName: "prop_blowpipe", x: 0.50, y: 0.58, width: 0.20, height: 0.22, rotation: -20, isInsertedLock: true, turnDegrees: 28))
            }
            if flags.contains("r26_flue_pulled") && !flags.contains("r26_key_taken") {
                props.append(ScenePropOverlay(id: "r26_ckey", assetName: "prop_loft_key", x: 0.50, y: 0.64, width: 0.12, height: 0.16, rotation: 76))
            }
        case (.room26, "door"):
            if flags.contains("r26_door_key_in") && !flags.contains("r26_door_open") {
                props.append(ScenePropOverlay(id: "r26_dkey_in", assetName: "prop_loft_key", x: 0.529, y: 0.603, width: 0.09, height: 0.15, rotation: 0, isInsertedLock: true, turnDegrees: 90))
            }

        // === ROOM 27: Oxford Rare Manuscripts Scriptorium ===
        case (.room27, "wheel"):
            if !flags.contains("r27_pin_taken") {
                props.append(ScenePropOverlay(id: "r27_pin", assetName: "prop_clasp_pin", x: 0.75, y: 0.535, width: 0.14, height: 0.17, rotation: -18))
            }
        case (.room27, "codex"):
            if flags.contains("r27_pin_in") && !flags.contains("r27_codex_open") {
                props.append(ScenePropOverlay(id: "r27_pin_in", assetName: "prop_clasp_pin", x: 0.89, y: 0.59, width: 0.13, height: 0.17, rotation: 0, isInsertedLock: true, turnDegrees: 90))
            }
        case (.room27, "reliquary"):
            if flags.contains("r27_reliquary_open") && !flags.contains("r27_key_taken") {
                props.append(ScenePropOverlay(id: "r27_skey", assetName: "prop_fusuma_key", x: 0.50, y: 0.41, width: 0.12, height: 0.15, rotation: 76))
            }
        case (.room27, "door"):
            if flags.contains("r27_door_key_in") && !flags.contains("r27_door_open") {
                props.append(ScenePropOverlay(id: "r27_dkey_in", assetName: "prop_fusuma_key", x: 0.435, y: 0.518, width: 0.09, height: 0.15, rotation: 0, isInsertedLock: true, turnDegrees: 90))
            }

        // === ROOM 28: Dutch Maritime Cartography Hall ===
        case (.room28, "chart"):
            if !flags.contains("r28_arm_taken") {
                props.append(ScenePropOverlay(id: "r28_arm", assetName: "prop_sextant_arm", x: 0.795, y: 0.765, width: 0.16, height: 0.19, rotation: -22))
            }
        case (.room28, "window"):
            if flags.contains("r28_arm_in") && !flags.contains("r28_window_open") {
                props.append(ScenePropOverlay(id: "r28_arm_in", assetName: "prop_sextant_arm", x: 0.50, y: 0.65, width: 0.16, height: 0.20, rotation: 14, isInsertedLock: true, turnDegrees: -48))
            }
        case (.room28, "maptube"):
            if flags.contains("r28_maptube_open") && !flags.contains("r28_key_taken") {
                props.append(ScenePropOverlay(id: "r28_hkey", assetName: "prop_harbor_key", x: 0.745, y: 0.57, width: 0.13, height: 0.17, rotation: 72))
            }
        case (.room28, "door"):
            if flags.contains("r28_door_key_in") && !flags.contains("r28_door_open") {
                props.append(ScenePropOverlay(id: "r28_dkey_in", assetName: "prop_harbor_key", x: 0.466, y: 0.505, width: 0.09, height: 0.15, rotation: 0, isInsertedLock: true, turnDegrees: 90))
            }

        default:
            break
        }
        return props
    }

    // MARK: - Wave 3 Invisible Non-Overlapping Hit Zones
    var currentHitZonesW3: [HitZone]? {
        switch currentRoom {
        case .room19:
            switch view {
            case "room":
                return [
                    hz("zoom:bench", 1, 36, 26, 62),
                    hz("zoom:enlarger", 28, 20, 17, 66),
                    hz("zoom:trays", 46, 46, 32, 46),
                    hz("zoom:door", 79, 14, 20, 85)
                ]
            case "bench":
                var arr = [hz("r19_openSwitchboard", 6, 8, 44, 72)]
                if !flags.contains("r19_paper_taken") {
                    arr.append(hz("r19_takePaper", 50, 46, 44, 50))
                }
                return arr
            case "enlarger":
                if !flags.contains("r19_paper_in") && !flags.contains("r19_exposed") {
                    return [hz("r19_tapEnlarger", 22, 6, 56, 88)]
                }
                return [hz("r19_openEnlarger", 22, 6, 56, 88)]
            case "trays":
                if !flags.contains("r19_print_in_bath") && !flags.contains("r19_print_fixed") {
                    return [hz("r19_tapTrays", 4, 36, 92, 50)]
                }
                return [hz("r19_openTrays", 4, 36, 92, 50)]
            case "door":
                if flags.contains("r19_door_open") { return [hz("finishEscape", 28, 8, 32, 88)] }
                if !flags.contains("r19_door_unlocked") { return [hz("r19_openDoorLock", 28, 28, 38, 44)] }
                return [hz("r19_rotateDoor", 24, 14, 44, 74)]
            default: return []
            }

        case .room20:
            switch view {
            case "room":
                return [
                    hz("zoom:locker", 5, 14, 24, 70),
                    hz("zoom:gas", 30, 26, 19, 46),
                    hz("zoom:cupola", 50, 25, 22, 54),
                    hz("zoom:airlock", 73, 19, 25, 60)
                ]
            case "locker":
                var arr = [hz("r20_openLogicBoard", 8, 13, 42, 75)]
                if flags.contains("r20_logic_ok") && !flags.contains("r20_blue_taken") {
                    arr.append(hz("r20_takeBlueKey", 53, 48, 35, 35))
                }
                return arr
            case "gas":
                if !flags.contains("r20_logic_ok") { return [hz("r20_tapOfflineGas", 16, 14, 66, 82)] }
                return [hz("r20_openGasPanel", 16, 14, 66, 82)]
            case "cupola":
                var arr = [hz("r20_readPlacard", 12, 14, 42, 54)]
                if !flags.contains("r20_gas_ok") {
                    arr.append(hz("r20_tapLockedVault", 51, 63, 36, 35))
                } else if !flags.contains("r20_gold_taken") {
                    arr.append(hz("r20_takeGoldKey", 51, 63, 36, 35))
                }
                return arr
            case "airlock":
                if flags.contains("r20_door_open") { return [hz("finishEscape", 28, 12, 44, 76)] }
                if flags.contains("r20_blue_in") && flags.contains("r20_gold_in") {
                    return [hz("r20_turnAirlockKeys", 26, 34, 48, 34)]
                }
                var arr: [HitZone] = []
                if !flags.contains("r20_blue_in") { arr.append(hz("r20_insertBlueKey", 25, 36, 20, 28)) }
                if !flags.contains("r20_gold_in") { arr.append(hz("r20_insertGoldKey", 55, 36, 20, 28)) }
                return arr
            default: return []
            }

        case .room21:
            switch view {
            case "room":
                return [
                    hz("zoom:bench", 1, 49, 39, 49),
                    hz("zoom:rack", 30, 22, 25, 27),
                    hz("zoom:pegbox", 48, 52, 27, 39),
                    hz("zoom:door", 75, 14, 22, 71)
                ]
            case "bench":
                if !flags.contains("r21_bench_open") { return [hz("r21_openClamps", 12, 6, 48, 84)] }
                var arr = [hz("r21_readInlay", 12, 10, 30, 80)]
                if !flags.contains("r21_caliper_taken") {
                    arr.append(hz("r21_takeCaliper", 42, 39, 43, 42))
                }
                return arr
            case "rack":
                if !flags.contains("r21_caliper_in") { return [hz("r21_placeCaliper", 8, 7, 84, 87)] }
                return [hz("r21_openCaliperRack", 8, 7, 84, 87)]
            case "pegbox":
                var arr = [hz("r21_openStrings", 5, 18, 46, 67)]
                if !flags.contains("r21_pegbox_open") {
                    arr.append(hz("r21_openPegboxLock", 52, 27, 44, 56))
                } else if !flags.contains("r21_key_taken") {
                    arr.append(hz("r21_takeKey", 52, 41, 39, 27))
                }
                return arr
            case "door":
                if !flags.contains("r21_door_key_in") && !flags.contains("r21_door_open") { return [hz("r21_insertKey", 23, 38, 16, 28)] }
                if flags.contains("r21_door_key_in") && !flags.contains("r21_door_open") { return [hz("r21_turnKey", 23, 38, 16, 28)] }
                return [hz("finishEscape", 26, 4, 44, 90)]
            default: return []
            }

        case .room22:
            switch view {
            case "room":
                return [
                    hz("zoom:table", 8, 52, 24, 39),
                    hz("zoom:ledger", 32, 48, 22, 49),
                    hz("zoom:leadcab", 56, 41, 15, 41),
                    hz("zoom:door", 75, 18, 23, 72)
                ]
            case "ledger":
                var arr = [hz("r22_openPharmacopoeia", 4, 8, 50, 72)]
                if !flags.contains("r22_litmus_taken") {
                    arr.append(hz("r22_takeLitmus", 55, 48, 28, 45))
                }
                return arr
            case "table":
                if !flags.contains("r22_litmus_in") && !flags.contains("r22_litmus_done") { return [hz("r22_placeLitmus", 16, 20, 68, 66)] }
                if flags.contains("r22_litmus_in") && !flags.contains("r22_litmus_done") { return [hz("r22_dipLitmus", 16, 20, 68, 66)] }
                return [hz("r22_openLitmusLab", 16, 20, 68, 66)]
            case "leadcab":
                if !flags.contains("r22_cab_unlocked") { return [hz("r22_openLeadLock", 27, 10, 56, 82)] }
                if !flags.contains("r22_leadcab_open") { return [hz("r22_crackSeal", 27, 10, 56, 82)] }
                if !flags.contains("r22_key_taken") { return [hz("r22_takeKey", 34, 48, 32, 26)] }
                return []
            case "door":
                if !flags.contains("r22_door_key_in") && !flags.contains("r22_door_open") { return [hz("r22_insertKey", 27, 56, 20, 28)] }
                if flags.contains("r22_door_key_in") && !flags.contains("r22_door_open") { return [hz("r22_turnKey", 27, 56, 20, 28)] }
                return [hz("finishEscape", 26, 4, 46, 90)]
            default: return []
            }

        case .room23:
            switch view {
            case "room":
                return [
                    hz("zoom:mantel", 6, 36, 21, 56),
                    hz("zoom:keyboard", 32, 58, 20, 36),
                    hz("zoom:soundboard", 52, 52, 20, 36),
                    hz("zoom:door", 78, 7, 18, 82)
                ]
            case "mantel":
                var arr = [hz("r23_openMetronome", 18, 7, 30, 81)]
                if flags.contains("r23_metro_ok") && !flags.contains("r23_hook_taken") {
                    arr.append(hz("r23_takeHook", 49, 58, 33, 24))
                }
                return arr
            case "keyboard":
                return [hz("r23_openKeyboard", 8, 33, 85, 53)]
            case "soundboard":
                if !flags.contains("r23_lid_open") { return [hz("r23_tapClosedLid", 16, 16, 68, 68)] }
                if !flags.contains("r23_hook_in") && !flags.contains("r23_soundboard_open") { return [hz("r23_threadHook", 34, 32, 32, 38)] }
                if flags.contains("r23_hook_in") && !flags.contains("r23_soundboard_open") { return [hz("r23_pullLatch", 34, 32, 32, 38)] }
                if !flags.contains("r23_key_taken") { return [hz("r23_takeKey", 34, 36, 32, 22)] }
                return []
            case "door":
                if !flags.contains("r23_door_key_in") && !flags.contains("r23_door_open") { return [hz("r23_insertKey", 38, 30, 18, 24)] }
                if flags.contains("r23_door_key_in") && !flags.contains("r23_door_open") { return [hz("r23_turnKey", 38, 30, 18, 24)] }
                return [hz("finishEscape", 22, 4, 56, 88)]
            default: return []
            }

        case .room24:
            switch view {
            case "room":
                return [
                    hz("zoom:statue", 4, 22, 18, 70),
                    hz("zoom:dividers", 22, 48, 29, 46),
                    hz("zoom:pedestal", 53, 36, 19, 58),
                    hz("zoom:door", 72, 10, 26, 72)
                ]
            case "statue":
                if !flags.contains("r24_uv_on") { return [hz("r24_igniteUV", 6, 10, 82, 82)] }
                return [hz("r24_openStatueUV", 6, 10, 82, 82)]
            case "dividers":
                var arr = [hz("r24_openDividers", 8, 16, 56, 76)]
                if !flags.contains("r24_bar_taken") {
                    arr.append(hz("r24_takeBar", 66, 58, 28, 34))
                }
                return arr
            case "pedestal":
                if !flags.contains("r24_pedestal_unlocked") { return [hz("r24_openPedestalLock", 14, 22, 42, 48)] }
                if !flags.contains("r24_bar_in") && !flags.contains("r24_pedestal_lifted") { return [hz("r24_mountBar", 50, 26, 46, 44)] }
                if flags.contains("r24_bar_in") && !flags.contains("r24_pedestal_lifted") { return [hz("r24_openTorqueLever", 50, 26, 46, 44)] }
                if !flags.contains("r24_key_taken") { return [hz("r24_takeKey", 58, 66, 26, 28)] }
                return []
            case "door":
                if !flags.contains("r24_door_key_in") && !flags.contains("r24_door_open") { return [hz("r24_insertKey", 38, 48, 16, 24)] }
                if flags.contains("r24_door_key_in") && !flags.contains("r24_door_open") { return [hz("r24_turnKey", 38, 48, 16, 24)] }
                return [hz("finishEscape", 24, 12, 52, 82)]
            default: return []
            }

        case .room25:
            switch view {
            case "room":
                return [
                    hz("zoom:bench", 1, 52, 31, 46),
                    hz("zoom:egg", 35, 29, 13, 61),
                    hz("zoom:safe", 54, 27, 15, 51),
                    hz("zoom:door", 74, 10, 24, 77)
                ]
            case "bench":
                var arr = [hz("r25_openAlloySlips", 6, 46, 35, 48)]
                if !flags.contains("r25_pinion_taken") { arr.append(hz("r25_takePinion", 42, 40, 25, 34)) }
                if !flags.contains("r25_stem_taken") { arr.append(hz("r25_takeStem", 68, 30, 27, 34)) }
                return arr
            case "egg":
                if !flags.contains("r25_egg_key_in") && !flags.contains("r25_egg_open") { return [hz("r25_insertEggKey", 34, 6, 32, 90)] }
                if flags.contains("r25_egg_key_in") && !flags.contains("r25_egg_open") { return [hz("r25_windEgg", 34, 6, 32, 90)] }
                return [hz("r25_readEggOrder", 34, 6, 32, 90)]
            case "safe":
                if !flags.contains("r25_egg_open") { return [hz("r25_tapHiddenSafe", 24, 16, 52, 68)] }
                if !flags.contains("r25_safe_open") { return [hz("r25_openKaratWheel", 24, 16, 52, 68)] }
                if !flags.contains("r25_key_taken") { return [hz("r25_takeKey", 32, 52, 36, 28)] }
                return []
            case "door":
                if !flags.contains("r25_door_key_in") && !flags.contains("r25_door_open") { return [hz("r25_insertKey", 34, 45, 14, 24)] }
                if flags.contains("r25_door_key_in") && !flags.contains("r25_door_open") { return [hz("r25_turnKey", 34, 45, 14, 24)] }
                return [hz("finishEscape", 34, 16, 32, 74)]
            default: return []
            }

        case .room26:
            switch view {
            case "room":
                return [
                    hz("zoom:kiln", 1, 23, 25, 67),
                    hz("zoom:prisms", 28, 48, 25, 44),
                    hz("zoom:furnace", 53, 31, 21, 45),
                    hz("zoom:door", 76, 18, 22, 64)
                ]
            case "kiln":
                var arr = [hz("r26_openKiln", 10, 14, 38, 58)]
                if !flags.contains("r26_blowpipe_taken") {
                    arr.append(hz("r26_takeBlowpipe", 50, 56, 48, 36))
                }
                return arr
            case "furnace":
                if !flags.contains("r26_kiln_cooled") { return [hz("r26_tapHotFurnace", 24, 24, 52, 52)] }
                if !flags.contains("r26_pipe_in") && !flags.contains("r26_flue_pulled") { return [hz("r26_insertBlowpipe", 24, 24, 52, 52)] }
                if flags.contains("r26_pipe_in") && !flags.contains("r26_flue_pulled") { return [hz("r26_pullFlueKey", 24, 24, 52, 52)] }
                if !flags.contains("r26_key_taken") { return [hz("r26_takeKey", 32, 54, 36, 20)] }
                return []
            case "prisms":
                if !flags.contains("r26_kiln_cooled") { return [hz("r26_tapClosedPrisms", 12, 18, 76, 68)] }
                return [hz("r26_openPrisms", 12, 18, 76, 68)]
            case "door":
                if flags.contains("r26_door_open") { return [hz("finishEscape", 30, 10, 40, 82)] }
                if !flags.contains("r26_shield_open") { return [hz("r26_openDoorShield", 50, 36, 18, 18)] }
                if !flags.contains("r26_door_key_in") { return [hz("r26_insertKey", 47, 53, 12, 16)] }
                return [hz("r26_turnKey", 47, 53, 12, 16)]
            default: return []
            }

        case .room27:
            switch view {
            case "room":
                return [
                    hz("zoom:codex", 7, 44, 22, 50),
                    hz("zoom:wheel", 31, 50, 26, 46),
                    hz("zoom:reliquary", 57, 18, 14, 42),
                    hz("zoom:door", 73, 10, 24, 76)
                ]
            case "wheel":
                var arr = [
                    hz("r27_openCaesar", 8, 22, 44, 60),
                    hz("r27_readWaxSeal", 60, 4, 34, 30)
                ]
                if !flags.contains("r27_pin_taken") {
                    arr.append(hz("r27_takePin", 58, 38, 34, 34))
                }
                return arr
            case "codex":
                if !flags.contains("r27_pin_in") && !flags.contains("r27_codex_open") { return [hz("r27_insertPin", 14, 12, 82, 78)] }
                if flags.contains("r27_pin_in") && !flags.contains("r27_codex_open") { return [hz("r27_releaseChain", 14, 12, 82, 78)] }
                return [hz("r27_openFolio", 14, 12, 82, 78)]
            case "reliquary":
                if !flags.contains("r27_reliquary_open") { return [hz("r27_openReliquary", 28, 22, 44, 62)] }
                if !flags.contains("r27_key_taken") { return [hz("r27_takeKey", 32, 28, 36, 22)] }
                return []
            case "door":
                if !flags.contains("r27_door_key_in") && !flags.contains("r27_door_open") { return [hz("r27_insertKey", 38, 41, 12, 20)] }
                if flags.contains("r27_door_key_in") && !flags.contains("r27_door_open") { return [hz("r27_turnKey", 38, 41, 12, 20)] }
                return [hz("finishEscape", 32, 8, 36, 82)]
            default: return []
            }

        case .room28:
            switch view {
            case "room":
                return [
                    hz("zoom:chart", 1, 66, 45, 33),
                    hz("zoom:window", 27, 4, 18, 61),
                    hz("zoom:maptube", 49, 48, 25, 41),
                    hz("zoom:door", 76, 26, 23, 64)
                ]
            case "chart":
                var arr = [
                    hz("r28_openChart", 6, 10, 52, 82),
                    hz("r28_readChronometer", 59, 2, 28, 46)
                ]
                if !flags.contains("r28_arm_taken") {
                    arr.append(hz("r28_takeArm", 65, 55, 30, 40))
                }
                return arr
            case "window":
                if !flags.contains("r28_arm_in") && !flags.contains("r28_window_open") { return [hz("r28_mountArm", 30, 36, 40, 56)] }
                if flags.contains("r28_arm_in") && !flags.contains("r28_window_open") { return [hz("r28_openShutters", 30, 36, 40, 56)] }
                return [hz("r28_openSextant", 30, 36, 40, 56)]
            case "maptube":
                if !flags.contains("r28_cryptex_aligned") { return [hz("r28_openCryptex", 26, 22, 46, 46)] }
                if !flags.contains("r28_maptube_open") { return [hz("r28_twistTube", 66, 30, 24, 48)] }
                if !flags.contains("r28_key_taken") { return [hz("r28_takeKey", 62, 34, 24, 44)] }
                return []
            case "door":
                if !flags.contains("r28_door_key_in") && !flags.contains("r28_door_open") { return [hz("r28_insertKey", 40, 34, 16, 34)] }
                if flags.contains("r28_door_key_in") && !flags.contains("r28_door_open") { return [hz("r28_turnKey", 40, 34, 16, 34)] }
                return [hz("finishEscape", 32, 16, 36, 74)]
            default: return []
            }

        default: return nil
        }
    }

    // MARK: - Wave 3 Action Dispatcher
    func handleActionW3(_ act: String) -> Bool {
        switch act {
        // === ROOM 19: Analog Photo Darkroom ===
        case "r19_openSwitchboard":
            SoundManager.shared.playBrassClick(); overlay = .r19Switchboard
        case "r19_takePaper":
            if !flags.contains("r19_red_light") {
                SoundManager.shared.playErrorThud(); HapticsManager.shared.lockedError()
                say("Opening the Ilford silver-halide box under bright white light would fog the paper! Switch to the Red Safelight first.", "在明亮白光下打开银盐相纸盒会令相纸瞬间报废！请先在左侧开关盒切至「红光安全灯」。")
            } else {
                flags.insert("r19_paper_taken"); hintSpot = nil; addItem("blankPaper")
            }
        case "r19_tapEnlarger":
            if selectedItem == "blankPaper" {
                if !flags.contains("r19_red_light") {
                    SoundManager.shared.playErrorThud(); HapticsManager.shared.lockedError()
                    say("White worklight is ON — switch to Red Safelight before laying unexposed paper on the enlarger easel!", "白光工作灯正亮着——请先切回红光安全灯，再把未曝光相纸放到放大机底板上！")
                } else {
                    removeItem("blankPaper"); flags.insert("r19_paper_in"); hintSpot = nil
                    SoundManager.shared.playBrassClick(); HapticsManager.shared.heavyMechanism()
                    say("Positioned Unexposed Photo Paper under the Beseler 50mm easel! Tap the enlarger again to focus bellows & expose.", "未曝光银盐相纸已放妥在 50mm 放大机底板上！再点放大机调准像距与曝光时间。", ok: true)
                }
            } else {
                SoundManager.shared.playBrassClick(); overlay = .r19Enlarger
            }
        case "r19_openEnlarger":
            SoundManager.shared.playBrassClick(); overlay = .r19Enlarger
        case "r19_tapTrays":
            if selectedItem == "exposedPaper" {
                removeItem("exposedPaper"); flags.insert("r19_print_in_bath"); hintSpot = nil
                SoundManager.shared.playBrassClick(); HapticsManager.shared.heavyMechanism()
                say("Submerged the Exposed Sheet into the stainless chemical sink! Tap the trays to process Developer → Stop → Fixer.", "潜影相纸已浸入不锈钢药盘冲洗槽！点击药盘依次完成「显影 → 停显 → 定影」。", ok: true)
            } else {
                SoundManager.shared.playBrassClick(); overlay = .r19ChemicalTrays
            }
        case "r19_openTrays":
            SoundManager.shared.playBrassClick(); overlay = .r19ChemicalTrays
        case "r19_openDoorLock":
            keypadInput = ""; keypadError = false; SoundManager.shared.playBrassClick()
            overlay = .keypad(
                id: "r19_door", targetCode: "9642", digits: 4,
                titleEN: "Darkroom Interlock Keypad", titleZH: "暗房遮光门四色联锁",
                subEN: "Match the 4 colored glass gems (Green · Red · Yellow · Blue) to the fixed flask digits.",
                subZH: "对照四色试剂瓶在白光下的色带与定影相纸编号，按「绿 · 红 · 黄 · 蓝」顺序输入。",
                labels: ["🟢", "🔴", "🟡", "🔵"]
            )
        case "r19_rotateDoor":
            flags.insert("r19_door_open"); hintSpot = nil
            SoundManager.shared.playGearMesh()
            say("Rotated the heavy revolving light-trap drum open into the sunlit photography studio — Room 19 escaped!", "推转沉重的旋转遮光门步入明亮摄影棚——第 19 室逃脱成功！", ok: true)
            markRoomEscaped()

        // === ROOM 20: Orbital Airlock Chamber ===
        case "r20_openLogicBoard":
            SoundManager.shared.playBrassClick(); overlay = .r20LogicBoard
        case "r20_takeBlueKey":
            flags.insert("r20_blue_taken"); hintSpot = nil; addItem("blueKey")
        case "r20_tapOfflineGas":
            SoundManager.shared.playErrorThud(); HapticsManager.shared.lockedError()
            say("Life-support gas manifold is locked OFFLINE by the avionics bus! Solve the 4-gate IEEE Boolean board at the suit locker first.", "生命维持混气面板处于航电离线锁死状态！请先在左侧宇航服柜解开四门 IEEE 布尔逻辑电路。")
        case "r20_openGasPanel":
            SoundManager.shared.playBrassClick(); overlay = .r20GasPanel
        case "r20_readPlacard":
            SoundManager.shared.playBrassClick()
            overlay = .note(
                titleEN: "EVA Atmospheric Spec Placard", titleZH: "舱外活动标准气压铭牌",
                subEN: "LEO AIRLOCK 20 · DALTON PARTIAL PRESSURES", subZH: "20 号轨道气闸舱 · 道尔顿分压标准",
                bodyEN: "Target Cabin Equilibrium: 100 kPa Total\n• O₂ (Oxygen): 21%  →  21 kPa\n• N₂ (Nitrogen): 75%  →  75 kPa\n• He (Helium): 4%  →  4 kPa\n\nCylinder Metering Rates (per turn):\n• Cyl 1 (Pure O₂): +4 O₂\n• Cyl 2 (Heliox 50/50): +2 O₂, +2 He\n• Cyl 3 (Nitrox 1:15): +1 O₂, +15 N₂",
                bodyZH: "目标舱内均衡气压：总压 100 kPa\n• 氧气 O₂：21%  →  21 kPa\n• 氮气 N₂：75%  →  75 kPa\n• 氦气 He：4%  →  4 kPa\n\n三气瓶每转注入分压：\n• 1号瓶（纯氧）：+4 O₂\n• 2号瓶（50/50 氦氧）：+2 O₂, +2 He\n• 3号瓶（1:15 氮氧）：+1 O₂, +15 N₂"
            )
        case "r20_tapLockedVault":
            SoundManager.shared.playErrorThud(); HapticsManager.shared.lockedError()
            say("Cupola magnetic override vault remains sealed under decompression alert! Balance cabin gas partial pressures to 21 / 75 / 4 kPa first.", "减压警报期间穹顶磁力暗格保持锁死！请先将舱内混气精准平衡至 21 / 75 / 4 kPa。")
        case "r20_takeGoldKey":
            flags.insert("r20_gold_taken"); hintSpot = nil; addItem("goldKey")
        case "r20_insertBlueKey":
            if selectedItem == "blueKey" {
                removeItem("blueKey"); flags.insert("r20_blue_in"); hintSpot = nil
                SoundManager.shared.playBrassClick(); HapticsManager.shared.heavyMechanism()
                if flags.contains("r20_gold_in") {
                    say("Both Blue & Gold Flight Keys seated in the titanium bulkhead! Tap to turn them simultaneously & open the airlock.", "蓝金双指令钥匙均已插入钛合金气闸舱门！再点一次同步旋转开舱！", ok: true)
                } else {
                    say("Seated Blue Flight Key in the left cobalt slot! Now insert the Gold Flight Key on the right.", "蓝色指令钥匙已插入左侧钴蓝锁槽！请继续在右侧插入金色气压钥匙。", ok: true)
                }
            } else {
                SoundManager.shared.playErrorThud(); HapticsManager.shared.lockedError()
                say("Left anodized slot requires the Blue Flight Key. Pick it from your toolbox first!", "左侧蓝色锁孔需要「蓝色指令钥匙」，请先点右侧工具箱选中。")
            }
        case "r20_insertGoldKey":
            if selectedItem == "goldKey" {
                removeItem("goldKey"); flags.insert("r20_gold_in"); hintSpot = nil
                SoundManager.shared.playBrassClick(); HapticsManager.shared.heavyMechanism()
                if flags.contains("r20_blue_in") {
                    say("Both Blue & Gold Flight Keys seated in the titanium bulkhead! Tap to turn them simultaneously & open the airlock.", "蓝金双指令钥匙均已插入钛合金气闸舱门！再点一次同步旋转开舱！", ok: true)
                } else {
                    say("Seated Gold Flight Key in the right gold slot! Now insert the Blue Flight Key on the left.", "金色气压钥匙已插入右侧锁槽！请继续在左侧插入蓝色指令钥匙。", ok: true)
                }
            } else {
                SoundManager.shared.playErrorThud(); HapticsManager.shared.lockedError()
                say("Right anodized slot requires the Gold Flight Key from the cupola mag-vault. Pick it from your toolbox first!", "右侧金色锁孔需要穹顶磁力暗格里的「金色气压钥匙」，请先点右侧工具箱选中。")
            }
        case "r20_turnAirlockKeys":
            performPropTurn(propID: "r20_gkey_in") {
                self.flags.insert("r20_door_open"); self.hintSpot = nil
                self.say("Bulkhead dogs retracted! Circular airlock swings open into the luminous orbital hub — Room 20 escaped!", "气闸舱锁栓全面收回，圆形舱门缓缓旋开通往明亮空间站主枢纽——第 20 室逃脱成功！", ok: true)
                self.markRoomEscaped()
            }

        // === ROOM 21: Florentine Violin Luthier Workshop ===
        case "r21_openClamps":
            SoundManager.shared.playBrassClick(); overlay = .r21Clamps
        case "r21_readInlay":
            SoundManager.shared.playBrassClick()
            overlay = .note(
                titleEN: "Cremonese Spruce Proportion Plaque", titleZH: "克雷莫纳云杉琴板比例铭纹",
                subEN: "BOTTEGA 21 · F-HOLE GEOMETRY", subZH: "21 号琴坊 · F 孔几何铭刻",
                bodyEN: "Exposed beneath the released violin soundboard is an inlaid maple-and-ebony glyph:\n\n   ↕  (F-Hole Vertical Length)\n  ────\n   ↔  (Bridge-Spacing Width)\n\nMeasure every suspended master violin (I–IV) with your Brass Vernier Caliper to derive its integer ratio.",
                bodyZH: "松开云杉小提琴面板后，工作台桌面露出枫木乌木镶嵌的几何公式：\n\n   ↕（F 孔纵长）\n  ────\n   ↔（琴马横距）\n\n使用黄铜游标卡尺分别测量悬挂架上四把大师提琴（I–IV）的精确整数高宽比。"
            )
        case "r21_takeCaliper":
            flags.insert("r21_caliper_taken"); hintSpot = nil; addItem("brassCaliper")
        case "r21_placeCaliper":
            if selectedItem == "brassCaliper" {
                removeItem("brassCaliper"); flags.insert("r21_caliper_in"); hintSpot = nil
                SoundManager.shared.playBrassClick(); HapticsManager.shared.heavyMechanism()
                say("Positioned Brass Vernier Caliper on the suspended violin rack! Tap again to measure Violins I–IV.", "黄铜游标卡尺已架上悬挂提琴架！再点一次逐一测量四把提琴的 F 孔尺寸。", ok: true)
            } else {
                SoundManager.shared.playErrorThud(); HapticsManager.shared.lockedError()
                say("Four varnished violins hang overhead — pick Brass Caliper from your toolbox first to gauge their F-holes!", "上方悬挂着四把小提琴，请先点右侧工具箱选中「黄铜游标卡尺」来精确测量！")
            }
        case "r21_openCaliperRack":
            SoundManager.shared.playBrassClick(); overlay = .r21CaliperRack
        case "r21_openStrings":
            SoundManager.shared.playBrassClick(); overlay = .r21Strings
        case "r21_openPegboxLock":
            keypadInput = ""; keypadError = false; SoundManager.shared.playBrassClick()
            overlay = .keypad(
                id: "r21_pegbox", targetCode: "5437", digits: 4,
                titleEN: "Cremonese Violin Case Lock", titleZH: "大师琴盒四轮密码锁",
                subEN: "Enter the 4 violins' F-hole (↕/↔) ratios ordered lowest-to-highest string pitch (G → D → A → E).",
                subZH: "按四弦由低音至高音顺序（G → D → A → E），输入对应小提琴的 F 孔高宽比。",
                labels: ["G", "D", "A", "E"]
            )
        case "r21_takeKey":
            flags.insert("r21_key_taken"); hintSpot = nil; addItem("luthierKey")
        case "r21_insertKey":
            if selectedItem == "luthierKey" {
                removeItem("luthierKey"); flags.insert("r21_door_key_in"); hintSpot = nil
                SoundManager.shared.playBrassClick(); HapticsManager.shared.heavyMechanism()
                say("Inserted Florentine Atelier Key into the baroque walnut lock! Tap again to turn & escape.", "佛罗伦萨琴坊大门钥匙已插入胡桃木锁孔！再点一次转动开门！", ok: true)
            } else {
                SoundManager.shared.playErrorThud(); HapticsManager.shared.lockedError()
                say("Carved walnut workshop door is locked. Pick Atelier Key from your toolbox first.", "雕花胡桃木大门锁住了，请先点右侧工具箱拿起「琴坊大门钥匙」。")
            }
        case "r21_turnKey":
            performPropTurn(propID: "r21_dkey_in") {
                self.flags.insert("r21_door_open"); self.hintSpot = nil
                self.say("Swung open the walnut door onto a sunlit Oltrarno cobblestone alley — Room 21 escaped!", "推开雕花胡桃木门步入阳光洒满的佛罗伦萨鹅卵石小巷——第 21 室逃脱成功！", ok: true)
                self.markRoomEscaped()
            }

        // === ROOM 22: Royal Apothecary Poison Archive ===
        case "r22_openPharmacopoeia":
            SoundManager.shared.playBrassClick(); overlay = .r22Pharmacopoeia
        case "r22_takeLitmus":
            flags.insert("r22_litmus_taken"); hintSpot = nil; addItem("litmusKit")
        case "r22_placeLitmus":
            if selectedItem == "litmusKit" {
                removeItem("litmusKit"); flags.insert("r22_litmus_in"); hintSpot = nil
                SoundManager.shared.playBrassClick(); HapticsManager.shared.heavyMechanism()
                say("Poised the Universal Litmus Vial over the four crystal poison phials! Tap again to dispense drops & reveal pH hues.", "通用石蕊试剂管已悬于四支透明毒液瓶口！再点一次滴入试剂显色。", ok: true)
            } else {
                SoundManager.shared.playErrorThud(); HapticsManager.shared.lockedError()
                say("Belladonna, Aconite, Hemlock, and Arsenic are completely colorless. Pick Litmus Vial from your toolbox first!", "颠茄、乌头、毒芹与砒霜四瓶药液都是无色透明的。请先点右侧工具箱拿起「石蕊试剂管」！")
            }
        case "r22_dipLitmus":
            performPropTurn(propID: "r22_vial_in") {
                self.flags.insert("r22_litmus_done"); self.hintSpot = nil
                SoundManager.shared.playSteamHiss(); HapticsManager.shared.unlockSuccess()
                self.say("Litmus reacts cleanly! All four phials bloom into vivid pH hues — inspect the acid-to-base indicator arc!", "石蕊瞬间显色！四支剧毒瓶绽放出鲜明酸碱色泽——查看石蕊色谱！", ok: true)
                self.overlay = .r22LitmusLab
            }
        case "r22_openLitmusLab":
            SoundManager.shared.playBrassClick(); overlay = .r22LitmusLab
        case "r22_openLeadLock":
            keypadInput = ""; keypadError = false; SoundManager.shared.playBrassClick()
            overlay = .keypad(
                id: "r22_leadcab", targetCode: "7594", digits: 4,
                titleEN: "Royal Lead Cabinet (℈)", titleZH: "皇室铅封毒柜密码锁（℈）",
                subEN: "Convert each Latin dosage to scruples (℈) ordered Acid → Base along the litmus arc.",
                subZH: "将拉丁处方换算为吩（℈），按石蕊试纸强酸 → 强碱顺序输入。",
                labels: ["🔴", "🟡", "🟢", "🟣"]
            )
        case "r22_crackSeal":
            flags.insert("r22_leadcab_open"); hintSpot = nil
            SoundManager.shared.playGearMesh(); HapticsManager.shared.unlockSuccess()
            say("Cracked the crimson royal wax seal and swung open the heavy lead-lined doors (wide view updated) — Archive Key gleaming inside!", "震裂猩红皇室火漆封口，推开沉重铅衬铁门（全景已同步）——里面露出皇家档案室铁钥匙！", ok: true)
        case "r22_takeKey":
            flags.insert("r22_key_taken"); hintSpot = nil; addItem("archiveKey")
        case "r22_insertKey":
            if selectedItem == "archiveKey" {
                removeItem("archiveKey"); flags.insert("r22_door_key_in"); hintSpot = nil
                SoundManager.shared.playBrassClick(); HapticsManager.shared.heavyMechanism()
                say("Inserted Archive Key into the blackened iron escutcheon! Tap again to turn & escape.", "档案室铁钥匙已插入乌黑铁锁孔！再点一次转动开门！", ok: true)
            } else {
                SoundManager.shared.playErrorThud(); HapticsManager.shared.lockedError()
                say("Iron-banded archive door is locked tight. Pick Archive Key from your toolbox first.", "包铁档案室大门锁着，请先点右侧工具箱拿起「档案室铁钥匙」。")
            }
        case "r22_turnKey":
            performPropTurn(propID: "r22_dkey_in") {
                self.flags.insert("r22_door_open"); self.hintSpot = nil
                self.say("Heavy iron-banded doors open onto the Habsburg marble palace corridor — Room 22 escaped!", "沉重包铁木门推开，步入哈布斯堡大理石宫廷长廊——第 22 室逃脱成功！", ok: true)
                self.markRoomEscaped()
            }

        // === ROOM 23: Vienna Grand Piano Salon ===
        case "r23_openMetronome":
            SoundManager.shared.playBrassClick(); overlay = .r23Metronome
        case "r23_takeHook":
            flags.insert("r23_hook_taken"); hintSpot = nil; addItem("tuningHook")
        case "r23_openKeyboard":
            SoundManager.shared.playBrassClick(); overlay = .r23Keyboard
        case "r23_tapClosedLid":
            SoundManager.shared.playErrorThud(); HapticsManager.shared.lockedError()
            say("The glossy black Bösendorfer grand lid is latched shut! Play the hidden chromatic phrase on the piano keyboard first.", "亮黑贝森朵夫三角钢琴大盖锁死了！请先在钢琴琴键上弹奏隐藏的半音旋律解锁。")
        case "r23_threadHook":
            if selectedItem == "tuningHook" {
                removeItem("tuningHook"); flags.insert("r23_hook_in"); hintSpot = nil
                SoundManager.shared.playBrassClick(); HapticsManager.shared.heavyMechanism()
                say("Threaded Tuning Hook cleanly between the golden bass strings onto the recessed latch ring! Tap again to pull open.", "调音扳钩已稳稳穿过金色低音琴弦钩住隐藏暗环！再点一次拉起暗格。", ok: true)
            } else {
                SoundManager.shared.playErrorThud(); HapticsManager.shared.lockedError()
                say("A recessed brass latch sits deep beneath the taut bass strings. Pick Tuning Hook from your toolbox first!", "紧绷的金色琴弦深处藏着黄铜暗扣，请先点右侧工具箱拿起「调音扳钩」！")
            }
        case "r23_pullLatch":
            performPropTurn(propID: "r23_hook_in") {
                self.flags.insert("r23_soundboard_open"); self.hintSpot = nil
                SoundManager.shared.playUnlockChime(); HapticsManager.shared.unlockSuccess()
                self.say("Soundboard spruce niche pops open — a Rococo Gilded Salon Key rests on the crimson felt!", "音板云杉暗格啪嗒弹开——红绒垫上躺着一把洛可可镀金琴厅钥匙！", ok: true)
            }
        case "r23_takeKey":
            flags.insert("r23_key_taken"); hintSpot = nil; addItem("salonKey")
        case "r23_insertKey":
            if selectedItem == "salonKey" {
                removeItem("salonKey"); flags.insert("r23_door_key_in"); hintSpot = nil
                SoundManager.shared.playBrassClick(); HapticsManager.shared.heavyMechanism()
                say("Inserted Gilded Salon Key into the rococo brass lockplate! Tap again to swing open the double doors.", "琴厅镀金钥匙已插进洛可可锁孔！再点一次推开双开大门！", ok: true)
            } else {
                SoundManager.shared.playErrorThud(); HapticsManager.shared.lockedError()
                say("Gilded Viennese double doors are locked. Pick Salon Key from your toolbox first.", "维也纳镀金双开大门锁着，请先点右侧工具箱拿起「琴厅镀金钥匙」。")
            }
        case "r23_turnKey":
            performPropTurn(propID: "r23_dkey_in") {
                self.flags.insert("r23_door_open"); self.hintSpot = nil
                self.say("Double salon doors glide open onto a crystal-lit Viennese grand foyer — Room 23 escaped!", "洛可可双开大门优雅敞开，步入水晶灯璀璨的维也纳前厅——第 23 室逃脱成功！", ok: true)
                self.markRoomEscaped()
            }

        // === ROOM 24: Baroque Marble Restoration Studio ===
        case "r24_igniteUV":
            flags.insert("r24_uv_on"); hintSpot = nil
            SoundManager.shared.playUnlockChime(); HapticsManager.shared.heavyMechanism()
            say("Dropped the velvet blackout hood & ignited the conservation UV boom (wide view updated)! Fluorescent epoxy cracks glow across the Carrara marble.", "拉下遮光黑绒罩并点亮文物检测紫外灯（全景已同步）！卡拉拉大理石上的荧光树脂裂纹清晰浮现。", ok: true)
            overlay = .r24StatueUV
        case "r24_openStatueUV":
            SoundManager.shared.playBrassClick(); overlay = .r24StatueUV
        case "r24_openDividers":
            SoundManager.shared.playBrassClick(); overlay = .r24GoldenDividers
        case "r24_takeBar":
            flags.insert("r24_bar_taken"); hintSpot = nil; addItem("counterBar")
        case "r24_openPedestalLock":
            keypadInput = ""; keypadError = false; SoundManager.shared.playBrassClick()
            overlay = .keypad(
                id: "r24_pedestal", targetCode: "5283", digits: 4,
                titleEN: "Travertine Pedestal Bay", titleZH: "洞石底座四轮密码锁",
                subEN: "Enter the Golden-Ratio middle-leg integers for the 4 UV cracks (top to bottom).",
                subZH: "自上而下量取四道紫外裂纹长度，输入黄金比例规中脚所指的整数刻度。",
                labels: ["I", "II", "III", "IV"]
            )
        case "r24_mountBar":
            if selectedItem == "counterBar" {
                removeItem("counterBar"); flags.insert("r24_bar_in"); hintSpot = nil
                SoundManager.shared.playBrassClick(); HapticsManager.shared.heavyMechanism()
                say("Hooked the 6 kg Iron Weight onto the bronze balance lever! Select the exact leverage notch & pull.", "6 kg 铸铁配重已挂入青铜杠杆舱！选择精准力臂刻度并下压杠杆。", ok: true)
                overlay = .r24TorqueLever
            } else {
                SoundManager.shared.playBrassClick(); overlay = .r24TorqueLever
            }
        case "r24_openTorqueLever":
            SoundManager.shared.playBrassClick(); overlay = .r24TorqueLever
        case "r24_takeKey":
            flags.insert("r24_key_taken"); hintSpot = nil; addItem("studioKey")
        case "r24_insertKey":
            if selectedItem == "studioKey" {
                removeItem("studioKey"); flags.insert("r24_door_key_in"); hintSpot = nil
                SoundManager.shared.playBrassClick(); HapticsManager.shared.heavyMechanism()
                say("Inserted Roman Courtyard Key into the wrought-iron escutcheon! Tap again to turn & escape.", "雕塑庭院钥匙已插入锻铁锁孔！再点一次转动开门！", ok: true)
            } else {
                SoundManager.shared.playErrorThud(); HapticsManager.shared.lockedError()
                say("Arched travertine studio doors are locked. Pick Courtyard Key from your toolbox first.", "拱形洞石工坊大门锁着，请先点右侧工具箱拿起「雕塑庭院钥匙」。")
            }
        case "r24_turnKey":
            performPropTurn(propID: "r24_dkey_in") {
                self.flags.insert("r24_door_open"); self.hintSpot = nil
                self.say("Travertine atelier doors swing wide onto a sunlit Roman baroque piazza — Room 24 escaped!", "洞石拱门缓缓敞开，阳光倾泻的罗马巴洛克广场就在眼前——第 24 室逃脱成功！", ok: true)
                self.markRoomEscaped()
            }

        // === ROOM 25: Imperial Goldsmith Fabergé Studio ===
        case "r25_openAlloySlips":
            SoundManager.shared.playBrassClick(); overlay = .r25AlloySlips
        case "r25_takePinion":
            flags.insert("r25_pinion_taken"); hintSpot = nil; addItem("eggPinion")
        case "r25_takeStem":
            flags.insert("r25_stem_taken"); hintSpot = nil; addItem("eggStem")
        case "r25_assembleEggKey", "r25_combineEggKey", "r25_attachPinion", "r25_pinEggKey", "r25_forgeEggKey":
            if flags.contains("r25_egg_key_forged") {
                say("Imperial Egg Wind Key is already assembled!", "完整蛋形上链匙已经组装好了！")
            } else if selectedItem == "eggPinion" {
                removeItem("eggPinion"); removeItem("eggStem")
                flags.insert("r25_egg_key_forged")
                if !inv.contains("eggGearKey") { inv.append("eggGearKey") }
                overlay = nil; hintSpot = nil
                SoundManager.shared.playCraft(); HapticsManager.shared.unlockSuccess()
                say("Aligned the 3 index pins and meshed Gold Pinion onto the platinum stem! Egg Wind Key added to toolbox.", "三枚定位销严丝合缝，24K 金齿轮与铂金主轴咬合完成！「完整蛋形上链匙」已入工具箱。", ok: true)
            } else {
                SoundManager.shared.playErrorThud(); HapticsManager.shared.lockedError()
                say("Pick Gold Pinion from the right toolbox first, then tap the Egg Key Stem above!", "请先点右侧工具箱选中「法贝热金齿轮」，再点击上方主轴拼装！")
            }
        case "r25_insertEggKey":
            if selectedItem == "eggGearKey" {
                removeItem("eggGearKey"); flags.insert("r25_egg_key_in"); hintSpot = nil
                SoundManager.shared.playBrassClick(); HapticsManager.shared.heavyMechanism()
                say("Seated the Imperial Egg Wind Key flush into the diamond-rimmed finial port! Tap again to wind & bloom the egg.", "完整蛋形上链匙已严密插入钻石顶孔！再点一次旋动上链绽放彩蛋。", ok: true)
            } else if selectedItem == "eggStem" || selectedItem == "eggPinion" {
                SoundManager.shared.playErrorThud(); HapticsManager.shared.lockedError()
                say("Incomplete clockwork key! Tap 🔍 on Egg Key Stem in toolbox & attach Gold Pinion first.", "上链钥匙还不完整！请先点道具栏「蛋钥匙主轴」的 🔍，用「法贝热金齿轮」拼装！")
            } else {
                SoundManager.shared.playErrorThud(); HapticsManager.shared.lockedError()
                say("The ruby guilloché Imperial Egg requires an assembled clockwork winding key. Pick Egg Wind Key first!", "红宝石珐琅彩蛋需要完整齿轮上链匙，请先拼装并拿起「完整蛋形上链匙」！")
            }
        case "r25_windEgg":
            performPropTurn(propID: "r25_ekey_in") {
                self.flags.insert("r25_egg_open"); self.hintSpot = nil
                SoundManager.shared.playGramophoneMelody(); HapticsManager.shared.unlockSuccess()
                self.say("Ruby enamel petals bloom open revealing a golden swan & sliding back the walnut wall safe paneling (wide view updated)! Tap the egg to inspect the dial order.", "红宝石珐琅花瓣层层绽放露出黄金天鹅，同时暗壁胡桃木护板滑开露出 24K 保险箱（全景已同步）！点击彩蛋查看拨盘顺序。", ok: true)
            }
        case "r25_readEggOrder":
            SoundManager.shared.playBrassClick()
            overlay = .note(
                titleEN: "Imperial Golden Swan Engraving", titleZH: "彩蛋内黄金天鹅铭刻",
                subEN: "ST. PETERSBURG · 24K SAFE WHEEL ORDER", subZH: "圣彼得堡金匠坊 · 24K 转轮方向顺序",
                bodyEN: "Micro-engraved along the golden swan's outstretched wings inside the ruby egg:\n\n1. R (Clockwise)  →  👑 CROWN\n2. L (Counter-CW) →  ⚜️ SCEPTER\n3. R (Clockwise)  →  🌐 ORB\n4. L (Counter-CW) →  🏆 CHALICE\n\nCompute each royal melt's exact weighted karat purity from the jeweler's bench order slips.",
                bodyZH: "红宝石彩蛋内部黄金天鹅翼下微雕着四段转轮方向与徽记顺序：\n\n1. R（顺时针） →  👑 皇冠 (Crown)\n2. L（逆时针） →  ⚜️ 权杖 (Scepter)\n3. R（顺时针） →  🌐 宝球 (Orb)\n4. L（逆时针） →  🏆 圣杯 (Chalice)\n\n结合工作台四张熔金单，推算每件御器的加权平均 K 金纯度。"
            )
        case "r25_tapHiddenSafe":
            SoundManager.shared.playErrorThud(); HapticsManager.shared.lockedError()
            say("Solid walnut wainscoting hides the velvet safe! Assemble the winding key and bloom open the Imperial Egg first.", "胡桃木暗壁将保险箱封得严严实实！请先拼装发条钥匙绽放红宝石彩蛋触发机关。")
        case "r25_openKaratWheel":
            SoundManager.shared.playBrassClick(); overlay = .r25KaratWheel
        case "r25_takeKey":
            flags.insert("r25_key_taken"); hintSpot = nil; addItem("fabergeKey")
        case "r25_insertKey":
            if selectedItem == "fabergeKey" {
                removeItem("fabergeKey"); flags.insert("r25_door_key_in"); hintSpot = nil
                SoundManager.shared.playBrassClick(); HapticsManager.shared.heavyMechanism()
                say("Inserted Imperial Vault Key into the Romanov crest lock! Tap again to turn & escape.", "皇家金库钥匙已插进罗曼诺夫纹章锁孔！再点一次转动开门！", ok: true)
            } else {
                SoundManager.shared.playErrorThud(); HapticsManager.shared.lockedError()
                say("Gilded St. Petersburg salon door is locked. Pick Vault Key from your toolbox first.", "镀金红木大门锁住了，请先点右侧工具箱拿起「皇家金库钥匙」。")
            }
        case "r25_turnKey":
            performPropTurn(propID: "r25_dkey_in") {
                self.flags.insert("r25_door_open"); self.hintSpot = nil
                self.say("Gilded mahogany doors swing open onto a snowy St. Petersburg marble staircase — Room 25 escaped!", "镀金红木大门敞开，映出圣彼得堡雪景大理石阶梯——第 25 室逃脱成功！", ok: true)
                self.markRoomEscaped()
            }

        // === ROOM 26: Venetian Murano Glassblowing Studio ===
        case "r26_openKiln":
            SoundManager.shared.playBrassClick(); overlay = .r26AnnealingKiln
        case "r26_takeBlowpipe":
            flags.insert("r26_blowpipe_taken"); hintSpot = nil; addItem("blowpipe")
        case "r26_tapHotFurnace":
            SoundManager.shared.playErrorThud(); HapticsManager.shared.lockedError()
            say("Glory-hole flue damper is locked scorching hot at 520°C! Program & cool the 3-stage annealing kiln first.", "熔炉烟道风门处于 520°C 高温自锁状态！请先在左侧退火窑设定三段降温曲线安全退火。")
        case "r26_insertBlowpipe":
            if selectedItem == "blowpipe" {
                removeItem("blowpipe"); flags.insert("r26_pipe_in"); hintSpot = nil
                SoundManager.shared.playBrassClick(); HapticsManager.shared.heavyMechanism()
                say("Extended Iron Blowpipe deep inside the cooled brick flue and snagged an iron key ring! Tap again to draw it out.", "穆拉诺长铁吹管已伸入冷却烟道并钩住钥匙环！再点一次拉出钥匙。", ok: true)
            } else {
                SoundManager.shared.playErrorThud(); HapticsManager.shared.lockedError()
                say("A wrought-iron key glints deep inside the narrow brick flue, far beyond arm's reach. Pick Iron Blowpipe first!", "狭长烟道深处闪着铁钥匙的微光，徒手够不到。请先点右侧工具箱拿起「穆拉诺吹玻璃铁管」！")
            }
        case "r26_pullFlueKey":
            performPropTurn(propID: "r26_pipe_in") {
                self.flags.insert("r26_flue_pulled"); self.hintSpot = nil
                SoundManager.shared.playUnlockChime(); HapticsManager.shared.unlockSuccess()
                self.say("Drew the salt-weathered Canal Gate Key cleanly out of the brick flue!", "稳稳将海风侵蚀的运河铁门钥匙从烟道深处钩了出来！", ok: true)
            }
        case "r26_takeKey":
            flags.insert("r26_key_taken"); hintSpot = nil; addItem("canalKey")
        case "r26_tapClosedPrisms":
            SoundManager.shared.playErrorThud(); HapticsManager.shared.lockedError()
            say("The lagoon prism shutter stays locked while the annealing kiln runs hot! Cool the kiln from 520°C to 60°C first.", "退火窑高温运行时临海棱镜百叶窗保持锁闭！请先将退火窑安全降至 60°C。")
        case "r26_openPrisms":
            SoundManager.shared.playBrassClick(); overlay = .r26MuranoPrisms
        case "r26_openDoorShield":
            keypadInput = ""; keypadError = false; SoundManager.shared.playBrassClick()
            overlay = .keypad(
                id: "r26_door", targetCode: "6948", digits: 4,
                titleEN: "Murano Mosaic Keyhole Shield", titleZH: "穆拉诺马赛克锁孔护盖",
                subEN: "Sum the additive RGB prism primaries producing each inlaid glass tile: Cyan · White · Magenta · Yellow.",
                subZH: "按 RGB 光色加色混合原理，计算四块彩玻对应的原色数值之和：青 · 白 · 品红 · 黄。",
                labels: ["🩵", "⚪", "🩷", "🟡"]
            )
        case "r26_insertKey":
            if selectedItem == "canalKey" {
                removeItem("canalKey"); flags.insert("r26_door_key_in"); hintSpot = nil
                SoundManager.shared.playBrassClick(); HapticsManager.shared.heavyMechanism()
                say("Inserted Canal Gate Key into the heavy iron Venetian lock! Tap again to swing open the warehouse door.", "运河铁门钥匙已插进威尼斯铁锁孔！再点一次转动开门！", ok: true)
            } else {
                SoundManager.shared.playErrorThud(); HapticsManager.shared.lockedError()
                say("Mosaic keyhole guard is open! Pick Canal Gate Key from your toolbox first.", "马赛克锁孔护盖已滑开！请先点右侧工具箱拿起「运河铁门钥匙」。")
            }
        case "r26_turnKey":
            performPropTurn(propID: "r26_dkey_in") {
                self.flags.insert("r26_door_open"); self.hintSpot = nil
                self.say("Warehouse door swings wide onto the shimmering turquoise Murano canal — Room 26 escaped!", "铁栓木门推开，映出波光粼粼的威尼斯穆拉诺运河——第 26 室逃脱成功！", ok: true)
                self.markRoomEscaped()
            }

        // === ROOM 27: Oxford Rare Manuscripts Scriptorium ===
        case "r27_openCaesar":
            SoundManager.shared.playBrassClick(); overlay = .r27CaesarDisk
        case "r27_readWaxSeal":
            SoundManager.shared.playBrassClick()
            overlay = .note(
                titleEN: "Bodleian Crimson Wax Seal", titleZH: "牛津猩红火漆印章",
                subEN: "SCRIPTORIUM 27 · CIPHER RING EMBLEM", subZH: "27 号抄本室 · 密码轮徽记",
                bodyEN: "Pressed beside the scholar's silver inkwell is an unbroken crimson wax medallion depicting a concentric cipher ring stamped cleanly with:\n\n   ↻  VII\n\nAlign Outer Plaintext 'A' clockwise against the seventh shifted inner ciphertext letter.",
                bodyZH: "银墨水瓶旁印着一枚完好的猩红火漆印章，中间同心密码轮徽记清晰刻着：\n\n   ↻  VII\n\n将同心凯撒密码盘顺时针旋转 7 格（外环明文 A 对齐内环第 7 位密文字母）进行解密。"
            )
        case "r27_takePin":
            flags.insert("r27_pin_taken"); hintSpot = nil; addItem("claspPin")
        case "r27_insertPin":
            if selectedItem == "claspPin" {
                removeItem("claspPin"); flags.insert("r27_pin_in"); hintSpot = nil
                SoundManager.shared.playBrassClick(); HapticsManager.shared.heavyMechanism()
                say("Slid the Brass Clasp Pin into the medieval iron chain-hasp bore! Tap again to release the chain & open the folio.", "黄铜书扣插销已插入铁链扣孔！再点一次解链展开泥金羊皮巨典。", ok: true)
            } else {
                SoundManager.shared.playErrorThud(); HapticsManager.shared.lockedError()
                say("The leather-bound medieval folio is chained shut by a forged iron hasp. Pick Brass Clasp Pin from your toolbox first!", "巨型羊皮抄本被锻铁链扣锁死，请先点右侧工具箱拿起「黄铜书扣插销」！")
            }
        case "r27_releaseChain":
            performPropTurn(propID: "r27_pin_in") {
                self.flags.insert("r27_codex_open"); self.hintSpot = nil
                SoundManager.shared.playUnlockChime(); HapticsManager.shared.unlockSuccess()
                self.say("Iron chain clasp drops away! Gold-leaf vellum folio spreads wide across the lectern (wide view updated) — examine the gilded drop-cap marginalia!", "铁链扣咔哒解开，泥金羊皮巨典在讲台豁然展开（全景已同步）——细读四行镀金花体首字母！", ok: true)
                self.overlay = .r27IlluminatedFolio
            }
        case "r27_openFolio":
            SoundManager.shared.playBrassClick(); overlay = .r27IlluminatedFolio
        case "r27_openReliquary":
            SoundManager.shared.playBrassClick(); overlay = .r27ReliquaryLock
        case "r27_takeKey":
            flags.insert("r27_key_taken"); hintSpot = nil; addItem("scriptoriumKey")
        case "r27_insertKey":
            if selectedItem == "scriptoriumKey" {
                removeItem("scriptoriumKey"); flags.insert("r27_door_key_in"); hintSpot = nil
                SoundManager.shared.playBrassClick(); HapticsManager.shared.heavyMechanism()
                say("Inserted Gothic Cloister Key into the medieval iron warded keyhole! Tap again to turn & escape.", "修道院大门钥匙已插进哥特铁锁孔！再点一次转动开门！", ok: true)
            } else {
                SoundManager.shared.playErrorThud(); HapticsManager.shared.lockedError()
                say("Gothic oak scriptorium door is ward-locked. Pick Cloister Key from your toolbox first.", "哥特式橡木大门锁着，请先点右侧工具箱拿起「修道院大门钥匙」。")
            }
        case "r27_turnKey":
            performPropTurn(propID: "r27_dkey_in") {
                self.flags.insert("r27_door_open"); self.hintSpot = nil
                self.say("Heavy oak doors swing open onto a sunlit Oxford stone quadrangle cloister — Room 27 escaped!", "厚重橡木大门敞开，阳光洒落牛津石柱回廊中庭——第 27 室逃脱成功！", ok: true)
                self.markRoomEscaped()
            }

        // === ROOM 28: Dutch Maritime Cartography Hall ===
        case "r28_openChart":
            SoundManager.shared.playBrassClick(); overlay = .r28BlaeuChart
        case "r28_readChronometer":
            SoundManager.shared.playBrassClick()
            overlay = .note(
                titleEN: "Gilded Greenwich Ship's Chronometer", titleZH: "船用格林威治精密天文钟",
                subEN: "VOC HALL 28 · LONGITUDE BY TIME", subZH: "28 号航海大厅 · 时差经度法",
                bodyEN: "Mounted in gleaming brass gimbals beside the Blaeu chart:\n\n• Greenwich Mean Time (GMT):  14 : 20\n• Local Solar Noon Sighting:  12 : 00\n• Bezel Engraving:  24 h  =  360°\n\nWhen Greenwich time is later than Local Noon, the vessel lies West of the Prime Meridian.",
                bodyZH: "海图桌旁黄铜万向架上的格林威治船用天文钟清晰指示：\n\n• 格林威治标准时间（GMT）：14 : 20\n• 当地正午太阳过中天时刻：12 : 00\n• 表圈铭刻：24 h  =  360°\n\n当格林威治时间晚于当地正午时，船位处于本初子午线以西（西经 W）。"
            )
        case "r28_takeArm":
            flags.insert("r28_arm_taken"); hintSpot = nil; addItem("sextantArm")
        case "r28_mountArm":
            if selectedItem == "sextantArm" {
                removeItem("sextantArm"); flags.insert("r28_arm_in"); hintSpot = nil
                SoundManager.shared.playBrassClick(); HapticsManager.shared.heavyMechanism()
                say("Mounted Brass Sextant Index Arm onto the mirror pivot! Tap again to throw wide the harbor shutters & sight the sun.", "黄铜六分仪游标臂已装上反射镜转轴！再点一次推开临港百叶窗观测太阳。", ok: true)
            } else {
                SoundManager.shared.playErrorThud(); HapticsManager.shared.lockedError()
                say("The brass marine sextant on the harbor sill is missing its vernier index arm! Pick Sextant Arm from your toolbox first.", "窗台黄铜六分仪缺少游标臂！请先点右侧工具箱拿起「黄铜六分仪游标臂」。")
            }
        case "r28_openShutters":
            performPropTurn(propID: "r28_arm_in") {
                self.flags.insert("r28_window_open"); self.hintSpot = nil
                SoundManager.shared.playSteamHiss(); SoundManager.shared.playUnlockChime(); HapticsManager.shared.unlockSuccess()
                self.say("Harbor shutters thrown wide! Blazing equinox sunlight floods the VOC hall (wide view updated) — lower the solar disk onto the horizon!", "临港百叶窗豁然推开！春分金色阳光倾泻而入（全景已同步）——旋转六分仪将太阳盘面切齐海平线！", ok: true)
                self.overlay = .r28Sextant
            }
        case "r28_openSextant":
            SoundManager.shared.playBrassClick(); overlay = .r28Sextant
        case "r28_openCryptex":
            keypadInput = ""; keypadError = false; SoundManager.shared.playBrassClick()
            overlay = .keypad(
                id: "r28_maptube", targetCode: "6031", digits: 4,
                titleEN: "VOC Brass Map-Tube Cryptex", titleZH: "东印度黄铜海图密码筒",
                subEN: "Dial final destination coordinates [ _ _ ]°N  [ _ _ ]°W from equinox sighting, GMT & dead-reckoning.",
                subZH: "结合春分正午纬度、格林威治经度与两段航迹推算，输入最终抵达坐标 [ _ _ ]°N [ _ _ ]°W。",
                labels: ["°N", "°N", "°W", "°W"]
            )
        case "r28_twistTube":
            flags.insert("r28_maptube_open"); hintSpot = nil
            SoundManager.shared.playGearMesh(); HapticsManager.shared.unlockSuccess()
            say("Twisted the embossed brass end-cap free — rolled VOC charter & Amsterdam Harbor Master Key revealed inside!", "旋下雕花黄铜筒盖——卷轴里藏着阿姆斯特丹东印度航海大厅总钥匙！", ok: true)
        case "r28_takeKey":
            flags.insert("r28_key_taken"); hintSpot = nil; addItem("harborKey")
        case "r28_insertKey":
            if selectedItem == "harborKey" {
                removeItem("harborKey"); flags.insert("r28_door_key_in"); hintSpot = nil
                SoundManager.shared.playBrassClick(); HapticsManager.shared.heavyMechanism()
                say("Inserted VOC Harbor Key into the ship-wheel brass escutcheon! Tap again to swing open the grand harbor doors.", "港口大厅总钥匙已插入船舵形黄铜锁孔！再点一次推开阿姆斯特丹港口大门！", ok: true)
            } else {
                SoundManager.shared.playErrorThud(); HapticsManager.shared.lockedError()
                say("Brass-studded VOC harbor doors are double-bolted. Pick Harbor Key from your toolbox first.", "铜钉橡木港口大门紧锁着，请先点右侧工具箱拿起「港口大厅总钥匙」。")
            }
        case "r28_turnKey":
            performPropTurn(propID: "r28_dkey_in") {
                self.flags.insert("r28_door_open"); self.hintSpot = nil
                self.say("Heavy oak maritime doors swing open onto a sunlit 17th-century Amsterdam canal quay — Grandmaster Room 28 escaped!", "铜钉航海大门隆隆敞开，17 世纪阳光灿烂的阿姆斯特丹运河码头尽收眼底——宗师第 28 室完美通关！", ok: true)
                self.markRoomEscaped()
            }

        default:
            return false
        }
        return true
    }

    // MARK: - Wave 3 Keypad Evaluation
    func evaluateKeypadW3(id: String) -> Bool {
        switch id {
        case "r19_door":
            flags.insert("r19_door_unlocked")
            say("9642 accepted! Green interlock solenoid releases the steel pin — tap the revolving light-trap door to rotate open!", "9642 密码正确！绿色联锁电磁栓收回安全销——点击旋转遮光门推转逃脱！", ok: true)
            return true
        case "r21_pegbox":
            flags.insert("r21_pegbox_open")
            say("5437 verified! The Cremonese violin case lock springs open revealing the Florentine Atelier Key!", "5437 精准命中！克雷莫纳提琴箱弹开，露出佛罗伦萨琴坊大门钥匙！", ok: true)
            return true
        case "r22_leadcab":
            flags.insert("r22_cab_unlocked")
            say("7594 accepted! The iron seal clamp retracts — tap the lead cabinet again to crack the royal wax seal & open!", "7594 药衡密码正确！铁扣松开——再点一次铅封铁柜震裂皇室火漆推开柜门！", ok: true)
            return true
        case "r24_pedestal":
            flags.insert("r24_pedestal_unlocked")
            say("5283 verified! The travertine pedestal bay opens revealing a notched bronze lever — hook the 6 kg Iron Weight!", "5283 黄金比例密码正确！洞石底座杠杆舱开启，露出带刻度青铜杠杆——挂上 6 kg 铸铁配重！", ok: true)
            return true
        case "r26_door":
            flags.insert("r26_shield_open")
            say("6948 unlocked the Murano mosaic glass shield — exposing the heavy Venetian iron canal keyhole!", "6948 加色光密码正确！穆拉诺彩玻护盖滑开，露出威尼斯锻铁锁孔！", ok: true)
            return true
        case "r28_maptube":
            flags.insert("r28_cryptex_aligned")
            say("6031 (60°N 31°W) aligned all four degree rings! Tap the loosened brass map-tube again to twist off its end-cap!", "6031（北纬 60° 西经 31°）四道经纬环精准对位！再点一次黄铜密码筒旋下筒盖！", ok: true)
            return true
        default:
            return false
        }
    }

    // MARK: - Wave 3 Interactive Puzzle Callbacks

    // Room 19: White Worklight <-> Ruby Red Safelight Toggle
    func r19ToggleLight() {
        if flags.contains("r19_red_light") {
            flags.remove("r19_red_light")
            SoundManager.shared.playBrassClick(); HapticsManager.shared.heavyMechanism()
            say("Overhead WHITE worklight ON (wide view updated) — true colored reagent flask bands A–D are clearly visible!", "白色工作灯已开启（全景已同步）——四支试剂瓶 A–D 的真实色带清晰可辨！", ok: true)
        } else {
            flags.insert("r19_red_light")
            SoundManager.shared.playBrassClick(); HapticsManager.shared.heavyMechanism()
            say("Ruby RED SAFELIGHT ON (wide view updated) — red decoy strokes vanish to isolate cyan reciprocity ink, and silver-halide paper is now safe!", "红光安全灯已开启（全景已同步）——红色干扰线条完全隐没，露出纯净青色曝光数据，现在可安全取出银盐相纸！", ok: true)
        }
    }

    // Room 19: Beseler 50mm Enlarger Bellows Focus (100...200 mm)
    func r19StepFocus(_ delta: Int) {
        r19FocusV = max(100, min(200, r19FocusV + delta))
        SoundManager.shared.playTumblerTick(); HapticsManager.shared.tumblerTick()
    }

    // Room 19: Beseler 50mm Enlarger Timer Exposure (2...32 s)
    func r19StepExposure(_ delta: Int) {
        r19ExposeSec = max(2, min(32, r19ExposeSec + delta))
        SoundManager.shared.playTumblerTick(); HapticsManager.shared.tumblerTick()
    }

    // Room 19: Flash Enlarger (v = 150 mm, t = 16 s under Red Safelight with Paper loaded)
    func r19FlashEnlarger() {
        if flags.contains("r19_exposed") {
            say("You have already exposed a sharp latent print!", "你已经成功曝光了一张清晰的潜影相纸！")
            return
        }
        guard flags.contains("r19_paper_in") else {
            SoundManager.shared.playErrorThud(); HapticsManager.shared.lockedError()
            say("Enlarger easel is empty! Close this panel, pick Photo Paper from your toolbox, and lay it on the easel first.", "放大机底板还是空的！请先关闭面板，选中工具箱的「未曝光相纸」放到放大机底板上。")
            return
        }
        guard flags.contains("r19_red_light") else {
            SoundManager.shared.playErrorThud(); HapticsManager.shared.lockedError()
            say("White worklight is ON! Switch back to Ruby Red Safelight before flashing the enlarger.", "白光灯亮着会令相纸走光！请先切回「红光安全灯」再按曝光快门。")
            return
        }
        if r19FocusV == 150 && r19ExposeSec == 16 {
            flags.insert("r19_exposed"); overlay = nil; hintSpot = nil
            addItem("exposedPaper")
            SoundManager.shared.playUnlockChime(); HapticsManager.shared.unlockSuccess()
            say("Tack-sharp exposure at v = 150 mm & f/8 for 16 s! Latent Exposed Sheet collected — carry it to the 3-tray chemical sink.", "v = 150 mm、f/8 曝光 16 秒精准成影！「潜影相纸」已入工具箱，请带往三联冲洗药盘显影定影。", ok: true)
        } else {
            SoundManager.shared.playErrorThud(); HapticsManager.shared.lockedError()
            if r19FocusV != 150 && r19ExposeSec != 16 {
                say("Out of focus & misexposed! Verify thin-lens focus (1/f = 1/u + 1/v) and f-stop exposure reciprocity.", "失焦且曝光失准！请同时核对薄透镜公式（1/f = 1/u + 1/v）与光圈倒易律。")
            } else if r19FocusV != 150 {
                say("Exposure timer looks solid, but the negative projection is blurry! Recompute bellows height v from 1/f = 1/u + 1/v.", "曝光时间正确，但画面发虚！请用薄透镜公式 1/f = 1/u + 1/v 重算精确像距 v。")
            } else {
                say("Razor-sharp focus, but exposure density is off! Recalculate f/4 → f/8 reciprocity (square of f-number ratio).", "焦距已完全清晰，但曝光量有误！请按光圈值平方比重新推算 f/4 → f/8 曝光秒数。")
            }
        }
    }

    // Room 19: 3-Tray Chemical Sink Sequence (1: Developer -> 2: Stop -> 3: Fixer)
    func r19DipTray(_ step: Int) {
        guard flags.contains("r19_print_in_bath") else {
            SoundManager.shared.playErrorThud(); HapticsManager.shared.lockedError()
            say("No sheet in the sink! Close this panel, pick Exposed Sheet from your toolbox, and submerge it first.", "冲洗槽里还没有相纸！请先关闭面板，选中工具箱里的「潜影相纸」放入药盘。")
            return
        }
        if flags.contains("r19_print_fixed") {
            say("Fixed B&W contact sheet permanently shows underside digits: A=6, B=2, C=9, D=4.", "定影后的黑白相纸永久清晰显示瓶底数字：A=6、B=2、C=9、D=4。")
            return
        }
        if step == r19BathStep + 1 {
            r19BathStep = step
            SoundManager.shared.playSteamHiss(); HapticsManager.shared.brassTap()
            if step == 1 {
                say("Tray 1 (Developer): Silver-halide image emerges steadily! Transfer next into Stop Bath.", "1 号显影液：银盐影像逐渐浮现！下一步立即移入 2 号停显液。", ok: true)
            } else if step == 2 {
                say("Tray 2 (Stop Bath): Acid rinse halts development cleanly! Finish in Fixer to make the print light-safe.", "2 号停显液：酸性停显精准刹停显影！最后浸入 3 号定影液永久固定。", ok: true)
            } else if step == 3 {
                flags.insert("r19_print_fixed"); hintSpot = nil
                SoundManager.shared.playUnlockChime(); HapticsManager.shared.unlockSuccess()
                say("Tray 3 (Fixer): Print permanently fixed & light-safe! Revealed digits: A=6, B=2, C=9, D=4. Switch back to White Light if needed to verify flask colors!", "3 号定影液：照片永久定影不再怕光！显影出试剂瓶底数字：A=6、B=2、C=9、D=4。可切回白光核对瓶身色带！", ok: true)
            }
        } else {
            r19BathStep = 0
            SoundManager.shared.playErrorThud(); HapticsManager.shared.lockedError()
            say("Wrong chemical sequence — print reset! Always immerse strictly in Developer (1) → Stop Bath (2) → Fixer (3).", "药水浸泡顺序错误，已复位！必须严格按照「1 显影液 → 2 停显液 → 3 定影液」顺序操作。")
        }
    }

    // Room 20: 4-Gate IEEE Boolean Circuit (Unique solution: A=0, B=1, C=0, D=1)
    func r20ToggleBit(_ idx: Int) {
        guard idx >= 0 && idx < 4 else { return }
        r20LogicBits[idx].toggle()
        SoundManager.shared.playBrassClick(); HapticsManager.shared.tumblerTick()
        if r20LogicBits == [false, true, false, true] {
            flags.insert("r20_logic_ok"); overlay = nil; hintSpot = nil
            SoundManager.shared.playUnlockChime(); HapticsManager.shared.unlockSuccess()
            say("ALL 4 IEEE GATES GREEN (0101)! Life-support gas manifold booted & Blue Flight Key unlatched in the EVA locker!", "四道 IEEE 布尔逻辑门全绿通过（0101）！生命维持混气面板已通电上线，宇航服柜弹出蓝色指令钥匙！", ok: true)
        }
    }

    // Room 20: 3-Cylinder Dalton Partial-Pressure Manifold (3-2-5 -> O2=21, N2=75, He=4)
    func r20StepGas(index: Int, delta: Int) {
        guard index >= 0 && index < 3 else { return }
        r20GasTurns[index] = max(0, min(6, r20GasTurns[index] + delta))
        SoundManager.shared.playGearMesh(); HapticsManager.shared.heavyMechanism()
        if r20GasTurns == [3, 2, 5] {
            flags.insert("r20_gas_ok"); overlay = nil; hintSpot = nil
            SoundManager.shared.playUnlockChime(); HapticsManager.shared.unlockSuccess()
            say("ATMOSPHERE EQUALIZED (21 kPa O₂ / 75 kPa N₂ / 4 kPa He = 100 kPa)! Cabin alarm cleared (wide view updated) & Cupola Mag-Vault unlocked!", "舱内大气精准配平（21 kPa 氧 / 75 kPa 氮 / 4 kPa 氦 = 100 kPa）！警报解除（全景已同步），穹顶窗磁力暗格弹开！", ok: true)
        }
    }

    // Room 21: Hide-Glue Spool Clamps Balanced Release (Center -> Left -> Right)
    func r21ReleaseClamp(_ name: String) {
        guard !r21ClampSeq.contains(name) else { return }
        let expected = ["Center", "Left", "Right"]
        let step = r21ClampSeq.count
        if step < expected.count && name == expected[step] {
            r21ClampSeq.append(name)
            SoundManager.shared.playBrassClick(); HapticsManager.shared.tumblerTick()
            if r21ClampSeq.count == 3 {
                flags.insert("r21_bench_open"); overlay = nil; hintSpot = nil
                SoundManager.shared.playUnlockChime(); HapticsManager.shared.unlockSuccess()
                say("Center → Left → Right relieved spruce arch tension cleanly! Violin stands upright (wide view updated), revealing the F-hole ratio inlay & Brass Caliper!", "按中 → 左 → 右平衡释放面板应力！云杉小提琴立起（全景已同步），桌面露出 F 孔高宽比铭纹与黄铜游标卡尺！", ok: true)
            }
        } else {
            r21ClampSeq = []
            SoundManager.shared.playErrorThud(); HapticsManager.shared.lockedError()
            say("Spruce top-plate creaked under unbalanced load — clamps reset! Relieve the central bridge block before outer bouts.", "面板受力失衡发出异响——夹具复位！必须先松开中央琴马夹，再依次平衡左右两侧。")
        }
    }

    // Room 23: Maelzel Pyramid Metronome Weight Slider (0...12 -> 80 BPM at idx 6)
    func r23StepBpm(_ delta: Int) {
        r23BpmIdx = max(0, min(12, r23BpmIdx + delta))
        SoundManager.shared.playTumblerTick(); HapticsManager.shared.tumblerTick()
    }

    // Room 23: Release Metronome Pendulum (80 BPM -> unlocks base drawer & slip +4, -3, +6, -5)
    func r23ReleaseMetronome() {
        if flags.contains("r23_metro_ok") {
            say("Metronome ticks steadily at 80 BPM — ivory slip reads: +4, -3, +6, -5.", "节拍器正以 80 BPM 精准摆动——象牙纸条写着：+4, -3, +6, -5。")
            return
        }
        if r23BpmIdx == 6 {
            flags.insert("r23_metro_ok"); hintSpot = nil
            SoundManager.shared.playUnlockChime(); HapticsManager.shared.unlockSuccess()
            say("80 BPM resonates across the marble mantel! Base drawer pops open revealing ivory slip '+4, -3, +6, -5' and a Tuning Hook on the mantel!", "80 BPM 精准共振！红木底座暗屉弹开，露出象牙纸条「+4, -3, +6, -5」并在壁炉台弹出钢琴调音扳钩！", ok: true)
        } else {
            SoundManager.shared.playErrorThud(); HapticsManager.shared.lockedError()
            say("Wrong waltz tempo! Convert 20 measures of 3/4 time completed in 45 seconds into beats per minute.", "华尔兹速度不对！请将 45 秒内完成 20 小节 3/4 拍换算为每分钟拍数（BPM）。")
        }
    }

    // Room 23: Bösendorfer Signed Chromatic Semitone Walk (E -> G# -> F -> B -> F#)
    func r23PressPianoKey(_ note: String) {
        let chromatic = ["C", "C#", "D", "D#", "E", "F", "F#", "G", "G#", "A", "A#", "B"]
        let noteIdx = chromatic.firstIndex(of: note) ?? 0
        let pipeIdx = min(4, (noteIdx * 5) / 12)
        SoundManager.shared.playOrganPipe(index: pipeIdx)
        HapticsManager.shared.brassTap()
        guard !flags.contains("r23_lid_open") else { return }
        r23PianoSeq.append(note)
        if r23PianoSeq.count == 5 {
            if r23PianoSeq == ["E", "G#", "F", "B", "F#"] {
                flags.insert("r23_lid_open"); overlay = nil; hintSpot = nil
                SoundManager.shared.playGramophoneMelody(); HapticsManager.shared.unlockSuccess()
                say("E → G# → F → B → F# unlocked the concert catch! Grand piano lid lifts high (wide view updated), revealing the golden soundboard!", "E → G# → F → B → F# 五音共鸣解开琴盖锁扣！三角钢琴大盖高高撑起（全景已同步），露出金色音板！", ok: true)
            } else {
                r23PianoSeq = []
                SoundManager.shared.playErrorThud(); HapticsManager.shared.lockedError()
                say("Wrong chromatic phrase — dampers reset! Start on the mother-of-pearl dotted key (E) and count every adjacent white & black key as 1 semitone.", "音阶有误，制音器复位！从镶珍珠母圆点的 E 键起步，黑白键每相邻一键均计 1 个半音。")
            }
        }
    }

    // Room 24: 3-Leg Brass Golden-Ratio Dividers Span (1...15)
    func r24StepDivider(_ delta: Int) {
        r24DividerSpan = max(1, min(15, r24DividerSpan + delta))
        SoundManager.shared.playTumblerTick(); HapticsManager.shared.tumblerTick()
    }

    // Room 24: Pedestal Bronze Torque Lever Notch Selection (1x...4x)
    func r24SelectNotch(_ n: Int) {
        r24LeverNotch = max(1, min(4, n))
        SoundManager.shared.playBrassClick(); HapticsManager.shared.tumblerTick()
    }

    // Room 24: Pull Pedestal Torque Lever (6 kg @ 3x = 18 kg)
    func r24PullLever() {
        guard flags.contains("r24_bar_in") else {
            SoundManager.shared.playErrorThud(); HapticsManager.shared.lockedError()
            say("No counterweight mounted! Close this panel, pick the 6 kg Iron Weight from your toolbox, and load it into the pedestal bay first.", "杠杆臂上还没有挂载配重！请先关闭面板，选中工具箱的「6kg 铸铁配重」放进底座杠杆舱。")
            return
        }
        if r24LeverNotch == 3 {
            flags.insert("r24_pedestal_lifted"); overlay = nil; hintSpot = nil
            SoundManager.shared.playGearMesh(); SoundManager.shared.playUnlockChime(); HapticsManager.shared.unlockSuccess()
            say("6 kg × 3× = 18 kg balanced cleanly! The Carrara bust rises smoothly on its brass shaft revealing the Baroque Courtyard Key!", "6 kg × 3 倍力臂 = 18 kg 力矩完美平衡！卡拉拉雕像平稳抬升，底座暗槽露出罗马庭院钥匙！", ok: true)
        } else {
            SoundManager.shared.playErrorThud(); HapticsManager.shared.lockedError()
            if r24LeverNotch < 3 {
                say("Insufficient leverage! 6 kg on the \(r24LeverNotch)× notch cannot budge the 18 kg Carrara torso.", "力矩不足！6 kg 挂在 \(r24LeverNotch)× 刻度撬不动 18 kg 大理石雕像。")
            } else {
                say("Over-torque clutch tripped! Match 6 kg × notch strictly to the 18 kg plinth weight.", "力矩过大触发防倾安全离合！请使 6 kg × 刻度严格等于底座铭刻的 18 kg。")
            }
        }
    }

    // Room 25: 24K Karat Velvet Safe Combination Wheel (R20 -> L15 -> R14 -> L9)
    func r25StepWheel(_ delta: Int) {
        r25WheelVal = (r25WheelVal + delta + 25) % 25
        SoundManager.shared.playTumblerTick(); HapticsManager.shared.tumblerTick()
    }

    func r25ToggleWheelDir() {
        r25WheelDir = (r25WheelDir == "R") ? "L" : "R"
        SoundManager.shared.playBrassClick(); HapticsManager.shared.brassTap()
    }

    func r25CommitWheelStop() {
        r25WheelStops.append("\(r25WheelDir)\(r25WheelVal)")
        SoundManager.shared.playGearMesh(); HapticsManager.shared.heavyMechanism()
        if r25WheelStops.count == 4 {
            if r25WheelStops == ["R20", "L15", "R14", "L9"] {
                flags.insert("r25_safe_open"); overlay = nil; hintSpot = nil
                SoundManager.shared.playUnlockChime(); HapticsManager.shared.unlockSuccess()
                say("R20 → L15 → R14 → L9 locked all four goldsmith gates! The velvet safe opens revealing the Imperial Vault Key!", "R20 → L15 → R14 → L9 四道金匠轮盘止动片精准落位！丝绒保险箱弹开，露出皇家金库钥匙！", ok: true)
            } else {
                r25WheelStops = []
                SoundManager.shared.playErrorThud(); HapticsManager.shared.lockedError()
                say("Safe gates slipped — sequence reset! Compute weighted karat purity (Σ mass·K / Σ mass) for Crown, Scepter, Orb, Chalice in R-L-R-L order.", "轮盘止动片错位复位！请按 R-L-R-L 顺序输入皇冠、权杖、宝球、圣杯的加权平均 K 金纯度。")
            }
        }
    }

    // Room 26: Soda-Lime Annealing Kiln 3-Stage Hours (4h - 3h - 2h)
    func r26StepKiln(index: Int, delta: Int) {
        guard index >= 0 && index < 3 else { return }
        r26KilnHours[index] = max(1, min(8, r26KilnHours[index] + delta))
        SoundManager.shared.playTumblerTick(); HapticsManager.shared.tumblerTick()
    }

    func r26EngageKiln() {
        if r26KilnHours == [4, 3, 2] {
            flags.insert("r26_kiln_cooled"); overlay = nil; hintSpot = nil
            SoundManager.shared.playSteamHiss(); SoundManager.shared.playUnlockChime(); HapticsManager.shared.unlockSuccess()
            say("4h · 3h · 2h cooling curve executed! Kiln cooled safely to 60°C (wide view updated), unlocking the brick furnace flue & sunlit RGB Murano prisms!", "4小时 · 3小时 · 2小时退火曲线完美执行！退火窑安全降至 60°C（全景已同步），熔炉烟道与临海 RGB 棱镜窗同步解锁！", ok: true)
        } else {
            SoundManager.shared.playErrorThud(); HapticsManager.shared.lockedError()
            say("Thermal stress alarm! Divide each annealing stage's temperature drop ΔT by its slope (°C/hr) for exact hours.", "玻璃热震警报！请将每段降温温差 ΔT 除以对应降温斜率（°C/小时）得出精确小时数。")
        }
    }

    // Room 26: Sunlit Murano RGB Prism Beam Toggle
    func r26ToggleBeam(_ idx: Int) {
        guard idx >= 0 && idx < 3 else { return }
        r26PrismBeams[idx].toggle()
        SoundManager.shared.playBrassClick(); HapticsManager.shared.tumblerTick()
    }

    // Room 27: Concentric Brass Caesar Cipher Disk (0...25)
    func r27StepCaesar(_ delta: Int) {
        r27CaesarShift = (r27CaesarShift + delta + 26) % 26
        SoundManager.shared.playTumblerTick(); HapticsManager.shared.tumblerTick()
    }

    // Room 27: Brass 4-Ring Reliquary Letter Lock (VEIL = [21, 4, 8, 11])
    func r27StepLetter(index: Int, delta: Int) {
        guard index >= 0 && index < 4 else { return }
        r27LetterDials[index] = (r27LetterDials[index] + delta + 26) % 26
        SoundManager.shared.playTumblerTick(); HapticsManager.shared.tumblerTick()
        if r27LetterDials == [21, 4, 8, 11] {
            flags.insert("r27_reliquary_open"); overlay = nil; hintSpot = nil
            SoundManager.shared.playUnlockChime(); HapticsManager.shared.unlockSuccess()
            say("VEIL unlocked the 4-ring brass reliquary! Inside lies the Gothic Cloister Key.", "VEIL 解开四环黄铜圣物匣！里面静静躺着牛津哥特修道院大门钥匙。", ok: true)
        }
    }

    // Room 28: Brass Marine Sextant Equinox Sun Sighting (15°...75°, exact horizon kiss at 35°)
    func r28StepSextant(_ delta: Int) {
        r28SextantDeg = max(15, min(75, r28SextantDeg + delta))
        SoundManager.shared.playTumblerTick(); HapticsManager.shared.tumblerTick()
        if r28SextantDeg == 35 {
            flags.insert("r28_sextant_read"); hintSpot = nil
            SoundManager.shared.playUnlockChime(); HapticsManager.shared.unlockSuccess()
            say("Exact 35° solar noon altitude confirmed! Equinox sun disk kisses the North Sea horizon cleanly.", "精确测得春分正午太阳高度角 35°！太阳盘面完美切齐北海海平线。", ok: true)
        }
    }

    // MARK: - Wave 3 Context-Aware Progressive Hints
    func nextHintW3() -> HintResult? {
        switch currentRoom {
        case .room19:
            if !flags.contains("r19_red_light") && !flags.contains("r19_print_fixed") {
                return HintResult(textEN: "Zoom into the left switchboard bench, note the reagent flask colors under White Light (A=Red, B=Blue, C=Green, D=Yellow), then switch ON Ruby Red Safelight!", textZH: "点左侧安全灯工作台放大，记下白光下试剂瓶颜色（A红、B蓝、C绿、D黄），然后切至「红光安全灯」！", spotView: "room", spotX: 0.14, spotY: 0.55)
            }
            if !flags.contains("r19_paper_taken") {
                return HintResult(textEN: "Under Red Safelight, grab Unexposed Photo Paper from the right side of the bench (and note cyan 'f/4 @ 4s → f/8').", textZH: "在红光安全灯下拾取工作台右侧的「未曝光相纸」（同时记住青色字样 f/4 @ 4s → f/8）。", spotView: "bench", spotX: 0.74, spotY: 0.64)
            }
            if !flags.contains("r19_paper_in") && !flags.contains("r19_exposed") {
                return HintResult(textEN: "Zoom into the Beseler 50mm enlarger, pick Photo Paper in your toolbox, and lay it on the easel.", textZH: "点中央 50mm 放大机放大，选中「未曝光相纸」放到放大机底板上。", spotView: "room", spotX: 0.39, spotY: 0.52)
            }
            if !flags.contains("r19_exposed") {
                return HintResult(textEN: "Thin-lens 1/50 = 1/75 + 1/v → v = 150 mm; f/4 → f/8 (2 stops = 4× time) → 4s × 4 = 16 s! Dial 150 mm & 16 s, then Flash!", textZH: "薄透镜 1/50 = 1/75 + 1/v → v = 150 mm；光圈 f/4→f/8 曝光乘 4 倍 → 16 秒！调好后按曝光！", spotView: "enlarger", spotX: 0.50, spotY: 0.50)
            }
            if !flags.contains("r19_print_in_bath") && !flags.contains("r19_print_fixed") {
                return HintResult(textEN: "Zoom into the 3-tray stainless chemical sink, pick Exposed Sheet in toolbox, and submerge it.", textZH: "点三联不锈钢冲洗槽放大，选中「潜影相纸」放入药盘。", spotView: "room", spotX: 0.64, spotY: 0.66)
            }
            if !flags.contains("r19_print_fixed") {
                return HintResult(textEN: "Dip the Exposed Sheet strictly in order: 1 Developer → 2 Stop Bath → 3 Fixer to reveal A=6, B=2, C=9, D=4!", textZH: "严格按顺序浸泡：1 显影液 → 2 停显液 → 3 定影液，显影出 A=6、B=2、C=9、D=4！", spotView: "trays", spotX: 0.50, spotY: 0.56)
            }
            if !flags.contains("r19_door_unlocked") {
                return HintResult(textEN: "Map door gems Green·Red·Yellow·Blue to flasks C(9)·A(6)·D(4)·B(2) → Enter 9642 on the revolving darkroom door!", textZH: "按门锁宝石顺序「绿·红·黄·蓝」对应瓶号 C(9)·A(6)·D(4)·B(2) → 在暗房门输入 9642！", spotView: "room", spotX: 0.88, spotY: 0.52)
            }
            return HintResult(textEN: "Interlock pin is drawn! Tap the revolving light-trap door to rotate open into the bright studio!", textZH: "安全联锁已解除！再点一下旋转遮光门推转逃脱！", spotView: "door", spotX: 0.50, spotY: 0.50)

        case .room20:
            if !flags.contains("r20_logic_ok") {
                return HintResult(textEN: "Zoom into the left EVA suit locker and solve the 4 IEEE Boolean gates: set switches A=0, B=1, C=0, D=1 (0101)!", textZH: "点左侧宇航服柜放大，解开四道 IEEE 逻辑门：将开关拨至 A=0、B=1、C=0、D=1（0101）！", spotView: "room", spotX: 0.13, spotY: 0.52)
            }
            if !flags.contains("r20_blue_taken") {
                return HintResult(textEN: "Collect the cobalt Blue Flight Key unlocked inside the EVA suit locker.", textZH: "拾取宇航服柜里弹出的「蓝色指令钥匙」。", spotView: "locker", spotX: 0.73, spotY: 0.58)
            }
            if !flags.contains("r20_gas_ok") {
                return HintResult(textEN: "Zoom into the 3-cylinder gas manifold and solve Dalton partial pressures (21 O₂ / 75 N₂ / 4 He): set Cyl 1=3, Cyl 2=2, Cyl 3=5!", textZH: "点三气路混气面板放大，配平道尔顿分压（21 氧 / 75 氮 / 4 氦）：调至 1号=3、2号=2、3号=5！", spotView: "room", spotX: 0.36, spotY: 0.55)
            }
            if !flags.contains("r20_gold_taken") {
                return HintResult(textEN: "Zoom into the armored Earth cupola window and grab the Gold Flight Key from the unlatched mag-vault.", textZH: "点观地穹顶窗放大，从弹开的磁力暗格拾取「金色气压钥匙」。", spotView: "room", spotX: 0.60, spotY: 0.48)
            }
            if !flags.contains("r20_blue_in") {
                return HintResult(textEN: "Zoom into the circular orbital airlock on the right, pick Blue Flight Key, and insert it into the left slot.", textZH: "点右侧圆形气闸舱门放大，选中「蓝色指令钥匙」插进左侧锁孔。", spotView: "room", spotX: 0.86, spotY: 0.52)
            }
            if !flags.contains("r20_gold_in") {
                return HintResult(textEN: "Pick Gold Flight Key in your toolbox and insert it into the right airlock slot.", textZH: "选中工具箱里的「金色气压钥匙」插进右侧锁孔。", spotView: "airlock", spotX: 0.66, spotY: 0.52)
            }
            return HintResult(textEN: "Both flight keys are seated! Tap to turn them simultaneously and open the orbital airlock!", textZH: "双钥匙已就位！再点一次同步旋转打开轨道气闸舱门！", spotView: "airlock", spotX: 0.50, spotY: 0.52)

        case .room21:
            if !flags.contains("r21_bench_open") {
                return HintResult(textEN: "Zoom into the left spruce workbench and release the 3 hide-glue spool clamps strictly in order: Center → Left → Right!", textZH: "点左侧云杉工作台放大，按应力平衡顺序松开三只木胶夹：中 → 左 → 右！", spotView: "room", spotX: 0.17, spotY: 0.70)
            }
            if !flags.contains("r21_caliper_taken") {
                return HintResult(textEN: "Pick up the Brass Vernier Caliper freed on the workbench (and note the ↕ / ↔ F-hole ratio inlay).", textZH: "拾取工作台右侧的「黄铜游标卡尺」（并记住 F 孔高宽比 ↕ / ↔ 铭纹）。", spotView: "bench", spotX: 0.74, spotY: 0.65)
            }
            if !flags.contains("r21_caliper_in") {
                return HintResult(textEN: "Zoom into the suspended violin rack, pick Brass Caliper, and place it on the rack to measure Violins I–IV.", textZH: "点中央悬挂提琴架放大，选中「黄铜游标卡尺」架上测量四把提琴。", spotView: "room", spotX: 0.45, spotY: 0.38)
            }
            if !flags.contains("r21_pegbox_open") {
                return HintResult(textEN: "F-hole L/W ratios: I=3, II=5, III=7, IV=4. Mersenne pitch order (lowest G→D→A→E) is II → IV → I → III → Enter 5437 on the pegbox case!", textZH: "F 孔高宽比：I=3、II=5、III=7、IV=4。按琴弦低到高音顺序 II → IV → I → III → 琴盒锁输入 5437！", spotView: "room", spotX: 0.67, spotY: 0.66)
            }
            if !flags.contains("r21_key_taken") {
                return HintResult(textEN: "Grab the Florentine Atelier Key from the unlocked violin case.", textZH: "拾取打开的琴盒里的「琴坊大门钥匙」。", spotView: "pegbox", spotX: 0.52, spotY: 0.72)
            }
            if !flags.contains("r21_door_key_in") {
                return HintResult(textEN: "Zoom into the carved walnut door on the right, pick Atelier Key, and insert it.", textZH: "点右侧雕花胡桃木门放大，选中「琴坊大门钥匙」插进锁孔。", spotView: "room", spotX: 0.88, spotY: 0.52)
            }
            return HintResult(textEN: "Tap the inserted Atelier Key to swing open the Florentine workshop door!", textZH: "再点一下钥匙推开佛罗伦萨制琴工坊大门！", spotView: "door", spotX: 0.42, spotY: 0.56)

        case .room22:
            if !flags.contains("r22_litmus_taken") {
                return HintResult(textEN: "Zoom into the Habsburg Latin pharmacopoeia lectern and pick up the Brass Litmus Vial.", textZH: "点哈布斯堡拉丁药典架放大，拾取右侧的「石蕊试剂管」。", spotView: "room", spotX: 0.42, spotY: 0.66)
            }
            if !flags.contains("r22_litmus_in") && !flags.contains("r22_litmus_done") {
                return HintResult(textEN: "Zoom into the left marble table of 4 crystal phials, pick Litmus Vial, and position it above them.", textZH: "点左侧四支透明毒液瓶大理石台放大，选中「石蕊试剂管」对准瓶口。", spotView: "room", spotX: 0.16, spotY: 0.70)
            }
            if !flags.contains("r22_litmus_done") {
                return HintResult(textEN: "Tap the poised Litmus Vial to dispense reagent drops and reveal the 4 pH colors!", textZH: "再点一下石蕊试剂管滴入试液显出酸碱色谱！", spotView: "table", spotX: 0.50, spotY: 0.44)
            }
            if !flags.contains("r22_cab_unlocked") {
                return HintResult(textEN: "Using 1ʒ = 3℈: Belladonna(Red)=7, Hemlock(Yellow)=5, Arsenic(Green)=9, Aconite(Violet)=4 → Enter 7594 on the lead cabinet!", textZH: "按 1ʒ = 3℈ 换算并依强酸→强碱排序：颠茄(红)7、毒芹(黄)5、砒霜(绿)9、乌头(紫)4 → 铁柜输入 7594！", spotView: "room", spotX: 0.65, spotY: 0.52)
            }
            if !flags.contains("r22_leadcab_open") {
                return HintResult(textEN: "Tap the unlatched lead cabinet again to crack the crimson royal wax seal & open its doors!", textZH: "再点一次铅封铁柜震裂猩红皇室火漆推开柜门！", spotView: "leadcab", spotX: 0.50, spotY: 0.52)
            }
            if !flags.contains("r22_key_taken") {
                return HintResult(textEN: "Take the heavy wrought-iron Archive Key inside the open lead cabinet.", textZH: "拾取打开的铅衬铁柜里的「档案室铁钥匙」。", spotView: "leadcab", spotX: 0.52, spotY: 0.62)
            }
            if !flags.contains("r22_door_key_in") {
                return HintResult(textEN: "Zoom into the right iron-banded archive door, pick Archive Key, and insert it.", textZH: "点右侧包铁档案室大门放大，选中「档案室铁钥匙」插进锁孔。", spotView: "room", spotX: 0.88, spotY: 0.52)
            }
            return HintResult(textEN: "Tap the inserted Archive Key to step out into the Habsburg palace corridor!", textZH: "再点一下钥匙推开皇家毒物档案室大门！", spotView: "door", spotX: 0.60, spotY: 0.56)

        case .room23:
            if !flags.contains("r23_metro_ok") {
                return HintResult(textEN: "Zoom into the left marble mantel metronome: 20 measures × 3 beats = 60 beats in 45 s (0.75 min) → Slide weight to 80 BPM & release!", textZH: "点左侧壁炉节拍器放大：20 小节 × 3 拍 = 60 拍用时 45 秒（0.75 分）→ 滑至 80 BPM 并松开摆杆！", spotView: "room", spotX: 0.13, spotY: 0.52)
            }
            if !flags.contains("r23_hook_taken") {
                return HintResult(textEN: "Grab the Brass Tuning Hook popped out beside the ticking metronome (and note '+4, -3, +6, -5').", textZH: "拾取节拍器旁弹出的「调音扳钩」（并记住象牙纸条 +4, -3, +6, -5）。", spotView: "mantel", spotX: 0.74, spotY: 0.70)
            }
            if !flags.contains("r23_lid_open") {
                return HintResult(textEN: "Zoom into the Bösendorfer keyboard and play the signed chromatic walk starting from dotted E: E → G# → F → B → F#!", textZH: "点贝森朵夫钢琴琴键放大，从圆点 E 键出发按半音步进弹奏：E → G# → F → B → F#！", spotView: "room", spotX: 0.38, spotY: 0.72)
            }
            if !flags.contains("r23_hook_in") && !flags.contains("r23_soundboard_open") {
                return HintResult(textEN: "Zoom into the exposed golden piano soundboard, pick Tuning Hook, and thread it onto the recessed latch.", textZH: "点打开的金色钢琴音板放大，选中「调音扳钩」穿过琴弦钩住隐藏暗环。", spotView: "room", spotX: 0.64, spotY: 0.50)
            }
            if !flags.contains("r23_soundboard_open") {
                return HintResult(textEN: "Tap the threaded Tuning Hook again to pull open the hidden soundboard niche!", textZH: "再点一下调音扳钩拉起音板暗格！", spotView: "soundboard", spotX: 0.50, spotY: 0.52)
            }
            if !flags.contains("r23_key_taken") {
                return HintResult(textEN: "Pick up the Rococo Gilded Salon Key resting inside the soundboard niche.", textZH: "拾取音板暗格里的「琴厅镀金钥匙」。", spotView: "soundboard", spotX: 0.52, spotY: 0.64)
            }
            if !flags.contains("r23_door_key_in") {
                return HintResult(textEN: "Zoom into the gilded double salon doors on the right, pick Salon Key, and insert it.", textZH: "点右侧镀金双开沙龙门放大，选中「琴厅镀金钥匙」插进锁孔。", spotView: "room", spotX: 0.88, spotY: 0.52)
            }
            return HintResult(textEN: "Tap the inserted Salon Key to open the Viennese grand piano salon doors!", textZH: "再点一下钥匙推开维也纳钢琴沙龙双开大门！", spotView: "door", spotX: 0.44, spotY: 0.56)

        case .room24:
            if !flags.contains("r24_bar_taken") {
                return HintResult(textEN: "Zoom into the left marble drafting slab and pick up the stamped 6 kg Iron Weight.", textZH: "点左侧大理石绘图台放大，拾取右侧的「6kg 铸铁配重」。", spotView: "room", spotX: 0.14, spotY: 0.70)
            }
            if !flags.contains("r24_uv_on") {
                return HintResult(textEN: "Zoom into the Carrara marble statue and ignite the conservation UV boom to illuminate the 4 resin cracks (8, 3, 13, 5) & 18 kg stamp!", textZH: "点中央卡拉拉大理石雕像放大，开启紫外检测灯显出四道裂纹长度（8、3、13、5）与 18 kg 铭印！", spotView: "room", spotX: 0.40, spotY: 0.36)
            }
            if !flags.contains("r24_pedestal_unlocked") {
                return HintResult(textEN: "Golden Dividers (L / φ) on cracks 8, 3, 13, 5 yield 5, 2, 8, 3 → Enter 5283 on the travertine pedestal base!", textZH: "用黄金比例规量取 8、3、13、5 得整数刻度 5、2、8、3 → 在雕像洞石底座输入 5283！", spotView: "room", spotX: 0.40, spotY: 0.80)
            }
            if !flags.contains("r24_bar_in") && !flags.contains("r24_pedestal_lifted") {
                return HintResult(textEN: "Pick the 6 kg Iron Weight from your toolbox and mount it onto the unlocked pedestal bronze lever.", textZH: "选中工具箱里的「6kg 铸铁配重」挂入洞石底座青铜杠杆舱。", spotView: "pedestal", spotX: 0.50, spotY: 0.56)
            }
            if !flags.contains("r24_pedestal_lifted") {
                return HintResult(textEN: "Balance 18 kg bust with 6 kg weight: select the 3× leverage notch (6 × 3 = 18) and pull the lever!", textZH: "用 6 kg 配重平衡 18 kg 雕像：选中 3× 力臂刻度（6 × 3 = 18）并压下杠杆！", spotView: "pedestal", spotX: 0.50, spotY: 0.56)
            }
            if !flags.contains("r24_key_taken") {
                return HintResult(textEN: "Grab the Roman Courtyard Key exposed beneath the lifted marble pedestal.", textZH: "拾取雕像抬升后底座露出的「雕塑庭院钥匙」。", spotView: "pedestal", spotX: 0.50, spotY: 0.68)
            }
            if !flags.contains("r24_door_key_in") {
                return HintResult(textEN: "Zoom into the right arched travertine atelier doors, pick Courtyard Key, and insert it.", textZH: "点右侧拱形洞石门放大，选中「雕塑庭院钥匙」插进锁孔。", spotView: "room", spotX: 0.86, spotY: 0.52)
            }
            return HintResult(textEN: "Tap the inserted Courtyard Key to step out into the sunlit Roman piazza!", textZH: "再点一下钥匙推开巴洛克大理石工作室大门！", spotView: "door", spotX: 0.56, spotY: 0.56)

        case .room25:
            if !flags.contains("r25_pinion_taken") || !flags.contains("r25_stem_taken") {
                return HintResult(textEN: "Zoom into the left goldsmith bench and collect BOTH the Gold Pinion and Platinum Egg Key Stem (and read the 4 alloy order slips!).", textZH: "点左侧法贝热金匠台放大，拾取「法贝热金齿轮」与「蛋钥匙主轴」（并查看上方四张熔金单）。", spotView: "room", spotX: 0.15, spotY: 0.68)
            }
            if !flags.contains("r25_egg_key_forged") {
                return HintResult(textEN: "Tap 🔍 on Egg Key Stem in your toolbox, then pick Gold Pinion and tap the stem to assemble the Egg Wind Key!", textZH: "点道具栏「蛋钥匙主轴」的 🔍，再选中「法贝热金齿轮」点击主轴拼装成「完整蛋形上链匙」！", spotView: nil, spotX: 0.5, spotY: 0.5)
            }
            if !flags.contains("r25_egg_key_in") && !flags.contains("r25_egg_open") {
                return HintResult(textEN: "Zoom into the spotlighted Ruby Imperial Egg, pick Egg Wind Key, and insert it into the top finial port.", textZH: "点中央红宝石珐琅彩蛋放大，选中「完整蛋形上链匙」插进顶部发条孔。", spotView: "room", spotX: 0.41, spotY: 0.58)
            }
            if !flags.contains("r25_egg_open") {
                return HintResult(textEN: "Tap the inserted Egg Wind Key again to wind & bloom the ruby petals and expose the hidden wall safe!", textZH: "再点一下发条钥匙绽放红宝石彩蛋并打开暗壁保险箱护板！", spotView: "egg", spotX: 0.50, spotY: 0.26)
            }
            if !flags.contains("r25_safe_open") {
                return HintResult(textEN: "Weighted 24K alloy purities: Crown=20K, Scepter=15K, Orb=14K, Chalice=9K → Dial the velvet safe wheel: R20 → L15 → R14 → L9!", textZH: "四组加权 K 金纯度：皇冠 20K、权杖 15K、宝球 14K、圣杯 9K → 在 24K 保险箱依次确认 R20 → L15 → R14 → L9！", spotView: "room", spotX: 0.64, spotY: 0.52)
            }
            if !flags.contains("r25_key_taken") {
                return HintResult(textEN: "Grab the Romanov Imperial Vault Key inside the unlocked velvet safe.", textZH: "拾取打开的丝绒保险箱里的「皇家金库钥匙」。", spotView: "safe", spotX: 0.50, spotY: 0.58)
            }
            if !flags.contains("r25_door_key_in") {
                return HintResult(textEN: "Zoom into the gilded mahogany salon door on the right, pick Vault Key, and insert it.", textZH: "点右侧镀金红木大门放大，选中「皇家金库钥匙」插进锁孔。", spotView: "room", spotX: 0.87, spotY: 0.52)
            }
            return HintResult(textEN: "Tap the inserted Vault Key to exit the Imperial Fabergé Studio!", textZH: "再点一下钥匙推开圣彼得堡皇家金匠坊大门！", spotView: "door", spotX: 0.42, spotY: 0.56)

        case .room26:
            if !flags.contains("r26_blowpipe_taken") {
                return HintResult(textEN: "Zoom into the left brick annealing kiln and pick up the long Iron Blowpipe resting beside it.", textZH: "点左侧砖砌退火窑放大，拾取一旁冷却的「穆拉诺吹玻璃铁管」。", spotView: "room", spotX: 0.14, spotY: 0.58)
            }
            if !flags.contains("r26_kiln_cooled") {
                return HintResult(textEN: "Annealing ramp durations ΔT/slope: (520-440)/20 = 4h, (440-260)/60 = 3h, (260-60)/100 = 2h → Set cams to 4h · 3h · 2h & Engage!", textZH: "三段退火时长 ΔT/斜率：80/20=4h、180/60=3h、200/100=2h → 调至 4h · 3h · 2h 启动退火！", spotView: "kiln", spotX: 0.34, spotY: 0.50)
            }
            if !flags.contains("r26_pipe_in") && !flags.contains("r26_flue_pulled") {
                return HintResult(textEN: "Zoom into the cooled glory-hole furnace flue, pick Iron Blowpipe, and reach deep inside.", textZH: "点冷却后的熔炉烟道放大，选中「穆拉诺吹玻璃铁管」伸入钩取。", spotView: "room", spotX: 0.39, spotY: 0.56)
            }
            if !flags.contains("r26_flue_pulled") {
                return HintResult(textEN: "Tap the extended Iron Blowpipe again to draw the wrought-iron Canal Gate Key out of the flue!", textZH: "再点一下长铁吹管将运河铁门钥匙从烟道深处拉出！", spotView: "furnace", spotX: 0.50, spotY: 0.56)
            }
            if !flags.contains("r26_key_taken") {
                return HintResult(textEN: "Pick up the salt-weathered Canal Gate Key retrieved from the brick flue.", textZH: "拾取钩出来的「运河铁门钥匙」。", spotView: "furnace", spotX: 0.50, spotY: 0.68)
            }
            if !flags.contains("r26_shield_open") {
                return HintResult(textEN: "RGB Murano prisms (R=3, G=5, B=1): Cyan(G+B)=6, White(R+G+B)=9, Magenta(R+B)=4, Yellow(R+G)=8 → Enter 6948 on the door shield!", textZH: "RGB 棱镜（R=3、G=5、B=1）加色混合：青=6、白=9、品红=4、黄=8 → 门锁护盖输入 6948！", spotView: "room", spotX: 0.87, spotY: 0.52)
            }
            if !flags.contains("r26_door_key_in") {
                return HintResult(textEN: "Pick Canal Gate Key in your toolbox and insert it into the exposed Venetian iron keyhole.", textZH: "选中工具箱里的「运河铁门钥匙」插进露出的铁锁孔。", spotView: "door", spotX: 0.62, spotY: 0.60)
            }
            return HintResult(textEN: "Tap the inserted Canal Gate Key to open the door onto the Venetian Murano canal!", textZH: "再点一下钥匙推开穆拉诺玻璃工坊运河大门！", spotView: "door", spotX: 0.62, spotY: 0.60)

        case .room27:
            if !flags.contains("r27_pin_taken") {
                return HintResult(textEN: "Zoom into the left scholar's desk to pick up the Brass Clasp Pin and note the crimson VII cipher wax seal.", textZH: "点左侧抄写台放大，拾取右下角的「黄铜书扣插销」并查看猩红 VII 火漆印章。", spotView: "room", spotX: 0.14, spotY: 0.68)
            }
            if !flags.contains("r27_pin_in") && !flags.contains("r27_codex_open") {
                return HintResult(textEN: "Zoom into the center iron-chained vellum folio, pick Brass Clasp Pin, and insert it into the chain hasp.", textZH: "点中央铁链羊皮巨典放大，选中「黄铜书扣插销」插进铁链扣孔。", spotView: "room", spotX: 0.40, spotY: 0.60)
            }
            if !flags.contains("r27_codex_open") {
                return HintResult(textEN: "Tap the inserted Clasp Pin again to unchain and spread open the illuminated folio!", textZH: "再点一下插销解开铁链展开泥金羊皮巨典！", spotView: "codex", spotX: 0.50, spotY: 0.54)
            }
            if !flags.contains("r27_reliquary_open") {
                return HintResult(textEN: "Marginalia drop-caps spell C-L-P-S. On the Caesar disk shifted +7 (Plain = Cipher − 7 mod 26): C→V, L→E, P→I, S→L → Dial VEIL on the reliquary!", textZH: "抄本泥金首字母为 C-L-P-S。在顺时针旋转 7 格的凯撒盘上解码（明文 = 密文 − 7）：C→V、L→E、P→I、S→L → 圣物匣拨出 VEIL！", spotView: "room", spotX: 0.64, spotY: 0.66)
            }
            if !flags.contains("r27_key_taken") {
                return HintResult(textEN: "Take the Gothic Cloister Key from the opened brass reliquary casket.", textZH: "拾取打开的圣物匣里的「修道院大门钥匙」。", spotView: "reliquary", spotX: 0.50, spotY: 0.58)
            }
            if !flags.contains("r27_door_key_in") {
                return HintResult(textEN: "Zoom into the right Gothic oak cloister door, pick Cloister Key, and insert it.", textZH: "点右侧哥特橡木大门放大，选中「修道院大门钥匙」插进锁孔。", spotView: "room", spotX: 0.87, spotY: 0.52)
            }
            return HintResult(textEN: "Tap the inserted Cloister Key to step out into the sunlit Oxford quadrangle!", textZH: "再点一下钥匙推开牛津古籍抄本室橡木大门！", spotView: "door", spotX: 0.42, spotY: 0.56)

        case .room28:
            if !flags.contains("r28_arm_taken") {
                return HintResult(textEN: "Zoom into the left VOC Blaeu chart table and grab the Brass Sextant Arm (also study the course log & 14:20 GMT chronometer!).", textZH: "点左侧东印度布劳海图桌放大，拾取右下角的「黄铜六分仪游标臂」（并查看航迹日志与 14:20 GMT 天文钟）。", spotView: "room", spotX: 0.16, spotY: 0.68)
            }
            if !flags.contains("r28_arm_in") && !flags.contains("r28_window_open") {
                return HintResult(textEN: "Zoom into the center harbor window, pick Sextant Arm, and mount it onto the brass marine sextant.", textZH: "点中央临港铅框窗放大，选中「黄铜六分仪游标臂」装上黄铜六分仪。", spotView: "room", spotX: 0.43, spotY: 0.42)
            }
            if !flags.contains("r28_window_open") {
                return HintResult(textEN: "Tap the mounted Sextant Arm again to throw wide the harbor shutters & sight the equinox noon sun!", textZH: "再点一下游标臂推开临港百叶窗观测春分正午太阳！", spotView: "window", spotX: 0.50, spotY: 0.52)
            }
            if !flags.contains("r28_sextant_read") {
                return HintResult(textEN: "Lower the vernier arm until the equinox sun disk kisses the horizon cleanly at exact 35° altitude!", textZH: "微调六分仪游标臂，使春分太阳下沿精准切齐海平线，读出精确高度角 35°！", spotView: "window", spotX: 0.50, spotY: 0.52)
            }
            if !flags.contains("r28_cryptex_aligned") {
                return HintResult(textEN: "Start: Lat 90°-35°=55°N, Lon (14:20-12:00)=140m/4=35°W. Leg 1 North 300 NM (+5°)→60°N; Leg 2 East 120 NM (120/30=4°E)→31°W → Enter 6031 on the map-tube!", textZH: "起点：纬度 90°-35°=55°N，经度 140分/4=35°W。北航 300海里(+5°)→60°N；沿 60°N 东航 120海里(120/30=4°E)→31°W → 海图密码筒输入 6031！", spotView: "room", spotX: 0.65, spotY: 0.66)
            }
            if !flags.contains("r28_maptube_open") {
                return HintResult(textEN: "Tap the aligned brass map-tube cryptex again to twist off its embossed end-cap!", textZH: "再点一下对位后的黄铜密码筒旋下筒盖！", spotView: "maptube", spotX: 0.50, spotY: 0.52)
            }
            if !flags.contains("r28_key_taken") {
                return HintResult(textEN: "Pick up the massive VOC Harbor Master Key revealed inside the brass map-tube.", textZH: "拾取黄铜海图筒里的「港口大厅总钥匙」。", spotView: "maptube", spotX: 0.50, spotY: 0.58)
            }
            if !flags.contains("r28_door_key_in") {
                return HintResult(textEN: "Zoom into the right Amsterdam harbor-hall double doors, pick Harbor Key, and insert it.", textZH: "点右侧阿姆斯特丹航海大厅铜钉门放大，选中「港口大厅总钥匙」插进锁孔。", spotView: "room", spotX: 0.87, spotY: 0.52)
            }
            return HintResult(textEN: "Tap the inserted VOC Harbor Key to open the doors onto the sunlit Amsterdam canal quay — Grandmaster Victory!", textZH: "再点一下港口大厅总钥匙步入 17 世纪阿姆斯特丹运河码头——宗师级全篇通关！", spotView: "door", spotX: 0.54, spotY: 0.56)

        default:
            return nil
        }
    }
}
