import SwiftUI

// MARK: - Wave 4 (Rooms 29–38 · Act 4: Industrial & Maritime Marvels) Photorealistic Escape Engine
extension RealEscapeStore {

    func resetWave4State() {
        r29Valves = [false, false, false, false, false]
        r29ThrottleSeq = []
        r30Ballast = [false, false, false, false, false]
        r30Pressures = [940, 880, 820]
        r31TelegraphSeq = []
        r31PelorusDeg = 240
        r32TapeFlipped = false
        r32TuneFreqs = [980, 1430, 1890]
        r33Levers = [false, false, false, false, false]
        r34Penstocks = [30, 30, 30]
        r34SynchroDeg = 360
        r35RailCm = 20
        r35PrismDeg = 30
        r36Crossfeed = [0, 0, 0]
        r36GyroDeg = 90
        r36MagSeq = []
        r37DamperSeq = []
        r38GearSlots = [0, 0, 0, 0]
    }

    func wave4IntroNarration() {
        switch currentRoom {
        case .room29:
            say("The Iron Horse Cab — heat the cobalt-glazed tally in the anthracite firebox, balance the boiler manifold below redline, and work the brass throttle quadrant.", "蒸汽机车驾驶室——用火钳将钴釉铁片伸入炉膛显影、把锅炉蒸汽压精准配平至安全线以下，再按示功图拉动黄铜节气阀。")
        case .room30:
            say("The Airship Control Car — trim the water-ballast stations to level the canted gondola, decode the barometric lapse table, and engage the rudder clutch.", "齐柏林飞艇吊舱控制室——配平压载水舱使倾斜吊舱归零、按大气递减率换算三段航高气压，并装配方向舵离合钥匙。")
        case .room31:
            say("The Grand Liner Bridge — decode the four hoisted naval signal flags on the Chadburn telegraph, compensate the brass binnacle, and plot compass deviation.", "远洋邮轮舰桥驾驶台——破译四组国际信号旗与航向尖旗、校准开尔文软铁罗经箱，并推算磁差与自差开启翼桥水密门。")
        case .room32:
            say("The Art-Deco Broadcast Booth — reverse and splice the tail-out acetate master tape, zero-beat the AM superheterodyne receiver, and pull the ON-AIR interlock.", "装饰艺术无线电广播室——翻转并接驳倒卷断裂母带、按超外差原理调谐三组中频旋钮，解除红灯联锁逃离播控室。")
        case .room33:
            say("The Subterranean Signal Box — compute the triple-line convergence lockout time, map a fault-free track path across the mimic board, and assemble the deadman brake key.", "地下地铁信号控制塔——推算三条地铁线共发后的维保窗口、结合模拟屏与 600V 故障图扳动联锁拉杆，拼装制动总钥匙。")
        case .room34:
            say("The Hydro Turbine Hall — balance the three penstock intake gates to spin up Generator #3, calibrate the synchroscope advance angle, and close the high-voltage breaker.", "水电站水轮机大厅——联立配平三组引水压力钢管启动三号机组、按合闸延迟校准同步表提前角，推合熔断高压断路器。")
        case .room35:
            say("The Fresnel Lantern Crown — assemble the Argand oil burner, collimate the first-order Fresnel optics, and decode the four compass light characteristics.", "古灯塔菲涅尔透镜室——装配阿甘德煤油灯头、校准一等菲涅尔透镜焦距与全反射棱镜，并按四方位闪光周期破译钟表配重箱。")
        case .room36:
            say("The Warbird Hangar Cockpit — equalize all four wing fuel tanks via crossfeed valves, solve the wind-triangle magnetic heading, and execute the magneto run-up.", "复古机库驾驶舱——通过交输阀配平四翼油箱恢复航电、解算风三角磁航向并按程序启动双发磁电机，推开座舱盖。")
        case .room37:
            say("The Victorian Iron Foundry — rank the four unmarked ingots by Archimedes specific gravity, surge the blast cupola, and cast a hard-metal key in the green-sand flask.", "维多利亚铸铁工坊——以阿基米德比重排序四根无标金属锭、拉升鼓风炉温，挑选合适金属熔铸紫铜工坊钥匙。")
        case .room38:
            say("The Alpine Rack Switchhouse — survey the snowpack depth over the rail crown, assemble the compound rack gearbox to the winter torque ratio, and clear the Alpine semaphore.", "瑞士山地齿轮铁路扳道房——测算轨顶以上积雪深度、按冬季减速比啮合两级复合齿轮箱，拉起机械臂板信号机。")
        default:
            break
        }
    }

    // MARK: - Wave 4 Bidirectional Manual Toolbox Combines
    func selectWave4Combine(_ id: String) -> Bool {
        // R29: Forged Coal Tongs + Cobalt-Glazed Tin Plate -> .inspectTinPlate
        if ((selectedItem == "brassTongs" && id == "tinPlate") || (selectedItem == "tinPlate" && id == "brassTongs")) && overlay != .inspectTinPlate {
            if selectedItem == "tinPlate" { selectedItem = "brassTongs" }
            overlay = .inspectTinPlate
            SoundManager.shared.playBrassClick()
            say("Inspecting Cobalt-Glazed Tin Plate — tap directly with Forged Coal Tongs to grip it safely!", "放大钴釉铁片——直接点击铁片用锻铁火钳夹稳！")
            return true
        }
        // R30: Brass Rudder Spoke Pin + Rudder Clutch Gear Collar -> .inspectRudderKey
        if ((selectedItem == "spokePin" && id == "gearCollar") || (selectedItem == "gearCollar" && id == "spokePin")) && overlay != .inspectRudderKey {
            if selectedItem == "gearCollar" { selectedItem = "spokePin" }
            overlay = .inspectRudderKey
            SoundManager.shared.playBrassClick()
            say("Inspecting Rudder Clutch Gear Collar — tap the transverse bore with Brass Spoke Pin to assemble the Rudder Clutch Key!", "放大方向舵离合齿圈——直接点击横孔穿入黄铜舵轮插销！")
            return true
        }
        // R31: Brass Binnacle Wingnut + Kelvin Soft-Iron Sphere -> .inspectKelvinBall
        if ((selectedItem == "brassWingnut" && id == "softIronBall") || (selectedItem == "softIronBall" && id == "brassWingnut")) && overlay != .inspectKelvinBall {
            if selectedItem == "softIronBall" { selectedItem = "brassWingnut" }
            overlay = .inspectKelvinBall
            SoundManager.shared.playBrassClick()
            say("Inspecting Kelvin Soft-Iron Sphere — tap the mounting stud with Brass Wingnut to build the Compensator!", "放大开尔文软铁校正球——直接点击螺柱拧上黄铜蝶形螺母！")
            return true
        }
        // R32: Aluminum Splicing Foil + Tail-Out Acetate Tape Strip -> .inspectTapeSplice
        if ((selectedItem == "splicingFoil" && id == "tornTape") || (selectedItem == "tornTape" && id == "splicingFoil")) && overlay != .inspectTapeSplice {
            if selectedItem == "tornTape" { selectedItem = "splicingFoil" }
            overlay = .inspectTapeSplice
            SoundManager.shared.playBrassClick()
            say("Inspecting Snapped Acetate Tape — check its leader direction before bonding with Aluminum Splicing Foil!", "放大断裂醋酸磁带——先确认卷带首尾方向，再用铝箔接驳条粘接！")
            return true
        }
        // R33: Bakelite Deadman T-Grip + Steel Deadman Key Shank -> .inspectDeadmanKey
        if ((selectedItem == "deadmanGrip" && id == "deadmanShank") || (selectedItem == "deadmanShank" && id == "deadmanGrip")) && overlay != .inspectDeadmanKey {
            if selectedItem == "deadmanShank" { selectedItem = "deadmanGrip" }
            overlay = .inspectDeadmanKey
            SoundManager.shared.playBrassClick()
            say("Inspecting Steel Deadman Key Shank — tap the spring collar with Bakelite T-Grip to assemble the Deadman Master Key!", "放大精钢制动钥匙杆——直接点击弹簧套筒锁上胶木 T 形握柄！")
            return true
        }
        // R34: Heavy Copper Bus Fuse + Insulated Breaker Lever -> .inspectBreakerArm
        if ((selectedItem == "busFuse" && id == "breakerHandle") || (selectedItem == "breakerHandle" && id == "busFuse")) && overlay != .inspectBreakerArm {
            if selectedItem == "breakerHandle" { selectedItem = "busFuse" }
            overlay = .inspectBreakerArm
            SoundManager.shared.playBrassClick()
            say("Inspecting Insulated Breaker Lever — tap the brass spring jaws with Copper Bus Fuse to build the Fused Breaker Arm!", "放大绝缘断路器操作柄——直接点击黄铜弹片钳口卡入紫铜母线熔断器！")
            return true
        }
        // R35: Kerosene Cotton Wick Cartridge + Fluted Brass Lamp Chimney -> .inspectArgandBurner
        if ((selectedItem == "wickCartridge" && id == "brassChimney") || (selectedItem == "brassChimney" && id == "wickCartridge")) && overlay != .inspectArgandBurner {
            if selectedItem == "brassChimney" { selectedItem = "wickCartridge" }
            overlay = .inspectArgandBurner
            SoundManager.shared.playBrassClick()
            say("Inspecting Fluted Brass Chimney — tap the bayonet collar with Cotton Wick Cartridge to assemble the Argand Burner!", "放大棱纹黄铜灯罩筒——直接点击卡口装入煤油棉芯灯筒！")
            return true
        }
        // R36: Stamped Steel Ignition Bow + Brass Magneto Key Blade -> .inspectMagnetoKey
        if ((selectedItem == "magnetoBow" && id == "magnetoBlade") || (selectedItem == "magnetoBlade" && id == "magnetoBow")) && overlay != .inspectMagnetoKey {
            if selectedItem == "magnetoBlade" { selectedItem = "magnetoBow" }
            overlay = .inspectMagnetoKey
            SoundManager.shared.playBrassClick()
            say("Inspecting Magneto Key Blade — tap the rivet hole with Stamped Ignition Bow to pin the Aircraft Magneto Key!", "放大磁电机钥匙齿杆——直接点击铆孔装上冲压钢点火钥匙柄！")
            return true
        }
        // R37: Ingot C (Copper) + Graphite Crucible in Tongs -> .inspectCrucible
        if ((selectedItem == "copperIngot" && id == "emptyCrucible") || (selectedItem == "emptyCrucible" && id == "copperIngot")) && overlay != .inspectCrucible {
            if selectedItem == "emptyCrucible" { selectedItem = "copperIngot" }
            overlay = .inspectCrucible
            SoundManager.shared.playBrassClick()
            say("Inspecting Graphite Crucible — tap the bowl with Ingot C (Copper) to load it for the cupola hearth!", "放大石墨坩埚——直接点击坩埚内腔放入 C 号红铜锭准备入炉！")
            return true
        }
        // R38: Bronze Shaft Cotter Pin + 16-Tooth Brass Spur Pinion -> .inspectPinion16
        if ((selectedItem == "cotterPin" && id == "pinion16") || (selectedItem == "pinion16" && id == "cotterPin")) && overlay != .inspectPinion16 {
            if selectedItem == "pinion16" { selectedItem = "cotterPin" }
            overlay = .inspectPinion16
            SoundManager.shared.playBrassClick()
            say("Inspecting 16-Tooth Brass Pinion — tap the hub keyway with Bronze Cotter Pin to lock it for torque transfer!", "放大 16 齿黄铜齿轮——直接点击轴孔键槽插入青铜开口销！")
            return true
        }
        return false
    }

    func inspectWave4Item(_ id: String) -> Bool {
        switch id {
        case "tinPlate", "tongsWithPlate":
            overlay = .inspectTinPlate; return true
        case "gearCollar", "rudderLockKey":
            overlay = .inspectRudderKey; return true
        case "softIronBall", "assembledKelvinBall":
            overlay = .inspectKelvinBall; return true
        case "tornTape", "splicedTape":
            overlay = .inspectTapeSplice; return true
        case "deadmanShank", "deadmanBrakeKey":
            overlay = .inspectDeadmanKey; return true
        case "breakerHandle", "fusedBreakerArm":
            overlay = .inspectBreakerArm; return true
        case "brassChimney", "argandBurner":
            overlay = .inspectArgandBurner; return true
        case "magnetoBlade", "magnetoKey":
            overlay = .inspectMagnetoKey; return true
        case "emptyCrucible", "loadedCrucible", "moltenCrucible":
            overlay = .inspectCrucible; return true
        case "pinion16", "keyedPinion16":
            overlay = .inspectPinion16; return true
        default:
            return false
        }
    }

    // MARK: - Wave 4 View Titles (All 50 Close-Up Views)
    var currentViewTitleW4: String? {
        switch (currentRoom, view) {
        case (.room29, "bunker"): return L("Coal Bunker & Baldwin Indicator Clip", "煤斗与鲍德温示功图夹")
        case (.room29, "firebox"): return L("Cast-Iron Anthracite Firebox Hearth", "铸铁无烟煤炉膛")
        case (.room29, "manifold"): return L("Boiler Steam Manifold & Dome Gauge", "锅炉蒸汽总管与汽包压力表")
        case (.room29, "throttle"): return L("Brass 8-Notch Throttle Quadrant", "黄铜八档节气阀扇形盘")
        case (.room29, "door"): return L("Pneumatic Steel Cab Bulkhead Door", "气动钢制驾驶室舱门")

        case (.room30, "chart"): return L("Gondola Chart Table & ISA Plaque", "吊舱海图桌与大气递减铭牌")
        case (.room30, "ballast"): return L("Keel Water-Ballast Trim Rack", "龙骨压载水舱配平拉杆架")
        case (.room30, "barometer"): return L("Leveled Aneroid Barograph Case", "重力锁气压自记仪箱")
        case (.room30, "rudder"): return L("Mahogany Rudder Wheel & Pressure Lock", "桃花心木方向舵与气压锁盒")
        case (.room30, "hatch"): return L("Aft Duralumin Keel-Catwalk Hatch", "艉部硬铝龙骨通道舱门")

        case (.room31, "flags"): return L("Bridge ICS Signal Flag Locker", "舰桥国际信号旗悬挂柜")
        case (.room31, "chart"): return L("Admiralty Signal Book & Atlantic Chart", "海军部信号典与北大西洋海图")
        case (.room31, "telegraph"): return L("Chadburn Brass Engine-Order Telegraph", "查德本黄铜车钟传令台")
        case (.room31, "binnacle"): return L("Brass Compass Binnacle & Pelorus", "黄铜磁罗经箱与方位圈")
        case (.room31, "door"): return L("Teak Watertight Bridge Wing Door", "柚木翼桥水密门")

        case (.room32, "desk"): return L("45° Guillotine Splicing Desk", "45° 黄铜剪带接驳台")
        case (.room32, "reel"): return L("Chrome Dual-Reel Tape Deck", "镀铬双盘磁带录音机")
        case (.room32, "tubes"): return L("Vacuum-Tube Rack & 455 kHz Quartz", "电子管机架与 455 kHz 石英晶振")
        case (.room32, "console"): return L("Art-Deco AM Superhet Control Console", "装饰艺术超外差播控台")
        case (.room32, "door"): return L("Soundproof Acoustic Booth Door", "隔音播控室电磁锁门")

        case (.room33, "timetable"): return L("Enamel Subway Dispatch Timetable", "搪瓷地铁联运发车时刻表")
        case (.room33, "relay"): return L("Flip-Clock Maintenance Relay Cabinet", "翻页钟维保继电器铁柜")
        case (.room33, "mimic"): return L("Illuminated Wall Track Mimic Board", "墙壁灯光轨道模拟屏")
        case (.room33, "levers"): return L("Armstrong Mechanical Lever Frame", "阿姆斯特朗铸铁扳道拉杆架")
        case (.room33, "door"): return L("Riveted Steel Signal-Tower Exit Door", "铆接钢制信号塔平台门")

        case (.room34, "flowchart"): return L("Bronze Hydraulic Balancing Plaque", "青铜水力守恒平衡铭牌")
        case (.room34, "penstocks"): return L("Three-Penstock Intake Handwheels", "三联引水压力钢管手轮")
        case (.room34, "synchro"): return L("Brass 360° Phase-Angle Synchroscope", "黄铜 360° 相位角同步表")
        case (.room34, "breaker"): return L("Slate High-Voltage Oil-Breaker Switch", "石板高压油断路器刀闸")
        case (.room34, "door"): return L("Steel Spillway Gallery Exit Door", "钢制溢洪道长廊大门")

        case (.room35, "bench"): return L("Kerosene Oil Bench & Focal Gauge", "煤油维护台与菲涅尔焦距铭牌")
        case (.room35, "almanac"): return L("1889 Admiralty Almanac & Light List", "1889 海军光学年鉴与灯标表")
        case (.room35, "fresnel"): return L("First-Order Crystal Fresnel Core", "一等菲涅尔水晶透镜核心")
        case (.room35, "clockwork"): return L("Clockwork Rotation Weight-Box", "发条旋转机构重锤密码箱")
        case (.room35, "hatch"): return L("Bronze Floor Storm-Hatch Wheel", "青铜地板风暴舱盖手轮")

        case (.room36, "cart"): return L("Hangar Mechanic's Toolbox Cart", "机库机械师工具推车")
        case (.room36, "fuel"): return L("Four-Tank Wing Fuel Crossfeed Panel", "四翼油箱交输配平阀板")
        case (.room36, "kneeboard"): return L("Pilot's Aluminum Recon Kneeboard", "飞行员铝制高空侦察膝板")
        case (.room36, "dash"): return L("Warbird Gyro & Magneto Instrument Dash", "陀螺航向与双发磁电机仪表台")
        case (.room36, "canopy"): return L("Pneumatic Sliding Greenhouse Canopy", "气动滑动温室座舱盖")

        case (.room37, "ingots"): return L("Unmarked Metal Ingot Rack & Chart", "无标金属锭陈列架与熔炼表")
        case (.room37, "damper"): return L("Blast-Furnace Counterweight Damper", "鼓风炉配重风门调速架")
        case (.room37, "crucible"): return L("1150°C Cupola Crucible Hearth", "1150°C 化铁炉坩埚炉膛")
        case (.room37, "mold"): return L("Green-Sand Key Casting Flask", "型砂钥匙铸造双合砂箱")
        case (.room37, "door"): return L("Riveted Ironworks Blast Door", "铆接铸铁工坊防爆大门")

        case (.room38, "window"): return L("Alpine Snow-Gauge Bay Window & Dial", "雪峰测雪标尺飘窗与报雪箱")
        case (.room38, "logbook"): return L("Swiss Cog-Railway Winter Logbook", "瑞士齿轨铁路冬季运务日志")
        case (.room38, "gearbox"): return L("Two-Stage Cast-Iron Compound Gearbox", "铸铁两级复合齿轮变速箱")
        case (.room38, "semaphore"): return L("Alpine Mechanical Semaphore Lever", "山地机械臂板信号拉杆")
        case (.room38, "door"): return L("Timber Switchhouse Platform Door", "木石扳道房站台大门")

        default: return nil
        }
    }

    // MARK: - Wave 4 Photo Assets (Exact 90 Scenes · 100% Wide-Shot Consistency)
    var currentPhotoNameW4: String? {
        switch currentRoom {
        case .room29:
            switch view {
            case "room": return (flags.contains("r29_firebox_open") || flags.contains("r29_boiler_ok")) ? "r29_room_changed" : "r29_room_main"
            case "bunker": return "r29_bunker_idle"
            case "firebox": return flags.contains("r29_firebox_open") ? "r29_firebox_open" : "r29_firebox_closed"
            case "manifold": return "r29_manifold_idle"
            case "throttle": return "r29_throttle_idle"
            case "door": return flags.contains("r29_door_open") ? "r29_door_open" : "r29_door_closed"
            default: return (flags.contains("r29_firebox_open") || flags.contains("r29_boiler_ok")) ? "r29_room_changed" : "r29_room_main"
            }

        case .room30:
            switch view {
            case "room": return flags.contains("r30_leveled") ? "r30_room_leveled" : "r30_room_main"
            case "chart": return "r30_chart_idle"
            case "ballast": return "r30_ballast_idle"
            case "barometer": return flags.contains("r30_baro_open") ? "r30_barometer_open" : "r30_barometer_closed"
            case "rudder": return "r30_rudder_idle"
            case "hatch": return flags.contains("r30_hatch_open") ? "r30_hatch_open" : "r30_hatch_closed"
            default: return flags.contains("r30_leveled") ? "r30_room_leveled" : "r30_room_main"
            }

        case .room31:
            switch view {
            case "room": return flags.contains("r31_telegraph_open") ? "r31_room_cleared" : "r31_room_main"
            case "flags": return "r31_flags_idle"
            case "chart": return "r31_chart_idle"
            case "telegraph": return flags.contains("r31_telegraph_open") ? "r31_telegraph_open" : "r31_telegraph_closed"
            case "binnacle": return "r31_binnacle_idle"
            case "door": return flags.contains("r31_door_open") ? "r31_door_open" : "r31_door_closed"
            default: return flags.contains("r31_telegraph_open") ? "r31_room_cleared" : "r31_room_main"
            }

        case .room32:
            switch view {
            case "room": return flags.contains("r32_offair") ? "r32_room_offair" : "r32_room_onair"
            case "desk": return "r32_desk_idle"
            case "reel": return "r32_reel_idle"
            case "tubes": return "r32_tubes_idle"
            case "console": return flags.contains("r32_offair") ? "r32_console_offair" : "r32_console_onair"
            case "door": return flags.contains("r32_door_open") ? "r32_door_open" : "r32_door_closed"
            default: return flags.contains("r32_offair") ? "r32_room_offair" : "r32_room_onair"
            }

        case .room33:
            switch view {
            case "room": return flags.contains("r33_route_cleared") ? "r33_room_cleared" : "r33_room_main"
            case "timetable": return "r33_timetable_idle"
            case "relay": return flags.contains("r33_relay_open") ? "r33_relay_open" : "r33_relay_closed"
            case "mimic": return "r33_mimic_idle"
            case "levers": return "r33_levers_idle"
            case "door": return flags.contains("r33_door_open") ? "r33_door_open" : "r33_door_closed"
            default: return flags.contains("r33_route_cleared") ? "r33_room_cleared" : "r33_room_main"
            }

        case .room34:
            switch view {
            case "room": return flags.contains("r34_turbine_lit") ? "r34_room_lit" : "r34_room_dark"
            case "flowchart": return "r34_flowchart_idle"
            case "penstocks": return "r34_penstocks_idle"
            case "synchro": return flags.contains("r34_turbine_lit") ? "r34_synchro_lit" : "r34_synchro_dark"
            case "breaker": return "r34_breaker_idle"
            case "door": return flags.contains("r34_door_open") ? "r34_door_open" : "r34_door_closed"
            default: return flags.contains("r34_turbine_lit") ? "r34_room_lit" : "r34_room_dark"
            }

        case .room35:
            switch view {
            case "room": return flags.contains("r35_beam_lit") ? "r35_room_lit" : "r35_room_dark"
            case "bench": return "r35_bench_idle"
            case "almanac": return "r35_almanac_idle"
            case "fresnel": return flags.contains("r35_beam_lit") ? "r35_fresnel_lit" : "r35_fresnel_dark"
            case "clockwork": return "r35_clockwork_idle"
            case "hatch": return flags.contains("r35_hatch_open") ? "r35_hatch_open" : "r35_hatch_closed"
            default: return flags.contains("r35_beam_lit") ? "r35_room_lit" : "r35_room_dark"
            }

        case .room36:
            switch view {
            case "room": return flags.contains("r36_fuel_balanced") ? "r36_room_lit" : "r36_room_dark"
            case "cart": return "r36_cart_idle"
            case "fuel": return "r36_fuel_idle"
            case "kneeboard": return "r36_kneeboard_idle"
            case "dash": return flags.contains("r36_fuel_balanced") ? "r36_dash_lit" : "r36_dash_dark"
            case "canopy": return flags.contains("r36_canopy_open") ? "r36_canopy_open" : "r36_canopy_closed"
            default: return flags.contains("r36_fuel_balanced") ? "r36_room_lit" : "r36_room_dark"
            }

        case .room37:
            switch view {
            case "room": return flags.contains("r37_damper_open") ? "r37_room_blast" : "r37_room_main"
            case "ingots": return "r37_ingots_idle"
            case "damper": return "r37_damper_idle"
            case "crucible": return "r37_crucible_idle"
            case "mold": return flags.contains("r37_mold_open") ? "r37_mold_open" : "r37_mold_closed"
            case "door": return flags.contains("r37_door_open") ? "r37_door_open" : "r37_door_closed"
            default: return flags.contains("r37_damper_open") ? "r37_room_blast" : "r37_room_main"
            }

        case .room38:
            switch view {
            case "room": return flags.contains("r38_semaphore_clear") ? "r38_room_cleared" : "r38_room_main"
            case "window": return "r38_window_idle"
            case "logbook": return "r38_logbook_idle"
            case "gearbox": return "r38_gearbox_idle"
            case "semaphore": return flags.contains("r38_semaphore_clear") ? "r38_semaphore_clear" : "r38_semaphore_stop"
            case "door": return flags.contains("r38_door_open") ? "r38_door_open" : "r38_door_closed"
            default: return flags.contains("r38_semaphore_clear") ? "r38_room_cleared" : "r38_room_main"
            }

        default: return nil
        }
    }

    // MARK: - Wave 4 Transparent PNG Prop Overlays
    var currentScenePropsW4: [ScenePropOverlay] {
        var props: [ScenePropOverlay] = []
        switch (currentRoom, view) {
        // === ROOM 29: The Iron Horse Cab ===
        case (.room29, "bunker"):
            if !flags.contains("r29_tongs_taken") {
                props.append(ScenePropOverlay(id: "r29_tongs", assetName: "prop_hibashi_tongs", x: 0.28, y: 0.75, width: 0.17, height: 0.21, rotation: -18))
            }
            if !flags.contains("r29_plate_taken") {
                props.append(ScenePropOverlay(id: "r29_plate", assetName: "prop_tin_plate", x: 0.73, y: 0.75, width: 0.16, height: 0.18, rotation: 12))
            }
        case (.room29, "firebox"):
            if flags.contains("r29_plate_in") && !flags.contains("r29_plate_heated") {
                props.append(ScenePropOverlay(id: "r29_plate_in", assetName: "prop_tongs_plate", x: 0.50, y: 0.55, width: 0.20, height: 0.22, rotation: -14, isInsertedLock: true, turnDegrees: 28))
            } else if flags.contains("r29_plate_heated") {
                props.append(ScenePropOverlay(id: "r29_plate_hot", assetName: "prop_tongs_plate", x: 0.50, y: 0.73, width: 0.18, height: 0.19, rotation: 8))
            }
        case (.room29, "manifold"):
            if flags.contains("r29_boiler_ok") && !flags.contains("r29_key_taken") {
                props.append(ScenePropOverlay(id: "r29_dkey", assetName: "prop_detent_key", x: 0.79, y: 0.76, width: 0.13, height: 0.17, rotation: 64))
            }
        case (.room29, "throttle"):
            if flags.contains("r29_detent_in") {
                props.append(ScenePropOverlay(id: "r29_dkey_in", assetName: "prop_detent_key", x: 0.645, y: 0.805, width: 0.11, height: 0.15, rotation: 0, isInsertedLock: !flags.contains("r29_throttle_ok"), turnDegrees: 45))
            }

        // === ROOM 30: The Airship Control Car ===
        case (.room30, "chart"):
            if !flags.contains("r30_handle_taken") {
                props.append(ScenePropOverlay(id: "r30_handle", assetName: "prop_vent_crank", x: 0.78, y: 0.62, width: 0.16, height: 0.19, rotation: -22))
            }
        case (.room30, "ballast"):
            if flags.contains("r30_lever_in") {
                props.append(ScenePropOverlay(id: "r30_lever_in_prop", assetName: "prop_vent_crank", x: 0.12, y: 0.70, width: 0.14, height: 0.17, rotation: 10, isInsertedLock: !flags.contains("r30_leveled"), turnDegrees: 30))
            }
        case (.room30, "barometer"):
            if flags.contains("r30_baro_open") && !flags.contains("r30_spoke_taken") {
                props.append(ScenePropOverlay(id: "r30_spin", assetName: "prop_spoke_pin", x: 0.50, y: 0.49, width: 0.14, height: 0.17, rotation: -32))
            }
        case (.room30, "rudder"):
            if flags.contains("r30_pressures_ok") && !flags.contains("r30_collar_taken") {
                props.append(ScenePropOverlay(id: "r30_collar", assetName: "prop_brass_gear", x: 0.80, y: 0.21, width: 0.13, height: 0.16, rotation: 18))
            }
            if flags.contains("r30_rudder_key_in") && !flags.contains("r30_hatch_unlocked") {
                props.append(ScenePropOverlay(id: "r30_rkey_in", assetName: "prop_rudder_key", x: 0.50, y: 0.50, width: 0.13, height: 0.18, rotation: 0, isInsertedLock: true, turnDegrees: 120))
            }

        // === ROOM 31: The Grand Liner Bridge ===
        case (.room31, "flags"):
            if !flags.contains("r31_wingnut_taken") {
                props.append(ScenePropOverlay(id: "r31_wingnut", assetName: "prop_brass_wingnut", x: 0.76, y: 0.84, width: 0.13, height: 0.16, rotation: 24))
            }
        case (.room31, "telegraph"):
            if flags.contains("r31_telegraph_open") && !flags.contains("r31_ball_taken") {
                props.append(ScenePropOverlay(id: "r31_kball", assetName: "prop_kelvin_ball", x: 0.50, y: 0.70, width: 0.11, height: 0.15, rotation: 0))
            }
        case (.room31, "binnacle"):
            if flags.contains("r31_kelvin_in") && !flags.contains("r31_binnacle_open") {
                props.append(ScenePropOverlay(id: "r31_kelvin_in", assetName: "prop_kelvin_mounted", x: 0.77, y: 0.36, width: 0.16, height: 0.20, rotation: 0, isInsertedLock: true, turnDegrees: 36))
            } else if flags.contains("r31_binnacle_open") {
                props.append(ScenePropOverlay(id: "r31_kelvin_set", assetName: "prop_kelvin_mounted", x: 0.77, y: 0.36, width: 0.16, height: 0.20, rotation: 0))
            }
            if flags.contains("r31_pelorus_ok") && !flags.contains("r31_key_taken") {
                props.append(ScenePropOverlay(id: "r31_wkey", assetName: "prop_harbor_key", x: 0.50, y: 0.85, width: 0.12, height: 0.15, rotation: 70))
            }
        case (.room31, "door"):
            if flags.contains("r31_door_key_in") && !flags.contains("r31_door_open") {
                props.append(ScenePropOverlay(id: "r31_dkey_in", assetName: "prop_harbor_key", x: 0.403, y: 0.543, width: 0.09, height: 0.15, rotation: 0, isInsertedLock: true, turnDegrees: 90))
            }

        // === ROOM 32: The Art-Deco Broadcast Booth ===
        case (.room32, "desk"):
            if !flags.contains("r32_foil_taken") {
                props.append(ScenePropOverlay(id: "r32_foil", assetName: "prop_splicing_foil", x: 0.79, y: 0.69, width: 0.16, height: 0.18, rotation: -14))
            }
        case (.room32, "reel"):
            if !flags.contains("r32_tape_taken") {
                props.append(ScenePropOverlay(id: "r32_ttape", assetName: "prop_torn_tape", x: 0.50, y: 0.62, width: 0.18, height: 0.19, rotation: -10))
            } else if flags.contains("r32_tape_in") && !flags.contains("r32_tape_played") {
                props.append(ScenePropOverlay(id: "r32_tape_in", assetName: "prop_spliced_tape", x: 0.50, y: 0.54, width: 0.18, height: 0.18, rotation: 0, isInsertedLock: true, turnDegrees: 180))
            } else if flags.contains("r32_tape_played") {
                props.append(ScenePropOverlay(id: "r32_tape_run", assetName: "prop_spliced_tape", x: 0.50, y: 0.54, width: 0.18, height: 0.18, rotation: 0))
            }
        case (.room32, "console"):
            if flags.contains("r32_offair") && !flags.contains("r32_plug_taken") {
                props.append(ScenePropOverlay(id: "r32_plug", assetName: "prop_interlock_plug", x: 0.625, y: 0.85, width: 0.13, height: 0.16, rotation: 22))
            }
        case (.room32, "door"):
            if flags.contains("r32_plug_in") && !flags.contains("r32_door_open") {
                props.append(ScenePropOverlay(id: "r32_plug_in", assetName: "prop_interlock_plug", x: 0.60, y: 0.535, width: 0.10, height: 0.15, rotation: 0, isInsertedLock: true, turnDegrees: 90))
            }

        // === ROOM 33: The Subterranean Signal Box ===
        case (.room33, "timetable"):
            if !flags.contains("r33_grip_taken") {
                props.append(ScenePropOverlay(id: "r33_grip", assetName: "prop_deadman_grip", x: 0.77, y: 0.67, width: 0.15, height: 0.18, rotation: -20))
            }
        case (.room33, "levers"):
            if flags.contains("r33_route_cleared") && !flags.contains("r33_shank_taken") {
                props.append(ScenePropOverlay(id: "r33_shank", assetName: "prop_key_blade", x: 0.50, y: 0.87, width: 0.14, height: 0.16, rotation: 66))
            }
        case (.room33, "door"):
            if flags.contains("r33_door_key_in") && !flags.contains("r33_door_open") {
                props.append(ScenePropOverlay(id: "r33_dkey_in", assetName: "prop_deadman_key", x: 0.385, y: 0.56, width: 0.10, height: 0.16, rotation: 0, isInsertedLock: true, turnDegrees: 90))
            }

        // === ROOM 34: The Hydro Turbine Hall ===
        case (.room34, "penstocks"):
            if flags.contains("r34_turbine_lit") && !flags.contains("r34_fuse_taken") {
                props.append(ScenePropOverlay(id: "r34_fuse", assetName: "prop_bus_fuse", x: 0.86, y: 0.83, width: 0.15, height: 0.18, rotation: -12))
            }
        case (.room34, "synchro"):
            if flags.contains("r34_synchro_ok") && !flags.contains("r34_handle_taken") {
                props.append(ScenePropOverlay(id: "r34_handle", assetName: "prop_breaker_handle", x: 0.66, y: 0.81, width: 0.16, height: 0.19, rotation: 10))
            }
        case (.room34, "breaker"):
            if flags.contains("r34_breaker_in") && !flags.contains("r34_grid_tied") {
                props.append(ScenePropOverlay(id: "r34_arm_in", assetName: "prop_fused_breaker", x: 0.50, y: 0.65, width: 0.17, height: 0.22, rotation: 18, isInsertedLock: true, turnDegrees: -75))
            } else if flags.contains("r34_grid_tied") {
                props.append(ScenePropOverlay(id: "r34_arm_closed", assetName: "prop_fused_breaker", x: 0.50, y: 0.35, width: 0.17, height: 0.22, rotation: -57))
            }

        // === ROOM 35: The Fresnel Lantern Crown ===
        case (.room35, "bench"):
            if !flags.contains("r35_wick_taken") {
                props.append(ScenePropOverlay(id: "r35_wick", assetName: "prop_wick_cartridge", x: 0.645, y: 0.605, width: 0.15, height: 0.19, rotation: -12))
            }
        case (.room35, "almanac"):
            if !flags.contains("r35_chimney_taken") {
                props.append(ScenePropOverlay(id: "r35_chimney", assetName: "prop_brass_chimney", x: 0.815, y: 0.52, width: 0.15, height: 0.21, rotation: 8))
            }
        case (.room35, "fresnel"):
            if flags.contains("r35_burner_in") {
                props.append(ScenePropOverlay(id: "r35_burner_in_prop", assetName: "prop_argand_burner", x: 0.50, y: 0.61, width: 0.15, height: 0.21, rotation: 0, isInsertedLock: !flags.contains("r35_beam_lit"), turnDegrees: 0))
            }
        case (.room35, "clockwork"):
            if flags.contains("r35_clockwork_open") && !flags.contains("r35_spoke_taken") {
                props.append(ScenePropOverlay(id: "r35_spoke", assetName: "prop_counter_bar", x: 0.58, y: 0.825, width: 0.16, height: 0.19, rotation: -18))
            }
        case (.room35, "hatch"):
            if flags.contains("r35_spoke_in") && !flags.contains("r35_hatch_open") {
                props.append(ScenePropOverlay(id: "r35_spoke_in", assetName: "prop_counter_bar", x: 0.50, y: 0.645, width: 0.17, height: 0.20, rotation: 12, isInsertedLock: true, turnDegrees: -120))
            }

        // === ROOM 36: The Warbird Hangar Cockpit ===
        case (.room36, "cart"):
            if !flags.contains("r36_blade_taken") {
                props.append(ScenePropOverlay(id: "r36_blade", assetName: "prop_key_blade", x: 0.68, y: 0.68, width: 0.14, height: 0.18, rotation: -30))
            }
        case (.room36, "fuel"):
            if flags.contains("r36_fuel_balanced") && !flags.contains("r36_bow_taken") {
                props.append(ScenePropOverlay(id: "r36_bow", assetName: "prop_key_bow", x: 0.77, y: 0.72, width: 0.14, height: 0.17, rotation: 18))
            }
        case (.room36, "dash"):
            if flags.contains("r36_magkey_in") {
                props.append(ScenePropOverlay(id: "r36_mkey_in", assetName: "prop_gold_key", x: 0.71, y: 0.75, width: 0.10, height: 0.15, rotation: 0, isInsertedLock: !flags.contains("r36_engine_started"), turnDegrees: 90))
            }

        // === ROOM 37: The Victorian Iron Foundry ===
        case (.room37, "ingots"):
            if flags.contains("r37_damper_open") && !flags.contains("r37_ingot_taken") {
                props.append(ScenePropOverlay(id: "r37_ingot_c", assetName: "prop_copper_ingot", x: 0.61, y: 0.57, width: 0.16, height: 0.17, rotation: -10))
            }
            if !flags.contains("r37_crucible_taken") {
                props.append(ScenePropOverlay(id: "r37_cruc", assetName: "prop_empty_crucible", x: 0.84, y: 0.54, width: 0.16, height: 0.20, rotation: 10))
            }
        case (.room37, "crucible"):
            if flags.contains("r37_crucible_in") && !flags.contains("r37_molten_taken") {
                props.append(ScenePropOverlay(id: "r37_cruc_in", assetName: "prop_loaded_crucible", x: 0.50, y: 0.56, width: 0.18, height: 0.21, rotation: -8, isInsertedLock: true, turnDegrees: 22))
            }
        case (.room37, "mold"):
            if flags.contains("r37_mold_poured") && !flags.contains("r37_mold_open") {
                props.append(ScenePropOverlay(id: "r37_pour_in", assetName: "prop_molten_crucible", x: 0.50, y: 0.40, width: 0.18, height: 0.21, rotation: -24, isInsertedLock: true, turnDegrees: -48))
            }
            if flags.contains("r37_mold_open") && !flags.contains("r37_key_taken") {
                props.append(ScenePropOverlay(id: "r37_ckey", assetName: "prop_copper_key", x: 0.52, y: 0.55, width: 0.13, height: 0.17, rotation: 72))
            }
        case (.room37, "door"):
            if flags.contains("r37_door_key_in") && !flags.contains("r37_door_open") {
                props.append(ScenePropOverlay(id: "r37_dkey_in", assetName: "prop_copper_key", x: 0.361, y: 0.537, width: 0.10, height: 0.16, rotation: 0, isInsertedLock: true, turnDegrees: 90))
            }

        // === ROOM 38: The Alpine Rack Switchhouse ===
        case (.room38, "window"):
            if flags.contains("r38_snowbox_open") && !flags.contains("r38_pinion_taken") {
                props.append(ScenePropOverlay(id: "r38_pin16", assetName: "prop_egg_pinion", x: 0.64, y: 0.70, width: 0.13, height: 0.16, rotation: 16))
            }
            if flags.contains("r38_snowbox_open") && !flags.contains("r38_cotter_taken") {
                props.append(ScenePropOverlay(id: "r38_cotter", assetName: "prop_shear_pin", x: 0.80, y: 0.70, width: 0.13, height: 0.16, rotation: -28))
            }
        case (.room38, "gearbox"):
            if flags.contains("r38_pinion_in") {
                props.append(ScenePropOverlay(id: "r38_pinion_in_prop", assetName: "prop_brass_gear", x: 0.575, y: 0.635, width: 0.13, height: 0.16, rotation: 0, isInsertedLock: !flags.contains("r38_gearbox_ok"), turnDegrees: 180))
            }

        default:
            break
        }
        return props
    }

    // MARK: - Wave 4 Invisible Non-Overlapping Hit Zones
    var currentHitZonesW4: [HitZone]? {
        switch currentRoom {
        // === ROOM 29: The Iron Horse Cab ===
        case .room29:
            switch view {
            case "room":
                return [
                    hz("zoom:bunker", 1, 18, 27, 74),
                    hz("zoom:manifold", 30, 12, 34, 28),
                    hz("zoom:firebox", 30, 50, 23, 38),
                    hz("zoom:throttle", 55, 41, 21, 50),
                    hz("zoom:door", 77, 4, 20, 90)
                ]
            case "bunker":
                var arr = [hz("r29_openIndicatorCard", 22, 6, 28, 45)]
                if !flags.contains("r29_tongs_taken") { arr.append(hz("r29_takeTongs", 6, 60, 44, 28)) }
                if !flags.contains("r29_plate_taken") { arr.append(hz("r29_takePlate", 52, 60, 42, 28)) }
                return arr
            case "firebox":
                if !flags.contains("r29_firebox_open") { return [hz("r29_openFirebox", 24, 12, 52, 58)] }
                if !flags.contains("r29_plate_in") && !flags.contains("r29_plate_heated") { return [hz("r29_insertPlate", 28, 18, 44, 52)] }
                if flags.contains("r29_plate_in") && !flags.contains("r29_plate_heated") { return [hz("r29_heatPlate", 28, 18, 44, 52)] }
                return [hz("r29_readHeatedPlate", 20, 62, 60, 24)]
            case "manifold":
                var arr = [hz("r29_openManifold", 2, 8, 60, 76)]
                if flags.contains("r29_boiler_ok") && !flags.contains("r29_key_taken") {
                    arr.append(hz("r29_takeDetentKey", 64, 62, 30, 26))
                }
                return arr
            case "throttle":
                var arr = [hz("r29_openIndicatorCard", 12, 12, 20, 52)]
                if !flags.contains("r29_detent_in") && !flags.contains("r29_throttle_ok") {
                    arr.append(hz("r29_insertDetentKey", 34, 14, 56, 78))
                } else {
                    arr.append(hz("r29_openThrottle", 34, 14, 56, 78))
                }
                return arr
            case "door":
                if flags.contains("r29_door_open") { return [hz("finishEscape", 30, 8, 40, 80)] }
                if flags.contains("r29_throttle_ok") { return [hz("r29_openCabDoor", 28, 8, 44, 82)] }
                return [hz("r29_tapLockedDoor", 28, 8, 44, 82)]
            default: return []
            }

        // === ROOM 30: The Airship Control Car ===
        case .room30:
            switch view {
            case "room":
                return [
                    hz("zoom:chart", 1, 66, 32, 33),
                    hz("zoom:ballast", 34, 51, 15, 43),
                    hz("zoom:barometer", 50, 49, 9, 23),
                    hz("zoom:rudder", 59, 44, 16, 42),
                    hz("zoom:hatch", 80, 18, 18, 68)
                ]
            case "chart":
                var arr = [hz("r30_readISAPlaque", 4, 10, 56, 74)]
                if !flags.contains("r30_handle_taken") {
                    arr.append(hz("r30_takeHandle", 62, 36, 32, 54))
                }
                return arr
            case "ballast":
                if !flags.contains("r30_lever_in") { return [hz("r30_fitLever", 4, 48, 28, 40)] }
                return [hz("r30_openBallast", 26, 14, 70, 72)]
            case "barometer":
                if !flags.contains("r30_leveled") { return [hz("r30_tapLockedBaro", 28, 8, 44, 84)] }
                if !flags.contains("r30_baro_open") { return [hz("r30_openBaroCase", 28, 8, 44, 84)] }
                var arr = [hz("r30_readBarograph", 32, 64, 36, 26)]
                if !flags.contains("r30_spoke_taken") {
                    arr.append(hz("r30_takeSpokePin", 32, 14, 36, 48))
                }
                return arr
            case "rudder":
                var arr: [HitZone] = []
                if !flags.contains("r30_pressures_ok") {
                    arr.append(hz("r30_openBarographLock", 66, 8, 28, 28))
                } else if !flags.contains("r30_collar_taken") {
                    arr.append(hz("r30_takeGearCollar", 66, 8, 28, 28))
                }
                if !flags.contains("r30_rudder_key_in") && !flags.contains("r30_hatch_unlocked") {
                    arr.append(hz("r30_insertRudderKey", 24, 12, 40, 80))
                } else if flags.contains("r30_rudder_key_in") && !flags.contains("r30_hatch_unlocked") {
                    arr.append(hz("r30_turnRudderWheel", 24, 12, 40, 80))
                }
                return arr
            case "hatch":
                if flags.contains("r30_hatch_open") { return [hz("finishEscape", 34, 10, 32, 80)] }
                if flags.contains("r30_hatch_unlocked") { return [hz("r30_openHatch", 31, 4, 38, 92)] }
                return [hz("r30_tapLockedHatch", 31, 4, 38, 92)]
            default: return []
            }

        // === ROOM 31: The Grand Liner Bridge ===
        case .room31:
            switch view {
            case "room":
                return [
                    hz("zoom:flags", 1, 13, 15, 81),
                    hz("zoom:chart", 19, 51, 23, 39),
                    hz("zoom:telegraph", 44, 43, 14, 47),
                    hz("zoom:binnacle", 60, 45, 16, 45),
                    hz("zoom:door", 84, 16, 15, 82)
                ]
            case "flags":
                var arr = [hz("r31_inspectFlags", 4, 8, 51, 86)]
                if !flags.contains("r31_wingnut_taken") {
                    arr.append(hz("r31_takeWingnut", 58, 56, 38, 38))
                }
                return arr
            case "chart":
                return [
                    hz("r31_openSignalBook", 6, 30, 21, 46),
                    hz("r31_readChart", 28, 18, 48, 68)
                ]
            case "telegraph":
                var arr = [hz("r31_openTelegraph", 32, 5, 31, 45)]
                if flags.contains("r31_telegraph_open") && !flags.contains("r31_ball_taken") {
                    arr.append(hz("r31_takeKelvinBall", 36, 54, 28, 28))
                }
                return arr
            case "binnacle":
                if !flags.contains("r31_kelvin_in") && !flags.contains("r31_binnacle_open") {
                    return [hz("r31_mountKelvin", 60, 18, 26, 42)]
                }
                if flags.contains("r31_kelvin_in") && !flags.contains("r31_binnacle_open") {
                    return [hz("r31_unlatchBinnacle", 60, 18, 26, 42)]
                }
                var arr = [hz("r31_openBinnacleDial", 32, 5, 36, 52)]
                if flags.contains("r31_pelorus_ok") && !flags.contains("r31_key_taken") {
                    arr.append(hz("r31_takeWingKey", 40, 72, 20, 24))
                }
                return arr
            case "door":
                if !flags.contains("r31_door_key_in") && !flags.contains("r31_door_open") { return [hz("r31_insertWingKey", 34, 40, 14, 24)] }
                if flags.contains("r31_door_key_in") && !flags.contains("r31_door_open") { return [hz("r31_turnWingKey", 34, 40, 14, 24)] }
                return [hz("finishEscape", 36, 7, 27, 82)]
            default: return []
            }

        // === ROOM 32: The Art-Deco Broadcast Booth ===
        case .room32:
            switch view {
            case "room":
                return [
                    hz("zoom:desk", 0, 62, 24, 38),
                    hz("zoom:reel", 27, 50, 14, 40),
                    hz("zoom:tubes", 44, 31, 12, 60),
                    hz("zoom:console", 59, 53, 19, 38),
                    hz("zoom:door", 79, 11, 17, 72)
                ]
            case "desk":
                var arr = [hz("r32_readSpliceGuide", 5, 16, 56, 49)]
                if !flags.contains("r32_foil_taken") {
                    arr.append(hz("r32_takeFoil", 62, 42, 34, 52))
                }
                return arr
            case "reel":
                if !flags.contains("r32_tape_taken") { return [hz("r32_takeTornTape", 24, 42, 52, 38)] }
                if !flags.contains("r32_tape_in") && !flags.contains("r32_tape_played") { return [hz("r32_threadTape", 18, 11, 64, 84)] }
                if flags.contains("r32_tape_in") && !flags.contains("r32_tape_played") { return [hz("r32_playTape", 18, 11, 64, 84)] }
                return [hz("r32_readOscilloscope", 18, 11, 64, 84)]
            case "tubes":
                return [hz("r32_readTubes", 12, 20, 76, 72)]
            case "console":
                var arr = [hz("r32_openConsole", 15, 11, 65, 57)]
                if flags.contains("r32_offair") && !flags.contains("r32_plug_taken") {
                    arr.append(hz("r32_takePlug", 51, 72, 27, 25))
                }
                return arr
            case "door":
                if !flags.contains("r32_plug_in") && !flags.contains("r32_door_open") { return [hz("r32_insertPlug", 52, 45, 14, 22)] }
                if flags.contains("r32_plug_in") && !flags.contains("r32_door_open") { return [hz("r32_twistPlug", 52, 45, 14, 22)] }
                return [hz("finishEscape", 37, 21, 26, 71)]
            default: return []
            }

        // === ROOM 33: The Subterranean Signal Box ===
        case .room33:
            switch view {
            case "room":
                return [
                    hz("zoom:timetable", 0, 52, 25, 46),
                    hz("zoom:relay", 26, 31, 11, 24),
                    hz("zoom:mimic", 52, 17, 22, 17),
                    hz("zoom:levers", 58, 49, 18, 38),
                    hz("zoom:door", 81, 24, 16, 63)
                ]
            case "timetable":
                var arr = [hz("r33_readTimetable", 5, 10, 53, 72)]
                if !flags.contains("r33_grip_taken") {
                    arr.append(hz("r33_takeGrip", 60, 40, 33, 52))
                }
                return arr
            case "relay":
                if !flags.contains("r33_relay_open") { return [hz("r33_openRelayKeypad", 32, 14, 36, 72)] }
                return [hz("r33_readFaultDiagram", 32, 14, 36, 72)]
            case "mimic":
                return [hz("r33_openMimicBoard", 8, 12, 84, 76)]
            case "levers":
                var arr = [hz("r33_openLeverFrame", 22, 4, 56, 68)]
                if flags.contains("r33_route_cleared") && !flags.contains("r33_shank_taken") {
                    arr.append(hz("r33_takeShank", 32, 76, 36, 20))
                }
                return arr
            case "door":
                if !flags.contains("r33_door_key_in") && !flags.contains("r33_door_open") { return [hz("r33_insertDeadmanKey", 33, 45, 15, 21)] }
                if flags.contains("r33_door_key_in") && !flags.contains("r33_door_open") { return [hz("r33_turnDeadmanKey", 33, 45, 15, 21)] }
                return [hz("finishEscape", 38, 9, 23, 84)]
            default: return []
            }

        // === ROOM 34: The Hydro Turbine Hall ===
        case .room34:
            switch view {
            case "room":
                return [
                    hz("zoom:flowchart", 2, 51, 17, 38),
                    hz("zoom:penstocks", 20, 52, 20, 39),
                    hz("zoom:synchro", 41, 54, 18, 36),
                    hz("zoom:breaker", 60, 55, 18, 34),
                    hz("zoom:door", 79, 49, 19, 38)
                ]
            case "flowchart":
                return [hz("r34_readFlowchart", 14, 20, 74, 68)]
            case "penstocks":
                var arr = [hz("r34_openPenstocks", 4, 8, 70, 80)]
                if flags.contains("r34_turbine_lit") && !flags.contains("r34_fuse_taken") {
                    arr.append(hz("r34_takeFuse", 75, 72, 23, 22))
                }
                return arr
            case "synchro":
                if !flags.contains("r34_turbine_lit") { return [hz("r34_tapDarkSynchro", 15, 6, 71, 58)] }
                var arr = [hz("r34_openSynchro", 15, 6, 71, 58)]
                if flags.contains("r34_synchro_ok") && !flags.contains("r34_handle_taken") {
                    arr.append(hz("r34_takeBreakerHandle", 42, 67, 50, 26))
                }
                return arr
            case "breaker":
                if !flags.contains("r34_breaker_in") && !flags.contains("r34_grid_tied") { return [hz("r34_seatBreaker", 24, 10, 52, 80)] }
                if flags.contains("r34_breaker_in") && !flags.contains("r34_grid_tied") { return [hz("r34_closeBreaker", 24, 10, 52, 80)] }
                return [hz("r34_readGridSynced", 24, 10, 52, 80)]
            case "door":
                if flags.contains("r34_door_open") { return [hz("finishEscape", 27, 20, 46, 69)] }
                if flags.contains("r34_grid_tied") { return [hz("r34_openGalleryDoor", 27, 20, 46, 69)] }
                return [hz("r34_tapLockedDoor", 27, 20, 46, 69)]
            default: return []
            }

        // === ROOM 35: The Fresnel Lantern Crown ===
        case .room35:
            switch view {
            case "room":
                return [
                    hz("zoom:bench", 1, 60, 25, 38),
                    hz("zoom:almanac", 26, 51, 15, 33),
                    hz("zoom:fresnel", 41, 16, 18, 80),
                    hz("zoom:clockwork", 63, 36, 13, 47),
                    hz("zoom:hatch", 83, 33, 16, 65)
                ]
            case "bench":
                var arr = [hz("r35_readFocalGauge", 14, 10, 34, 58)]
                if !flags.contains("r35_wick_taken") {
                    arr.append(hz("r35_takeWick", 48, 41, 35, 42))
                }
                return arr
            case "almanac":
                var arr = [hz("r35_openFlashList", 7, 22, 60, 60)]
                if !flags.contains("r35_chimney_taken") {
                    arr.append(hz("r35_takeChimney", 70, 28, 24, 54))
                }
                return arr
            case "fresnel":
                if !flags.contains("r35_burner_in") { return [hz("r35_seatBurner", 22, 12, 56, 78)] }
                if !flags.contains("r35_beam_lit") { return [hz("r35_openFresnel", 22, 12, 56, 78)] }
                return [
                    hz("r35_readCompassFlashes", 22, 4, 56, 44),
                    hz("r35_openFresnel", 25, 50, 50, 41)
                ]
            case "clockwork":
                if !flags.contains("r35_clockwork_open") { return [hz("r35_openClockworkLock", 20, 8, 60, 64)] }
                if !flags.contains("r35_spoke_taken") { return [hz("r35_takeSpoke", 30, 72, 50, 22)] }
                return []
            case "hatch":
                if !flags.contains("r35_spoke_in") && !flags.contains("r35_hatch_open") { return [hz("r35_insertSpoke", 36, 42, 28, 46)] }
                if flags.contains("r35_spoke_in") && !flags.contains("r35_hatch_open") { return [hz("r35_spinHatchWheel", 36, 42, 28, 46)] }
                return [hz("finishEscape", 38, 33, 25, 64)]
            default: return []
            }

        // === ROOM 36: The Warbird Hangar Cockpit ===
        case .room36:
            switch view {
            case "room":
                return [
                    hz("zoom:cart", 1, 60, 27, 39),
                    hz("zoom:fuel", 29, 32, 18, 33),
                    hz("zoom:kneeboard", 37, 68, 19, 30),
                    hz("zoom:dash", 49, 36, 28, 31),
                    hz("zoom:canopy", 79, 6, 20, 82)
                ]
            case "cart":
                var arr = [hz("r36_readCartTag", 8, 14, 36, 54)]
                if !flags.contains("r36_blade_taken") {
                    arr.append(hz("r36_takeBlade", 46, 42, 46, 48))
                }
                return arr
            case "fuel":
                var arr = [hz("r36_openFuel", 4, 12, 52, 78)]
                if flags.contains("r36_fuel_balanced") && !flags.contains("r36_bow_taken") {
                    arr.append(hz("r36_takeBow", 58, 54, 38, 38))
                }
                return arr
            case "kneeboard":
                return [hz("r36_readKneeboard", 21, 6, 60, 90)]
            case "dash":
                if !flags.contains("r36_fuel_balanced") { return [hz("r36_tapDarkDash", 14, 20, 72, 72)] }
                return [hz("r36_tapDash", 14, 20, 72, 72)]
            case "canopy":
                if flags.contains("r36_canopy_open") { return [hz("finishEscape", 24, 4, 62, 74)] }
                if !flags.contains("r36_engine_started") { return [hz("r36_tapLockedCanopy", 22, 6, 66, 78)] }
                if !flags.contains("r36_canopy_unlatched") { return [hz("r36_pullCanopyHandle", 22, 6, 66, 78)] }
                return [hz("r36_slideCanopy", 22, 6, 66, 78)]
            default: return []
            }

        // === ROOM 37: The Victorian Iron Foundry ===
        case .room37:
            switch view {
            case "room":
                return [
                    hz("zoom:ingots", 2, 22, 24, 75),
                    hz("zoom:damper", 27, 31, 11, 42),
                    hz("zoom:crucible", 39, 28, 21, 47),
                    hz("zoom:mold", 61, 52, 17, 32),
                    hz("zoom:door", 81, 14, 17, 82)
                ]
            case "ingots":
                var arr = [hz("r37_openSmeltingChart", 14, 24, 29, 44)]
                if flags.contains("r37_damper_open") && !flags.contains("r37_ingot_taken") {
                    arr.append(hz("r37_takeCopperIngot", 45, 46, 29, 28))
                } else if !flags.contains("r37_damper_open") {
                    arr.append(hz("r37_tapIngotsBeforeBlast", 45, 46, 29, 28))
                }
                if !flags.contains("r37_crucible_taken") {
                    arr.append(hz("r37_takeCrucible", 75, 44, 21, 28))
                }
                return arr
            case "damper":
                return [hz("r37_openDamper", 22, 12, 56, 74)]
            case "crucible":
                if !flags.contains("r37_damper_open") { return [hz("r37_tapColdHearth", 24, 29, 52, 60)] }
                if !flags.contains("r37_crucible_in") && !flags.contains("r37_molten_taken") { return [hz("r37_lowerCrucible", 24, 29, 52, 60)] }
                if flags.contains("r37_crucible_in") && !flags.contains("r37_molten_taken") { return [hz("r37_liftMolten", 24, 29, 52, 60)] }
                return [hz("r37_readHearthTemp", 24, 29, 52, 60)]
            case "mold":
                var arr = [hz("r37_readMoldPlacard", 14, 4, 72, 22)]
                if !flags.contains("r37_mold_poured") && !flags.contains("r37_mold_open") {
                    arr.append(hz("r37_pourCopper", 22, 30, 54, 62))
                } else if flags.contains("r37_mold_poured") && !flags.contains("r37_mold_open") {
                    arr.append(hz("r37_quenchMold", 22, 30, 54, 62))
                } else if !flags.contains("r37_key_taken") {
                    arr.append(hz("r37_takeCastKey", 34, 40, 34, 30))
                }
                return arr
            case "door":
                if !flags.contains("r37_door_key_in") && !flags.contains("r37_door_open") { return [hz("r37_insertFoundryKey", 28, 42, 16, 24)] }
                if flags.contains("r37_door_key_in") && !flags.contains("r37_door_open") { return [hz("r37_turnFoundryKey", 28, 42, 16, 24)] }
                return [hz("finishEscape", 27, 10, 46, 82)]
            default: return []
            }

        // === ROOM 38: The Alpine Rack Switchhouse ===
        case .room38:
            switch view {
            case "room":
                return [
                    hz("zoom:window", 1, 9, 17, 70),
                    hz("zoom:logbook", 20, 55, 22, 35),
                    hz("zoom:gearbox", 43, 43, 14, 48),
                    hz("zoom:semaphore", 58, 23, 18, 68),
                    hz("zoom:door", 81, 13, 17, 86)
                ]
            case "window":
                var arr = [hz("r38_readSnowPole", 8, 4, 36, 78)]
                if !flags.contains("r38_snowbox_open") {
                    arr.append(hz("r38_openSnowBox", 57, 52, 29, 36))
                } else {
                    if !flags.contains("r38_pinion_taken") { arr.append(hz("r38_takePinion16", 55, 56, 17, 28)) }
                    if !flags.contains("r38_cotter_taken") { arr.append(hz("r38_takeCotterPin", 73, 56, 17, 28)) }
                }
                return arr
            case "logbook":
                return [hz("r38_readLogbook", 4, 24, 86, 70)]
            case "gearbox":
                return [hz("r38_tapGearbox", 12, 15, 74, 78)]
            case "semaphore":
                if !flags.contains("r38_gearbox_ok") { return [hz("r38_tapLockedSemaphore", 20, 4, 64, 90)] }
                if !flags.contains("r38_semaphore_catch") { return [hz("r38_squeezeCatch", 20, 4, 64, 90)] }
                if !flags.contains("r38_semaphore_clear") { return [hz("r38_pullSemaphore", 20, 4, 64, 90)] }
                return [hz("r38_readSemaphoreClear", 20, 4, 64, 90)]
            case "door":
                if flags.contains("r38_door_open") { return [hz("finishEscape", 29, 4, 42, 84)] }
                if flags.contains("r38_semaphore_clear") { return [hz("r38_openChaletDoor", 29, 4, 42, 84)] }
                return [hz("r38_tapLockedDoor", 29, 4, 42, 84)]
            default: return []
            }

        default: return nil
        }
    }

    // MARK: - Wave 4 Action Dispatcher
    func handleActionW4(_ act: String) -> Bool {
        switch act {
        // === ROOM 29: The Iron Horse Cab ===
        case "r29_openIndicatorCard":
            SoundManager.shared.playBrassClick(); overlay = .r29IndicatorCard
        case "r29_takeTongs":
            flags.insert("r29_tongs_taken"); hintSpot = nil; addItem("brassTongs")
        case "r29_takePlate":
            flags.insert("r29_plate_taken"); hintSpot = nil; addItem("tinPlate")
        case "r29_combinePlate":
            if flags.contains("r29_plate_gripped") {
                say("Forged Coal Tongs are already gripping the Cobalt-Glazed Tin Plate!", "锻铁火钳已经稳稳夹住钴釉铁片了！")
            } else if (selectedItem == "brassTongs" || selectedItem == "tinPlate") && inv.contains("brassTongs") && inv.contains("tinPlate") {
                removeItem("brassTongs"); removeItem("tinPlate")
                flags.insert("r29_plate_gripped")
                if !inv.contains("tongsWithPlate") { inv.append("tongsWithPlate") }
                overlay = nil; hintSpot = nil
                SoundManager.shared.playCraft(); HapticsManager.shared.unlockSuccess()
                say("Clamped the Cobalt-Glazed Tin Plate securely in the Forged Coal Tongs! Ready to hold in the blazing firebox.", "锻铁火钳稳稳咬住了钴釉铁片！「火钳夹持的铁片」已入工具箱，可安全伸入炉膛烘烤。", ok: true)
            } else {
                SoundManager.shared.playErrorThud(); HapticsManager.shared.lockedError()
                say("Pick Forged Coal Tongs from your right toolbox first, then tap the Tin Plate above!", "请先点右侧工具箱选中「锻铁火钳」，再点击上方钴釉铁片夹紧！")
            }
        case "r29_openFirebox":
            flags.insert("r29_firebox_open"); hintSpot = nil
            SoundManager.shared.playGearMesh(); SoundManager.shared.playSteamHiss(); HapticsManager.shared.heavyMechanism()
            say("Swung open the cast-iron firebox damper! Blazing 400°F+ anthracite coals flood the locomotive cab (wide view updated).", "拉开沉重的铸铁炉门！炽烈无烟煤火光照亮机车驾驶室（全景已同步）。", ok: true)
        case "r29_insertPlate":
            if selectedItem == "tongsWithPlate" {
                removeItem("tongsWithPlate"); flags.insert("r29_plate_in"); hintSpot = nil
                SoundManager.shared.playBrassClick(); HapticsManager.shared.heavyMechanism()
                say("Extended Tongs Gripping Tin Plate straight into the white-hot coals! Tap again to draw out the glowing glaze reveal.", "火钳已将钴釉铁片稳稳伸入炽红煤火中！再点一次抽出查看高温显影铭文。", ok: true)
            } else if selectedItem == "tinPlate" {
                SoundManager.shared.playErrorThud(); HapticsManager.shared.lockedError()
                say("Too scorching to hold bare-handed! Combine Forged Coal Tongs + Cobalt-Glazed Tin Plate in your toolbox first.", "炉膛灼热无比，绝不能徒手伸入！请先在工具箱将「锻铁火钳」与「钴釉铁片」组合。")
            } else {
                SoundManager.shared.playErrorThud(); HapticsManager.shared.lockedError()
                say("Anthracite coals roar above 400°F — pick Tongs Gripping Tin Plate from your toolbox to heat the cobalt glaze!", "无烟煤火已超 400°F——请先在工具箱选中「火钳夹持的铁片」进行高温显影！")
            }
        case "r29_heatPlate":
            performPropTurn(propID: "r29_plate_in") {
                self.flags.insert("r29_plate_heated"); self.hintSpot = nil
                SoundManager.shared.playSteamHiss(); SoundManager.shared.playUnlockChime(); HapticsManager.shared.unlockSuccess()
                self.say("Cobalt glaze turned translucent amber! Missing manifold ratings (C & D) and four-stroke curve revealed!", "钴釉在高温下化作半透明琥珀色！缺失的 C、D 阀门参数与四段冲程序列清晰浮现！", ok: true)
                self.overlay = .note(
                    titleEN: "Heated Cobalt-Glazed Tin Tally", titleZH: "高温显影钴釉铁片铭文",
                    subEN: "CAB 29 · 400°F THERMO-CHEMICAL REVEAL", subZH: "29 号机车 · 400°F 热致显影",
                    bodyEN: "Resting hot along the cast-iron hearth rim, the translucent amber glaze exposes:\n\n• Boiler Valve C Rating:  +65 PSI\n• Boiler Valve D Rating:  +45 PSI\n\nExhaust Stroke Sequence (at Hold Pressure):\n  1/4 Stroke  →  3/4 Stroke  →  1/2 Stroke  →  Full Stroke",
                    bodyZH: "炉膛沿上滚烫的铁片在热显影后露出被遮盖的原始铭文：\n\n• 锅炉 C 号供汽阀额定值：+65 PSI\n• 锅炉 D 号供汽阀额定值：+45 PSI\n\n维持汽压下的排气冲程序列：\n  1/4 冲程  →  3/4 冲程  →  1/2 冲程  →  全冲程 (Full)"
                )
            }
        case "r29_readHeatedPlate":
            SoundManager.shared.playBrassClick()
            overlay = .note(
                titleEN: "Heated Cobalt-Glazed Tin Tally", titleZH: "高温显影钴釉铁片铭文",
                subEN: "CAB 29 · 400°F THERMO-CHEMICAL REVEAL", subZH: "29 号机车 · 400°F 热致显影",
                bodyEN: "Resting hot along the cast-iron hearth rim, the translucent amber glaze exposes:\n\n• Boiler Valve C Rating:  +65 PSI\n• Boiler Valve D Rating:  +45 PSI\n\nExhaust Stroke Sequence (at Hold Pressure):\n  1/4 Stroke  →  3/4 Stroke  →  1/2 Stroke  →  Full Stroke",
                bodyZH: "炉膛沿上滚烫的铁片在热显影后露出被遮盖的原始铭文：\n\n• 锅炉 C 号供汽阀额定值：+65 PSI\n• 锅炉 D 号供汽阀额定值：+45 PSI\n\n维持汽压下的排气冲程序列：\n  1/4 冲程  →  3/4 冲程  →  1/2 冲程  →  全冲程 (Full)"
            )
        case "r29_openManifold":
            SoundManager.shared.playBrassClick(); overlay = .r29BoilerManifold
        case "r29_takeDetentKey":
            flags.insert("r29_key_taken"); hintSpot = nil; addItem("detentKey")
        case "r29_insertDetentKey":
            if selectedItem == "detentKey" {
                removeItem("detentKey"); flags.insert("r29_detent_in"); hintSpot = nil
                SoundManager.shared.playBrassClick(); HapticsManager.shared.heavyMechanism()
                say("Seated Brass Quadrant Detent Key into the throttle pawl slot! Tap the quadrant again to pull the 4-notch curve.", "黄铜节气阀棘齿键已严丝合缝卡入棘爪槽！再点一次扇形盘拉动四段档位。", ok: true)
            } else {
                SoundManager.shared.playErrorThud(); HapticsManager.shared.lockedError()
                say("Throttle lever pawl slot is missing its Brass Quadrant Detent Key! Balance the boiler manifold first to unlatch the steam locker.", "节气阀拉杆缺少「黄铜节气阀棘齿键」！请先配平锅炉总管打开蒸汽暗盒。")
            }
        case "r29_openThrottle":
            SoundManager.shared.playBrassClick(); overlay = .r29ThrottleQuadrant
        case "r29_tapLockedDoor":
            SoundManager.shared.playErrorThud(); HapticsManager.shared.lockedError()
            say("Pneumatic cab bulkhead bolt is held shut! Pressurize the boiler and complete the 4-notch throttle release curve first.", "气动驾驶室钢门锁栓处于闭锁状态！请先配平锅炉汽压并完成节气阀四档拉杆序列。")
        case "r29_openCabDoor":
            flags.insert("r29_door_open"); hintSpot = nil
            SoundManager.shared.playSteamHiss(); SoundManager.shared.playGearMesh()
            say("Pneumatic bolt retracted! Heavy riveted cab door swings open onto the mist-filled mountain siding — Room 29 escaped!", "气动锁栓彻底回缩！推开沉重的铆接钢门步入薄雾山地避让线——第 29 室逃脱成功！", ok: true)
            markRoomEscaped()

        // === ROOM 30: The Airship Control Car ===
        case "r30_readISAPlaque":
            SoundManager.shared.playBrassClick()
            overlay = .note(
                titleEN: "Brass ISA Aneroid Barometric Plaque", titleZH: "国际标准大气递减率黄铜铭牌",
                subEN: "GONDOLA 30 · PIECEWISE LAPSE RATE", subZH: "30 号齐柏林吊舱 · 分段气压递减律",
                bodyEN: "Riveted beside the Zeppelin flight chart:\n\n• Sea-Level Pressure (QNH):  1016 hPa\n• Altitude 0 – 1000 m:  −12 hPa per 100 m\n• Above 1000 m:  −10 hPa per 100 m\n\nCompute exact barometric pressure (hPa) for each barograph flight leg to unlock the Rudder Clutch Gear Collar.",
                bodyZH: "铆接于飞艇航图桌旁的黄铜大气铭牌：\n\n• 海平面修正海压（QNH）：1016 hPa\n• 海拔 0 – 1000 m：每升高 100 m 下降 12 hPa\n• 海拔 1000 m 以上：每升高 100 m 下降 10 hPa\n\n按气压自记仪记录的三段航高换算精准气压（hPa），解开方向舵离合齿圈锁盒。"
            )
        case "r30_takeHandle":
            flags.insert("r30_handle_taken"); hintSpot = nil; addItem("valveHandle")
        case "r30_fitLever":
            if selectedItem == "valveHandle" {
                removeItem("valveHandle"); flags.insert("r30_lever_in"); hintSpot = nil
                SoundManager.shared.playGearMesh(); HapticsManager.shared.heavyMechanism()
                say("Fitted Duralumin Ballast Lever onto Station B3 spindle! Now select the exact water-ballast stations to zero the nose-down torque.", "硬铝压载水阀柄已稳妥装上 B3 阀轴！现在选择需要排水的压载舱以中和船首下沉力矩。", ok: true)
                overlay = .r30BallastRack
            } else {
                SoundManager.shared.playBrassClick(); overlay = .r30BallastRack
            }
        case "r30_openBallast":
            SoundManager.shared.playBrassClick(); overlay = .r30BallastRack
        case "r30_tapLockedBaro":
            SoundManager.shared.playErrorThud(); HapticsManager.shared.lockedError()
            say("Gravity-pendulum safety catch jams the aneroid barometer case shut under nose-down cant! Level the gondola ballast to 0.0° first.", "吊舱俯仰倾斜导致气压表箱重力锁卡死！请先在压载水舱架配平力矩使吊舱归零。")
        case "r30_openBaroCase":
            flags.insert("r30_baro_open"); hintSpot = nil
            SoundManager.shared.playBrassClick(); SoundManager.shared.playUnlockChime(); HapticsManager.shared.unlockSuccess()
            say("Gravity catch released! Swung open the leveled barometer glass — ink drum flight altitudes & Brass Rudder Spoke Pin exposed!", "重力锁顺利解脱！推开气压箱玻璃露出三段航高记录纸与「黄铜舵轮插销」！", ok: true)
            overlay = .note(
                titleEN: "Aneroid Barograph Ink Drum", titleZH: "气压自记仪墨迹滚筒",
                subEN: "GONDOLA 30 · THREE FLIGHT LEGS", subZH: "30 号吊舱 · 三段巡航高度记录",
                bodyEN: "Fresh violet ink trace across the leveled barograph cylinder marks three cruising legs:\n\n• Leg I:    600 m\n• Leg II:  1200 m\n• Leg III: 1700 m\n\nConvert each altitude to hPa using the chart table's piecewise ISA lapse-rate plaque.",
                bodyZH: "调平后的气压自记滚筒上紫罗兰色墨线清晰记录着三段航高：\n\n• 第一航段：600 m\n• 第二航段：1200 m\n• 第三航段：1700 m\n\n结合海图桌上的分段大气递减率铭牌，换算出三组气压（hPa）。"
            )
        case "r30_readBarograph":
            SoundManager.shared.playBrassClick()
            overlay = .note(
                titleEN: "Aneroid Barograph Ink Drum", titleZH: "气压自记仪墨迹滚筒",
                subEN: "GONDOLA 30 · THREE FLIGHT LEGS", subZH: "30 号吊舱 · 三段巡航高度记录",
                bodyEN: "Fresh violet ink trace across the leveled barograph cylinder marks three cruising legs:\n\n• Leg I:    600 m\n• Leg II:  1200 m\n• Leg III: 1700 m\n\nConvert each altitude to hPa using the chart table's piecewise ISA lapse-rate plaque.",
                bodyZH: "调平后的气压自记滚筒上紫罗兰色墨线清晰记录着三段航高：\n\n• 第一航段：600 m\n• 第二航段：1200 m\n• 第三航段：1700 m\n\n结合海图桌上的分段大气递减率铭牌，换算出三组气压（hPa）。"
            )
        case "r30_takeSpokePin":
            flags.insert("r30_spoke_taken"); hintSpot = nil; addItem("spokePin")
        case "r30_openBarographLock":
            SoundManager.shared.playBrassClick(); overlay = .r30BarographLock
        case "r30_takeGearCollar":
            flags.insert("r30_collar_taken"); hintSpot = nil; addItem("gearCollar")
        case "r30_combineRudderKey":
            if flags.contains("r30_rudder_forged") {
                say("Assembled Rudder Clutch Key is already built!", "组装方向舵离合钥匙已经拼装完成了！")
            } else if (selectedItem == "spokePin" || selectedItem == "gearCollar") && inv.contains("spokePin") && inv.contains("gearCollar") {
                removeItem("spokePin"); removeItem("gearCollar")
                flags.insert("r30_rudder_forged")
                if !inv.contains("rudderLockKey") { inv.append("rudderLockKey") }
                overlay = nil; hintSpot = nil
                SoundManager.shared.playCraft(); HapticsManager.shared.unlockSuccess()
                say("Threaded Brass Rudder Spoke Pin cleanly through the Gear Collar bore! Assembled Rudder Clutch Key added to toolbox.", "黄铜舵轮插销严密穿入离合齿圈横孔！「组装方向舵离合钥匙」已入工具箱。", ok: true)
            } else {
                SoundManager.shared.playErrorThud(); HapticsManager.shared.lockedError()
                say("Pick Brass Rudder Spoke Pin from your right toolbox first, then tap the Gear Collar above!", "请先点右侧工具箱选中「黄铜舵轮插销」，再点击上方离合齿圈拼装！")
            }
        case "r30_insertRudderKey":
            if selectedItem == "rudderLockKey" {
                removeItem("rudderLockKey"); flags.insert("r30_rudder_key_in"); hintSpot = nil
                SoundManager.shared.playBrassClick(); HapticsManager.shared.heavyMechanism()
                say("Seated Assembled Rudder Clutch Key into the mahogany rudder hub! Tap again to spin hard starboard & release the keel hatch.", "组装方向舵离合钥匙已插入舵轮铜轴！再点一次向右满舵转动解除艉部舱门锁栓。", ok: true)
            } else if selectedItem == "spokePin" || selectedItem == "gearCollar" {
                SoundManager.shared.playErrorThud(); HapticsManager.shared.lockedError()
                say("Incomplete rudder key! Combine Brass Spoke Pin + Rudder Clutch Gear Collar in your toolbox first.", "离合钥匙零件未组装！请先在工具箱将「黄铜舵轮插销」与「方向舵离合齿圈」拼装。")
            } else {
                SoundManager.shared.playErrorThud(); HapticsManager.shared.lockedError()
                say("The central mahogany rudder hub is disengaged. Pick Assembled Rudder Clutch Key from your toolbox first!", "桃花心木方向舵中心离合处于脱开状态，请先在工具箱选中「组装方向舵离合钥匙」！")
            }
        case "r30_turnRudderWheel":
            performPropTurn(propID: "r30_rkey_in") {
                self.flags.insert("r30_hatch_unlocked"); self.hintSpot = nil
                SoundManager.shared.playUnlockChime(); HapticsManager.shared.unlockSuccess()
                self.say("Spun rudder wheel hard starboard! Steel control cables retracted the aft duralumin keel-catwalk hatch dogs!", "方向舵向右满舵旋紧！钢索联动彻底收回艉部硬铝通道舱门锁栓！", ok: true)
            }
        case "r30_tapLockedHatch":
            SoundManager.shared.playErrorThud(); HapticsManager.shared.lockedError()
            say("Aft duralumin keel hatch dogs are interlocked with the rudder clutch! Assemble the Rudder Clutch Key and engage the helm first.", "艉部硬铝龙骨通道舱门与方向舵离合联锁！请先装配离合钥匙并转动方向舵解锁。")
        case "r30_openHatch":
            flags.insert("r30_hatch_open"); hintSpot = nil
            SoundManager.shared.playGearMesh()
            say("Swung open the duralumin hatch onto the sunlit Zeppelin keel catwalk above Atlantic clouds — Room 30 escaped!", "推开硬铝舱门步入阳光照耀的齐柏林龙骨长廊——第 30 室逃脱成功！", ok: true)
            markRoomEscaped()

        // === ROOM 31: The Grand Liner Bridge ===
        case "r31_inspectFlags":
            SoundManager.shared.playBrassClick()
            overlay = .note(
                titleEN: "Hoisted ICS Signal Flags & Pennants", titleZH: "悬挂国际信号旗与航向尖旗",
                subEN: "BRIDGE 31 · ORDER 1 → 4 ON RAIL", subZH: "31 号舰桥 · 旗绳由左至右 1 → 4",
                bodyEN: "Four International Code of Signals flags flutter beside colored direction pennants:\n\n1. White / Red vertical halves  +  Green Pennant\n2. White field with Red diamond  +  Red Pennant\n3. Yellow–Blue–Yellow horizontal stripes  +  Green Pennant\n4. White field with Blue center square  +  Red Pennant\n\nCross-reference the 1926 Admiralty Signal Book on the chart desk.",
                bodyZH: "信号旗绳自左向右依次挂着四组国际信号旗与航向色尖旗：\n\n1. 左白右红竖双色旗 ＋ 绿色尖旗\n2. 白底红色菱形旗 ＋ 红色尖旗\n3. 黄-蓝-黄三道横条旗 ＋ 绿色尖旗\n4. 白底中央蓝方块旗 ＋ 红色尖旗\n\n请对照海图桌上的 1926 年海军部信号典破译车钟口令。"
            )
        case "r31_takeWingnut":
            flags.insert("r31_wingnut_taken"); hintSpot = nil; addItem("brassWingnut")
        case "r31_openSignalBook":
            SoundManager.shared.playBrassClick(); overlay = .r31SignalBook
        case "r31_readChart":
            SoundManager.shared.playBrassClick()
            overlay = .note(
                titleEN: "1928 North Atlantic Plotting Chart", titleZH: "1928 北大西洋海图与磁差铭文",
                subEN: "BRIDGE 31 · TVMDC COMPASS CORRECTION", subZH: "31 号舰桥 · 真航向至罗经航向换算",
                bodyEN: "Parallel ruler aligned across the North Atlantic shipping lane:\n\n• Plotted True Course (T):  247°\n• Chart Magnetic Variation (V):  14° W (1928)\n• Binnacle Bezel Rule:\n  TRUE → VAR → MAG → DEV → COMPASS\n  (West ADD, East SUBTRACT)\n\nCheck the binnacle's riveted Deviation Card once the Kelvin sphere is mounted.",
                bodyZH: "平行尺在北大西洋航线图上标出的精密航向数据：\n\n• 计划真航向（True Course）：247°\n• 1928 年海图磁差（VAR）：14° W（西偏）\n• 罗经箱黄铜口诀：\n  真航向 → 磁差 → 磁航向 → 自差 → 罗经航向\n  （西加 West ADD，东减 East SUBTRACT）\n\n装好开尔文校正球揭开罗经罩后，再依磁航向查自差表。"
            )
        case "r31_openTelegraph":
            SoundManager.shared.playBrassClick(); overlay = .r31Telegraph
        case "r31_takeKelvinBall":
            flags.insert("r31_ball_taken"); hintSpot = nil; addItem("softIronBall")
        case "r31_combineKelvin":
            if flags.contains("r31_kelvin_built") {
                say("Mounted Kelvin Compensator is already assembled!", "磁差校正球已经装配好了！")
            } else if (selectedItem == "brassWingnut" || selectedItem == "softIronBall") && inv.contains("brassWingnut") && inv.contains("softIronBall") {
                removeItem("brassWingnut"); removeItem("softIronBall")
                flags.insert("r31_kelvin_built")
                if !inv.contains("assembledKelvinBall") { inv.append("assembledKelvinBall") }
                overlay = nil; hintSpot = nil
                SoundManager.shared.playCraft(); HapticsManager.shared.unlockSuccess()
                say("Threaded Brass Binnacle Wingnut onto the Kelvin Soft-Iron Sphere stud! Mounted Kelvin Compensator added to toolbox.", "黄铜蝶形螺母已紧固在软铁校正球螺柱上！「装配完毕的磁差校正球」已入工具箱。", ok: true)
            } else {
                SoundManager.shared.playErrorThud(); HapticsManager.shared.lockedError()
                say("Pick Brass Binnacle Wingnut from your right toolbox first, then tap the Kelvin Sphere above!", "请先点右侧工具箱选中「黄铜罗经箱蝶形螺母」，再点击上方软铁校正球装配！")
            }
        case "r31_mountKelvin":
            if selectedItem == "assembledKelvinBall" {
                removeItem("assembledKelvinBall"); flags.insert("r31_kelvin_in"); hintSpot = nil
                SoundManager.shared.playGearMesh(); HapticsManager.shared.heavyMechanism()
                say("Bolted Mounted Kelvin Compensator onto the starboard binnacle bracket! Tap again to tighten wingnut & unlatch the brass hood.", "磁差校正球已装上右舷罗经托架！再点一次旋紧蝶形螺母并揭开黄铜罗经罩。", ok: true)
            } else if selectedItem == "softIronBall" || selectedItem == "brassWingnut" {
                SoundManager.shared.playErrorThud(); HapticsManager.shared.lockedError()
                say("Sphere has no retaining nut! Combine Kelvin Soft-Iron Sphere + Brass Wingnut in your toolbox first.", "软铁校正球缺少紧固螺母！请先在工具箱将校正球与「黄铜罗经箱蝶形螺母」装配。")
            } else {
                SoundManager.shared.playErrorThud(); HapticsManager.shared.lockedError()
                say("Starboard magnetic binnacle arm is bare! Mount the assembled Kelvin Compensator to balance the hood catch.", "罗经箱右舷托架空着！请先装配并安装「磁差校正球」以平衡磁力锁扣。")
            }
        case "r31_unlatchBinnacle":
            performPropTurn(propID: "r31_kelvin_in") {
                self.flags.insert("r31_binnacle_open"); self.hintSpot = nil
                SoundManager.shared.playUnlockChime(); HapticsManager.shared.unlockSuccess()
                self.say("Binnacle brass hood unlatched! Riveted Deviation Card & 360° pelorus azimuth ring exposed — dial the exact Compass Heading!", "黄铜罗经罩咔哒开启！露出铆接自差表与 360° 方位圈——拨准精确罗经航向！", ok: true)
                self.overlay = .r31BinnacleDial
            }
        case "r31_openBinnacleDial":
            SoundManager.shared.playBrassClick(); overlay = .r31BinnacleDial
        case "r31_takeWingKey":
            flags.insert("r31_key_taken"); hintSpot = nil; addItem("wingDoorKey")
        case "r31_insertWingKey":
            if selectedItem == "wingDoorKey" {
                removeItem("wingDoorKey"); flags.insert("r31_door_key_in"); hintSpot = nil
                SoundManager.shared.playBrassClick(); HapticsManager.shared.heavyMechanism()
                say("Inserted Bridge Wing Brass Key into the teak watertight mortise cylinder! Tap again to throw the dog lever & escape.", "翼桥水密门黄铜钥匙已插进柚木锁芯！再点一次转动开锁！", ok: true)
            } else {
                SoundManager.shared.playErrorThud(); HapticsManager.shared.lockedError()
                say("Teak watertight bridge wing door is dogged shut. Pick Bridge Wing Brass Key from your toolbox first.", "柚木翼桥水密门锁死了，请先点右侧工具箱拿起「翼桥水密门黄铜钥匙」。")
            }
        case "r31_turnWingKey":
            performPropTurn(propID: "r31_dkey_in") {
                self.flags.insert("r31_door_open"); self.hintSpot = nil
                self.say("Dogging lever released! Watertight bridge wing door swings wide onto the crisp North Atlantic air — Room 31 escaped!", "水密压紧柄松脱！推开柚木门步入清冽的北大西洋翼桥甲板——第 31 室逃脱成功！", ok: true)
                self.markRoomEscaped()
            }

        // === ROOM 32: The Art-Deco Broadcast Booth ===
        case "r32_readSpliceGuide":
            SoundManager.shared.playBrassClick()
            overlay = .note(
                titleEN: "45° Brass Guillotine Splicing Guide", titleZH: "45° 黄铜磁带剪接导轨铭牌",
                subEN: "STUDIO 32 · HEAD-IN vs TAIL-OUT TAPE", subZH: "32 号播控室 · 磁带正卷与倒卷规范",
                bodyEN: "Etched beside the mahogany splicing block:\n\n• PLAYBACK TRAVEL:  HEAD-IN ► (Left → Right across playback head)\n• ARCHIVE STORAGE:  TAIL-OUT ◄ strips are wound BACKWARDS — flip end-for-end to HEAD-IN ► BEFORE bonding with aluminum splicing foil!\n\nAlways splice at the 45° diagonal groove so cue bursts read forward cleanly.",
                bodyZH: "桃花心木剪带槽旁的黄铜技术规范：\n\n• 放音走带方向：HEAD-IN ►（自左向右经过放音磁头）\n• 归档保存惯例：标有 ◄ TAIL-OUT 的断带为「倒卷」存储——必须先首尾翻转至正卷 HEAD-IN ►，再用铝箔接驳条沿 45° 斜缝粘接！\n\n正确翻转后再放音即可在示波器上读出真实载波频率。"
            )
        case "r32_takeFoil":
            flags.insert("r32_foil_taken"); hintSpot = nil; addItem("splicingFoil")
        case "r32_takeTornTape":
            flags.insert("r32_tape_taken"); hintSpot = nil; addItem("tornTape")
        case "r32_combineTape":
            if flags.contains("r32_tape_spliced") {
                say("Reversed & Spliced Master Tape is already bonded cleanly!", "翻转接驳后的母带已经粘接完成了！")
            } else if !r32TapeFlipped {
                SoundManager.shared.playErrorThud(); HapticsManager.shared.lockedError()
                say("Stop! Red arrow still reads '◄ TAIL-OUT REEL' (backwards)! Flip the acetate tape strip end-for-end to HEAD-IN ► before bonding with foil.", "慢着！红箭头仍显示「◄ TAIL-OUT 倒卷」！请先将醋酸磁带首尾翻转成正卷 HEAD-IN ►，再贴铝箔接驳！")
            } else if (selectedItem == "splicingFoil" || selectedItem == "tornTape") && inv.contains("splicingFoil") && inv.contains("tornTape") {
                removeItem("splicingFoil"); removeItem("tornTape")
                flags.insert("r32_tape_spliced")
                if !inv.contains("splicedTape") { inv.append("splicedTape") }
                overlay = nil; hintSpot = nil
                SoundManager.shared.playCraft(); HapticsManager.shared.unlockSuccess()
                say("Bonded the flipped HEAD-IN ► master tape cleanly across the 45° diagonal splice! Reversed & Spliced Master Tape added to toolbox.", "已将正卷 HEAD-IN ► 母带沿 45° 斜口用铝箔精准粘接！「翻转接驳后的母带」已入工具箱。", ok: true)
            } else {
                SoundManager.shared.playErrorThud(); HapticsManager.shared.lockedError()
                say("Pick Aluminum Splicing Foil from your right toolbox first, then tap the flipped tape to bond it!", "请先点右侧工具箱选中「铝箔磁带接驳条」，再点击翻转后的磁带完成粘接！")
            }
        case "r32_threadTape":
            if selectedItem == "splicedTape" {
                removeItem("splicedTape"); flags.insert("r32_tape_in"); hintSpot = nil
                SoundManager.shared.playBrassClick(); HapticsManager.shared.heavyMechanism()
                say("Threaded Reversed & Spliced Master Tape across the chrome magnetic heads & pinch roller! Tap again to engage PLAY.", "接驳母带已穿妥在镀铬磁头与压带轮间！再点一次按下 PLAY 键观测示波器。", ok: true)
            } else if selectedItem == "tornTape" || selectedItem == "splicingFoil" {
                SoundManager.shared.playErrorThud(); HapticsManager.shared.lockedError()
                say("Acetate tape is still snapped! Inspect it in toolbox, flip to HEAD-IN, and splice with Aluminum Foil first.", "磁带还是断的！请先在工具箱放大检查、翻转正卷并用铝箔接驳条粘好。")
            } else {
                SoundManager.shared.playErrorThud(); HapticsManager.shared.lockedError()
                say("Dual-reel transport is empty — pick Reversed & Spliced Master Tape from your toolbox first!", "双盘磁带机目前空着——请先点右侧工具箱拿起「翻转接驳后的母带」！")
            }
        case "r32_playTape":
            performPropTurn(propID: "r32_tape_in") {
                self.flags.insert("r32_tape_played"); self.hintSpot = nil
                SoundManager.shared.playGramophoneMelody(); HapticsManager.shared.unlockSuccess()
                self.say("Master reel spins smoothly! Green phosphor oscilloscope locks clean broadcast carrier: f_RF = 985 kHz!", "母带平稳走带放音！绿光示波器稳稳锁定真实电台载波：f_RF = 985 kHz！", ok: true)
                self.overlay = .note(
                    titleEN: "Reel-Deck Oscilloscope Readout", titleZH: "双盘录音机示波器读数",
                    subEN: "STUDIO 32 · HEAD-IN CARRIER LOCKED", subZH: "32 号播控室 · 正卷载波锁定",
                    bodyEN: "Forward HEAD-IN ► playback restores the clean cue tone bursts:\n\n• Authentic AM Broadcast Carrier (f_RF):  985 kHz\n\nCross-reference the vacuum-tube rack's quartz IF crystal and superheterodyne equations to zero-beat the console.",
                    bodyZH: "正卷 HEAD-IN ► 放音还原出清晰无失真的导频脉冲：\n\n• 真实调幅广播载波频率（f_RF）：985 kHz\n\n请前往电子管机架读取中频晶振与超外差公式，在播控台调谐三组电容。"
                )
            }
        case "r32_readOscilloscope":
            SoundManager.shared.playBrassClick()
            overlay = .note(
                titleEN: "Reel-Deck Oscilloscope Readout", titleZH: "双盘录音机示波器读数",
                subEN: "STUDIO 32 · HEAD-IN CARRIER LOCKED", subZH: "32 号播控室 · 正卷载波锁定",
                bodyEN: "Forward HEAD-IN ► playback restores the clean cue tone bursts:\n\n• Authentic AM Broadcast Carrier (f_RF):  985 kHz\n\nCross-reference the vacuum-tube rack's quartz IF crystal and superheterodyne equations to zero-beat the console.",
                bodyZH: "正卷 HEAD-IN ► 放音还原出清晰无失真的导频脉冲：\n\n• 真实调幅广播载波频率（f_RF）：985 kHz\n\n请前往电子管机架读取中频晶振与超外差公式，在播控台调谐三组电容。"
            )
        case "r32_readTubes":
            SoundManager.shared.playBrassClick()
            overlay = .note(
                titleEN: "Vacuum-Tube Rack & FCC Superhet Schematic", titleZH: "电子管机架与超外差接收机铭牌",
                subEN: "STUDIO 32 · HIGH-SIDE INJECTION", subZH: "32 号播控室 · 高端本振注入",
                bodyEN: "Mounted beside the glowing orange vacuum filaments:\n\n• Quartz Intermediate Frequency Crystal:  f_IF = 455 kHz\n• Local Oscillator (High-Side Injection):  f_LO = f_RF + f_IF\n• Image Rejection Notch:  f_IMG = f_LO + f_IF\n\nZero-beat all three tuning capacitors on the Art-Deco console to extinguish ON-AIR.",
                bodyZH: "橙红灯丝电子管旁铆接的 FCC 超外差技术铭牌：\n\n• 石英中频晶振频率：f_IF = 455 kHz\n• 高端注入本振频率：f_LO = f_RF + f_IF\n• 镜像抑制陷波频率：f_IMG = f_LO + f_IF\n\n在右侧装饰艺术播控台精准调谐三组频率即可熄灭 ON-AIR 联锁红灯。"
            )
        case "r32_openConsole":
            SoundManager.shared.playBrassClick(); overlay = .r32SuperhetConsole
        case "r32_takePlug":
            flags.insert("r32_plug_taken"); hintSpot = nil; addItem("interlockPlug")
        case "r32_insertPlug":
            if selectedItem == "interlockPlug" {
                removeItem("interlockPlug"); flags.insert("r32_plug_in"); hintSpot = nil
                SoundManager.shared.playBrassClick(); HapticsManager.shared.heavyMechanism()
                say("Seated Bakelite ON-AIR Interlock Plug into the recessed brass booth jack! Tap again to twist 90° clockwise & release solenoid.", "胶木联锁安全插头已插入黄铜门锁插座！再点一次顺时针旋 90° 解除电磁门锁。", ok: true)
            } else {
                SoundManager.shared.playErrorThud(); HapticsManager.shared.lockedError()
                say("Soundproof acoustic booth door is solenoid-locked. Pick Bakelite ON-AIR Interlock Plug from your toolbox first!", "隔音播控室大门处于电磁闭锁状态，请先点右侧工具箱拿起「胶木联锁安全插头」！")
            }
        case "r32_twistPlug":
            performPropTurn(propID: "r32_plug_in") {
                self.flags.insert("r32_door_open"); self.hintSpot = nil
                self.say("Electromagnetic seal released with a crisp click! Heavy acoustic door swings open into the 1938 radio corridor — Room 32 escaped!", "电磁密封咔哒释放！厚重隔音门敞开通往 1938 年广播大楼走廊——第 32 室逃脱成功！", ok: true)
                self.markRoomEscaped()
            }

        // === ROOM 33: The Subterranean Signal Box ===
        case "r33_readTimetable":
            SoundManager.shared.playBrassClick()
            overlay = .note(
                titleEN: "Central Junction Enamel Dispatch Timetable", titleZH: "中央枢纽搪瓷地铁发车时刻表",
                subEN: "TOWER 33 · TRIPLE-LINE HEADWAY RULE", subZH: "33 号信号塔 · 三线共发维保规范",
                bodyEN: "All three subway lines depart Central Junction together at 06:00:\n\n• Red Line:    every 14 min\n• Blue Line:   every 21 min\n• Amber Line:  every 18 min\n\nStamped Brass Rule above Relay Flip-Clock:\n'MAINTENANCE LOCKOUT PERMITTED 15 MIN AFTER FIRST TRIPLE-LINE CONVERGENCE'",
                bodyZH: "三条地铁干线于每日 06:00 同时自中央枢纽始发：\n\n• 红线（Red Line）：每 14 分钟一班\n• 蓝线（Blue Line）：每 21 分钟一班\n• 琥珀线（Amber Line）：每 18 分钟一班\n\n继电器柜翻页钟上方黄铜规定：\n「须待三线首次再度同时交汇后，顺延 15 分钟方可进入维保闭锁。」"
            )
        case "r33_takeGrip":
            flags.insert("r33_grip_taken"); hintSpot = nil; addItem("deadmanGrip")
        case "r33_openRelayKeypad":
            keypadInput = ""; keypadError = false; SoundManager.shared.playBrassClick()
            overlay = .keypad(
                id: "r33_relay", targetCode: "0821", digits: 4,
                titleEN: "Relay Cabinet Flip-Clock Lock", titleZH: "继电器柜翻页钟时间锁",
                subEN: "Enter HHMM maintenance lockout time (15 min after first triple-line convergence from 06:00).",
                subZH: "输入四位时间 HHMM（06:00 后三线首次同时交汇再顺延 15 分钟）。",
                labels: ["H", "H", "M", "M"]
            )
        case "r33_readFaultDiagram":
            SoundManager.shared.playBrassClick()
            overlay = .note(
                titleEN: "600V Third-Rail Fault Diagram", titleZH: "600V 第三轨短路故障图",
                subEN: "TOWER 33 · LIVE HIGH-VOLTAGE HAZARDS", subZH: "33 号信号塔 · 高压带电短路警报",
                bodyEN: "Pinned inside the unlatched relay cabinet — energized 600V third-rail short-circuits detected on:\n\n• Crossover C1  (ACTIVE SHORT — AVOID!)\n• Rail N4  (ACTIVE SHORT — AVOID!)\n\nCross-reference these faulted rails with the red occupancy bulbs on the wall mimic board to route Portal IN → Exit Siding OUT.",
                bodyZH: "打开继电器柜后露出的 600V 第三轨高压故障图：\n\n• 渡线 C1（带电短路——严禁通行！）\n• 北轨 N4（带电短路——严禁通行！）\n\n请结合墙壁模拟屏上的红色占线灯，规划一条从入口 IN 至应急侧线 OUT 的安全通路。"
            )
        case "r33_openMimicBoard":
            SoundManager.shared.playBrassClick(); overlay = .r33MimicBoard
        case "r33_openLeverFrame":
            SoundManager.shared.playBrassClick(); overlay = .r33LeverFrame
        case "r33_takeShank":
            flags.insert("r33_shank_taken"); hintSpot = nil; addItem("deadmanShank")
        case "r33_combineDeadman":
            if flags.contains("r33_deadman_built") {
                say("Deadman Brake Master Key is already assembled!", "司机制动总钥匙已经组装好了！")
            } else if (selectedItem == "deadmanGrip" || selectedItem == "deadmanShank") && inv.contains("deadmanGrip") && inv.contains("deadmanShank") {
                removeItem("deadmanGrip"); removeItem("deadmanShank")
                flags.insert("r33_deadman_built")
                if !inv.contains("deadmanBrakeKey") { inv.append("deadmanBrakeKey") }
                overlay = nil; hintSpot = nil
                SoundManager.shared.playCraft(); HapticsManager.shared.unlockSuccess()
                say("Twist-locked the Bakelite Deadman T-Grip onto the Steel Key Shank collar! Deadman Brake Master Key added to toolbox.", "胶木司机制动 T 形握柄与精钢钥匙杆弹簧套筒旋紧咬合！「司机制动总钥匙」已入工具箱。", ok: true)
            } else {
                SoundManager.shared.playErrorThud(); HapticsManager.shared.lockedError()
                say("Pick Bakelite Deadman T-Grip from your right toolbox first, then tap the Steel Key Shank above!", "请先点右侧工具箱选中「胶木司机制动T形握柄」，再点击上方精钢钥匙杆装配！")
            }
        case "r33_insertDeadmanKey":
            if selectedItem == "deadmanBrakeKey" {
                removeItem("deadmanBrakeKey"); flags.insert("r33_door_key_in"); hintSpot = nil
                SoundManager.shared.playBrassClick(); HapticsManager.shared.heavyMechanism()
                say("Inserted Deadman Brake Master Key into the spring-loaded steel door cylinder! Tap again to depress plunger & turn clockwise.", "司机制动总钥匙已插进弹簧锁芯！再点一次下压并顺时针转动开门。", ok: true)
            } else if selectedItem == "deadmanShank" || selectedItem == "deadmanGrip" {
                SoundManager.shared.playErrorThud(); HapticsManager.shared.lockedError()
                say("Spring-loaded door cylinder requires full T-grip torque! Combine Key Shank + Bakelite T-Grip in your toolbox first.", "弹簧锁芯需要完整 T 形握柄力矩！请先在工具箱将钥匙杆与「胶木 T 形握柄」装配。")
            } else {
                SoundManager.shared.playErrorThud(); HapticsManager.shared.lockedError()
                say("Riveted steel signal-tower door is bolted tight. Pick Deadman Brake Master Key from your toolbox first!", "铆接钢门紧锁着，请先点右侧工具箱拿起「司机制动总钥匙」！")
            }
        case "r33_turnDeadmanKey":
            performPropTurn(propID: "r33_dkey_in") {
                self.flags.insert("r33_door_open"); self.hintSpot = nil
                self.say("Depressed deadman plunger and turned bolt free! Glazed-tile subway platform opens ahead — Room 33 escaped!", "下压制动锁栓顺时针旋转开锁！推开钢门步入明亮的釉面砖地铁站台——第 33 室逃脱成功！", ok: true)
                self.markRoomEscaped()
            }

        // === ROOM 34: The Hydro Turbine Hall ===
        case "r34_readFlowchart":
            SoundManager.shared.playBrassClick()
            overlay = .note(
                titleEN: "Bronze Hydraulic Balancing Plaque", titleZH: "青铜水力守恒平衡铭牌",
                subEN: "GALLERY 34 · THREE-PENSTOCK SYSTEM", subZH: "34 号水轮机长廊 · 三联压力钢管方程",
                bodyEN: "Cast in bronze on Francis Turbine #3 pedestal:\n\n1. Total Tailrace Capacity:   P1 + P2 + P3 = 110 m³/s\n2. Cavitation Balance:        P1 − P2 = 15 m³/s\n3. Surge Bypass Limit:        P2 + 2·P3 = 100 m³/s\n\nDial intake handwheels P1, P2, P3 (5 m³/s steps) to spin up the turbine and energize the switchgear gallery.",
                bodyZH: "混流式 3 号水轮机基座上的青铜水力学铭牌：\n\n1. 尾水总流量上限：P1 + P2 + P3 = 110 m³/s\n2. 空蚀压差平衡：  P1 − P2 = 15 m³/s\n3. 调压井旁通约束：P2 + 2·P3 = 100 m³/s\n\n按每格 5 m³/s 调准 P1、P2、P3 进水手轮即可启动水轮机并恢复全场供电。"
            )
        case "r34_openPenstocks":
            SoundManager.shared.playBrassClick(); overlay = .r34PenstockValves
        case "r34_takeFuse":
            flags.insert("r34_fuse_taken"); hintSpot = nil; addItem("busFuse")
        case "r34_tapDarkSynchro":
            SoundManager.shared.playErrorThud(); HapticsManager.shared.lockedError()
            say("Synchroscope bus is dead under dam blackout! Solve the three-penstock flow system to spin up Francis Turbine #3 first.", "水电站处于断电状态，同步表毫无反应！请先配平三联引水压力钢管启动 3 号水轮机。")
        case "r34_openSynchro":
            SoundManager.shared.playBrassClick(); overlay = .r34Synchroscope
        case "r34_takeBreakerHandle":
            flags.insert("r34_handle_taken"); hintSpot = nil; addItem("breakerHandle")
        case "r34_combineBreaker":
            if flags.contains("r34_breaker_built") {
                say("Fused High-Voltage Breaker Arm is already assembled!", "装入熔丝的高压断路器拉杆已经组装好了！")
            } else if (selectedItem == "busFuse" || selectedItem == "breakerHandle") && inv.contains("busFuse") && inv.contains("breakerHandle") {
                removeItem("busFuse"); removeItem("breakerHandle")
                flags.insert("r34_breaker_built")
                if !inv.contains("fusedBreakerArm") { inv.append("fusedBreakerArm") }
                overlay = nil; hintSpot = nil
                SoundManager.shared.playCraft(); HapticsManager.shared.unlockSuccess()
                say("Snapped Heavy Copper Bus Fuse firmly into the insulated breaker jaws! Fused High-Voltage Breaker Arm added to toolbox.", "重型紫铜母线熔断器咔哒卡紧在绝缘断路器钳口内！「装入熔丝的高压断路器拉杆」已入工具箱。", ok: true)
            } else {
                SoundManager.shared.playErrorThud(); HapticsManager.shared.lockedError()
                say("Pick Heavy Copper Bus Fuse from your right toolbox first, then tap the Insulated Breaker Lever above!", "请先点右侧工具箱选中「重型紫铜母线熔断器」，再点击上方绝缘操作柄装入！")
            }
        case "r34_seatBreaker":
            if selectedItem == "fusedBreakerArm" {
                removeItem("fusedBreakerArm"); flags.insert("r34_breaker_in"); hintSpot = nil
                SoundManager.shared.playGearMesh(); HapticsManager.shared.heavyMechanism()
                say("Seated Fused High-Voltage Breaker Arm into the slate oil-breaker jaws! Tap again to throw lever UP into SYNCH-CLOSED.", "装入熔丝的高压断路器拉杆已扣入石板刀闸下口！再点一次向上推合至并网合闸位。", ok: true)
            } else if selectedItem == "breakerHandle" || selectedItem == "busFuse" {
                SoundManager.shared.playErrorThud(); HapticsManager.shared.lockedError()
                say("Unfused breaker handle cannot close a live 60 Hz tie! Combine Insulated Breaker Lever + Copper Bus Fuse in your toolbox first.", "未装熔断器的刀闸无法承载并网电流！请先在工具箱装配「紫铜母线熔断器」。")
            } else {
                SoundManager.shared.playErrorThud(); HapticsManager.shared.lockedError()
                say("Slate high-voltage oil-breaker jaws stand empty. Pick Fused High-Voltage Breaker Arm from your toolbox first!", "石板高压油断路器刀闸空着，请先点右侧工具箱拿起「装入熔丝的高压断路器拉杆」！")
            }
        case "r34_closeBreaker":
            performPropTurn(propID: "r34_arm_in") {
                self.flags.insert("r34_grid_tied"); self.hintSpot = nil
                SoundManager.shared.playUnlockChime(); HapticsManager.shared.unlockSuccess()
                self.say("SYNCH-CLOSED at 0°! Generator #3 locks cleanly onto the 60 Hz grid — electromagnetic lock on the steel gallery door released!", "0° 相位精准并网合闸！3 号机组平稳接入 60 Hz 电网——溢洪道钢门电磁锁已解除！", ok: true)
            }
        case "r34_readGridSynced":
            SoundManager.shared.playBrassClick()
            say("High-voltage oil breaker is SYNCH-CLOSED on the 60 Hz bus! Proceed to the unbolted steel spillway gallery door.", "高压油断路器已稳定并网合闸！快前往右侧解锁的溢洪道钢门撤离。", ok: true)
        case "r34_tapLockedDoor":
            SoundManager.shared.playErrorThud(); HapticsManager.shared.lockedError()
            say("Steel spillway gallery door is held by an electromagnetic bus interlock! Synchronize Generator #3 and close the oil breaker first.", "溢洪道钢门受母线电磁联锁锁定！请先完成 3 号水轮机并网合闸。")
        case "r34_openGalleryDoor":
            flags.insert("r34_door_open"); hintSpot = nil
            SoundManager.shared.playGearMesh()
            say("Heavy concrete-dam steel door swings wide onto the sunlit 1941 spillway gallery — Room 34 escaped!", "厚重的水电站钢门隆隆敞开，阳光照耀的 1941 年大坝溢洪道就在眼前——第 34 室逃脱成功！", ok: true)
            markRoomEscaped()

        // === ROOM 35: The Fresnel Lantern Crown ===
        case "r35_readFocalGauge":
            SoundManager.shared.playBrassClick()
            overlay = .note(
                titleEN: "Brass Fresnel Focal Gauge", titleZH: "一等菲涅尔透镜焦距黄铜铭牌",
                subEN: "CROWN 35 · THIN-LENS COLLIMATION", subZH: "35 号古灯塔 · 薄透镜光学公式",
                bodyEN: "Stamped onto the brass oil-bench inspection plate:\n\n• Primary Bullseye Focal Length (f):  12 cm\n• Fixed Argand Burner Distance (u):  20 cm\n• Thin-Lens Law:  1/u + 1/v = 1/f\n\nCompute exact Vernier mirror-rail distance (v) in cm, and check the 1889 Admiralty Almanac for crown flint glass critical angle.",
                bodyZH: "煤油维护台黄铜光学铭牌刻字：\n\n• 主牛眼透镜焦距（f）：12 cm\n• 阿甘德灯头固定物距（u）：20 cm\n• 薄透镜公式：1/u + 1/v = 1/f\n\n推算反射镜游标导轨精确像距（v，单位 cm），并查阅 1889 年鉴获取冕牌玻璃全反射临界角。"
            )
        case "r35_takeWick":
            flags.insert("r35_wick_taken"); hintSpot = nil; addItem("wickCartridge")
        case "r35_openFlashList":
            SoundManager.shared.playBrassClick(); overlay = .r35FlashList
        case "r35_takeChimney":
            flags.insert("r35_chimney_taken"); hintSpot = nil; addItem("brassChimney")
        case "r35_combineArgand":
            if flags.contains("r35_argand_built") {
                say("Assembled Argand Burner is already built!", "阿甘德灯头已经组装好了！")
            } else if (selectedItem == "wickCartridge" || selectedItem == "brassChimney") && inv.contains("wickCartridge") && inv.contains("brassChimney") {
                removeItem("wickCartridge"); removeItem("brassChimney")
                flags.insert("r35_argand_built")
                if !inv.contains("argandBurner") { inv.append("argandBurner") }
                overlay = nil; hintSpot = nil
                SoundManager.shared.playCraft(); HapticsManager.shared.unlockSuccess()
                say("Locked the Kerosene Cotton Wick Cartridge into the Fluted Brass Chimney bayonet! Assembled Argand Burner added to toolbox.", "煤油棉芯灯筒严密卡入棱纹黄铜灯罩卡口！「组装阿甘德灯头」已入工具箱。", ok: true)
            } else {
                SoundManager.shared.playErrorThud(); HapticsManager.shared.lockedError()
                say("Pick Kerosene Cotton Wick Cartridge from your right toolbox first, then tap the Brass Chimney above!", "请先点右侧工具箱选中「煤油棉芯灯筒」，再点击上方棱纹黄铜灯罩筒组装！")
            }
        case "r35_seatBurner":
            if selectedItem == "argandBurner" {
                removeItem("argandBurner"); flags.insert("r35_burner_in"); hintSpot = nil
                SoundManager.shared.playSteamHiss(); HapticsManager.shared.heavyMechanism()
                say("Seated & ignited the Assembled Argand Burner in the central Fresnel cradle! Now dial Vernier rail distance & catadioptric prism tilt.", "阿甘德灯头已坐稳并点亮在菲涅尔透镜中央座架！现在调准游标焦距与折反射棱镜倾角。", ok: true)
                overlay = .r35FresnelOptics
            } else if selectedItem == "wickCartridge" || selectedItem == "brassChimney" {
                SoundManager.shared.playErrorThud(); HapticsManager.shared.lockedError()
                say("Incomplete oil burner! Combine Brass Chimney + Cotton Wick Cartridge in your toolbox first.", "灯头尚未装配完整！请先在工具箱将「棱纹黄铜灯罩筒」与「煤油棉芯灯筒」组合。")
            } else {
                SoundManager.shared.playBrassClick(); overlay = .r35FresnelOptics
            }
        case "r35_openFresnel":
            SoundManager.shared.playBrassClick(); overlay = .r35FresnelOptics
        case "r35_readCompassFlashes":
            SoundManager.shared.playBrassClick()
            overlay = .note(
                titleEN: "Collimated Fresnel Compass Flash Patterns", titleZH: "菲涅尔金光四方位闪光周期观测",
                subEN: "CROWN 35 · TIMED AGAINST 1s PENDULUM", subZH: "35 号古灯塔 · 对照 1 秒摆钟计时",
                bodyEN: "The golden Fresnel beam sweeps cleanly across the four compass glass mullions:\n\n• N (North):  3 s light / 2 s dark\n• E (East):   1 s light / 4 s dark\n• S (South):  2 s light / 1 s dark\n• W (West):   4 s light / 3 s dark\n\nClassify Fl / Oc / Iso & total period against the 1889 Trinity House Light List.",
                bodyZH: "准直金光扫过灯笼室四个方位玻璃窗格，对照 1 秒摆钟测得明暗时长：\n\n• N（北）：亮 3 秒 / 暗 2 秒\n• E（东）：亮 1 秒 / 暗 4 秒\n• S（南）：亮 2 秒 / 暗 1 秒\n• W（西）：亮 4 秒 / 暗 3 秒\n\n结合年鉴中的 1889 英国灯塔局灯质表（Fl 闪光 / Oc 明暗 / Iso 等明暗）破译四位码。"
            )
        case "r35_openClockworkLock":
            keypadInput = ""; keypadError = false; SoundManager.shared.playBrassClick()
            overlay = .keypad(
                id: "r35_clockwork", targetCode: "7492", digits: 4,
                titleEN: "Clockwork Weight-Box Lock", titleZH: "钟表重锤箱四方位密码锁",
                subEN: "Decode the N · E · S · W Fresnel flash patterns via the 1889 Trinity House Light List.",
                subZH: "按 N · E · S · W 方位顺序，将菲涅尔透镜闪光周期对照灯质表译成四位数字。",
                labels: ["N", "E", "S", "W"]
            )
        case "r35_takeSpoke":
            flags.insert("r35_spoke_taken"); hintSpot = nil; addItem("doggingSpoke")
        case "r35_insertSpoke":
            if selectedItem == "doggingSpoke" {
                removeItem("doggingSpoke"); flags.insert("r35_spoke_in"); hintSpot = nil
                SoundManager.shared.playGearMesh(); HapticsManager.shared.heavyMechanism()
                say("Inserted Cast-Iron Storm-Hatch Spoke into the bronze wheel boss! Tap again to spin counterclockwise & lift the hatch.", "铸铁风暴舱盖扳手杆已插进青铜手轮轴孔！再点一次逆时针旋转掀开舱盖。", ok: true)
            } else {
                SoundManager.shared.playErrorThud(); HapticsManager.shared.lockedError()
                say("Rusted bronze storm-hatch dogs will not budge bare-handed! Pick Cast-Iron Storm-Hatch Spoke from your toolbox first.", "锈死的青铜风暴舱盖手轮徒手根本转不动！请先点右侧工具箱拿起「铸铁风暴舱盖扳手杆」。")
            }
        case "r35_spinHatchWheel":
            performPropTurn(propID: "r35_spoke_in") {
                self.flags.insert("r35_hatch_open"); self.hintSpot = nil
                self.say("Six perimeter dogs retracted! Bronze floor hatch lifts open onto the stone lighthouse spiral stair — Room 35 escaped!", "六道周向压紧锁爪全部收回！青铜地板舱盖掀开露出石砌螺旋灯塔阶梯——第 35 室逃脱成功！", ok: true)
                self.markRoomEscaped()
            }

        // === ROOM 36: The Warbird Hangar Cockpit ===
        case "r36_readCartTag":
            SoundManager.shared.playBrassClick()
            overlay = .note(
                titleEN: "1944 Hangar Crew Chief Maintenance Tag", titleZH: "1944 机库机务长检修工单",
                subEN: "HANGAR 36 · RECON AIRFRAME CHECK", subZH: "36 号机库 · 双发侦察机整备记录",
                bodyEN: "Greasy manila inspection tag clipped to the mechanic's rolling cart:\n\n• Spare Brass Magneto Key Blade left on cart tray.\n• Stamped Steel Ignition Bow stowed inside the cockpit fuel-panel map flap (locked until wing tanks equalize).\n• Canopy pneumatic accumulator requires full radial engine run-up before release.",
                bodyZH: "挂在机械师工具车上的油渍检修工单：\n\n• 备用「黄铜磁电机钥匙齿杆」留在推车托盘上。\n• 「冲压钢点火钥匙柄」锁在座舱油路板航图暗格内（四翼油箱配平后自动弹出）。\n• 滑动座舱盖气动解锁需待双发磁电机按规程点火增压。"
            )
        case "r36_takeBlade":
            flags.insert("r36_blade_taken"); hintSpot = nil; addItem("magnetoBlade")
        case "r36_openFuel":
            SoundManager.shared.playBrassClick(); overlay = .r36FuelCrossfeed
        case "r36_takeBow":
            flags.insert("r36_bow_taken"); hintSpot = nil; addItem("magnetoBow")
        case "r36_readKneeboard":
            SoundManager.shared.playBrassClick()
            overlay = .note(
                titleEN: "Pilot's Recon Vector Dispatch & Checklist", titleZH: "飞行员高空风三角电文与点火清单",
                subEN: "HANGAR 36 · 20,000 FT NAVIGATION & RUN-UP", subZH: "36 号机库 · 20,000 英尺领航与磁电机检查",
                bodyEN: "RECON VECTOR DISPATCH:\n• Desired True Course (TC):  090° (Due East)\n• True Airspeed (TAS):       120 kt\n• Wind:  From 360° (North) at 60 kt\n• Sectional Variation (VAR): 12° E  (East is Least)\n• Crab angle:  sin(WCA) = Wind / TAS\n\nRIVETED MAGNETO RUN-UP PLACARD:\n  PRIME BOTH → CHECK L → CHECK R → RESTORE BOTH → ENGAGE START",
                bodyZH: "高空侦察航线领航电文：\n• 目标真航迹（TC）：090°（正东）\n• 真空速（TAS）：120 节\n• 高空风：来自 360°（正北），风速 60 节\n• 航图磁差（VAR）：12° E（东偏减）\n• 偏流修正角：sin(WCA) = 风速 / 真空速\n\n座舱磁电机试车铆接规程：\n  双磁预热 BOTH → 单检 L → 单检 R → 恢复 BOTH → 点火 START"
            )
        case "r36_combineMagneto":
            if flags.contains("r36_mag_forged") {
                say("Aircraft Magneto Ignition Key is already assembled!", "航空磁电机点火钥匙已经铆接完成了！")
            } else if (selectedItem == "magnetoBow" || selectedItem == "magnetoBlade") && inv.contains("magnetoBow") && inv.contains("magnetoBlade") {
                removeItem("magnetoBow"); removeItem("magnetoBlade")
                flags.insert("r36_mag_forged")
                if !inv.contains("magnetoKey") { inv.append("magnetoKey") }
                overlay = nil; hintSpot = nil
                SoundManager.shared.playCraft(); HapticsManager.shared.unlockSuccess()
                say("Press-pinned the Stamped Steel Ignition Bow onto the Brass Key Blade! Aircraft Magneto Ignition Key added to toolbox.", "冲压钢点火钥匙柄与黄铜齿杆铆接牢固！「航空磁电机点火钥匙」已入工具箱。", ok: true)
            } else {
                SoundManager.shared.playErrorThud(); HapticsManager.shared.lockedError()
                say("Pick Stamped Steel Ignition Bow from your right toolbox first, then tap the Magneto Blade above!", "请先点右侧工具箱选中「冲压钢点火钥匙柄」，再点击上方齿杆铆接！")
            }
        case "r36_tapDarkDash":
            SoundManager.shared.playErrorThud(); HapticsManager.shared.lockedError()
            say("Cockpit avionics bus is locked out by crimson WING IMBALANCE alarm! Balance all four wing tanks on the fuel crossfeed panel first.", "机翼失衡红灯切断了驾驶舱航电供电！请先在燃油交输阀板配平四个机翼油箱。")
        case "r36_tapDash":
            if !flags.contains("r36_magkey_in") && selectedItem == "magnetoKey" {
                removeItem("magnetoKey"); flags.insert("r36_magkey_in"); hintSpot = nil
                SoundManager.shared.playBrassClick(); HapticsManager.shared.heavyMechanism()
                say("Seated Aircraft Magneto Ignition Key at OFF! Dial the Directional Gyro to Magnetic Heading & run the magneto start sequence.", "航空磁电机点火钥匙已插进 OFF 位！调准陀螺磁航向并按清单启动双发磁电机。", ok: true)
                overlay = .r36CockpitDash
            } else if !flags.contains("r36_magkey_in") && (selectedItem == "magnetoBlade" || selectedItem == "magnetoBow") {
                SoundManager.shared.playErrorThud(); HapticsManager.shared.lockedError()
                say("Unpinned ignition key! Combine Brass Magneto Blade + Stamped Steel Bow in your toolbox first.", "点火钥匙还没铆接！请先在工具箱把齿杆与「冲压钢点火钥匙柄」拼装。")
            } else {
                SoundManager.shared.playBrassClick(); overlay = .r36CockpitDash
            }
        case "r36_tapLockedCanopy":
            SoundManager.shared.playErrorThud(); HapticsManager.shared.lockedError()
            say("Pneumatic canopy locks hold zero pressure! Complete the Directional Gyro heading & magneto run-up on the instrument dash first.", "座舱盖气动锁毫无气压！请先在仪表台调准磁航向并完成双发磁电机试车启动。")
        case "r36_pullCanopyHandle":
            flags.insert("r36_canopy_unlatched"); hintSpot = nil
            SoundManager.shared.playSteamHiss(); HapticsManager.shared.heavyMechanism()
            say("Pulled the red pneumatic emergency canopy release handle! Tap again to roll the greenhouse canopy fully aft.", "拉下红色紧急气动解锁手柄，高压气缸嗤声释锁！再点一次将座舱盖向后滑开。", ok: true)
        case "r36_slideCanopy":
            flags.insert("r36_canopy_open"); hintSpot = nil
            SoundManager.shared.playGearMesh()
            say("Greenhouse canopy glides aft along aluminum rails into the sunlit 1944 aviation hangar — Room 36 escaped!", "铝框温室座舱盖沿滑轨顺畅后滑，步入阳光倾泻的 1944 年复古机库——第 36 室逃脱成功！", ok: true)
            markRoomEscaped()

        // === ROOM 37: The Victorian Iron Foundry ===
        case "r37_openSmeltingChart":
            SoundManager.shared.playBrassClick(); overlay = .r37SmeltingChart
        case "r37_tapIngotsBeforeBlast":
            SoundManager.shared.playBrassClick()
            say("Cupola blast damper is still choked at 500°C! Study the 1892 Smelting Chart and raise the blast damper before selecting an ingot.", "化铁炉风门尚处于 500°C 低温闭锁！请先查看 1892 熔炼表并打开鼓风风门，再决定取哪根金属锭。")
            overlay = .r37SmeltingChart
        case "r37_takeCrucible":
            flags.insert("r37_crucible_taken"); hintSpot = nil; addItem("emptyCrucible")
        case "r37_takeCopperIngot":
            if !flags.contains("r37_damper_open") {
                SoundManager.shared.playErrorThud(); HapticsManager.shared.lockedError()
                say("Raise the blast-furnace damper first so you know the cupola's peak smelting temperature!", "请先开启鼓风炉风门，确认炉膛最高温度后再挑选待熔金属锭！")
            } else {
                flags.insert("r37_ingot_taken"); hintSpot = nil; addItem("copperIngot")
            }
        case "r37_pickIngot:A", "r37_pickIngotA":
            SoundManager.shared.playErrorThud(); HapticsManager.shared.lockedError()
            if !flags.contains("r37_damper_open") {
                say("Blast furnace is still choked at 500°C! Open the blast damper first to check the cupola's peak smelting window.", "鼓风炉目前仅 500°C！请先解开风门配重架确认炉膛上限温度再选锭。")
            } else {
                say("Ingot A (ρ = 7.30 g/cm³) melts far below 900°C — far too soft to turn a heavy warded iron blast-door bolt!", "A 号锭（密度 7.30 g/cm³）熔点远低于 900°C——铸出的钥匙质地过软，根本拧不动防爆铁门！")
            }
        case "r37_pickIngot:B", "r37_pickIngotB":
            SoundManager.shared.playErrorThud(); HapticsManager.shared.lockedError()
            if !flags.contains("r37_damper_open") {
                say("Blast furnace is still choked at 500°C! Open the blast damper first to check the cupola's peak smelting window.", "鼓风炉目前仅 500°C！请先解开风门配重架确认炉膛上限温度再选锭。")
            } else {
                say("Ingot B (ρ = 7.90 g/cm³) has too high a melting point — it stays solid rock even at the 1150°C cupola ceiling!", "B 号锭（密度 7.90 g/cm³）熔点远高于 1150°C 的化铁炉上限，根本无法在炉内熔化！")
            }
        case "r37_pickIngot:D", "r37_pickIngotD":
            SoundManager.shared.playErrorThud(); HapticsManager.shared.lockedError()
            if !flags.contains("r37_damper_open") {
                say("Blast furnace is still choked at 500°C! Open the blast damper first to check the cupola's peak smelting window.", "鼓风炉目前仅 500°C！请先解开风门配重架确认炉膛上限温度再选锭。")
            } else {
                say("Ingot D (ρ = 11.30 g/cm³) melts well under 900°C — a soft low-melt cast would shear inside the warded iron lock!", "D 号锭（密度 11.30 g/cm³）熔点远低于 900°C——太软的金属钥匙在防爆锁芯内一拧即断！")
            }
        case "r37_pickIngot:C", "r37_pickIngotC":
            if !flags.contains("r37_damper_open") {
                SoundManager.shared.playErrorThud(); HapticsManager.shared.lockedError()
                say("Blast furnace is still choked at 500°C! Open the blast damper first to verify the cupola's peak smelting ceiling.", "鼓风炉目前仅 500°C！请先开启鼓风风门确认炉膛最高温后再取金属锭。")
            } else if flags.contains("r37_ingot_taken") {
                say("You have already collected Ingot C (Copper)!", "你已经收好 C 号红铜锭了！")
            } else {
                flags.insert("r37_ingot_taken"); overlay = nil; hintSpot = nil; addItem("copperIngot")
            }
        case "r37_openDamper":
            SoundManager.shared.playBrassClick(); overlay = .r37DamperRack
        case "r37_combineCrucible":
            if flags.contains("r37_crucible_loaded") {
                say("Crucible is already loaded with Ingot C!", "石墨坩埚里已经装好 C 号红铜锭了！")
            } else if (selectedItem == "copperIngot" || selectedItem == "emptyCrucible") && inv.contains("copperIngot") && inv.contains("emptyCrucible") {
                removeItem("copperIngot"); removeItem("emptyCrucible")
                flags.insert("r37_crucible_loaded")
                if !inv.contains("loadedCrucible") { inv.append("loadedCrucible") }
                overlay = nil; hintSpot = nil
                SoundManager.shared.playCraft(); HapticsManager.shared.unlockSuccess()
                say("Seated Ingot C (Copper) cleanly inside the Graphite Crucible bowl! Crucible Loaded with Ingot C added to toolbox.", "C 号红铜锭稳稳放进石墨坩埚内腔！「装入C号锭的坩埚」已入工具箱。", ok: true)
            } else {
                SoundManager.shared.playErrorThud(); HapticsManager.shared.lockedError()
                say("Pick Ingot C (Copper) from your right toolbox first, then tap the Graphite Crucible above!", "请先点右侧工具箱选中「C号金属锭（红铜）」，再点击上方石墨坩埚装入！")
            }
        case "r37_tapColdHearth":
            SoundManager.shared.playErrorThud(); HapticsManager.shared.lockedError()
            say("Cupola furnace is banked low at 500°C! Rank the counterweight ingots by specific gravity on the Blast Damper first.", "化铁炉膛目前仅 500°C！请先在鼓风风门按阿基米德比重排定配重拉开风门。")
        case "r37_lowerCrucible":
            if selectedItem == "loadedCrucible" {
                removeItem("loadedCrucible"); flags.insert("r37_crucible_in"); hintSpot = nil
                SoundManager.shared.playSteamHiss(); HapticsManager.shared.heavyMechanism()
                say("Lowered the loaded graphite crucible deep into the 1150°C white-hot coals! Tap again to draw out molten copper.", "装满红铜锭的石墨坩埚已沉入 1150°C 炽白煤火！再点一次夹出熔融铜液。", ok: true)
            } else if selectedItem == "emptyCrucible" || selectedItem == "copperIngot" {
                SoundManager.shared.playErrorThud(); HapticsManager.shared.lockedError()
                say("Load Ingot C into the Graphite Crucible in your toolbox first before lowering it into the coals!", "请先在工具箱将「C号红铜锭」装进「火钳夹持的石墨坩埚」，再入炉熔炼！")
            } else {
                SoundManager.shared.playErrorThud(); HapticsManager.shared.lockedError()
                say("1150°C cupola hearth roars white-hot! Pick Crucible Loaded with Ingot C from your toolbox first.", "1150°C 炉火正旺！请先在工具箱选中「装入C号锭的坩埚」。")
            }
        case "r37_liftMolten":
            performPropTurn(propID: "r37_cruc_in") {
                self.flags.insert("r37_molten_taken"); self.hintSpot = nil
                SoundManager.shared.playSteamHiss(); SoundManager.shared.playUnlockChime(); HapticsManager.shared.unlockSuccess()
                self.addItem("moltenCrucible")
                self.say("Ingot C melted cleanly at 1085°C! Molten Copper Crucible collected — rush it to the green-sand key mold.", "C 号红铜在 1085°C 完美化作耀眼铜液！「满盛熔融铜液的坩埚」已入工具箱，快去浇注型砂模具。", ok: true)
            }
        case "r37_readHearthTemp":
            SoundManager.shared.playBrassClick()
            say("Cupola blast gauge holds steady at 1150°C — carry the Molten Copper Crucible to the green-sand casting flask!", "化铁炉温稳定在 1150°C——把熔融铜液带到型砂铸箱浇注成型！", ok: true)
        case "r37_readMoldPlacard":
            SoundManager.shared.playBrassClick()
            overlay = .note(
                titleEN: "Pattern-Maker's Green-Sand Mold Placard", titleZH: "制模师型砂铸箱硬度铭牌",
                subEN: "FOUNDRY 37 · KEY CASTING SPEC", subZH: "37 号铸铁工坊 · 钥匙铸造规范",
                bodyEN: "Nailed beside the two-part cope-and-drag sand flask:\n\n• 'WARDED BOLT TORQUE REQUIRES HARD METAL (MELTING POINT > 900°C)'\n• Cupola Blast Ceiling (Damper Open):  1150°C\n\nSelect only an ingot whose melting point fits strictly inside the foundry's smelting & hardness window.",
                bodyZH: "钉在上下双合型砂铸箱旁的制模师铜牌：\n\n• 「防爆门锁芯需高硬度金属，所选合金熔点必须 > 900°C」\n• 鼓风风门全开后化铁炉极限温度：1150°C\n\n请挑选唯一既能在此炉温熔化、又满足硬度门槛的金属锭进行铸造。"
            )
        case "r37_pourCopper":
            if selectedItem == "moltenCrucible" {
                removeItem("moltenCrucible"); flags.insert("r37_mold_poured"); hintSpot = nil
                SoundManager.shared.playSteamHiss(); HapticsManager.shared.heavyMechanism()
                say("Poised the glowing Molten Copper Crucible over the green-sand sprue gate! Tap again to pour, quench & split the flask.", "炽亮铜液坩埚已对准型砂浇口！再点一次完成浇注、淬火并开箱取钥匙。", ok: true)
            } else {
                SoundManager.shared.playErrorThud(); HapticsManager.shared.lockedError()
                say("Two-part green-sand key mold awaits molten hard metal (> 900°C). Pick Molten Copper Crucible from your toolbox first!", "型砂钥匙铸箱正待浇注！请先点右侧工具箱拿起「满盛熔融铜液的坩埚」。")
            }
        case "r37_quenchMold":
            performPropTurn(propID: "r37_pour_in") {
                self.flags.insert("r37_mold_open"); self.hintSpot = nil
                SoundManager.shared.playSteamHiss(); SoundManager.shared.playUnlockChime(); HapticsManager.shared.unlockSuccess()
                self.say("Quenched hiss rises from the sand! Split open the cope-and-drag flask — a gleaming Freshly Cast Copper Foundry Key rests inside!", "淬火白汽腾起，敲开上下砂箱——一把金红发亮的「新铸紫铜工坊钥匙」完美成型！", ok: true)
            }
        case "r37_takeCastKey":
            flags.insert("r37_key_taken"); hintSpot = nil; addItem("castCopperKey")
        case "r37_insertFoundryKey":
            if selectedItem == "castCopperKey" {
                removeItem("castCopperKey"); flags.insert("r37_door_key_in"); hintSpot = nil
                SoundManager.shared.playBrassClick(); HapticsManager.shared.heavyMechanism()
                say("Inserted Freshly Cast Copper Foundry Key into the heavy warded iron lockbox! Tap again to turn bolt & escape.", "新铸紫铜工坊钥匙已插进重型防爆铁锁孔！再点一次转动开门！", ok: true)
            } else {
                SoundManager.shared.playErrorThud(); HapticsManager.shared.lockedError()
                say("Riveted ironworks blast door is deadbolted. Pick Freshly Cast Copper Foundry Key from your toolbox first.", "铆接防爆大门死锁着，请先点右侧工具箱拿起「新铸紫铜工坊钥匙」。")
            }
        case "r37_turnFoundryKey":
            performPropTurn(propID: "r37_dkey_in") {
                self.flags.insert("r37_door_open"); self.hintSpot = nil
                self.say("Cast copper wards hold firm! Heavy iron blast door swings wide onto the 1892 cobbled foundry yard — Room 37 escaped!", "紫铜钥匙稳稳顶开重型锁舌！防爆铁门敞开通向 1892 年鹅卵石工坊庭院——第 37 室逃脱成功！", ok: true)
                self.markRoomEscaped()
            }

        // === ROOM 38: The Alpine Rack Switchhouse ===
        case "r38_readSnowPole":
            SoundManager.shared.playBrassClick()
            overlay = .note(
                titleEN: "Alpine Snow-Gauge Pole & Survey Benchmark", titleZH: "阿尔卑斯测雪标尺与花岗岩水准牌",
                subEN: "SWITCH 38 · GEODETIC ELEVATION SURVEY", subZH: "38 号扳道房 · 海拔高程差测算",
                bodyEN: "Observed through the frosted Jungfrau bay window:\n\n• Snow-Gauge Pole Top Cap:  2450.00 m ASL\n• Calibrated Length Exposed Above Snowpack:  1.85 m\n• Granite Sill Benchmark Plaque:\n  RAIL CROWN = 2446.50 m ASL\n  POLE BASE = RAIL CROWN − 0.50 m\n\nEnter exact snowpack depth STRICTLY ABOVE THE RAIL CROWN (in cm) on the snow-report box.",
                bodyZH: "透过少女峰雪景飘窗清晰可见红白测雪杆与水准铜牌：\n\n• 测雪杆顶端绝对海拔：2450.00 m ASL\n• 露出雪面以上标尺读数：1.85 m\n• 花岗岩窗台基准铭牌：\n  轨顶高程（RAIL CROWN）= 2446.50 m ASL\n  杆底高程（POLE BASE）= 轨顶 − 0.50 m\n\n在右侧报雪密码盒输入「严格位于轨顶以上」的积雪厚度（单位 cm）。"
            )
        case "r38_openSnowBox":
            keypadInput = ""; keypadError = false; SoundManager.shared.playBrassClick()
            overlay = .keypad(
                id: "r38_snowbox", targetCode: "165", digits: 3,
                titleEN: "Alpine Snow-Report Dial Box", titleZH: "山地铁路报雪厚度密码盒",
                subEN: "Enter exact snowpack depth strictly above the Rail Crown (in cm).",
                subZH: "输入严格位于轨顶高程（Rail Crown）以上的积雪厚度（cm）。",
                labels: ["c", "m", "↑"]
            )
        case "r38_takePinion16":
            flags.insert("r38_pinion_taken"); hintSpot = nil; addItem("pinion16")
        case "r38_takeCotterPin":
            flags.insert("r38_cotter_taken"); hintSpot = nil; addItem("cotterPin")
        case "r38_readLogbook":
            SoundManager.shared.playBrassClick()
            overlay = .note(
                titleEN: "1912 Swiss Cog-Railway Winter Logbook", titleZH: "1912 瑞士齿轨铁路冬季运务日志",
                subEN: "SWITCH 38 · TORQUE REDUCTION & CENTER SPACING", subZH: "38 号扳道房 · 冬季减速比与轴距表",
                bodyEN: "WINTER SNOWPACK TORQUE TABLE (Depth over Rail Crown):\n• < 100 cm   →  2 : 1\n• 100–149 cm →  3 : 1\n• 150–199 cm →  15 : 4  (3.75 : 1)\n• ≥ 200 cm   →  Track Closed\n\nTWO-STAGE COMPOUND GEARBOX SPEC:\n• Stage 1 Fixed Spacing:  Z1 + Z2 = 40 TEETH\n• Stage 2 Fixed Spacing:  Z3 + Z4 = 52 TEETH\n• Reduction Ratio:  (Z2 / Z1) × (Z4 / Z3)\n• Available Gears (use each at most once): 15T, 16T, 24T, 25T, 28T, 36T",
                bodyZH: "冬季轨面积雪减速比对照表：\n• < 100 cm   →  2 : 1\n• 100–149 cm →  3 : 1\n• 150–199 cm →  15 : 4（3.75 : 1）\n• ≥ 200 cm   →  封线停运\n\n两级复合齿轮箱铭牌规格：\n• 一级固定轴距：Z1 + Z2 = 40 齿\n• 二级固定轴距：Z3 + Z4 = 52 齿\n• 总减速比：(Z2 / Z1) × (Z4 / Z3)\n• 备选铜齿轮（各限用一次）：15T、16T、24T、25T、28T、36T"
            )
        case "r38_combinePinion":
            if flags.contains("r38_pinion_keyed") {
                say("Keyed 16-Tooth Brass Pinion is already assembled!", "装配键销的 16 齿齿轮已经组装好了！")
            } else if (selectedItem == "cotterPin" || selectedItem == "pinion16") && inv.contains("cotterPin") && inv.contains("pinion16") {
                removeItem("cotterPin"); removeItem("pinion16")
                flags.insert("r38_pinion_keyed")
                if !inv.contains("keyedPinion16") { inv.append("keyedPinion16") }
                overlay = nil; hintSpot = nil
                SoundManager.shared.playCraft(); HapticsManager.shared.unlockSuccess()
                say("Seated Bronze Shaft Cotter Pin cleanly through the 16T hub keyway! Keyed 16-Tooth Brass Pinion added to toolbox.", "青铜轴键开口销已稳妥打入 16 齿轮毂键槽！「装配键销的16齿齿轮」已入工具箱。", ok: true)
            } else {
                SoundManager.shared.playErrorThud(); HapticsManager.shared.lockedError()
                say("Pick Bronze Shaft Cotter Pin from your right toolbox first, then tap the 16-Tooth Pinion above!", "请先点右侧工具箱选中「青铜轴键开口销」，再点击上方 16 齿黄铜齿轮装配！")
            }
        case "r38_tapGearbox":
            if !flags.contains("r38_pinion_in") && selectedItem == "keyedPinion16" {
                removeItem("keyedPinion16"); flags.insert("r38_pinion_in"); hintSpot = nil
                SoundManager.shared.playGearMesh(); HapticsManager.shared.heavyMechanism()
                say("Loaded Keyed 16-Tooth Brass Pinion into the cast-iron compound housing! Now assign all four shafts Z1–Z4 & engage.", "装配键销的 16 齿齿轮已放入铸铁变速箱！现在为 Z1–Z4 分配齿数并合上离合盖。", ok: true)
                overlay = .r38Gearbox
            } else if !flags.contains("r38_pinion_in") && (selectedItem == "pinion16" || selectedItem == "cotterPin") {
                SoundManager.shared.playErrorThud(); HapticsManager.shared.lockedError()
                say("Unkeyed 16T pinion would spin free on the shaft! Combine 16T Pinion + Bronze Cotter Pin in your toolbox first.", "未装键销的 16 齿齿轮会在轴上打滑！请先在工具箱将它与「青铜轴键开口销」组合。")
            } else {
                SoundManager.shared.playBrassClick(); overlay = .r38Gearbox
            }
        case "r38_tapLockedSemaphore":
            SoundManager.shared.playErrorThud(); HapticsManager.shared.lockedError()
            say("Manual Alpine semaphore quadrant is mechanically dead-bolted! Mesh the two-stage compound gearbox to the winter ratio first.", "山地机械臂板信号拉杆被变速箱机械锁死了！请先按冬季减速比啮合两级复合齿轮箱。")
        case "r38_squeezeCatch":
            flags.insert("r38_semaphore_catch"); hintSpot = nil
            SoundManager.shared.playBrassClick(); HapticsManager.shared.heavyMechanism()
            say("Squeezed the brass spring quadrant grip free of the horizontal STOP notch! Tap again to pull lever to 45° CLEAR.", "捏紧黄铜弹簧握把脱离水平 STOP 卡槽！再点一次将拉杆扳到底升起 45° 放行信号。", ok: true)
        case "r38_pullSemaphore":
            flags.insert("r38_semaphore_clear"); hintSpot = nil
            SoundManager.shared.playGearMesh(); SoundManager.shared.playUnlockChime(); HapticsManager.shared.unlockSuccess()
            say("Semaphore blade sweeps to 45° CLEAR against sunlit Alpine peaks (wide view updated)! Linked iron rod retracted the chalet door bolt!", "红白信号臂板顺畅昂起至 45° 放行位（全景已同步）！联动铁拉杆同时抽回扳道房大门锁栓！", ok: true)
        case "r38_readSemaphoreClear":
            SoundManager.shared.playBrassClick()
            say("Alpine track signal stands at 45° CLEAR and the timber chalet door bolt is retracted!", "山地信号已清晰显示 45° 放行，扳道房大门锁栓已收回！", ok: true)
        case "r38_tapLockedDoor":
            SoundManager.shared.playErrorThud(); HapticsManager.shared.lockedError()
            say("Heavy timber chalet door is rod-bolted to the semaphore frame! Mesh the compound gearbox and clear the track signal first.", "木石扳道房大门与臂板信号杆机械联锁！请先啮合齿轮箱并拉起放行信号。")
        case "r38_openChaletDoor":
            flags.insert("r38_door_open"); hintSpot = nil
            SoundManager.shared.playGearMesh()
            say("Pushed open the timber switchhouse door onto the sunlit Swiss Jungfrau cog-railway platform — Act 4 Room 38 escaped!", "推开厚重木门踏上阳光灿烂的瑞士少女峰齿轨铁路站台——第 4 幕第 38 室完美通关！", ok: true)
            markRoomEscaped()

        default:
            return false
        }
        return true
    }

    // MARK: - Wave 4 Keypad Evaluation
    func evaluateKeypadW4(id: String) -> Bool {
        switch id {
        case "r33_relay":
            flags.insert("r33_relay_open")
            say("0821 accepted! Relay cabinet door springs open revealing the 600V Third-Rail Fault Diagram!", "0821 维保窗口验证通过！继电器柜弹开，露出 600V 第三轨短路故障图！", ok: true)
            return true
        case "r35_clockwork":
            flags.insert("r35_clockwork_open")
            say("7492 verified! Clockwork weight-box unlatches revealing the heavy Cast-Iron Storm-Hatch Spoke!", "7492 灯质密码正确！钟表重锤箱弹开，露出沉重的「铸铁风暴舱盖扳手杆」！", ok: true)
            return true
        case "r38_snowbox":
            flags.insert("r38_snowbox_open")
            say("165 cm verified! Snow-report box pops open revealing the 16-Tooth Brass Spur Pinion & Bronze Shaft Cotter Pin!", "165 cm 测雪读数精准无误！报雪盒弹开，露出「16齿黄铜正齿轮」与「青铜轴键开口销」！", ok: true)
            return true
        default:
            return false
        }
    }

    // MARK: - Wave 4 Interactive Puzzle Callbacks (All 22 Contract Signatures)

    // Room 29: Boiler Steam Manifold Valves A..E (solves on [true, false, true, true, true] = 215 PSI)
    func r29ToggleValve(_ idx: Int) {
        guard idx >= 0 && idx < 5 else { return }
        guard !flags.contains("r29_boiler_ok") else { return }
        r29Valves[idx].toggle()
        SoundManager.shared.playGearMesh(); HapticsManager.shared.heavyMechanism()
        if r29Valves == [true, false, true, true, true] {
            flags.insert("r29_boiler_ok"); flags.insert("r29_manifold_open"); overlay = nil; hintSpot = nil
            SoundManager.shared.playSteamHiss(); SoundManager.shared.playUnlockChime(); HapticsManager.shared.unlockSuccess()
            say("STEAM DOME LOCKED AT EXACT 215 PSI (40 + 95 + 65 + 45 − 30)! Steam locker pops open revealing the Brass Quadrant Detent Key!", "汽包压力精准锁定 215 PSI（40 + 95 + 65 + 45 − 30）！蒸汽暗盒弹开，露出「黄铜节气阀棘齿键」！", ok: true)
        }
    }

    // Room 29: Brass 8-Notch Throttle Quadrant (solves on [2, 7, 4, 6])
    func r29PullThrottle(_ notch: Int) {
        guard (1...8).contains(notch) else { return }
        guard !flags.contains("r29_throttle_ok") else { return }
        guard flags.contains("r29_detent_in") else {
            SoundManager.shared.playErrorThud(); HapticsManager.shared.lockedError()
            say("Throttle pawl slips without its Brass Quadrant Detent Key! Seat the key from the boiler manifold first.", "缺少棘齿键无法卡住档位！请先从锅炉暗盒取得并插入「黄铜节气阀棘齿键」。")
            return
        }
        r29ThrottleSeq.append(notch)
        SoundManager.shared.playGearMesh(); HapticsManager.shared.heavyMechanism()
        if r29ThrottleSeq.count == 4 {
            if r29ThrottleSeq == [2, 7, 4, 6] {
                flags.insert("r29_throttle_ok"); overlay = nil; hintSpot = nil
                SoundManager.shared.playSteamHiss(); SoundManager.shared.playUnlockChime(); HapticsManager.shared.unlockSuccess()
                say("Notches 2 → 7 → 4 → 6 matched the 215 PSI exhaust curve! Pneumatic release unbolted the steel cab bulkhead door!", "2 → 7 → 4 → 6 四档完美吻合 215 PSI 示功曲线！气动锁栓已释放驾驶室钢门！", ok: true)
            } else {
                r29ThrottleSeq = []
                SoundManager.shared.playErrorThud(); HapticsManager.shared.lockedError()
                say("Exhaust pressure diverged — lever returned to idle! Trace the 215 PSI line across the Baldwin Indicator Card for strokes 1/4 → 3/4 → 1/2 → Full.", "排气曲线失配，拉杆已归零！请沿示功图 215 PSI 水平线依次对照 1/4 → 3/4 → 1/2 → Full 冲程档位。")
            }
        }
    }

    // Room 30: Water-Ballast Trim Rack B1..B5 (requires r30_lever_in; solves on [false, true, true, false, true] = -175 kg·m)
    func r30ToggleBallast(_ idx: Int) {
        guard idx >= 0 && idx < 5 else { return }
        guard !flags.contains("r30_leveled") else { return }
        guard flags.contains("r30_lever_in") else {
            SoundManager.shared.playErrorThud(); HapticsManager.shared.lockedError()
            say("Station B3 valve spindle is bare! Close this panel, pick Duralumin Ballast Lever from your toolbox, and fit it onto the rack first.", "B3 压载阀轴缺少操作柄！请先关闭面板，在工具箱选中「硬铝压载水阀柄」装到压载架上。")
            return
        }
        r30Ballast[idx].toggle()
        SoundManager.shared.playSteamHiss(); HapticsManager.shared.heavyMechanism()
        if r30Ballast == [false, true, true, false, true] {
            flags.insert("r30_leveled"); overlay = nil; hintSpot = nil
            SoundManager.shared.playUnlockChime(); HapticsManager.shared.unlockSuccess()
            say("Dumped B2 (−125), B3 (−90) & B5 (+40) = −175 kg·m! Gondola levels cleanly to 0.0° (wide view updated) and releases the barometer gravity catch!", "排出 B2（−125）、B3（−90）与 B5（+40）合计 −175 kg·m！吊舱水平归零（全景已同步），气压箱重力锁已解脱！", ok: true)
        }
    }

    // Room 30: Piecewise Barometric Pressure-Lock Drums (range 780..1020; solves on [944, 876, 826])
    func r30StepPressure(index: Int, delta: Int) {
        guard index >= 0 && index < 3 else { return }
        guard !flags.contains("r30_pressures_ok") else { return }
        r30Pressures[index] = max(780, min(1020, r30Pressures[index] + delta))
        SoundManager.shared.playTumblerTick(); HapticsManager.shared.tumblerTick()
        if r30Pressures == [944, 876, 826] {
            flags.insert("r30_pressures_ok"); overlay = nil; hintSpot = nil
            SoundManager.shared.playUnlockChime(); HapticsManager.shared.unlockSuccess()
            say("944 · 876 · 826 hPa verified! Pressure-lock box pops open above the rudder wheel revealing the Rudder Clutch Gear Collar!", "944 · 876 · 826 hPa 气压校验通过！舵轮上方锁盒弹开，露出「方向舵离合齿圈」！", ok: true)
        }
    }

    // Room 31: Chadburn Brass Engine-Order Telegraph (solves on ["HALF AHEAD", "FULL ASTERN", "DEAD SLOW AHEAD", "SLOW ASTERN"])
    func r31RingTelegraph(_ cmd: String) {
        let valid: Set<String> = [
            "FULL AHEAD", "HALF AHEAD", "SLOW AHEAD", "DEAD SLOW AHEAD",
            "STOP", "DEAD SLOW ASTERN", "SLOW ASTERN", "HALF ASTERN", "FULL ASTERN"
        ]
        guard valid.contains(cmd) else { return }
        guard !flags.contains("r31_telegraph_open") else { return }
        r31TelegraphSeq.append(cmd)
        SoundManager.shared.playBrassClick(); HapticsManager.shared.heavyMechanism()
        if r31TelegraphSeq.count == 4 {
            if r31TelegraphSeq == ["HALF AHEAD", "FULL ASTERN", "DEAD SLOW AHEAD", "SLOW ASTERN"] {
                flags.insert("r31_telegraph_open"); overlay = nil; hintSpot = nil
                SoundManager.shared.playUnlockChime(); HapticsManager.shared.unlockSuccess()
                say("BRIDGE ACK! Engine room confirms all four orders (wide view updated) — telegraph pedestal springs open revealing the Kelvin Soft-Iron Sphere!", "机舱回铃确认（BRIDGE ACK，全景已同步）！车钟底座暗格弹开，露出「开尔文软铁校正球」！", ok: true)
            } else {
                r31TelegraphSeq = []
                SoundManager.shared.playErrorThud(); HapticsManager.shared.lockedError()
                say("Engine room rejected the sequence — telegraph reset! Pair each hoisted ICS flag's initial letter with its Green (Ahead) or Red (Astern) pennant.", "机舱拒绝该车钟序列，已重置！请将四面信号旗首字母依次配对绿（前进）/红（倒车）尖旗。")
            }
        }
    }

    // Room 31: Brass Binnacle 360° Pelorus Azimuth Ring (range 0..359 wrap; locks on 255)
    func r31StepPelorus(_ delta: Int) {
        guard !flags.contains("r31_pelorus_ok") else { return }
        r31PelorusDeg = ((r31PelorusDeg + delta) % 360 + 360) % 360
        SoundManager.shared.playTumblerTick(); HapticsManager.shared.tumblerTick()
        if r31PelorusDeg == 255 {
            flags.insert("r31_pelorus_ok"); overlay = nil; hintSpot = nil
            SoundManager.shared.playUnlockChime(); HapticsManager.shared.unlockSuccess()
            say("255° Compass Heading locked! Binnacle drawer pops open revealing the Bridge Wing Brass Key!", "255° 罗经航向精准锁定！罗经箱暗屉弹开，露出「翼桥水密门黄铜钥匙」！", ok: true)
        }
    }

    // Room 32: Tail-Out -> Head-In Acetate Tape Flip
    func r32FlipTape() {
        r32TapeFlipped = true
        SoundManager.shared.playBrassClick(); HapticsManager.shared.brassTap()
        say("Flipped acetate tape strip end-for-end to HEAD-IN ► orientation (9 · 8 · 5)! Now tap with Aluminum Splicing Foil to bond.", "醋酸磁带已首尾翻转为正卷 HEAD-IN ► 方向（9 · 8 · 5）！现在选中「铝箔磁带接驳条」点击粘接。", ok: true)
    }

    // Room 32: AM Superheterodyne 3-Capacitor Tuning Console (range 500..2100; solves on [985, 1440, 1895])
    func r32StepTune(index: Int, delta: Int) {
        guard index >= 0 && index < 3 else { return }
        guard !flags.contains("r32_offair") else { return }
        r32TuneFreqs[index] = max(500, min(2100, r32TuneFreqs[index] + delta))
        SoundManager.shared.playTumblerTick(); HapticsManager.shared.tumblerTick()
        if r32TuneFreqs == [985, 1440, 1895] {
            flags.insert("r32_offair"); flags.insert("r32_off_air"); overlay = nil; hintSpot = nil
            SoundManager.shared.playUnlockChime(); HapticsManager.shared.unlockSuccess()
            say("ZERO-BEAT LOCKED (RF 985 · LO 1440 · IMG 1895 kHz)! Crimson ON-AIR extinguishes (wide view updated) & relay drawer reveals the Bakelite Interlock Plug!", "零拍调谐完成（RF 985 · LO 1440 · IMG 1895 kHz）！ON-AIR 红灯熄灭（全景已同步），播控台弹出「胶木联锁安全插头」！", ok: true)
        }
    }

    // Room 33: Armstrong Mechanical Lever Frame L1..L5 Toggle (false = N, true = R)
    func r33ToggleLever(_ idx: Int) {
        guard idx >= 0 && idx < 5 else { return }
        guard !flags.contains("r33_route_cleared") else { return }
        r33Levers[idx].toggle()
        SoundManager.shared.playGearMesh(); HapticsManager.shared.heavyMechanism()
    }

    // Room 33: Pull Master Interlocking Release Bar (checks [true, false, true, false, true] = R-N-R-N-R)
    func r33PullMasterBar() {
        guard !flags.contains("r33_route_cleared") else { return }
        if r33Levers == [true, false, true, false, true] {
            flags.insert("r33_route_cleared"); overlay = nil; hintSpot = nil
            SoundManager.shared.playGearMesh(); SoundManager.shared.playUnlockChime(); HapticsManager.shared.unlockSuccess()
            say("R · N · R · N · R locked a clean route to Exit Siding OUT! Emerald lamps illuminate the mimic board (wide view updated) & key trap reveals the Steel Deadman Key Shank!", "R · N · R · N · R 安全贯通应急侧线 OUT！模拟屏全线亮起绿灯（全景已同步），拉杆盒弹出「精钢制动钥匙杆」！", ok: true)
        } else {
            SoundManager.shared.playErrorThud(); HapticsManager.shared.lockedError()
            say("Interlocking bar blocked! Trace Portal IN → Exit Siding OUT avoiding red occupied tracks AND both 600V faulted segments from the relay cabinet.", "联锁总杆被机械顶死！请同时避开模拟屏红色占线区段与继电器柜 600V 短路故障轨段。")
        }
    }

    // Room 34: Three-Penstock Intake Handwheels (range 5..80 step 5; solves on [45, 30, 35])
    func r34StepPenstock(index: Int, delta: Int) {
        guard index >= 0 && index < 3 else { return }
        guard !flags.contains("r34_turbine_lit") else { return }
        r34Penstocks[index] = max(5, min(80, r34Penstocks[index] + delta))
        SoundManager.shared.playGearMesh(); HapticsManager.shared.tumblerTick()
        if r34Penstocks == [45, 30, 35] {
            flags.insert("r34_turbine_lit"); overlay = nil; hintSpot = nil
            SoundManager.shared.playSteamHiss(); SoundManager.shared.playUnlockChime(); HapticsManager.shared.unlockSuccess()
            say("P1=45 · P2=30 · P3=35 m³/s balanced! Francis Turbine #3 roars to life, lighting the switchgear gallery (wide view updated) & unlocking the Heavy Copper Bus Fuse!", "P1=45 · P2=30 · P3=35 m³/s 完美守恒！3 号混流式水轮机轰鸣启动，全场复电（全景已同步）并弹出「重型紫铜母线熔断器」！", ok: true)
        }
    }

    // Room 34: Brass 360° Phase-Angle Synchroscope Advance Ring (range 300..360; locks on 342)
    func r34StepSynchro(_ delta: Int) {
        guard !flags.contains("r34_synchro_ok") else { return }
        r34SynchroDeg = max(300, min(360, r34SynchroDeg + delta))
        SoundManager.shared.playTumblerTick(); HapticsManager.shared.tumblerTick()
        if r34SynchroDeg == 342 {
            flags.insert("r34_synchro_ok"); overlay = nil; hintSpot = nil
            SoundManager.shared.playUnlockChime(); HapticsManager.shared.unlockSuccess()
            say("342° Advance-Trip calibrated (18° lead for 0.20 s breaker lag)! Synchroscope recess opens revealing the Insulated Breaker Lever!", "342° 提前角精准校准（补偿 0.20 秒合闸延迟 18°）！同步表下方暗格弹开，露出「绝缘断路器操作柄」！", ok: true)
        }
    }

    // Room 35: Fresnel Mirror Vernier Rail (range 10..44 cm)
    func r35StepRail(_ delta: Int) {
        guard !flags.contains("r35_beam_lit") else { return }
        r35RailCm = max(10, min(44, r35RailCm + delta))
        SoundManager.shared.playTumblerTick(); HapticsManager.shared.tumblerTick()
    }

    // Room 35: Fresnel Catadioptric Prism Tilt Rings (range 20..60 deg)
    func r35StepPrism(_ delta: Int) {
        guard !flags.contains("r35_beam_lit") else { return }
        r35PrismDeg = max(20, min(60, r35PrismDeg + delta))
        SoundManager.shared.playTumblerTick(); HapticsManager.shared.tumblerTick()
    }

    // Room 35: Collimate First-Order Fresnel Optics (checks r35_burner_in && r35RailCm == 30 && r35PrismDeg == 42)
    func r35AlignFresnel() {
        if flags.contains("r35_beam_lit") {
            say("Collimated golden Fresnel beam is sweeping N · E · S · W cleanly!", "准直金光正平稳扫过 N · E · S · W 四方位窗格！")
            return
        }
        guard flags.contains("r35_burner_in") else {
            SoundManager.shared.playErrorThud(); HapticsManager.shared.lockedError()
            say("Central brass cradle is empty! Close this panel, assemble the Argand Burner, and seat it inside the Fresnel lens first.", "中央黄铜灯座还是空的！请先关闭面板，拼装并放入「组装阿甘德灯头」。")
            return
        }
        if r35RailCm == 30 && r35PrismDeg == 42 {
            flags.insert("r35_beam_lit"); overlay = nil; hintSpot = nil
            SoundManager.shared.playUnlockChime(); HapticsManager.shared.unlockSuccess()
            say("COLLIMATED AT v = 30 cm & θ_c = 42°! Blazing golden Fresnel beam illuminates the gallery (wide view updated) — time the N · E · S · W flash cycles!", "v = 30 cm、θ_c = 42° 光学精准准直！璀璨金光照亮整个灯笼室（全景已同步）——观测 N · E · S · W 四方位闪光周期！", ok: true)
        } else {
            SoundManager.shared.playErrorThud(); HapticsManager.shared.lockedError()
            if r35RailCm != 30 && r35PrismDeg != 42 {
                say("Beam scatters diffusely! Recompute BOTH thin-lens distance v (1/u + 1/v = 1/f) and Snell TIR critical angle θ_c = arcsin(1/n).", "光束严重发散！请同时核对薄透镜公式 1/u + 1/v = 1/f 与全反射临界角 θ_c = arcsin(1/n)。")
            } else if r35RailCm != 30 {
                say("Catadioptric prism reflection is crisp, but the focal mirror rail is out of focus! Recompute v from 1/12 = 1/20 + 1/v.", "棱镜全反射角度准确，但反射镜导轨失焦！请按 1/12 = 1/20 + 1/v 重算精确像距 v。")
            } else {
                say("Mirror rail is razor-focused, but light leaks past the catadioptric prisms! Recompute θ_c = arcsin(1 / 1.50) rounded to the nearest degree.", "反射镜焦距完全精准，但折反射棱镜漏光！请重算 θ_c = arcsin(1 / 1.50) 并四舍五入至整数度。")
            }
        }
    }

    // Room 36: Four-Tank Fuel Crossfeed Meters (range 0..120 step 30)
    func r36StepCrossfeed(index: Int, delta: Int) {
        guard index >= 0 && index < 3 else { return }
        guard !flags.contains("r36_fuel_balanced") else { return }
        r36Crossfeed[index] = max(0, min(120, r36Crossfeed[index] + delta))
        SoundManager.shared.playTumblerTick(); HapticsManager.shared.tumblerTick()
    }

    // Room 36: Engage Crossfeed Boost Pump (checks [60, 30, 60])
    func r36PullBoost() {
        guard !flags.contains("r36_fuel_balanced") else { return }
        if r36Crossfeed == [60, 30, 60] {
            flags.insert("r36_fuel_balanced"); overlay = nil; hintSpot = nil
            SoundManager.shared.playSteamHiss(); SoundManager.shared.playUnlockChime(); HapticsManager.shared.unlockSuccess()
            say("A=60 · B=30 · C=60 gal equalized all four wing tanks at 120 gal! Green avionics power up (wide view updated) & map flap reveals the Stamped Steel Ignition Bow!", "A=60 · B=30 · C=60 加仑完美配平四翼油箱至各 120 加仑！绿光航电上线（全景已同步），航图暗格弹出「冲压钢点火钥匙柄」！", ok: true)
        } else {
            SoundManager.shared.playErrorThud(); HapticsManager.shared.lockedError()
            say("Wing fuel tanks remain out of balance! Compute equalized target (480 / 4) and meter sequential transfers L2 → L1 → R1 → R2.", "机翼油箱仍未配平！请先算准每箱目标油量（480 / 4），再自左向右依次推算交输量 L2 → L1 → R1 → R2。")
        }
    }

    // Room 36: Directional Gyro Bug (range 0..357 wrap; unlocks magneto shield at 48)
    func r36StepGyro(_ delta: Int) {
        guard !flags.contains("r36_engine_started") else { return }
        r36GyroDeg = ((r36GyroDeg + delta) % 360 + 360) % 360
        SoundManager.shared.playTumblerTick(); HapticsManager.shared.tumblerTick()
        if r36GyroDeg == 48 {
            flags.insert("r36_gyro_ok")
            SoundManager.shared.playBrassClick(); SoundManager.shared.playUnlockChime(); HapticsManager.shared.unlockSuccess()
            say("048° Magnetic Heading locked! Hinged magneto safety shield snaps open — execute the 5-step magneto run-up checklist!", "048° 磁航向精准锁定！磁电机防误触护盖啪嗒翻开——按膝板规程依次完成五步试车点火！", ok: true)
        }
    }

    // Room 36: Twin-Engine Magneto Ignition Switch (requires r36GyroDeg == 48 && r36_magkey_in; solves on ["BOTH", "L", "R", "BOTH", "START"])
    func r36TurnMagneto(_ pos: String) {
        let valid: Set<String> = ["OFF", "L", "R", "BOTH", "START"]
        guard valid.contains(pos) else { return }
        guard !flags.contains("r36_engine_started") else { return }
        guard r36GyroDeg == 48 else {
            SoundManager.shared.playErrorThud(); HapticsManager.shared.lockedError()
            say("Hinged safety shield covers the magneto dial! Solve the wind-triangle Magnetic Heading on the Directional Gyro first.", "磁电机开关被防误触护盖封着！请先用风三角算出精确磁航向并调准陀螺仪。")
            return
        }
        guard flags.contains("r36_magkey_in") else {
            SoundManager.shared.playErrorThud(); HapticsManager.shared.lockedError()
            say("No ignition key seated! Close this panel, assemble the Aircraft Magneto Ignition Key, and insert it into the instrument dash first.", "锁孔里还没有钥匙！请先关闭面板，拼装并插入「航空磁电机点火钥匙」。")
            return
        }
        if pos == "OFF" {
            r36MagSeq = []
            SoundManager.shared.playBrassClick(); HapticsManager.shared.brassTap()
            say("Magneto selector returned to OFF.", "磁电机旋钮已归回 OFF 位。")
            return
        }
        r36MagSeq.append(pos)
        SoundManager.shared.playBrassClick(); HapticsManager.shared.heavyMechanism()
        if r36MagSeq.count == 5 {
            if r36MagSeq == ["BOTH", "L", "R", "BOTH", "START"] {
                flags.insert("r36_engine_started"); overlay = nil; hintSpot = nil
                SoundManager.shared.playGearMesh(); SoundManager.shared.playUnlockChime(); HapticsManager.shared.unlockSuccess()
                say("BOTH → L → R → BOTH → START! Twin radial engines cough and roar alive — pneumatic canopy accumulator pressurized!", "BOTH → L → R → BOTH → START！双发星形引擎轰鸣起动——座舱盖气动解锁储压满格！", ok: true)
            } else {
                r36MagSeq = []
                SoundManager.shared.playErrorThud(); HapticsManager.shared.lockedError()
                say("Magneto drop-check out of order — switch reset! Follow the kneeboard placard: Prime BOTH, check L, check R, restore BOTH, then START.", "磁电机检查步骤有误，已复位！请严格遵循膝板规程：BOTH 预热 → 单检 L → 单检 R → 恢复 BOTH → START 点火。")
            }
        }
    }

    // Room 37: Blast-Furnace Counterweight Damper Rack (solves on ["A", "B", "C", "D"])
    func r37TapDamper(_ ingot: String) {
        guard ["A", "B", "C", "D"].contains(ingot) else { return }
        guard !flags.contains("r37_damper_open") else { return }
        guard !r37DamperSeq.contains(ingot) else { return }
        r37DamperSeq.append(ingot)
        SoundManager.shared.playGearMesh(); HapticsManager.shared.heavyMechanism()
        if r37DamperSeq.count == 4 {
            if r37DamperSeq == ["A", "B", "C", "D"] {
                flags.insert("r37_damper_open"); overlay = nil; hintSpot = nil
                SoundManager.shared.playSteamHiss(); SoundManager.shared.playUnlockChime(); HapticsManager.shared.unlockSuccess()
                say("Density rank A (7.3) → B (7.9) → C (8.9) → D (11.3) hoisted the blast chain! Cupola roars to 1150°C (wide view updated) — now select the right ingot!", "比重序列 A(7.3) → B(7.9) → C(8.9) → D(11.3) 精准拉起风门链！化铁炉飙升至 1150°C（全景已同步）——现在回锭架挑选合适金属！", ok: true)
            } else {
                r37DamperSeq = []
                SoundManager.shared.playErrorThud(); HapticsManager.shared.lockedError()
                say("Counterweight governor jammed — rack reset! Rank by true specific gravity ρ = mass / volume, not dry mass alone.", "风门配重调速器卡死复位！请按真实阿基米德比重 ρ = 质量 / 排水体积升序排列，而非单看干重。")
            }
        }
    }

    // Room 38: Compound Gearbox Gear Assignment (slot 0..3; teeth in [15,16,24,25,28,36]; 16 requires r38_pinion_in; auto-clears duplicates)
    func r38AssignGear(slot: Int, teeth: Int) {
        guard slot >= 0 && slot < 4 else { return }
        guard !flags.contains("r38_gearbox_ok") else { return }
        guard [0, 15, 16, 24, 25, 28, 36].contains(teeth) else { return }
        if teeth == 16 && !flags.contains("r38_pinion_in") {
            SoundManager.shared.playErrorThud(); HapticsManager.shared.lockedError()
            say("16T Brass Spur Pinion is not loaded in the gearbox yet! Unlock the snowbox, key it with the Cotter Pin, and seat it into the housing first.", "16 齿黄铜齿轮尚未装入变速箱！请先打开报雪盒、装好青铜开口销并放入齿轮箱。")
            return
        }
        if teeth != 0 {
            for i in 0..<4 where i != slot && r38GearSlots[i] == teeth {
                r38GearSlots[i] = 0
            }
        }
        r38GearSlots[slot] = teeth
        SoundManager.shared.playGearMesh(); HapticsManager.shared.tumblerTick()
    }

    // Room 38: Engage Two-Stage Compound Gearbox Clutch (checks [15, 25, 16, 36])
    func r38EngageGearbox() {
        guard !flags.contains("r38_gearbox_ok") else { return }
        if r38GearSlots == [15, 25, 16, 36] {
            flags.insert("r38_gearbox_ok"); overlay = nil; hintSpot = nil
            SoundManager.shared.playGearMesh(); SoundManager.shared.playUnlockChime(); HapticsManager.shared.unlockSuccess()
            say("15T–25T (40T) & 16T–36T (52T) meshed at exact 15:4 winter torque reduction! Semaphore quadrant drive shaft engaged!", "一级 15T–25T（和 40）与二级 16T–36T（和 52）精准达成 15:4 冬季减速比！信号拉杆传动轴已接通！", ok: true)
        } else {
            SoundManager.shared.playErrorThud(); HapticsManager.shared.lockedError()
            let s1 = r38GearSlots[0] + r38GearSlots[1]
            let s2 = r38GearSlots[2] + r38GearSlots[3]
            if r38GearSlots.contains(0) {
                say("All four shafts Z1–Z4 must hold distinct gears before closing the cast-iron clutch cover!", "合上离合盖前，Z1–Z4 四根齿轮轴必须全部装满互不重复的齿轮！")
            } else if s1 != 40 || s2 != 52 {
                say("Teeth bind on the fixed shaft centers! Stage 1 requires Z1 + Z2 = 40T and Stage 2 requires Z3 + Z4 = 52T.", "固定轴距啮合干涉！必须严格满足一级 Z1 + Z2 = 40 齿、二级 Z3 + Z4 = 52 齿。")
            } else {
                say("Center spacings fit, but total reduction (Z2/Z1) × (Z4/Z3) does not match the 15:4 winter table! Check driver/driven order.", "中心距吻合，但总减速比 (Z2/Z1) × (Z4/Z3) 不等于冬季表要求的 15:4！请检查主动轮与从动轮顺序。")
            }
        }
    }

    // MARK: - Wave 4 Context-Aware Progressive Hints
    func nextHintW4() -> HintResult? {
        switch currentRoom {
        case .room29:
            if !flags.contains("r29_tongs_taken") || !flags.contains("r29_plate_taken") {
                return HintResult(textEN: "Zoom into the left coal bunker to collect BOTH Forged Coal Tongs and Cobalt-Glazed Tin Plate (and read the Baldwin Indicator Card clipped above).", textZH: "点左侧煤斗放大，拾取「锻铁火钳」与「钴釉铁片」（并查看上方鲍德温示功图与红线规则）。", spotView: "room", spotX: 0.10, spotY: 0.68)
            }
            if !flags.contains("r29_plate_gripped") {
                return HintResult(textEN: "Tap 🔍 on Cobalt-Glazed Tin Plate in your toolbox, pick Forged Coal Tongs, and tap the plate to grip it safely!", textZH: "点道具栏「钴釉铁片」的 🔍，再选中「锻铁火钳」点击铁片将其夹稳！", spotView: nil, spotX: 0.5, spotY: 0.5)
            }
            if !flags.contains("r29_firebox_open") {
                return HintResult(textEN: "Zoom into the cast-iron firebox and swing open the damper door to expose the 400°F+ coals.", textZH: "点铸铁炉膛放大，拉开炉门露出炽热的 400°F+ 无烟煤火。", spotView: "room", spotX: 0.29, spotY: 0.62)
            }
            if !flags.contains("r29_plate_in") && !flags.contains("r29_plate_heated") {
                return HintResult(textEN: "Pick Tongs Gripping Tin Plate from your toolbox and extend it into the blazing firebox coals.", textZH: "选中工具箱里的「火钳夹持的铁片」，伸入炽红炉膛烘烤。", spotView: "firebox", spotX: 0.50, spotY: 0.56)
            }
            if !flags.contains("r29_plate_heated") {
                return HintResult(textEN: "Tap the glowing tongs again to draw out the heated tin tally (C=+65, D=+45; strokes 1/4 → 3/4 → 1/2 → Full)!", textZH: "再点一下炉膛里的火钳抽出显影铁片（C=+65、D=+45；冲程 1/4→3/4→1/2→Full）！", spotView: "firebox", spotX: 0.50, spotY: 0.58)
            }
            if !flags.contains("r29_boiler_ok") {
                return HintResult(textEN: "Zoom into the boiler manifold: target = 240 − 25 = 215 PSI (40 pilot + 175 net). Open Valves A (+95), C (+65), D (+45) & Bleed E (−30), keeping B closed!", textZH: "点锅炉蒸汽总管放大：目标 240 − 25 = 215 PSI（初始 40 + 净增 175）。打开 A(+95)、C(+65)、D(+45) 与泄压阀 E(−30)，关闭 B！", spotView: "room", spotX: 0.49, spotY: 0.42)
            }
            if !flags.contains("r29_key_taken") {
                return HintResult(textEN: "Grab the Brass Quadrant Detent Key popped out on the lower right of the boiler manifold.", textZH: "拾取锅炉总管右下角弹出的「黄铜节气阀棘齿键」。", spotView: "manifold", spotX: 0.74, spotY: 0.70)
            }
            if !flags.contains("r29_detent_in") {
                return HintResult(textEN: "Zoom into the brass throttle quadrant, pick Brass Quadrant Detent Key, and seat it into the pawl slot.", textZH: "点黄铜节气阀扇形盘放大，选中「黄铜节气阀棘齿键」插进棘爪槽。", spotView: "room", spotX: 0.69, spotY: 0.55)
            }
            if !flags.contains("r29_throttle_ok") {
                return HintResult(textEN: "Follow the 215 PSI line on the Baldwin Indicator Card for strokes 1/4 → 3/4 → 1/2 → Full: pull Throttle Notches 2 → 7 → 4 → 6!", textZH: "沿示功图 215 PSI 线对照冲程 1/4 → 3/4 → 1/2 → Full：依次拉动节气阀档位 2 → 7 → 4 → 6！", spotView: "throttle", spotX: 0.66, spotY: 0.52)
            }
            return HintResult(textEN: "Pneumatic cab bolt is retracted! Zoom into the right steel cab door and swing it open to escape!", textZH: "气动锁栓已回缩！点右侧驾驶室钢门放大并推门逃脱！", spotView: "room", spotX: 0.89, spotY: 0.52)

        case .room30:
            if !flags.contains("r30_handle_taken") {
                return HintResult(textEN: "Zoom into the left gondola chart table to read the ISA lapse-rate plaque and collect the Duralumin Ballast Lever.", textZH: "点左侧吊舱海图桌放大，阅读大气递减率铭牌并拾取「硬铝压载水阀柄」。", spotView: "room", spotX: 0.10, spotY: 0.68)
            }
            if !flags.contains("r30_lever_in") {
                return HintResult(textEN: "Zoom into the water-ballast trim rack, pick Duralumin Ballast Lever, and fit it onto Station B3 spindle.", textZH: "点压载水舱配平架放大，选中「硬铝压载水阀柄」装到 B3 阀轴上。", spotView: "room", spotX: 0.29, spotY: 0.58)
            }
            if !flags.contains("r30_leveled") {
                return HintResult(textEN: "Counteract +175 kg·m nose-down torque: dump Stations B2 (−125), B3 (−90) & B5 (+40) = −175 kg·m (keep B1 & B4 closed)!", textZH: "中和 +175 kg·m 下沉力矩：开启 B2(−125)、B3(−90) 与 B5(+40) 合计 −175 kg·m（保持 B1、B4 关闭）！", spotView: "ballast", spotX: 0.50, spotY: 0.52)
            }
            if !flags.contains("r30_baro_open") {
                return HintResult(textEN: "Gondola is level! Zoom into the center aneroid barometer case and swing open its unlatched glass door.", textZH: "吊舱已调平！点中央气压自记仪箱放大并推开解锁的玻璃门。", spotView: "room", spotX: 0.49, spotY: 0.42)
            }
            if !flags.contains("r30_spoke_taken") {
                return HintResult(textEN: "Pick up the Brass Rudder Spoke Pin inside the opened barometer case (and note legs 600 m, 1200 m, 1700 m).", textZH: "拾取打开的气压箱里的「黄铜舵轮插销」（并记住航高 600 m、1200 m、1700 m）。", spotView: "barometer", spotX: 0.74, spotY: 0.68)
            }
            if !flags.contains("r30_pressures_ok") {
                return HintResult(textEN: "Zoom into the rudder station's upper pressure-lock box: 600m→944 hPa, 1200m→876 hPa, 1700m→826 hPa → dial 944 · 876 · 826!", textZH: "点方向舵上方气压锁盒：600m→944 hPa、1200m→876 hPa、1700m→826 hPa → 拨准 944 · 876 · 826！", spotView: "room", spotX: 0.69, spotY: 0.52)
            }
            if !flags.contains("r30_collar_taken") {
                return HintResult(textEN: "Collect the Rudder Clutch Gear Collar exposed in the unlocked upper pressure box.", textZH: "拾取上方气压锁盒里露出的「方向舵离合齿圈」。", spotView: "rudder", spotX: 0.76, spotY: 0.28)
            }
            if !flags.contains("r30_rudder_forged") {
                return HintResult(textEN: "Tap 🔍 on Rudder Clutch Gear Collar in toolbox, pick Brass Spoke Pin, and assemble the Assembled Rudder Clutch Key!", textZH: "点道具栏「方向舵离合齿圈」的 🔍，再选中「黄铜舵轮插销」拼装成「组装方向舵离合钥匙」！", spotView: nil, spotX: 0.5, spotY: 0.5)
            }
            if !flags.contains("r30_rudder_key_in") && !flags.contains("r30_hatch_unlocked") {
                return HintResult(textEN: "Pick Assembled Rudder Clutch Key in toolbox and insert it into the central mahogany rudder hub.", textZH: "选中工具箱里的「组装方向舵离合钥匙」，插进中央方向舵铜轴。", spotView: "rudder", spotX: 0.50, spotY: 0.66)
            }
            if !flags.contains("r30_hatch_unlocked") {
                return HintResult(textEN: "Tap the inserted Rudder Clutch Key again to spin the wheel hard starboard and retract the aft keel hatch dogs!", textZH: "再点一次离合钥匙向右满舵转动，收回艉部龙骨舱门锁栓！", spotView: "rudder", spotX: 0.50, spotY: 0.64)
            }
            return HintResult(textEN: "Aft keel-catwalk hatch is unbolted! Zoom into the right hatch and swing it open to escape!", textZH: "艉部硬铝通道舱门已解锁！点右侧舱门放大并推开逃脱！", spotView: "room", spotX: 0.89, spotY: 0.52)

        case .room31:
            if !flags.contains("r31_wingnut_taken") {
                return HintResult(textEN: "Zoom into the left ICS signal flag locker to inspect the 4 hoisted flag pairs and collect the Brass Binnacle Wingnut.", textZH: "点左侧信号旗柜放大，查看四组悬挂信号旗并拾取「黄铜罗经箱蝶形螺母」。", spotView: "room", spotX: 0.10, spotY: 0.50)
            }
            if !flags.contains("r31_telegraph_open") {
                return HintResult(textEN: "Decode the 4 flags via the Admiralty Signal Book (H+Green, F+Red, D+Green, S+Red): ring HALF AHEAD → FULL ASTERN → DEAD SLOW AHEAD → SLOW ASTERN on the telegraph!", textZH: "对照信号典译出四组旗帜（H+绿、F+红、D+绿、S+红）：在车钟依次摇响「半速前进 → 全速倒车 → 微速前进 → 慢速倒车」！", spotView: "room", spotX: 0.49, spotY: 0.55)
            }
            if !flags.contains("r31_ball_taken") {
                return HintResult(textEN: "Pick up the Kelvin Soft-Iron Sphere revealed inside the open telegraph pedestal.", textZH: "拾取车钟底座弹出的「开尔文软铁校正球」。", spotView: "telegraph", spotX: 0.50, spotY: 0.74)
            }
            if !flags.contains("r31_kelvin_built") {
                return HintResult(textEN: "Tap 🔍 on Kelvin Soft-Iron Sphere in toolbox, pick Brass Wingnut, and thread it on to build the Mounted Kelvin Compensator!", textZH: "点道具栏「开尔文软铁校正球」的 🔍，再选中「黄铜蝶形螺母」拧上装配成「磁差校正球」！", spotView: nil, spotX: 0.5, spotY: 0.5)
            }
            if !flags.contains("r31_kelvin_in") && !flags.contains("r31_binnacle_open") {
                return HintResult(textEN: "Zoom into the brass compass binnacle, pick Mounted Kelvin Compensator, and bolt it onto the starboard arm.", textZH: "点黄铜罗经箱放大，选中「装配完毕的磁差校正球」装上右舷托架。", spotView: "room", spotX: 0.69, spotY: 0.55)
            }
            if !flags.contains("r31_binnacle_open") {
                return HintResult(textEN: "Tap the mounted Kelvin Compensator again to tighten it and unlatch the brass binnacle hood!", textZH: "再点一下装好的磁差校正球拧紧并揭开黄铜罗经罩！", spotView: "binnacle", spotX: 0.72, spotY: 0.44)
            }
            if !flags.contains("r31_pelorus_ok") {
                return HintResult(textEN: "TVMDC compass math: True 247° + VAR 14°W = Mag 261° → Dev table (260°–270°) = 6°E → 261° − 6° = 255°! Dial the pelorus ring to 255°!", textZH: "罗经航向换算：真航向 247° + 西磁差 14° = 磁航向 261° → 查表自差 6°E → 261° − 6° = 255°！将方位圈拨至 255°！", spotView: "binnacle", spotX: 0.50, spotY: 0.36)
            }
            if !flags.contains("r31_key_taken") {
                return HintResult(textEN: "Collect the Bridge Wing Brass Key from the unlocked binnacle drawer.", textZH: "拾取罗经箱暗屉里弹出的「翼桥水密门黄铜钥匙」。", spotView: "binnacle", spotX: 0.50, spotY: 0.74)
            }
            if !flags.contains("r31_door_key_in") {
                return HintResult(textEN: "Zoom into the right teak watertight bridge wing door, pick Bridge Wing Brass Key, and insert it.", textZH: "点右侧柚木翼桥水密门放大，选中「翼桥水密门黄铜钥匙」插进锁孔。", spotView: "room", spotX: 0.89, spotY: 0.52)
            }
            return HintResult(textEN: "Tap the inserted Brass Key to throw the dog lever and step out onto the North Atlantic bridge wing!", textZH: "再点一下钥匙松开压紧柄推开翼桥水密门！", spotView: "door", spotX: 0.44, spotY: 0.56)

        case .room32:
            if !flags.contains("r32_foil_taken") {
                return HintResult(textEN: "Zoom into the left 45° splicing desk to read the head-in/tail-out guide and collect Aluminum Splicing Foil.", textZH: "点左侧剪带台放大，阅读正倒卷说明并拾取「铝箔磁带接驳条」。", spotView: "room", spotX: 0.10, spotY: 0.68)
            }
            if !flags.contains("r32_tape_taken") {
                return HintResult(textEN: "Zoom into the chrome dual-reel tape deck and collect the snapped Tail-Out Acetate Tape Strip.", textZH: "点镀铬双盘磁带机放大，拾取断裂的「倒卷断裂醋酸磁带」。", spotView: "room", spotX: 0.29, spotY: 0.56)
            }
            if !flags.contains("r32_tape_spliced") {
                return HintResult(textEN: "Tap 🔍 on Tail-Out Acetate Tape in toolbox, FLIP it to HEAD-IN ► (589 → 985), then pick Aluminum Splicing Foil & bond!", textZH: "点道具栏「倒卷断裂醋酸磁带」的 🔍，先翻转成正卷 HEAD-IN ►（589 → 985），再选中「铝箔接驳条」粘接！", spotView: nil, spotX: 0.5, spotY: 0.5)
            }
            if !flags.contains("r32_tape_in") && !flags.contains("r32_tape_played") {
                return HintResult(textEN: "Zoom into the dual-reel deck, pick Reversed & Spliced Master Tape, and thread it across the magnetic heads.", textZH: "点双盘磁带机放大，选中「翻转接驳后的母带」穿入磁头。", spotView: "room", spotX: 0.29, spotY: 0.56)
            }
            if !flags.contains("r32_tape_played") {
                return HintResult(textEN: "Tap the threaded master tape again to engage PLAY and confirm f_RF = 985 kHz on the oscilloscope!", textZH: "再点一次母带按下 PLAY，在示波器上确认真实载波 f_RF = 985 kHz！", spotView: "reel", spotX: 0.50, spotY: 0.54)
            }
            if !flags.contains("r32_offair") {
                return HintResult(textEN: "Superheterodyne math (IF = 455 kHz): RF = 985, LO = 985 + 455 = 1440, IMG = 1440 + 455 = 1895 kHz! Dial 985 · 1440 · 1895 on the broadcast console!", textZH: "超外差频算（IF = 455 kHz）：RF = 985、LO = 985 + 455 = 1440、IMG = 1440 + 455 = 1895 kHz！在播控台调准 985 · 1440 · 1895！", spotView: "room", spotX: 0.69, spotY: 0.62)
            }
            if !flags.contains("r32_plug_taken") {
                return HintResult(textEN: "Pick up the Bakelite ON-AIR Interlock Plug from the unlocked console relay drawer.", textZH: "拾取播控台下方弹出的「胶木联锁安全插头」。", spotView: "console", spotX: 0.52, spotY: 0.74)
            }
            if !flags.contains("r32_plug_in") {
                return HintResult(textEN: "Zoom into the right soundproof acoustic door, pick Bakelite Interlock Plug, and insert it into the brass jack.", textZH: "点右侧隔音播控室大门放大，选中「胶木联锁安全插头」插入黄铜门锁插座。", spotView: "room", spotX: 0.89, spotY: 0.52)
            }
            return HintResult(textEN: "Tap the seated Interlock Plug to twist 90° clockwise and release the acoustic door solenoid!", textZH: "再点一下联锁插头顺时针旋 90° 解除电磁门锁！", spotView: "door", spotX: 0.58, spotY: 0.56)

        case .room33:
            if !flags.contains("r33_grip_taken") {
                return HintResult(textEN: "Zoom into the left enamel timetable board to note the 06:00 headways (14/21/18 min + 15 min) and grab the Bakelite Deadman T-Grip.", textZH: "点左侧搪瓷发车时刻表放大，记住 06:00 起 14/21/18 分发车间隔并拾取「胶木司机制动T形握柄」。", spotView: "room", spotX: 0.10, spotY: 0.52)
            }
            if !flags.contains("r33_relay_open") {
                return HintResult(textEN: "LCM(14, 21, 18) = 126 min (2h 06m) → 08:06 + 15 min buffer = 08:21! Zoom into the relay cabinet and enter 0821!", textZH: "最小公倍数 LCM(14,21,18) = 126 分（2 小时 6 分）→ 08:06 加 15 分缓冲 = 08:21！在继电器柜输入 0821！", spotView: "room", spotX: 0.29, spotY: 0.56)
            }
            if !flags.contains("r33_route_cleared") {
                return HintResult(textEN: "Avoid occupied tracks (N2, S4, East Bumper) & 600V faults (C1, N4): on the Armstrong lever frame set L1..L5 to R · N · R · N · R and pull Master Bar!", textZH: "避开红灯占线（N2、S4、东车挡）与 600V 故障轨（C1、N4）：在扳道拉杆架设 L1–L5 为 R · N · R · N · R 并拉总杆！", spotView: "room", spotX: 0.69, spotY: 0.64)
            }
            if !flags.contains("r33_shank_taken") {
                return HintResult(textEN: "Collect the Steel Deadman Key Shank from the unlocked lever-frame key trap.", textZH: "拾取拉杆架底部弹出的「精钢制动钥匙杆」。", spotView: "levers", spotX: 0.52, spotY: 0.74)
            }
            if !flags.contains("r33_deadman_built") {
                return HintResult(textEN: "Tap 🔍 on Steel Deadman Key Shank in toolbox, pick Bakelite T-Grip, and twist-lock the Deadman Brake Master Key!", textZH: "点道具栏「精钢制动钥匙杆」的 🔍，再选中「胶木 T 形握柄」旋紧装配成「司机制动总钥匙」！", spotView: nil, spotX: 0.5, spotY: 0.5)
            }
            if !flags.contains("r33_door_key_in") {
                return HintResult(textEN: "Zoom into the right steel signal-tower door, pick Deadman Brake Master Key, and insert it.", textZH: "点右侧信号塔铆接钢门放大，选中「司机制动总钥匙」插进锁芯。", spotView: "room", spotX: 0.89, spotY: 0.52)
            }
            return HintResult(textEN: "Tap the inserted Deadman Master Key to depress the plunger and exit onto the subway platform!", textZH: "再点一下制动总钥匙下压旋转打开地铁站台门！", spotView: "door", spotX: 0.44, spotY: 0.56)

        case .room34:
            if !flags.contains("r34_turbine_lit") {
                return HintResult(textEN: "Solve P1+P2+P3=110, P1−P2=15, P2+2·P3=100 → P1=45, P2=30, P3=35 m³/s! Dial the 3 penstock handwheels to 45 · 30 · 35!", textZH: "解三元方程 P1+P2+P3=110、P1−P2=15、P2+2·P3=100 得 P1=45、P2=30、P3=35！在压力钢管手轮拨准 45 · 30 · 35！", spotView: "room", spotX: 0.29, spotY: 0.62)
            }
            if !flags.contains("r34_fuse_taken") {
                return HintResult(textEN: "Grab the Heavy Copper Bus Fuse from the unlocked penstock oil cabinet.", textZH: "拾取引水手轮右下角弹出的「重型紫铜母线熔断器」。", spotView: "penstocks", spotX: 0.75, spotY: 0.72)
            }
            if !flags.contains("r34_synchro_ok") {
                return HintResult(textEN: "Zoom into the energized synchroscope: slip Δf = 0.25 Hz = 90°/s; in 0.20 s lag needle sweeps 18° → set Advance-Trip ring to 360° − 18° = 342°!", textZH: "点通电后的同步表放大：频差 0.25 Hz = 90°/秒，0.20 秒延迟转过 18° → 将提前角拨至 360° − 18° = 342°！", spotView: "room", spotX: 0.49, spotY: 0.44)
            }
            if !flags.contains("r34_handle_taken") {
                return HintResult(textEN: "Collect the Insulated Breaker Lever revealed in the lower synchroscope recess.", textZH: "拾取同步表下方暗格露出的「绝缘断路器操作柄」。", spotView: "synchro", spotX: 0.52, spotY: 0.74)
            }
            if !flags.contains("r34_breaker_built") {
                return HintResult(textEN: "Tap 🔍 on Insulated Breaker Lever in toolbox, pick Heavy Copper Bus Fuse, and snap together the Fused High-Voltage Breaker Arm!", textZH: "点道具栏「绝缘断路器操作柄」的 🔍，再选中「重型紫铜母线熔断器」装配成「装入熔丝的高压断路器拉杆」！", spotView: nil, spotX: 0.5, spotY: 0.5)
            }
            if !flags.contains("r34_breaker_in") && !flags.contains("r34_grid_tied") {
                return HintResult(textEN: "Zoom into the slate oil-breaker panel, pick Fused High-Voltage Breaker Arm, and seat it into the open switch jaws.", textZH: "点石板高压断路器放大，选中「装入熔丝的高压断路器拉杆」扣入刀闸下口。", spotView: "room", spotX: 0.69, spotY: 0.54)
            }
            if !flags.contains("r34_grid_tied") {
                return HintResult(textEN: "Tap the seated Breaker Arm again to throw it UP into SYNCH-CLOSED and release the steel gallery door!", textZH: "再点一下刀闸向上推合并网，解除溢洪道钢门电磁锁！", spotView: "breaker", spotX: 0.50, spotY: 0.56)
            }
            return HintResult(textEN: "Grid synced! Zoom into the right steel spillway gallery door and push it open to escape!", textZH: "并网完成！点右侧溢洪道钢门放大并推门逃脱！", spotView: "room", spotX: 0.89, spotY: 0.52)

        case .room35:
            if !flags.contains("r35_wick_taken") {
                return HintResult(textEN: "Zoom into the left kerosene oil bench to read the focal gauge (f=12, u=20 cm) and pick up the Kerosene Cotton Wick Cartridge.", textZH: "点左侧煤油维护台放大，查看焦距铭牌（f=12、u=20 cm）并拾取「煤油棉芯灯筒」。", spotView: "room", spotX: 0.10, spotY: 0.66)
            }
            if !flags.contains("r35_chimney_taken") {
                return HintResult(textEN: "Zoom into the 1889 Admiralty almanac desk to read the optics & light list and collect the Fluted Brass Lamp Chimney.", textZH: "点 1889 年鉴桌放大，查看光学与灯质表并拾取「棱纹黄铜灯罩筒」。", spotView: "room", spotX: 0.29, spotY: 0.66)
            }
            if !flags.contains("r35_argand_built") {
                return HintResult(textEN: "Tap 🔍 on Fluted Brass Lamp Chimney in toolbox, pick Cotton Wick Cartridge, and lock together the Assembled Argand Burner!", textZH: "点道具栏「棱纹黄铜灯罩筒」的 🔍，再选中「煤油棉芯灯筒」组装成「组装阿甘德灯头」！", spotView: nil, spotX: 0.5, spotY: 0.5)
            }
            if !flags.contains("r35_burner_in") {
                return HintResult(textEN: "Zoom into the center Fresnel crystal lens core, pick Assembled Argand Burner, and seat it inside the cradle.", textZH: "点中央菲涅尔水晶透镜放大，选中「组装阿甘德灯头」放入中央灯座。", spotView: "room", spotX: 0.49, spotY: 0.45)
            }
            if !flags.contains("r35_beam_lit") {
                return HintResult(textEN: "Thin lens: 1/v = 1/12 − 1/20 = 1/30 → v = 30 cm; Snell TIR: arcsin(1/1.50) = 41.81° → 42°! Dial 30 cm & 42° and align!", textZH: "薄透镜 1/v = 1/12 − 1/20 → v = 30 cm；全反射临界角 arcsin(1/1.50) ≈ 42°！调准 30 cm 与 42° 并校准！", spotView: "fresnel", spotX: 0.50, spotY: 0.54)
            }
            if !flags.contains("r35_clockwork_open") {
                return HintResult(textEN: "Compass flashes: N=Oc 5s(7), E=Fl 5s(4), S=Oc 3s(9), W=Oc 7s(2) → Enter 7492 on the clockwork weight-box!", textZH: "四方位灯质：N=Oc 5s(7)、E=Fl 5s(4)、S=Oc 3s(9)、W=Oc 7s(2) → 在钟表重锤箱输入 7492！", spotView: "room", spotX: 0.69, spotY: 0.60)
            }
            if !flags.contains("r35_spoke_taken") {
                return HintResult(textEN: "Grab the Cast-Iron Storm-Hatch Spoke from the unlocked clockwork weight-box.", textZH: "拾取打开的重锤箱里的「铸铁风暴舱盖扳手杆」。", spotView: "clockwork", spotX: 0.52, spotY: 0.70)
            }
            if !flags.contains("r35_spoke_in") {
                return HintResult(textEN: "Zoom into the right bronze floor storm hatch, pick Cast-Iron Storm-Hatch Spoke, and insert it into the wheel boss.", textZH: "点右侧青铜风暴舱盖放大，选中「铸铁风暴舱盖扳手杆」插进手轮轴孔。", spotView: "room", spotX: 0.89, spotY: 0.68)
            }
            return HintResult(textEN: "Tap the inserted Storm-Hatch Spoke to spin counterclockwise and lift open the lighthouse spiral stairs!", textZH: "再点一下扳手杆逆时针旋开风暴舱盖！", spotView: "hatch", spotX: 0.50, spotY: 0.56)

        case .room36:
            if !flags.contains("r36_blade_taken") {
                return HintResult(textEN: "Zoom into the left mechanic's toolbox cart and collect the Brass Magneto Key Blade.", textZH: "点左侧机械师工具推车放大，拾取「黄铜磁电机钥匙齿杆」。", spotView: "room", spotX: 0.10, spotY: 0.68)
            }
            if !flags.contains("r36_fuel_balanced") {
                return HintResult(textEN: "Total 480 gal / 4 = 120 gal/tank: set Fuel Crossfeed valves A=60, B=30, C=60 gal and pull Boost Pump!", textZH: "总油量 480 / 4 = 每箱 120 加仑：在燃油交输阀板设 A=60、B=30、C=60 加仑并拉增压开关！", spotView: "room", spotX: 0.29, spotY: 0.60)
            }
            if !flags.contains("r36_bow_taken") {
                return HintResult(textEN: "Collect the Stamped Steel Ignition Bow popped out of the fuel-panel map flap.", textZH: "拾取燃油板右下角航图暗格弹出的「冲压钢点火钥匙柄」。", spotView: "fuel", spotX: 0.76, spotY: 0.72)
            }
            if !flags.contains("r36_mag_forged") {
                return HintResult(textEN: "Tap 🔍 on Brass Magneto Key Blade in toolbox, pick Stamped Ignition Bow, and press-pin the Aircraft Magneto Ignition Key!", textZH: "点道具栏「黄铜磁电机钥匙齿杆」的 🔍，再选中「冲压钢点火钥匙柄」铆接成「航空磁电机点火钥匙」！", spotView: nil, spotX: 0.5, spotY: 0.5)
            }
            if !flags.contains("r36_magkey_in") {
                return HintResult(textEN: "Zoom into the illuminated instrument dash, pick Aircraft Magneto Ignition Key, and insert it at OFF.", textZH: "点通电后的驾驶舱仪表台放大，选中「航空磁电机点火钥匙」插进锁孔。", spotView: "room", spotX: 0.69, spotY: 0.52)
            }
            if !flags.contains("r36_engine_started") {
                return HintResult(textEN: "Wind-triangle: WCA = arcsin(60/120) = 30° → TH = 090° − 30° = 060° → MH = 060° − 12°E = 048°! Dial Gyro 048°, then cycle BOTH → L → R → BOTH → START!", textZH: "风三角：偏流角 arcsin(60/120) = 30° → 真航向 060° → 减东磁差 12° = 048°！陀螺仪调至 048°，再依次旋转 BOTH → L → R → BOTH → START！", spotView: "dash", spotX: 0.50, spotY: 0.52)
            }
            if !flags.contains("r36_canopy_unlatched") {
                return HintResult(textEN: "Engines running! Zoom into the right sliding canopy and pull the red pneumatic release handle.", textZH: "双发已启动！点右侧滑动座舱盖放大并拉下红色气动解锁手柄。", spotView: "room", spotX: 0.89, spotY: 0.48)
            }
            return HintResult(textEN: "Canopy unlatched! Tap again to roll the aluminum greenhouse canopy aft into the hangar!", textZH: "座舱盖已释锁！再点一次将座舱盖向后滑开逃脱！", spotView: "canopy", spotX: 0.50, spotY: 0.50)

        case .room37:
            if !flags.contains("r37_crucible_taken") {
                return HintResult(textEN: "Zoom into the left ingot rack to study the 1892 Smelting Chart (masses & displacements of A–D) and pick up the Graphite Crucible in Tongs.", textZH: "点左侧金属锭架放大，查看 1892 熔炼表（A–D 质量与排水体积）并拾取「火钳夹持的石墨坩埚」。", spotView: "room", spotX: 0.10, spotY: 0.66)
            }
            if !flags.contains("r37_damper_open") {
                return HintResult(textEN: "Densities ρ=m/V: A=7.30 (Tin), B=7.90 (Iron), C=8.90 (Copper), D=11.30 (Lead). On the Blast Damper tap A → B → C → D to surge the cupola to 1150°C!", textZH: "阿基米德比重 ρ=m/V：A=7.30(锡)、B=7.90(铁)、C=8.90(铜)、D=11.30(铅)。在鼓风风门依次点 A → B → C → D 升温至 1150°C！", spotView: "room", spotX: 0.29, spotY: 0.52)
            }
            if !flags.contains("r37_ingot_taken") {
                return HintResult(textEN: "Mold needs melt > 900°C & cupola max is 1150°C → only Ingot C (Copper, 1085°C) fits! Return to the ingot rack and take Ingot C.", textZH: "铸箱要求熔点 > 900°C 且炉温上限 1150°C → 仅 C 号红铜（1085°C）符合！回金属锭架拾取「C号金属锭（红铜）」。", spotView: "room", spotX: 0.10, spotY: 0.66)
            }
            if !flags.contains("r37_crucible_loaded") {
                return HintResult(textEN: "Tap 🔍 on Graphite Crucible in toolbox, pick Ingot C (Copper), and seat it inside the crucible bowl!", textZH: "点道具栏「火钳夹持的石墨坩埚」的 🔍，再选中「C号红铜锭」放入坩埚内腔！", spotView: nil, spotX: 0.5, spotY: 0.5)
            }
            if !flags.contains("r37_crucible_in") && !flags.contains("r37_molten_taken") {
                return HintResult(textEN: "Zoom into the roaring 1150°C cupola hearth, pick Crucible Loaded with Ingot C, and lower it into the coals.", textZH: "点 1150°C 化铁炉坩埚炉膛放大，选中「装入C号锭的坩埚」放进炽白煤火。", spotView: "room", spotX: 0.49, spotY: 0.56)
            }
            if !flags.contains("r37_molten_taken") {
                return HintResult(textEN: "Tap the heating crucible again to lift out the Molten Copper Crucible!", textZH: "再点一下炉膛里的坩埚夹出「满盛熔融铜液的坩埚」！", spotView: "crucible", spotX: 0.50, spotY: 0.58)
            }
            if !flags.contains("r37_mold_poured") && !flags.contains("r37_mold_open") {
                return HintResult(textEN: "Zoom into the green-sand key mold, pick Molten Copper Crucible, and poise it over the sprue gate.", textZH: "点型砂钥匙铸箱放大，选中「满盛熔融铜液的坩埚」对准浇口。", spotView: "room", spotX: 0.69, spotY: 0.66)
            }
            if !flags.contains("r37_mold_open") {
                return HintResult(textEN: "Tap the poised crucible again to pour molten copper, quench, and split open the green-sand flask!", textZH: "再点一下坩埚完成浇注、淬火并敲开型砂铸箱！", spotView: "mold", spotX: 0.50, spotY: 0.58)
            }
            if !flags.contains("r37_key_taken") {
                return HintResult(textEN: "Collect the Freshly Cast Copper Foundry Key gleaming inside the opened sand mold.", textZH: "拾取打开的砂箱里的「新铸紫铜工坊钥匙」。", spotView: "mold", spotX: 0.50, spotY: 0.68)
            }
            if !flags.contains("r37_door_key_in") {
                return HintResult(textEN: "Zoom into the right riveted ironworks blast door, pick Cast Copper Foundry Key, and insert it.", textZH: "点右侧铆接防爆铁门放大，选中「新铸紫铜工坊钥匙」插进锁孔。", spotView: "room", spotX: 0.89, spotY: 0.52)
            }
            return HintResult(textEN: "Tap the inserted Copper Key to withdraw the warded blast bolt and exit the Victorian Foundry!", textZH: "再点一下紫铜钥匙打开维多利亚铸铁工坊防爆大门！", spotView: "door", spotX: 0.44, spotY: 0.56)

        case .room38:
            if !flags.contains("r38_snowbox_open") {
                return HintResult(textEN: "Snow surface = 2450.00 − 1.85 = 2448.15 m ASL; above Rail Crown (2446.50 m) = 1.65 m = 165 cm! Zoom into the snowy window & dial 165 on the snow-report box!", textZH: "雪面海拔 2450.00 − 1.85 = 2448.15 m；减去轨顶 2446.50 m 得 1.65 m = 165 cm！在雪景窗报雪盒输入 165！", spotView: "room", spotX: 0.10, spotY: 0.48)
            }
            if !flags.contains("r38_pinion_taken") || !flags.contains("r38_cotter_taken") {
                return HintResult(textEN: "Collect BOTH the 16-Tooth Brass Spur Pinion and Bronze Shaft Cotter Pin from the opened snow-report box.", textZH: "从打开的报雪盒里拾取「16齿黄铜正齿轮」与「青铜轴键开口销」。", spotView: "window", spotX: 0.72, spotY: 0.72)
            }
            if !flags.contains("r38_pinion_keyed") {
                return HintResult(textEN: "Tap 🔍 on 16-Tooth Brass Pinion in toolbox, pick Bronze Cotter Pin, and seat it through the keyway!", textZH: "点道具栏「16齿黄铜正齿轮」的 🔍，再选中「青铜轴键开口销」穿入键槽装配！", spotView: nil, spotX: 0.5, spotY: 0.5)
            }
            if !flags.contains("r38_pinion_in") {
                return HintResult(textEN: "Zoom into the cast-iron compound gearbox, pick Keyed 16-Tooth Brass Pinion, and load it into the housing.", textZH: "点两级复合齿轮变速箱放大，选中「装配键销的16齿齿轮」装入箱体。", spotView: "room", spotX: 0.49, spotY: 0.64)
            }
            if !flags.contains("r38_gearbox_ok") {
                return HintResult(textEN: "165 cm requires 15:4 reduction with Z1+Z2=40 & Z3+Z4=52: assign Z1=15T, Z2=25T, Z3=16T, Z4=36T ((25/15)×(36/16)=15/4) & engage!", textZH: "165 cm 对应 15:4 减速比，结合轴距约束 Z1+Z2=40、Z3+Z4=52：装配 Z1=15T、Z2=25T、Z3=16T、Z4=36T 并合盖！", spotView: "gearbox", spotX: 0.50, spotY: 0.52)
            }
            if !flags.contains("r38_semaphore_catch") {
                return HintResult(textEN: "Zoom into the Alpine semaphore lever and tap to squeeze the brass quadrant grip free of STOP.", textZH: "点机械臂板信号拉杆放大，捏紧黄铜握把脱离 STOP 卡槽。", spotView: "room", spotX: 0.69, spotY: 0.54)
            }
            if !flags.contains("r38_semaphore_clear") {
                return HintResult(textEN: "Tap the unlatched semaphore lever again to pull it to 45° CLEAR and retract the chalet door bolt!", textZH: "再点一下信号拉杆拉到底，升起 45° 放行臂板并抽回大门锁栓！", spotView: "semaphore", spotX: 0.50, spotY: 0.50)
            }
            return HintResult(textEN: "Semaphore stands at 45° CLEAR! Zoom into the right timber chalet door and push it open onto the Alpine platform!", textZH: "信号臂板已放行！点右侧木石扳道房大门放大并推门通关！", spotView: "room", spotX: 0.89, spotY: 0.52)

        default:
            return nil
        }
    }
}
