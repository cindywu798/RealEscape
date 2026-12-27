import SwiftUI

// MARK: - Wave 6 (Rooms 49–58 · Act 6 Mid-Century Science & Espionage + Act 7 Luxury Hospitality, Culinary & Artisanal Suites) Photorealistic Escape Engine
extension RealEscapeStore {

    // MARK: - Wave 6 Transient State Reset (18 @Published Properties · Wave6_Integration.md §3)
    func resetWave6State() {
        r49ParityFlipped = false
        r49BootBits = Array(repeating: false, count: 9)
        r50RegPressure = 2500
        r50VentOrder = []
        r50BaroHpa = 995
        r51SelectedCables = []
        r52HeadingDeg = 90
        r52CpaKm = 20
        r53TrackTags = [0, 0, 0, 0]
        r54KelvinDials = [250, 265, 300]
        r54SeedGrid = [1, 0, 0, 4, 2, 0, 1, 0, 0, 0, 4, 0, 0, 2, 0, 0]
        r55SlatAngle = 0
        r56SoloCh = Array(repeating: false, count: 8)
        r56SignalChain = []
        r56CompDb = 10
        r57NotchAligned = [false, false, false, false]
        r57MetricDials = [90, 60, 55, 35]
        r58RampTemps = [50, 60, 75]
    }

    // MARK: - Wave 6 Room Intro Narration (Rooms 49–58)
    func wave6IntroNarration() {
        switch currentRoom {
        case .room49:
            say("System/68 Tape Vault — locate the single 2D parity error on the Hollerith punch card, arm the 9-track tape reel with its write-enable ring, and toggle the octal boot register.", "1968大型机磁带室——找出霍勒里斯穿孔卡唯一二维偶校验错位、给九轨磁带盘装上写允许环，并拨准八进制引导寄存器开关。")
        case .room50:
            say("Subterranean Radiosonde Vault — seal the helium valve, compute ideal-gas buoyancy to hoist the counterweight, and rank the North Atlantic isobar gradients on the Fortin barometer.", "地下气象气球实验室——装配密封调压阀、依理想气体浮力给气球充气拉起配重，并在福廷气压计上校准北大西洋等压线梯度。")
        case .room51:
            say("The Chancellery Safe Room — sandwich the diplomatic microfiche in its glass carrier, filter TOP SECRET Vienna cables chronologically, and decode the protocol treatise to open the hearth chute.", "大使馆机密密室——将外交缩微平片夹入玻璃载片投影、按时间筛选维也纳绝密电报，并查外交礼宾书破译壁炉暗道密码。")
        case .room52:
            say("NORAD Sector Four Bunker — extrapolate the bogey's polar intercept vector, link Deputy Key B to bridge the two-meter dual console, and execute the synchronized override.", "冷战雷达指挥地堡——推算不明目标的极坐标拦截点打开副官储物柜、以伸缩连杆组装B号钥匙，并同步转动双人控制台解除防爆门锁。")
        case .room53:
            say("The Wilson Cloud Chamber — fuse the Helmholtz magnet coil bridge, classify all four Lorentz-curved vapor tracks, and order them by Geiger-Muller shielding penetration.", "复古粒子云室实验室——装配亥姆霍兹励磁桥点亮磁场云室、依洛伦兹偏转分类四条径迹，再按盖革屏蔽穿透力打开铅衬保险柜。")
        case .room54:
            say("Permafrost Seed Cryo-Vault — convert Celsius preservation thresholds to Kelvin, build the thermal de-icer to thaw the blast hatch, and complete the 4×4 Svalbard heritage grain grid.", "北极冻土种子低温库——将摄氏保存阈值换算为开尔文取出除霜芯、通电融化舱门冻霜，并补全 4×4 斯瓦尔巴种子拉丁方阵。")
        case .room55:
            say("The Rain-Slicked Casefile — rub charcoal across the indented legal pad, tilt the venetian blinds to 45° to spotlight the caseboard, and expose the lying witness in the Pier 4 heist.", "1940年代黑色电影侦探事务所——用4B炭笔涂擦压痕便签纸、将百叶窗调至45°借霓虹光条照亮案情板，再揪出说谎证人打开铁箱。")
        case .room56:
            say("Studio B Control Room — solo the 8-channel mixing desk to isolate CARRIER tracks and total dB gain, solder the TRS patch cable, and route the dry signal chain to trip the airlock relay.", "1970年代模拟录音棚控制室——在八通道调音台独奏筛选载波轨并累加增益、压接 6.35mm 跳线，再接通干声信号链解除气密门联锁。")
        case .room57:
            say("Atelier Saint-Honore — align the four couture pattern balance notches, convert imperial inches to exact centimeters on the mannequin dials, and lever open the hidden velvet bust clasp.", "巴黎高定裁缝工坊——对齐四片牛皮纸版型对位剪口、将英寸尺寸精确换算为厘米拨准人台刻度轮，再用高定暗扣起子撬开人台暗舱。")
        case .room58:
            say("La Brigade Copper Kitchen — scale the six-cover truffle jus recipe to a twenty-five-cover gala, convert Fahrenheit cards to a Celsius sous-vide ramp, and assemble the walk-in brass latch.", "米其林红铜主厨厨房——将六人份黑松露酱汁按比例放大至二十五人宴会、换算华氏低温慢煮曲线融化蜂蜡，再装配冷库黄铜门把手。")
        default:
            break
        }
    }

    // MARK: - Wave 6 Bidirectional Manual Toolbox Combines (10 Pairs · Wave6_Integration.md §6)
    func selectWave6Combine(_ id: String) -> Bool {
        // R49: 10.5-Inch Magnetic Tape Reel + Write-Enable Ring -> .inspectTapeReel
        if ((selectedItem == "magTapeReel" && id == "writeRing") || (selectedItem == "writeRing" && id == "magTapeReel")) && overlay != .inspectTapeReel {
            if selectedItem == "magTapeReel" { selectedItem = "writeRing" }
            overlay = .inspectTapeReel
            SoundManager.shared.playBrassClick()
            say("Inspecting 10.5-Inch Magnetic Tape Reel — tap the rear hub groove with Write-Enable Ring to satisfy 'NO RING, NO WRITE'!", "放大 10.5 英寸磁带盘——直接点击背面轮毂凹槽卡入塑料写允许环！")
            return true
        }
        // R50: Cast-Iron Valve Handwheel + Copper Seal Gasket -> .inspectValveWheel
        if ((selectedItem == "valveWheel" && id == "teflonRing") || (selectedItem == "teflonRing" && id == "valveWheel")) && overlay != .inspectValveWheel {
            if selectedItem == "valveWheel" { selectedItem = "teflonRing" }
            overlay = .inspectValveWheel
            SoundManager.shared.playBrassClick()
            say("Inspecting Cast-Iron Valve Handwheel — tap the collar with Copper Seal Gasket to build the Sealed Regulator Valve!", "放大铸铁气阀手轮——直接点击阀颈套环装上紫铜密封垫圈！")
            return true
        }
        // R51: Microfiche Glass Carrier + Diplomatic Microfiche Film -> .inspectGlassCarrier
        if ((selectedItem == "glassCarrier" && id == "microficheCard") || (selectedItem == "microficheCard" && id == "glassCarrier")) && overlay != .inspectGlassCarrier {
            if selectedItem == "glassCarrier" { selectedItem = "microficheCard" }
            overlay = .inspectGlassCarrier
            SoundManager.shared.playBrassClick()
            say("Inspecting Microfiche Glass Carrier — tap the hinged platen with Diplomatic Microfiche Film to sandwich it flat!", "放大缩微玻璃载片夹——直接点击铰链玻璃片夹平外交缩微平片！")
            return true
        }
        // R52: Deputy Officer Key B + Telescoping Linkage Rod -> .inspectLaunchKeyB
        if ((selectedItem == "launchKeyB" && id == "extensionRod") || (selectedItem == "extensionRod" && id == "launchKeyB")) && overlay != .inspectLaunchKeyB {
            if selectedItem == "launchKeyB" { selectedItem = "extensionRod" }
            overlay = .inspectLaunchKeyB
            SoundManager.shared.playBrassClick()
            say("Inspecting Deputy Officer Key B — tap the slotted lever bow with Telescoping Linkage Rod to bridge the 2-meter console!", "放大副官B号启动钥匙——直接点击钥匙柄槽锁上伸缩机械同步连杆！")
            return true
        }
        // R53: Ceramic Coil Fuse + Copper Terminal Busbar -> .inspectCoilFuse
        if ((selectedItem == "coilFuse" && id == "copperBusbar") || (selectedItem == "copperBusbar" && id == "coilFuse")) && overlay != .inspectCoilFuse {
            if selectedItem == "coilFuse" { selectedItem = "copperBusbar" }
            overlay = .inspectCoilFuse
            SoundManager.shared.playBrassClick()
            say("Inspecting Ceramic Coil Fuse — tap the brass fuse clips with Copper Terminal Busbar to assemble the Fused Helmholtz Power Bridge!", "放大陶瓷高压线圈保险丝——直接点击黄铜夹座装配紫铜励磁汇流排！")
            return true
        }
        // R54: Thermal De-Icer Cartridge + 24V Cryo Lithium Battery -> .inspectDeicer
        if ((selectedItem == "heatCartridge" && id == "batteryPack") || (selectedItem == "batteryPack" && id == "heatCartridge")) && overlay != .inspectDeicer {
            if selectedItem == "heatCartridge" { selectedItem = "batteryPack" }
            overlay = .inspectDeicer
            SoundManager.shared.playBrassClick()
            say("Inspecting Thermal De-Icer Cartridge — tap the insulated terminal socket with 24V Cryo Lithium Battery to power it up!", "放大电热除霜芯——直接点击绝缘接线口扣上 24V 耐寒锂电池组！")
            return true
        }
        // R55: Indented Legal Notepad + 4B Drafting Charcoal Pencil -> .inspectNotepad
        if ((selectedItem == "indentedPad" && id == "charcoalPencil") || (selectedItem == "charcoalPencil" && id == "indentedPad")) && overlay != .inspectNotepad {
            if selectedItem == "indentedPad" { selectedItem = "charcoalPencil" }
            overlay = .inspectNotepad
            SoundManager.shared.playBrassClick()
            say("Inspecting Indented Legal Notepad — rub sideways with 4B Drafting Charcoal Pencil to lift the hidden carbon impression!", "放大压痕黄色便签纸——直接点击纸面用 4B 软炭铅笔侧涂显影压痕字迹！")
            return true
        }
        // R56: Shielded Audio Cable + Brass 1/4-Inch TRS Plug -> .inspectAudioCable
        if ((selectedItem == "bareCable" && id == "trsPlug") || (selectedItem == "trsPlug" && id == "bareCable")) && overlay != .inspectAudioCable {
            if selectedItem == "bareCable" { selectedItem = "trsPlug" }
            overlay = .inspectAudioCable
            SoundManager.shared.playBrassClick()
            say("Inspecting Shielded Audio Cable — tap the stripped copper leads with Brass 1/4-Inch TRS Plug to crimp the Soldered TRS Patch Cable!", "放大屏蔽音频线——直接点击裸露铜芯压接黄铜 6.35mm 音频插头！")
            return true
        }
        // R57: Ivory Clasp Hook Blade + Turned Ebony Ferrule Handle -> .inspectClaspHook
        if ((selectedItem == "ivoryHookTip" && id == "ebonyHandle") || (selectedItem == "ebonyHandle" && id == "ivoryHookTip")) && overlay != .inspectClaspHook {
            if selectedItem == "ivoryHookTip" { selectedItem = "ebonyHandle" }
            overlay = .inspectClaspHook
            SoundManager.shared.playBrassClick()
            say("Inspecting Ivory Clasp Hook Blade — tap the brass ferrule collar with Turned Ebony Handle to assemble the Couture Bust Clasp Tool!", "放大象牙暗扣钩头——直接点击黄铜箍套旋上黑檀木旋纹握柄！")
            return true
        }
        // R58: Cast-Brass Freezer Lever + Brass Latch Clevis Pin -> .inspectFreezerLever
        if ((selectedItem == "brassHandle" && id == "latchClevisPin") || (selectedItem == "latchClevisPin" && id == "brassHandle")) && overlay != .inspectFreezerLever {
            if selectedItem == "brassHandle" { selectedItem = "latchClevisPin" }
            overlay = .inspectFreezerLever
            SoundManager.shared.playBrassClick()
            say("Inspecting Cast-Brass Freezer Lever — tap the pivot eyelet with Brass Latch Clevis Pin to lock the Complete Brass Freezer Handle!", "放大铸铜冷库门把手杆——直接点击铰链孔穿入黄铜门闩固定销！")
            return true
        }
        return false
    }

    // MARK: - Wave 6 Item Magnifying-Glass Inspection (All Combine Ingredients + Assembled Results + Readable Memo)
    func inspectWave6Item(_ id: String) -> Bool {
        switch id {
        case "magTapeReel", "writeRing", "writableTapeReel":
            overlay = .inspectTapeReel; return true
        case "valveWheel", "teflonRing", "sealedValve":
            overlay = .inspectValveWheel; return true
        case "glassCarrier", "microficheCard", "loadedMicrofiche":
            overlay = .inspectGlassCarrier; return true
        case "launchKeyB", "extensionRod", "linkedLaunchKey":
            overlay = .inspectLaunchKeyB; return true
        case "coilFuse", "copperBusbar", "magnetBridge":
            overlay = .inspectCoilFuse; return true
        case "heatCartridge", "batteryPack", "poweredDeicer":
            overlay = .inspectDeicer; return true
        case "indentedPad", "charcoalPencil", "revealedMemo":
            overlay = .inspectNotepad; return true
        case "bareCable", "trsPlug", "repairedPatchCable":
            overlay = .inspectAudioCable; return true
        case "ivoryHookTip", "ebonyHandle", "corsetClaspKey":
            overlay = .inspectClaspHook; return true
        case "brassHandle", "latchClevisPin", "assembledFreezerLatch":
            overlay = .inspectFreezerLever; return true
        default:
            return false
        }
    }

    // MARK: - Wave 6 Close-Up View Titles (Rooms 49–58)
    var currentViewTitleW6: String? {
        switch (currentRoom, view) {
        case (.room49, "hopper"): return L("Hollerith Punch-Card Hopper", "霍勒里斯穿孔卡片槽")
        case (.room49, "terminal"): return L("Under-Desk Magnetic Tape Vault", "终端机下方磁带密码库")
        case (.room49, "tapedrive"): return L("9-Track Vertical Magnetic Tape Drive", "IBM蓝立式九轨磁带机")
        case (.room49, "console"): return L("System/68 Toggle-Switch Console", "大型机八进制拨动开关主控台")
        case (.room49, "door"): return L("Mainframe Cleanroom Badge Exit", "机房磁卡门禁防尘钢门")

        case (.room50, "chart"): return L("North Atlantic Synoptic Isobar Map", "北大西洋玻璃罩等压线天气图")
        case (.room50, "gantry"): return L("Radiosonde Balloon Counterweight Rig", "气象探空气球配重吊架")
        case (.room50, "manifold"): return L("Compressed Helium Regulator Manifold", "高压氦气调压汇流阀")
        case (.room50, "barometer"): return L("Mercury Fortin Brass Barometer", "水银福廷黄铜精密气压计")
        case (.room50, "door"): return L("Subterranean Cavern Bulkhead Door", "地下气象洞库防爆钢门")

        case (.room51, "desk"): return L("Ambassador's Walnut Dispatch Desk", "大使胡桃木密电书桌")
        case (.room51, "viewer"): return L("Desktop Optical Microfiche Reader", "桌面光学缩微胶片阅读器")
        case (.room51, "hearth"): return L("Carved Marble Hearth & Mantel Dial", "雕花大理石壁炉与暗格锁")
        case (.room51, "chute"): return L("Concealed Cast-Iron Extraction Chute", "壁炉铁质旋转逃生暗道")

        case (.room52, "radar"): return L("Green-Phosphor PPI CRT Radar Scope", "绿磷光圆屏 PPI 雷达显示器")
        case (.room52, "plot"): return L("Laminated Polar Intercept Plotting Table", "极坐标拦截标绘台")
        case (.room52, "locker"): return L("Deputy Officer Key Security Locker", "副官钥匙加密钢制储物柜")
        case (.room52, "console"): return L("Two-Meter Dual-Operator Launch Console", "两米间距双人安全钥匙发射台")
        case (.room52, "door"): return L("Spoked Steel NORAD Blast Door", "冷战地堡手轮钢制防爆门")

        case (.room53, "rack"): return L("Shielding Plate Rack & Geiger Bench", "辐射屏蔽板架与盖革计数台")
        case (.room53, "chamber"): return L("Wilson Cloud Chamber & Helmholtz Coils", "威尔逊云室与亥姆霍兹线圈")
        case (.room53, "safe"): return L("Lead-Lined Nuclear Isotope Safe", "重型铅衬同位素密码保险柜")
        case (.room53, "door"): return L("Radiation-Shielded Laboratory Steel Door", "核物理实验室铅衬钢门")

        case (.room54, "bench"): return L("Arctic Cryo-Specimen Prep Bench", "北极冻土标本预处理台")
        case (.room54, "thermo"): return L("LED Kelvin Cryo-Thermostat Panel", "蓝白 LED 开尔文低温温控仪")
        case (.room54, "grid"): return L("4×4 Svalbard Heritage Seed Drawer Bay", "4×4 斯瓦尔巴农作物种子抽屉阵")
        case (.room54, "heater"): return L("Door-Seal Thermal De-Icer Junction", "舱门除霜电热接线箱")
        case (.room54, "door"): return L("Frost-Sealed Insulated Cryo Blast Hatch", "覆霜保温低温防爆舱门")

        case (.room55, "desk"): return L("Noir Detective's Mahogany Desk", "红木侦探书桌与压痕便签")
        case (.room55, "blinds"): return L("Metal Venetian Blinds & Cord Cleat", "金属百叶窗与拉绳羊角栓")
        case (.room55, "board"): return L("Pier 4 Heist Cork Evidence Board", "四号码头案情软木证据板")
        case (.room55, "cabinet"): return L("Locked Oak Dossier Cabinet & Strongbox", "橡木档案柜与内藏密码铁箱")
        case (.room55, "door"): return L("Frosted-Glass Rainy Corridor Door", "磨砂玻璃雨夜走廊门")

        case (.room56, "tapedeck"): return L("Studer 2-Inch Master Tape Deck", "两英寸模拟母带盘式机")
        case (.room56, "console"): return L("8-Channel Walnut Analog Mixing Desk", "八通道胡桃木模拟调音台")
        case (.room56, "rack"): return L("Locked Outboard Compressor Rack", "带锁外置压限器机架柜")
        case (.room56, "patch"): return L("Quarter-Inch TT Patch-Bay Matrix", "6.35mm 音频跳线矩阵板")
        case (.room56, "door"): return L("Heavy Acoustic Studio Airlock Door", "录音棚重型隔音气密门")

        case (.room57, "table"): return L("Oak Haute Couture Pattern Table", "高定橡木牛皮纸裁剪台")
        case (.room57, "cabinet"): return L("Gilded Parisian Sewing Cabinet", "法式鎏金裁缝工具柜")
        case (.room57, "mannequin"): return L("Velvet-Bodice Linen Couture Mannequin", "丝绒胸衣亚麻高定人台")
        case (.room57, "door"): return L("Paneled Rue Saint-Honoré Salon Door", "圣奥诺雷街法式雕花沙龙门")

        case (.room58, "island"): return L("Butcher-Block Prep Island & Tasting Ledger", "实木砧板料理岛与品鉴账本")
        case (.room58, "pantry"): return L("Locked Dry-Store Pantry Safe", "干货储藏室密码保险柜")
        case (.room58, "sousvide"): return L("Stainless Immersion Sous-Vide Bath", "不锈钢低温慢煮水浴槽")
        case (.room58, "door"): return L("Walk-In Brass Cold-Room Freezer Door", "重型黄铜步入式冷库门")

        default: return nil
        }
    }

    // MARK: - Wave 6 Photo Assets (Exact 90 Scenes from design/wave6_shot_plan.json)
    var currentPhotoNameW6: String? {
        switch currentRoom {
        case .room49:
            switch view {
            case "room": return flags.contains("r49_tape_booted") ? "r49_room_ready" : "r49_room_main"
            case "hopper": return "r49_hopper_idle"
            case "terminal": return flags.contains("r49_terminal_open") ? "r49_terminal_open" : "r49_terminal_closed"
            case "tapedrive": return "r49_tapedrive_idle"
            case "console": return "r49_console_idle"
            case "door": return flags.contains("r49_door_open") ? "r49_door_open" : "r49_door_closed"
            default: return flags.contains("r49_tape_booted") ? "r49_room_ready" : "r49_room_main"
            }

        case .room50:
            switch view {
            case "room": return flags.contains("r50_balloon_inflated") ? "r50_room_inflated" : "r50_room_main"
            case "chart": return "r50_chart_idle"
            case "gantry": return "r50_gantry_idle"
            case "manifold": return flags.contains("r50_balloon_inflated") ? "r50_manifold_open" : "r50_manifold_idle"
            case "barometer": return "r50_barometer_idle"
            case "door": return flags.contains("r50_door_open") ? "r50_door_open" : "r50_door_closed"
            default: return flags.contains("r50_balloon_inflated") ? "r50_room_inflated" : "r50_room_main"
            }

        case .room51:
            switch view {
            case "room": return flags.contains("r51_chute_open") ? "r51_room_chute_open" : "r51_room_main"
            case "desk": return "r51_desk_idle"
            case "viewer": return flags.contains("r51_viewer_lit") ? "r51_viewer_lit" : "r51_viewer_dark"
            case "hearth": return flags.contains("r51_hearth_open") ? "r51_hearth_open" : "r51_hearth_closed"
            case "chute": return flags.contains("r51_chute_open") ? "r51_chute_open" : "r51_chute_closed"
            default: return flags.contains("r51_chute_open") ? "r51_room_chute_open" : "r51_room_main"
            }

        case .room52:
            switch view {
            case "room": return flags.contains("r52_override_on") ? "r52_room_override" : "r52_room_main"
            case "radar": return "r52_radar_idle"
            case "plot": return "r52_plot_idle"
            case "locker": return flags.contains("r52_locker_open") ? "r52_locker_open" : "r52_locker_closed"
            case "console": return "r52_console_idle"
            case "door": return flags.contains("r52_door_open") ? "r52_door_open" : "r52_door_closed"
            default: return flags.contains("r52_override_on") ? "r52_room_override" : "r52_room_main"
            }

        case .room53:
            switch view {
            case "room": return flags.contains("r53_chamber_lit") ? "r53_room_magnet_on" : "r53_room_main"
            case "rack": return "r53_rack_idle"
            case "chamber": return flags.contains("r53_chamber_lit") ? "r53_chamber_lit" : "r53_chamber_dark"
            case "safe": return flags.contains("r53_safe_open") ? "r53_safe_open" : "r53_safe_closed"
            case "door": return flags.contains("r53_door_open") ? "r53_door_open" : "r53_door_closed"
            default: return flags.contains("r53_chamber_lit") ? "r53_room_magnet_on" : "r53_room_main"
            }

        case .room54:
            switch view {
            case "room": return flags.contains("r54_door_thawed") ? "r54_room_defrosted" : "r54_room_main"
            case "bench": return "r54_bench_idle"
            case "thermo": return flags.contains("r54_thermo_open") ? "r54_thermo_open" : "r54_thermo_closed"
            case "grid": return "r54_grid_idle"
            case "heater": return "r54_heater_idle"
            case "door": return flags.contains("r54_door_open") ? "r54_door_open" : "r54_door_closed"
            default: return flags.contains("r54_door_thawed") ? "r54_room_defrosted" : "r54_room_main"
            }

        case .room55:
            switch view {
            case "room": return flags.contains("r55_blinds_aligned") ? "r55_room_blinds_aligned" : "r55_room_main"
            case "desk": return "r55_desk_idle"
            case "blinds": return "r55_blinds_idle"
            case "board": return flags.contains("r55_blinds_aligned") ? "r55_board_lit" : "r55_board_dark"
            case "cabinet": return "r55_cabinet_closed"
            case "door": return flags.contains("r55_door_open") ? "r55_door_open" : "r55_door_closed"
            default: return flags.contains("r55_blinds_aligned") ? "r55_room_blinds_aligned" : "r55_room_main"
            }

        case .room56:
            switch view {
            case "room": return flags.contains("r56_relay_tripped") ? "r56_room_unlocked" : "r56_room_main"
            case "tapedeck": return "r56_tapedeck_idle"
            case "console": return "r56_console_idle"
            case "rack": return flags.contains("r56_rack_open") ? "r56_rack_open" : "r56_rack_closed"
            case "patch": return "r56_patch_idle"
            case "door": return flags.contains("r56_door_open") ? "r56_door_open" : "r56_door_closed"
            default: return flags.contains("r56_relay_tripped") ? "r56_room_unlocked" : "r56_room_main"
            }

        case .room57:
            switch view {
            case "room": return flags.contains("r57_mannequin_open") ? "r57_room_mannequin_open" : "r57_room_main"
            case "table": return "r57_table_idle"
            case "cabinet": return flags.contains("r57_cabinet_open") ? "r57_cabinet_open" : "r57_cabinet_closed"
            case "mannequin": return flags.contains("r57_mannequin_open") ? "r57_mannequin_open" : "r57_mannequin_closed"
            case "door": return flags.contains("r57_door_open") ? "r57_door_open" : "r57_door_closed"
            default: return flags.contains("r57_mannequin_open") ? "r57_room_mannequin_open" : "r57_room_main"
            }

        case .room58:
            switch view {
            case "room": return flags.contains("r58_wax_melted") ? "r58_room_steam" : "r58_room_main"
            case "island": return "r58_island_idle"
            case "pantry": return flags.contains("r58_pantry_open") ? "r58_pantry_open" : "r58_pantry_closed"
            case "sousvide": return flags.contains("r58_wax_melted") ? "r58_sousvide_hot" : "r58_sousvide_off"
            case "door": return flags.contains("r58_door_open") ? "r58_door_open" : "r58_door_closed"
            default: return flags.contains("r58_wax_melted") ? "r58_room_steam" : "r58_room_main"
            }

        default:
            return nil
        }
    }

    // MARK: - Wave 6 Transparent PNG Prop Overlays (Strictly Wave6_Integration.md §5 Assets)
    var currentScenePropsW6: [ScenePropOverlay] {
        var props: [ScenePropOverlay] = []
        switch (currentRoom, view) {
        // === ROOM 49: System/68 Tape Vault ===
        case (.room49, "hopper"):
            if !flags.contains("r49_ring_taken") {
                props.append(ScenePropOverlay(id: "r49_ring", assetName: "prop_write_ring", x: 0.78, y: 0.52, width: 0.14, height: 0.18, rotation: -12))
            }
        case (.room49, "terminal"):
            if flags.contains("r49_terminal_open") && !flags.contains("r49_reel_taken") {
                props.append(ScenePropOverlay(id: "r49_reel", assetName: "prop_mag_tape", x: 0.50, y: 0.68, width: 0.18, height: 0.22, rotation: -8))
            }
        case (.room49, "tapedrive"):
            if flags.contains("r49_tape_mounted") && !flags.contains("r49_tape_booted") {
                props.append(ScenePropOverlay(id: "r49_tape_mounted", assetName: "prop_armed_tape", x: 0.502, y: 0.306, width: 0.22, height: 0.36, rotation: 0, isInsertedLock: true, turnDegrees: 180))
            } else if flags.contains("r49_tape_booted") {
                props.append(ScenePropOverlay(id: "r49_tape_running", assetName: "prop_armed_tape", x: 0.502, y: 0.306, width: 0.22, height: 0.36, rotation: 0))
            }
        case (.room49, "console"):
            if flags.contains("r49_switches_done") && !flags.contains("r49_badge_taken") {
                props.append(ScenePropOverlay(id: "r49_badge", assetName: "prop_punch_badge", x: 0.735, y: 0.775, width: 0.15, height: 0.17, rotation: 8))
            }
        case (.room49, "door"):
            if flags.contains("r49_door_card_in") && !flags.contains("r49_door_open") {
                props.append(ScenePropOverlay(id: "r49_badge_in", assetName: "prop_punch_badge", x: 0.723, y: 0.330, width: 0.10, height: 0.16, rotation: 0, isInsertedLock: true, turnDegrees: 18))
            }

        // === ROOM 50: Subterranean Radiosonde Vault ===
        case (.room50, "chart"):
            if !flags.contains("r50_wheel_taken") {
                props.append(ScenePropOverlay(id: "r50_wheel", assetName: "prop_valve_wheel", x: 0.72, y: 0.79, width: 0.16, height: 0.20, rotation: 10))
            }
        case (.room50, "gantry"):
            if !flags.contains("r50_gasket_taken") {
                props.append(ScenePropOverlay(id: "r50_gasket", assetName: "prop_copper_gasket", x: 0.78, y: 0.78, width: 0.14, height: 0.16, rotation: -14))
            }
        case (.room50, "manifold"):
            if flags.contains("r50_valve_seated") {
                props.append(ScenePropOverlay(id: "r50_valve_in", assetName: "prop_sealed_valve", x: 0.50, y: 0.565, width: 0.18, height: 0.23, rotation: 0, isInsertedLock: !flags.contains("r50_balloon_inflated"), turnDegrees: 180))
            }
        case (.room50, "barometer"):
            if flags.contains("r50_barometer_open") && !flags.contains("r50_key_taken") {
                props.append(ScenePropOverlay(id: "r50_bkey", assetName: "prop_bunker_key", x: 0.576, y: 0.855, width: 0.14, height: 0.15, rotation: 62))
            }
        case (.room50, "door"):
            if flags.contains("r50_door_key_in") && !flags.contains("r50_door_open") {
                props.append(ScenePropOverlay(id: "r50_bkey_in", assetName: "prop_bunker_key", x: 0.387, y: 0.774, width: 0.10, height: 0.16, rotation: 0, isInsertedLock: true, turnDegrees: 90))
            }

        // === ROOM 51: The Chancellery Safe Room ===
        case (.room51, "desk"):
            if !flags.contains("r51_film_taken") {
                props.append(ScenePropOverlay(id: "r51_film", assetName: "prop_microfiche_film", x: 0.73, y: 0.64, width: 0.18, height: 0.20, rotation: -10))
            }
        case (.room51, "viewer"):
            if flags.contains("r51_viewer_loaded") && !flags.contains("r51_viewer_lit") {
                props.append(ScenePropOverlay(id: "r51_fiche_in", assetName: "prop_framed_fiche", x: 0.50, y: 0.74, width: 0.20, height: 0.15, rotation: 0, isInsertedLock: true, turnDegrees: 14))
            }
        case (.room51, "hearth"):
            if !flags.contains("r51_carrier_taken") {
                props.append(ScenePropOverlay(id: "r51_carrier", assetName: "prop_glass_carrier", x: 0.22, y: 0.25, width: 0.17, height: 0.16, rotation: -6))
            }
            if flags.contains("r51_hearth_open") && !flags.contains("r51_crank_taken") {
                props.append(ScenePropOverlay(id: "r51_crank", assetName: "prop_vent_crank", x: 0.52, y: 0.66, width: 0.16, height: 0.19, rotation: 22))
            }
        case (.room51, "chute"):
            if flags.contains("r51_chute_crank_in") && !flags.contains("r51_chute_open") {
                props.append(ScenePropOverlay(id: "r51_crank_in", assetName: "prop_vent_crank", x: 0.50, y: 0.515, width: 0.16, height: 0.22, rotation: 10, isInsertedLock: true, turnDegrees: 180))
            }

        // === ROOM 52: NORAD Sector Four Bunker ===
        case (.room52, "radar"):
            if !flags.contains("r52_keya_taken") {
                props.append(ScenePropOverlay(id: "r52_keya", assetName: "prop_launch_key_a", x: 0.76, y: 0.71, width: 0.15, height: 0.18, rotation: -14))
            }
        case (.room52, "plot"):
            if !flags.contains("r52_rod_taken") {
                props.append(ScenePropOverlay(id: "r52_rod", assetName: "prop_linkage_rod", x: 0.80, y: 0.78, width: 0.20, height: 0.16, rotation: -22))
            }
        case (.room52, "locker"):
            if flags.contains("r52_locker_open") && !flags.contains("r52_keyb_taken") {
                props.append(ScenePropOverlay(id: "r52_keyb", assetName: "prop_launch_key_b", x: 0.50, y: 0.435, width: 0.15, height: 0.16, rotation: -8))
            }
        case (.room52, "console"):
            if flags.contains("r52_keya_in") {
                props.append(ScenePropOverlay(id: "r52_keya_seated", assetName: "prop_launch_key_a", x: 0.174, y: 0.551, width: 0.12, height: 0.18, rotation: flags.contains("r52_override_on") ? 90 : 0))
            }
            if flags.contains("r52_keyb_in") {
                props.append(ScenePropOverlay(id: "r52_keyb_seated", assetName: "prop_linked_key_b", x: 0.826, y: 0.554, width: 0.14, height: 0.19, rotation: flags.contains("r52_override_on") ? 90 : 0))
            }

        // === ROOM 53: The Wilson Cloud Chamber ===
        case (.room53, "rack"):
            if !flags.contains("r53_fuse_taken") {
                props.append(ScenePropOverlay(id: "r53_fuse", assetName: "prop_bus_fuse", x: 0.24, y: 0.76, width: 0.15, height: 0.18, rotation: -16))
            }
            if !flags.contains("r53_busbar_taken") {
                props.append(ScenePropOverlay(id: "r53_busbar", assetName: "prop_copper_busbar", x: 0.76, y: 0.76, width: 0.17, height: 0.17, rotation: 14))
            }
        case (.room53, "chamber"):
            if flags.contains("r53_bridge_in") && !flags.contains("r53_chamber_lit") {
                props.append(ScenePropOverlay(id: "r53_bridge_clamped", assetName: "prop_magnet_bridge", x: 0.57, y: 0.75, width: 0.16, height: 0.16, rotation: 0, isInsertedLock: true, turnDegrees: 24))
            } else if flags.contains("r53_chamber_lit") {
                props.append(ScenePropOverlay(id: "r53_bridge_live", assetName: "prop_magnet_bridge", x: 0.57, y: 0.75, width: 0.16, height: 0.16, rotation: 0))
            }
        case (.room53, "safe"):
            if flags.contains("r53_safe_open") && !flags.contains("r53_key_taken") {
                props.append(ScenePropOverlay(id: "r53_lkey", assetName: "prop_vault_master_key", x: 0.48, y: 0.71, width: 0.15, height: 0.16, rotation: 66))
            }
        case (.room53, "door"):
            if flags.contains("r53_door_key_in") && !flags.contains("r53_door_open") {
                props.append(ScenePropOverlay(id: "r53_lkey_in", assetName: "prop_vault_master_key", x: 0.365, y: 0.679, width: 0.10, height: 0.16, rotation: 0, isInsertedLock: true, turnDegrees: 90))
            }

        // === ROOM 54: Permafrost Seed Cryo-Vault ===
        case (.room54, "bench"):
            if !flags.contains("r54_battery_taken") {
                props.append(ScenePropOverlay(id: "r54_battery", assetName: "prop_cryo_battery", x: 0.72, y: 0.67, width: 0.18, height: 0.21, rotation: -12))
            }
        case (.room54, "thermo"):
            if flags.contains("r54_thermo_open") && !flags.contains("r54_cartridge_taken") {
                props.append(ScenePropOverlay(id: "r54_cartridge", assetName: "prop_heat_cartridge", x: 0.50, y: 0.69, width: 0.17, height: 0.18, rotation: -8))
            }
        case (.room54, "grid"):
            if flags.contains("r54_grid_open") && !flags.contains("r54_keycard_taken") {
                props.append(ScenePropOverlay(id: "r54_keycard", assetName: "prop_cryo_keycard", x: 0.84, y: 0.75, width: 0.15, height: 0.14, rotation: 6))
            }
        case (.room54, "heater"):
            if flags.contains("r54_heater_plugged") && !flags.contains("r54_door_thawed") {
                props.append(ScenePropOverlay(id: "r54_deicer_in", assetName: "prop_powered_deicer", x: 0.455, y: 0.505, width: 0.17, height: 0.22, rotation: 0, isInsertedLock: true, turnDegrees: 22))
            } else if flags.contains("r54_door_thawed") {
                props.append(ScenePropOverlay(id: "r54_deicer_live", assetName: "prop_powered_deicer", x: 0.455, y: 0.505, width: 0.17, height: 0.22, rotation: 10))
            }
        case (.room54, "door"):
            if flags.contains("r54_door_card_in") && !flags.contains("r54_door_open") {
                props.append(ScenePropOverlay(id: "r54_card_in", assetName: "prop_cryo_keycard", x: 0.870, y: 0.595, width: 0.10, height: 0.15, rotation: 0, isInsertedLock: true, turnDegrees: 18))
            }

        // === ROOM 55: The Rain-Slicked Casefile ===
        case (.room55, "desk"):
            if !flags.contains("r55_pad_taken") {
                props.append(ScenePropOverlay(id: "r55_pad", assetName: "prop_indented_pad", x: 0.62, y: 0.61, width: 0.20, height: 0.24, rotation: -12))
            }
        case (.room55, "board"):
            if !flags.contains("r55_pencil_taken") {
                props.append(ScenePropOverlay(id: "r55_pencil", assetName: "prop_charcoal_pencil", x: 0.70, y: 0.845, width: 0.20, height: 0.12, rotation: 4))
            }
        case (.room55, "cabinet"):
            if flags.contains("r55_strongbox_open") && !flags.contains("r55_key_taken") {
                props.append(ScenePropOverlay(id: "r55_okey", assetName: "prop_silver_key", x: 0.67, y: 0.82, width: 0.15, height: 0.15, rotation: 14))
            }
        case (.room55, "door"):
            if flags.contains("r55_door_key_in") && !flags.contains("r55_door_open") {
                props.append(ScenePropOverlay(id: "r55_okey_in", assetName: "prop_silver_key", x: 0.336, y: 0.615, width: 0.10, height: 0.16, rotation: 0, isInsertedLock: true, turnDegrees: 90))
            }

        // === ROOM 56: Studio B Control Room ===
        case (.room56, "tapedeck"):
            if !flags.contains("r56_cable_taken") {
                props.append(ScenePropOverlay(id: "r56_cable", assetName: "prop_bare_cable", x: 0.725, y: 0.715, width: 0.22, height: 0.24, rotation: -10))
            }
        case (.room56, "rack"):
            if flags.contains("r56_rack_open") && !flags.contains("r56_plug_taken") {
                props.append(ScenePropOverlay(id: "r56_plug", assetName: "prop_trs_plug", x: 0.50, y: 0.70, width: 0.14, height: 0.14, rotation: 18))
            }
        case (.room56, "patch"):
            if flags.contains("r56_cable_wired") {
                props.append(ScenePropOverlay(id: "r56_cable_in", assetName: "prop_trs_cable", x: 0.295, y: 0.505, width: 0.22, height: 0.24, rotation: 0))
            }
            if flags.contains("r56_relay_tripped") && !flags.contains("r56_key_taken") {
                props.append(ScenePropOverlay(id: "r56_akey", assetName: "prop_padlock_key", x: 0.74, y: 0.63, width: 0.15, height: 0.16, rotation: 58))
            }
        case (.room56, "door"):
            if flags.contains("r56_door_key_in") && !flags.contains("r56_door_open") {
                props.append(ScenePropOverlay(id: "r56_akey_in", assetName: "prop_padlock_key", x: 0.407, y: 0.452, width: 0.10, height: 0.14, rotation: 0, isInsertedLock: true, turnDegrees: 90))
            }

        // === ROOM 57: Atelier Saint-Honore ===
        case (.room57, "table"):
            if !flags.contains("r57_tip_taken") {
                props.append(ScenePropOverlay(id: "r57_hook_tip", assetName: "prop_ivory_hook", x: 0.76, y: 0.68, width: 0.16, height: 0.19, rotation: -18))
            }
        case (.room57, "cabinet"):
            if flags.contains("r57_cabinet_open") && !flags.contains("r57_handle_taken") {
                props.append(ScenePropOverlay(id: "r57_ebony", assetName: "prop_ebony_handle", x: 0.50, y: 0.44, width: 0.17, height: 0.15, rotation: -6))
            }
        case (.room57, "mannequin"):
            if flags.contains("r57_hook_in") && !flags.contains("r57_mannequin_open") {
                props.append(ScenePropOverlay(id: "r57_clasp_in", assetName: "prop_clasp_tool", x: 0.50, y: 0.42, width: 0.15, height: 0.17, rotation: -20, isInsertedLock: true, turnDegrees: -42))
            }
            if flags.contains("r57_mannequin_open") && !flags.contains("r57_key_taken") {
                props.append(ScenePropOverlay(id: "r57_skey", assetName: "prop_atelier_key", x: 0.50, y: 0.60, width: 0.13, height: 0.21, rotation: 0))
            }
        case (.room57, "door"):
            if flags.contains("r57_door_key_in") && !flags.contains("r57_door_open") {
                props.append(ScenePropOverlay(id: "r57_skey_in", assetName: "prop_atelier_key", x: 0.342, y: 0.415, width: 0.10, height: 0.15, rotation: 10, isInsertedLock: true, turnDegrees: 72))
            }

        // === ROOM 58: La Brigade Copper Kitchen ===
        case (.room58, "island"):
            if !flags.contains("r58_lever_taken") {
                props.append(ScenePropOverlay(id: "r58_lever", assetName: "prop_freezer_lever", x: 0.68, y: 0.66, width: 0.20, height: 0.22, rotation: -14))
            }
        case (.room58, "pantry"):
            if flags.contains("r58_pantry_open") && !flags.contains("r58_cord_taken") {
                props.append(ScenePropOverlay(id: "r58_cord", assetName: "prop_power_cord", x: 0.50, y: 0.39, width: 0.18, height: 0.19, rotation: 10))
            }
        case (.room58, "sousvide"):
            if flags.contains("r58_cord_in") {
                props.append(ScenePropOverlay(id: "r58_cord_plugged", assetName: "prop_power_cord", x: 0.37, y: 0.33, width: 0.15, height: 0.18, rotation: -8))
            }
            if flags.contains("r58_wax_melted") && !flags.contains("r58_pin_taken") {
                props.append(ScenePropOverlay(id: "r58_clevis", assetName: "prop_clasp_pin", x: 0.73, y: 0.80, width: 0.15, height: 0.16, rotation: 18))
            }
        case (.room58, "door"):
            if flags.contains("r58_door_latch_in") && !flags.contains("r58_door_open") {
                props.append(ScenePropOverlay(id: "r58_latch_in", assetName: "prop_freezer_latch", x: 0.355, y: 0.632, width: 0.17, height: 0.20, rotation: 0, isInsertedLock: true, turnDegrees: 52))
            }

        default:
            break
        }
        return props
    }

    // MARK: - Wave 6 Invisible Non-Overlapping Hit Zones (Rooms 49–58)
    var currentHitZonesW6: [HitZone]? {
        switch currentRoom {
        // === ROOM 49: System/68 Tape Vault ===
        case .room49:
            switch view {
            case "room":
                return [
                    hz("zoom:hopper", 2, 42, 18, 48),
                    hz("zoom:terminal", 22, 46, 18, 44),
                    hz("zoom:tapedrive", 42, 18, 18, 70),
                    hz("zoom:console", 62, 44, 18, 44),
                    hz("zoom:door", 82, 18, 16, 70)
                ]
            case "hopper":
                var arr = [hz("r49_openPunchCard", 10, 14, 54, 72)]
                if !flags.contains("r49_ring_taken") {
                    arr.append(hz("r49_takeWriteRing", 66, 38, 24, 28))
                }
                return arr
            case "terminal":
                if !flags.contains("r49_terminal_open") { return [hz("r49_openTerminalKeypad", 24, 18, 52, 68)] }
                if !flags.contains("r49_reel_taken") { return [hz("r49_takeTapeReel", 34, 52, 32, 34)] }
                return [hz("r49_inspectTerminal", 24, 18, 52, 68)]
            case "tapedrive":
                if !flags.contains("r49_tape_mounted") && !flags.contains("r49_tape_booted") {
                    return [hz("r49_mountTape", 18, 16, 64, 72)]
                }
                if flags.contains("r49_tape_mounted") && !flags.contains("r49_tape_booted") {
                    return [hz("r49_threadTape", 18, 16, 64, 72)]
                }
                return [hz("r49_readTapeCRT", 18, 16, 64, 72)]
            case "console":
                var arr = [hz("r49_openBootSwitches", 10, 14, 54, 74)]
                if flags.contains("r49_switches_done") && !flags.contains("r49_badge_taken") {
                    arr.append(hz("r49_takeOperatorCard", 65, 64, 24, 28))
                }
                return arr
            case "door":
                if flags.contains("r49_door_open") { return [hz("finishEscape", 34, 14, 34, 78)] }
                if !flags.contains("r49_door_card_in") { return [hz("r49_insertBadge", 63, 12, 18, 36)] }
                return [hz("r49_pullBadgeDoor", 63, 12, 18, 36)]
            default: return []
            }

        // === ROOM 50: Subterranean Radiosonde Vault ===
        case .room50:
            switch view {
            case "room":
                return [
                    hz("zoom:chart", 5, 28, 23, 44),
                    hz("zoom:gantry", 29, 18, 12, 68),
                    hz("zoom:manifold", 43, 42, 15, 46),
                    hz("zoom:barometer", 59, 28, 12, 48),
                    hz("zoom:door", 74, 26, 18, 58)
                ]
            case "chart":
                var arr = [hz("r50_openIsobarChart", 8, 12, 58, 74)]
                if !flags.contains("r50_wheel_taken") {
                    arr.append(hz("r50_takeValveWheel", 68, 62, 26, 28))
                }
                return arr
            case "gantry":
                var arr = [hz("r50_readGantryPlaque", 10, 14, 54, 70)]
                if !flags.contains("r50_gasket_taken") {
                    arr.append(hz("r50_takeGasket", 65, 62, 24, 28))
                }
                return arr
            case "manifold":
                return [hz("r50_tapManifold", 18, 16, 64, 72)]
            case "barometer":
                var arr = [hz("r50_openBarometer", 32, 12, 38, 65)]
                if flags.contains("r50_barometer_open") && !flags.contains("r50_key_taken") {
                    arr.append(hz("r50_takeBulkheadKey", 45, 78, 26, 18))
                }
                return arr
            case "door":
                if flags.contains("r50_door_open") { return [hz("finishEscape", 34, 14, 34, 78)] }
                if !flags.contains("r50_door_key_in") { return [hz("r50_insertBulkheadKey", 30, 64, 18, 26)] }
                return [hz("r50_turnBulkheadKey", 30, 64, 18, 26)]
            default: return []
            }

        // === ROOM 51: The Chancellery Safe Room ===
        case .room51:
            switch view {
            case "room":
                return [
                    hz("zoom:desk", 2, 48, 20, 42),
                    hz("r51_openProtocolBook", 24, 18, 16, 56),
                    hz("zoom:viewer", 42, 44, 17, 40),
                    hz("zoom:hearth", 61, 22, 17, 64),
                    hz("zoom:chute", 80, 26, 18, 62)
                ]
            case "desk":
                var arr = [
                    hz("r51_readDispatchMemo", 8, 16, 48, 56),
                    hz("r51_openProtocolBook", 8, 74, 48, 18)
                ]
                if !flags.contains("r51_film_taken") {
                    arr.append(hz("r51_takeMicrofiche", 62, 58, 26, 30))
                }
                return arr
            case "viewer":
                if !flags.contains("r51_viewer_loaded") && !flags.contains("r51_viewer_lit") {
                    return [hz("r51_loadViewer", 16, 14, 68, 74)]
                }
                if flags.contains("r51_viewer_loaded") && !flags.contains("r51_viewer_lit") {
                    return [hz("r51_powerViewer", 16, 14, 68, 74)]
                }
                return [hz("r51_openViewer", 16, 14, 68, 74)]
            case "hearth":
                var arr: [HitZone] = []
                if !flags.contains("r51_carrier_taken") {
                    arr.append(hz("r51_takeGlassCarrier", 11, 15, 24, 22))
                }
                if !flags.contains("r51_hearth_open") {
                    arr.append(hz("r51_openHearthKeypad", 42, 22, 44, 64))
                } else if !flags.contains("r51_crank_taken") {
                    arr.append(hz("r51_takeChuteCrank", 38, 50, 28, 32))
                } else {
                    arr.append(hz("r51_inspectHearth", 42, 22, 44, 64))
                }
                return arr
            case "chute":
                if flags.contains("r51_chute_open") { return [hz("finishEscape", 30, 14, 40, 76)] }
                if !flags.contains("r51_chute_crank_in") { return [hz("r51_insertCrank", 34, 42, 34, 34)] }
                return [hz("r51_turnCrank", 34, 42, 34, 34)]
            default: return []
            }

        // === ROOM 52: NORAD Sector Four Bunker ===
        case .room52:
            switch view {
            case "room":
                return [
                    hz("zoom:radar", 2, 28, 18, 58),
                    hz("zoom:plot", 22, 48, 18, 42),
                    hz("zoom:locker", 42, 22, 16, 62),
                    hz("zoom:console", 60, 44, 19, 44),
                    hz("zoom:door", 81, 18, 17, 70)
                ]
            case "radar":
                var arr = [hz("r52_openRadarPlot", 10, 12, 54, 72)]
                if !flags.contains("r52_keya_taken") {
                    arr.append(hz("r52_takeKeyA", 66, 62, 24, 28))
                }
                return arr
            case "plot":
                var arr = [hz("r52_openRadarPlot", 8, 14, 54, 72)]
                if !flags.contains("r52_rod_taken") {
                    arr.append(hz("r52_takeExtensionRod", 64, 64, 26, 28))
                }
                return arr
            case "locker":
                if !flags.contains("r52_locker_open") { return [hz("r52_openLockerKeypad", 24, 14, 52, 74)] }
                if !flags.contains("r52_keyb_taken") { return [hz("r52_takeKeyB", 36, 30, 28, 26)] }
                return [hz("r52_inspectLocker", 24, 14, 52, 74)]
            case "console":
                return [hz("r52_tapConsole", 10, 16, 80, 72)]
            case "door":
                if flags.contains("r52_door_open") { return [hz("finishEscape", 32, 14, 36, 78)] }
                if !flags.contains("r52_override_on") { return [hz("r52_tapLockedBlastDoor", 28, 22, 44, 62)] }
                if !flags.contains("r52_wheel_spun") { return [hz("r52_spinBlastWheel", 28, 22, 44, 62)] }
                return [hz("r52_openBlastDoor", 28, 22, 44, 62)]
            default: return []
            }

        // === ROOM 53: The Wilson Cloud Chamber ===
        case .room53:
            switch view {
            case "room":
                return [
                    hz("zoom:rack", 1, 42, 27, 46),
                    hz("zoom:chamber", 31, 36, 27, 50),
                    hz("zoom:safe", 60, 48, 18, 38),
                    hz("zoom:door", 79, 24, 16, 58)
                ]
            case "rack":
                var arr = [hz("r53_openGeigerLog", 14, 10, 72, 46)]
                if !flags.contains("r53_fuse_taken") {
                    arr.append(hz("r53_takeCoilFuse", 12, 62, 24, 28))
                }
                if !flags.contains("r53_busbar_taken") {
                    arr.append(hz("r53_takeCopperBusbar", 64, 62, 26, 28))
                }
                return arr
            case "chamber":
                if !flags.contains("r53_bridge_in") && !flags.contains("r53_chamber_lit") {
                    return [hz("r53_clampBridge", 10, 14, 80, 74)]
                }
                if flags.contains("r53_bridge_in") && !flags.contains("r53_chamber_lit") {
                    return [hz("r53_throwKnifeSwitch", 10, 14, 80, 74)]
                }
                return [hz("r53_openChamber", 10, 14, 80, 74)]
            case "safe":
                if !flags.contains("r53_safe_open") { return [hz("r53_openSafeKeypad", 24, 16, 52, 72)] }
                if !flags.contains("r53_key_taken") { return [hz("r53_takeLeadKey", 35, 58, 28, 24)] }
                return [hz("r53_inspectSafe", 24, 16, 52, 72)]
            case "door":
                if flags.contains("r53_door_open") { return [hz("finishEscape", 34, 14, 34, 78)] }
                if !flags.contains("r53_door_key_in") { return [hz("r53_insertLeadKey", 26, 56, 18, 24)] }
                return [hz("r53_turnLeadKey", 26, 56, 18, 24)]
            default: return []
            }

        // === ROOM 54: Permafrost Seed Cryo-Vault ===
        case .room54:
            switch view {
            case "room":
                return [
                    hz("zoom:bench", 1, 55, 25, 41),
                    hz("zoom:thermo", 26, 36, 10, 38),
                    hz("zoom:grid", 37, 32, 26, 54),
                    hz("zoom:heater", 64, 34, 12, 26),
                    hz("zoom:door", 79, 12, 20, 84)
                ]
            case "bench":
                var arr = [hz("r54_readCryoProtocol", 8, 14, 54, 72)]
                if !flags.contains("r54_battery_taken") {
                    arr.append(hz("r54_takeBattery", 64, 58, 26, 30))
                }
                return arr
            case "thermo":
                if !flags.contains("r54_thermo_open") { return [hz("r54_openThermostat", 20, 14, 60, 74)] }
                if !flags.contains("r54_cartridge_taken") { return [hz("r54_takeCartridge", 36, 56, 28, 32)] }
                return [hz("r54_openThermostat", 20, 14, 60, 74)]
            case "grid":
                var arr = [hz("r54_openSeedGrid", 8, 12, 56, 76)]
                if flags.contains("r54_grid_open") && !flags.contains("r54_keycard_taken") {
                    arr.append(hz("r54_takeKeycard", 71, 62, 27, 26))
                }
                return arr
            case "heater":
                if !flags.contains("r54_heater_plugged") && !flags.contains("r54_door_thawed") {
                    return [hz("r54_plugDeicer", 20, 18, 60, 68)]
                }
                if flags.contains("r54_heater_plugged") && !flags.contains("r54_door_thawed") {
                    return [hz("r54_igniteDeicer", 20, 18, 60, 68)]
                }
                return [hz("r54_inspectHeater", 20, 18, 60, 68)]
            case "door":
                if flags.contains("r54_door_open") { return [hz("finishEscape", 34, 14, 34, 78)] }
                if !flags.contains("r54_door_card_in") { return [hz("r54_insertKeycard", 76, 42, 18, 34)] }
                return [hz("r54_openCryoHatch", 76, 42, 18, 34)]
            default: return []
            }

        // === ROOM 55: The Rain-Slicked Casefile ===
        case .room55:
            switch view {
            case "room":
                return [
                    hz("zoom:desk", 2, 48, 19, 44),
                    hz("zoom:blinds", 23, 16, 17, 56),
                    hz("zoom:board", 42, 22, 18, 54),
                    hz("zoom:cabinet", 62, 30, 17, 58),
                    hz("zoom:door", 81, 18, 17, 70)
                ]
            case "desk":
                var arr = [hz("r55_readNoirDeskNote", 8, 16, 52, 70)]
                if !flags.contains("r55_pad_taken") {
                    arr.append(hz("r55_takeIndentedPad", 49, 44, 26, 34))
                }
                return arr
            case "blinds":
                return [hz("r55_openBlinds", 14, 12, 72, 76)]
            case "board":
                var arr = [hz("r55_openCaseBoard", 8, 10, 58, 76)]
                if !flags.contains("r55_pencil_taken") {
                    arr.append(hz("r55_takeCharcoalPencil", 54, 76, 32, 16))
                }
                return arr
            case "cabinet":
                if !flags.contains("r55_drawer_open") {
                    return [hz("r55_openDrawerKeypad", 22, 14, 56, 74)]
                }
                if !flags.contains("r55_strongbox_open") {
                    return [
                        hz("r55_readAffidavits", 12, 18, 36, 66),
                        hz("r55_openStrongboxKeypad", 52, 18, 36, 66)
                    ]
                }
                var arr = [hz("r55_readAffidavits", 12, 18, 36, 66)]
                if !flags.contains("r55_key_taken") {
                    arr.append(hz("r55_takeOfficeKey", 54, 72, 28, 20))
                }
                return arr
            case "door":
                if flags.contains("r55_door_open") { return [hz("finishEscape", 34, 14, 34, 78)] }
                if !flags.contains("r55_door_key_in") { return [hz("r55_insertOfficeKey", 26, 50, 16, 24)] }
                return [hz("r55_turnOfficeKey", 26, 50, 16, 24)]
            default: return []
            }

        // === ROOM 56: Studio B Control Room ===
        case .room56:
            switch view {
            case "room":
                return [
                    hz("zoom:tapedeck", 2, 24, 18, 62),
                    hz("zoom:console", 22, 46, 20, 44),
                    hz("zoom:rack", 44, 26, 16, 60),
                    hz("zoom:patch", 62, 26, 17, 58),
                    hz("zoom:door", 81, 18, 17, 70)
                ]
            case "tapedeck":
                var arr = [hz("r56_readEngineerSheet", 8, 14, 54, 72)]
                if !flags.contains("r56_cable_taken") {
                    arr.append(hz("r56_takeBareCable", 64, 62, 26, 28))
                }
                return arr
            case "console":
                return [hz("r56_openMixingConsole", 8, 14, 84, 74)]
            case "rack":
                if !flags.contains("r56_rack_open") {
                    return [hz("r56_openRackKeypad", 22, 14, 56, 74)]
                }
                var arr = [hz("r56_readSignalDiagram", 12, 16, 38, 68)]
                if !flags.contains("r56_plug_taken") {
                    arr.append(hz("r56_takeTrsPlug", 34, 60, 32, 20))
                }
                return arr
            case "patch":
                var arr = [hz("r56_tapPatchBay", 8, 10, 56, 76)]
                if flags.contains("r56_relay_tripped") && !flags.contains("r56_key_taken") {
                    arr.append(hz("r56_takeAirlockKey", 62, 50, 25, 26))
                }
                return arr
            case "door":
                if flags.contains("r56_door_open") { return [hz("finishEscape", 34, 14, 34, 78)] }
                if !flags.contains("r56_door_key_in") { return [hz("r56_insertAirlockKey", 34, 37, 15, 22)] }
                return [hz("r56_turnAirlockKey", 34, 37, 15, 22)]
            default: return []
            }

        // === ROOM 57: Atelier Saint-Honore ===
        case .room57:
            switch view {
            case "room":
                return [
                    hz("zoom:table", 2, 46, 20, 44),
                    hz("r57_openMirrorSpec", 24, 18, 15, 58),
                    hz("zoom:cabinet", 41, 28, 17, 58),
                    hz("zoom:mannequin", 60, 22, 19, 66),
                    hz("zoom:door", 81, 18, 17, 70)
                ]
            case "table":
                var arr = [
                    hz("r57_openPatternTable", 8, 14, 54, 56),
                    hz("r57_openMirrorSpec", 8, 72, 54, 18)
                ]
                if !flags.contains("r57_tip_taken") {
                    arr.append(hz("r57_takeIvoryHook", 66, 62, 26, 28))
                }
                return arr
            case "cabinet":
                if !flags.contains("r57_cabinet_open") { return [hz("r57_openCabinetKeypad", 22, 14, 56, 74)] }
                if !flags.contains("r57_handle_taken") { return [hz("r57_takeEbonyHandle", 36, 33, 28, 22)] }
                return [hz("r57_inspectCabinet", 22, 14, 56, 74)]
            case "mannequin":
                if !flags.contains("r57_dials_aligned") {
                    return [hz("r57_openMannequinDials", 22, 12, 56, 76)]
                }
                if !flags.contains("r57_hook_in") && !flags.contains("r57_mannequin_open") {
                    return [hz("r57_insertClaspTool", 22, 12, 56, 76)]
                }
                if flags.contains("r57_hook_in") && !flags.contains("r57_mannequin_open") {
                    return [hz("r57_leverMannequin", 22, 12, 56, 76)]
                }
                if !flags.contains("r57_key_taken") {
                    return [hz("r57_takeSalonKey", 36, 36, 28, 34)]
                }
                return [hz("r57_inspectMannequin", 22, 12, 56, 76)]
            case "door":
                if flags.contains("r57_door_open") { return [hz("finishEscape", 34, 14, 34, 78)] }
                if !flags.contains("r57_door_key_in") { return [hz("r57_insertSalonKey", 27, 28, 16, 28)] }
                return [hz("r57_turnSalonKey", 27, 28, 16, 28)]
            default: return []
            }

        // === ROOM 58: La Brigade Copper Kitchen ===
        case .room58:
            switch view {
            case "room":
                return [
                    hz("zoom:island", 2, 46, 21, 44),
                    hz("r58_openRecipeLedger", 25, 22, 16, 54),
                    hz("zoom:pantry", 43, 24, 17, 62),
                    hz("zoom:sousvide", 62, 42, 17, 46),
                    hz("zoom:door", 81, 18, 17, 70)
                ]
            case "island":
                var arr = [hz("r58_openRecipeLedger", 8, 14, 54, 72)]
                if !flags.contains("r58_lever_taken") {
                    arr.append(hz("r58_takeBrassHandle", 64, 60, 26, 28))
                }
                return arr
            case "pantry":
                if !flags.contains("r58_pantry_open") { return [hz("r58_openPantryKeypad", 22, 14, 56, 74)] }
                if !flags.contains("r58_cord_taken") { return [hz("r58_takePowerCord", 36, 26, 28, 24)] }
                return [hz("r58_inspectPantry", 22, 14, 56, 74)]
            case "sousvide":
                var arr = [hz("r58_tapSousVide", 8, 14, 56, 74)]
                if flags.contains("r58_wax_melted") && !flags.contains("r58_pin_taken") {
                    arr.append(hz("r58_takeClevisPin", 60, 68, 26, 24))
                }
                return arr
            case "door":
                if flags.contains("r58_door_open") { return [hz("finishEscape", 34, 14, 34, 78)] }
                if !flags.contains("r58_door_latch_in") { return [hz("r58_mountFreezerLatch", 25, 52, 20, 24)] }
                return [hz("r58_pullFreezerLatch", 25, 52, 20, 24)]
            default: return []
            }

        default:
            return nil
        }
    }

    // MARK: - Wave 6 Action Dispatcher
    func handleActionW6(_ act: String) -> Bool {
        switch act {
        // === ROOM 49: System/68 Tape Vault ===
        case "r49_openPunchCard":
            SoundManager.shared.playBrassClick(); overlay = .r49PunchCard
        case "r49_takeWriteRing":
            flags.insert("r49_ring_taken"); hintSpot = nil; addItem("writeRing")
        case "r49_openTerminalKeypad":
            keypadInput = ""; keypadError = false; SoundManager.shared.playBrassClick()
            overlay = .keypad(
                id: "r49_terminal", targetCode: "7294", digits: 4,
                titleEN: "System/68 Under-Desk Tape Vault", titleZH: "大型机终端磁带库密码锁",
                subEN: "Decode the 4 corrected 7-bit ASCII rows from the Hollerith punch card ('0'=48 .. '9'=57).",
                subZH: "输入修复二维偶校验错位后四行 7 位 ASCII 译出的数字（'0'=48 .. '9'=57）。",
                labels: ["R1", "R2", "R3", "R4"]
            )
        case "r49_takeTapeReel":
            flags.insert("r49_reel_taken"); hintSpot = nil; addItem("magTapeReel")
        case "r49_inspectTerminal":
            SoundManager.shared.playBrassClick()
            say("Under-desk tape vault stands open — the 10.5-inch magnetic reel is already in your care.", "终端下方磁带库已敞开，磁带盘已经取走了。", ok: true)
        case "r49_combineTape":
            if flags.contains("r49_tape_armed") {
                say("Armed Magnetic Tape Reel already has its write-enable ring seated!", "装环磁带盘已经卡好塑料写允许环了！")
            } else if (selectedItem == "writeRing" || selectedItem == "magTapeReel") && inv.contains("writeRing") && inv.contains("magTapeReel") {
                removeItem("writeRing"); removeItem("magTapeReel")
                flags.insert("r49_tape_armed")
                if !inv.contains("writableTapeReel") { inv.append("writableTapeReel") }
                overlay = nil; hintSpot = nil
                SoundManager.shared.playCraft(); HapticsManager.shared.unlockSuccess()
                say("Snapped Write-Enable Ring into the rear hub groove ('NO RING, NO WRITE' cleared)! Armed Magnetic Tape Reel added to toolbox.", "塑料写允许环啪嗒卡入背面轮毂凹槽（通过写保护联锁）！「装环磁带盘」已入工具箱。", ok: true)
            } else {
                SoundManager.shared.playErrorThud(); HapticsManager.shared.lockedError()
                say("Pick Write-Enable Ring from your right toolbox first, then tap the Magnetic Tape Reel above!", "请先点右侧工具箱选中「塑料写允许环」，再点击上方磁带盘卡入！")
            }
        case "r49_mountTape":
            if selectedItem == "writableTapeReel" {
                removeItem("writableTapeReel"); flags.insert("r49_tape_mounted"); hintSpot = nil
                SoundManager.shared.playBrassClick(); HapticsManager.shared.heavyMechanism()
                say("Seated Armed Magnetic Tape Reel squarely onto the upper 9-track supply spindle! Tap again to thread the leader across the vacuum columns & boot.", "装环磁带盘已稳稳装上九轨磁带机上主轴！再点一次穿过真空柱并盖上有机玻璃罩启动读取。", ok: true)
            } else if selectedItem == "magTapeReel" || selectedItem == "writeRing" {
                SoundManager.shared.playErrorThud(); HapticsManager.shared.lockedError()
                say("NO RING, NO WRITE! Combine 10.5-Inch Magnetic Tape Reel + Write-Enable Ring in your toolbox before mounting!", "无环禁写！请先在工具箱将「10.5英寸磁带盘」与「塑料写允许环」卡合后再上机！")
            } else {
                SoundManager.shared.playErrorThud(); HapticsManager.shared.lockedError()
                say("The 9-track supply spindle is empty and red PARITY HALT is glowing. Pick Armed Magnetic Tape Reel from your toolbox first!", "九轨磁带机主轴空着，红灯 PARITY HALT 闪烁。请先在工具箱选中「装环磁带盘」！")
            }
        case "r49_threadTape":
            performPropTurn(propID: "r49_tape_mounted") {
                self.flags.insert("r49_tape_booted"); self.hintSpot = nil
                SoundManager.shared.playUnlockChime(); HapticsManager.shared.unlockSuccess()
                self.say("Magnetic tape spun up behind plexiglass — green SYS READY beacon lit (wide view updated)! Console CRT prints: LOAD BOOT REGISTER OCTAL 536.", "磁带高速旋转，绿灯 SYS READY 亮起（全景已同步）！主控台 CRT 屏幕输出：LOAD BOOT REGISTER OCTAL 536。", ok: true)
            }
        case "r49_readTapeCRT":
            SoundManager.shared.playBrassClick()
            overlay = .note(
                titleEN: "System/68 Tape Boot Header", titleZH: "System/68 磁带引导头信息",
                subEN: "VAULT 49 · 9-TRACK TAPE ONLINE", subZH: "49 号机房 · 九轨磁带已就绪",
                bodyEN: "GREEN SYS READY — TAPE HEADER READOUT:\n\n  LOAD BOOT REGISTER:  OCTAL 536\n\nConvert each octal digit (5, 3, 6) into its 3-bit binary triad [4 2 1] on the 9 front-panel toggle switches to eject the System Operator Punch Badge.",
                bodyZH: "绿灯 SYS READY — 磁带引导头输出：\n\n  LOAD BOOT REGISTER:  OCTAL 536\n\n在主控台前方的 9 个三联二进制拨动开关（每组 [4 2 1]）上将八进制 5、3、6 逐位转为 3 位二进制，即可弹出「系统操作员穿孔磁卡」。"
            )
        case "r49_openBootSwitches":
            SoundManager.shared.playBrassClick(); overlay = .r49BootSwitches
        case "r49_takeOperatorCard":
            flags.insert("r49_badge_taken"); hintSpot = nil; addItem("operatorCard")
        case "r49_insertBadge":
            if selectedItem == "operatorCard" {
                removeItem("operatorCard"); flags.insert("r49_door_card_in"); hintSpot = nil
                SoundManager.shared.playBrassClick(); HapticsManager.shared.heavyMechanism()
                say("Inserted System Operator Punch Badge into the cleanroom brass card slot! Tap again to release the magnetic deadbolt & escape.", "系统操作员穿孔磁卡已插入防尘门黄铜读卡槽！再点一次解除电磁栓开门逃脱。", ok: true)
            } else {
                SoundManager.shared.playErrorThud(); HapticsManager.shared.lockedError()
                say("Cleanroom steel exit requires an authorized operator punch card. Pick System Operator Punch Badge from your toolbox first!", "机房防尘钢门需要操作员穿孔磁卡放行。请先在工具箱选中「系统操作员穿孔磁卡」！")
            }
        case "r49_pullBadgeDoor":
            performPropTurn(propID: "r49_badge_in") {
                self.flags.insert("r49_door_open"); self.hintSpot = nil
                self.say("Magnetic deadbolt clicked clear! Cleanroom steel door swings open onto the 1968 university corridor — Room 49 escaped!", "电磁门栓清脆弹开！防尘钢门敞向 1968 年高校机房走廊——第 49 室逃脱成功！", ok: true)
                self.markRoomEscaped()
            }

        // === ROOM 50: Subterranean Radiosonde Vault ===
        case "r50_openIsobarChart":
            SoundManager.shared.playBrassClick(); overlay = .r50IsobarChart
        case "r50_takeValveWheel":
            flags.insert("r50_wheel_taken"); hintSpot = nil; addItem("valveWheel")
        case "r50_readGantryPlaque":
            SoundManager.shared.playBrassClick()
            if flags.contains("r50_balloon_inflated") {
                overlay = .note(
                    titleEN: "Gantry Buoyancy & Raised Counterweight Plaques", titleZH: "探空气球浮力铭牌与升起配重暗牌",
                    subEN: "CAVERN 50 · COUNTERWEIGHT HOISTED", subZH: "50 号洞库 · 配重已升顶显露气压基准",
                    bodyEN: "IDEAL-GAS BUOYANCY PLAQUE (COMPLETED — 5000 kPa):\n• RT = 2500 L·kPa/mol | Net Lift = 25 g/mol He | V = 60 L\n• 750 g tare + 2250 g trip = 3000 g → 120 mol → 5000 kPa\n\nREVEALED COUNTERWEIGHT BAROMETER PLAQUE:\n• North Atlantic Low-Pressure Eye = 988 hPa\n• Set Fortin Brass Barometer vernier to:  Eye + G₁ + G₂ + G₃ + G₄  hPa\n  (where G = ΔP per 100 km in hPa/100 km)\n• Set sector vents from STEEPEST to CALMEST pressure gradient!",
                    bodyZH: "理想气体浮力铭牌（已完成 — 5000 kPa）：\n• RT = 2500 L·kPa/mol | 每摩尔氦净浮力 25 g | 容积 V = 60 L\n• 总浮力 750 + 2250 = 3000 g → 120 mol → 5000 kPa\n\n配重升起后露出的气压计铭牌：\n• 北大西洋低压眼气压 Eye = 988 hPa\n• 将福廷黄铜气压计游标调至：Eye + G₁ + G₂ + G₃ + G₄ hPa\n  （各扇区梯度 G = 每 100 km 压差 hPa/100 km）\n• 扇区风门按气压梯度「最陡 → 最缓」依次排列！"
                )
            } else {
                overlay = .note(
                    titleEN: "Gantry Ideal-Gas Helium Buoyancy Plaque", titleZH: "探空气球理想气体浮力铭牌",
                    subEN: "CAVERN 50 · 1962 MET LAB", subZH: "50 号洞库 · 阿基米德浮力与 PV=nRT",
                    bodyEN: "CAVERN METEOROLOGICAL CONSTANTS:\n• T = 300 K,  P_atm = 100 kPa  →  RT = 2500 L·kPa/mol\n• M_air = 29 g/mol,  M_He = 4 g/mol  →  Net Buoyant Lift = 25 g per mol He\n\nBALLOON LAUNCH SPECIFICATION:\n• Balloon + radiosonde dry tare mass = 750 g\n• Ceiling counterweight trip-switch requires net upward lift = 2250 g\n• Fixed helium transfer cylinder volume V = 60 L\n\nCompute P = (n · R · T) / V in kPa to hoist the counterweight without bursting the latex envelope!",
                    bodyZH: "洞库气象实验室标准常数：\n• T = 300 K，P_atm = 100 kPa → RT = 2500 L·kPa/mol\n• 空气摩尔质量 29 g/mol、氦气 4 g/mol → 每摩尔氦气净浮力 = 25 g\n\n气球充气起飞参数：\n• 气球与探空仪干重（皮重）= 750 g\n• 顶部配重触发开关需额外净向上拉力 = 2250 g\n• 固定转移氦气钢瓶容积 V = 60 L\n\n依 P = (n · R · T) / V 算出精确压力（kPa）充气拉起配重，切勿超压胀破气球！"
                )
            }
        case "r50_takeGasket":
            flags.insert("r50_gasket_taken"); hintSpot = nil; addItem("teflonRing")
        case "r50_combineValve":
            if flags.contains("r50_valve_sealed") {
                say("Sealed Regulator Valve already has its copper seal gasket seated!", "密封调压阀轮已经装好紫铜密封垫圈了！")
            } else if (selectedItem == "teflonRing" || selectedItem == "valveWheel") && inv.contains("teflonRing") && inv.contains("valveWheel") {
                removeItem("teflonRing"); removeItem("valveWheel")
                flags.insert("r50_valve_sealed")
                if !inv.contains("sealedValve") { inv.append("sealedValve") }
                overlay = nil; hintSpot = nil
                SoundManager.shared.playCraft(); HapticsManager.shared.unlockSuccess()
                say("Seated Copper Seal Gasket onto the Cast-Iron Valve Handwheel collar! Sealed Regulator Valve added to toolbox.", "紫铜密封垫圈严密嵌入铸铁手轮阀颈！「密封调压阀轮」已入工具箱。", ok: true)
            } else {
                SoundManager.shared.playErrorThud(); HapticsManager.shared.lockedError()
                say("Pick Copper Seal Gasket from your right toolbox first, then tap the Valve Handwheel above!", "请先点右侧工具箱选中「紫铜密封垫圈」，再点击上方铸铁气阀手轮装配！")
            }
        case "r50_tapManifold":
            if !flags.contains("r50_valve_seated") {
                if selectedItem == "sealedValve" {
                    removeItem("sealedValve"); flags.insert("r50_valve_seated"); hintSpot = nil
                    SoundManager.shared.playBrassClick(); HapticsManager.shared.heavyMechanism()
                    say("Seated Sealed Regulator Valve leak-tight onto the helium stem! Now dial the exact transfer pressure in kPa and commit.", "密封调压阀轮已严密装上氦气汇流阀杆！现在拨准充气压力（kPa）并放气起飞。", ok: true)
                    overlay = .r50HeliumManifold
                } else if selectedItem == "valveWheel" || selectedItem == "teflonRing" {
                    SoundManager.shared.playErrorThud(); HapticsManager.shared.lockedError()
                    say("Helium leaks past an unsealed collar! Combine Cast-Iron Valve Handwheel + Copper Seal Gasket in your toolbox first.", "未装密封垫圈的高压氦气会瞬间泄漏！请先在工具箱将「铸铁气阀手轮」与「紫铜密封垫圈」组合。")
                } else {
                    SoundManager.shared.playBrassClick(); overlay = .r50HeliumManifold
                }
            } else {
                SoundManager.shared.playBrassClick(); overlay = .r50HeliumManifold
            }
        case "r50_openBarometer":
            SoundManager.shared.playBrassClick(); overlay = .r50Barometer
        case "r50_takeBulkheadKey":
            flags.insert("r50_key_taken"); hintSpot = nil; addItem("bulkheadKey")
        case "r50_insertBulkheadKey":
            if selectedItem == "bulkheadKey" {
                removeItem("bulkheadKey"); flags.insert("r50_door_key_in"); hintSpot = nil
                SoundManager.shared.playBrassClick(); HapticsManager.shared.heavyMechanism()
                say("Inserted Cavern Bulkhead Key into the brass escutcheon! Tap again to unlatch the subterranean launch door.", "洞库防爆门钥匙已插入黄铜锁孔！再点一次转动撤栓逃出地下洞库。", ok: true)
            } else {
                SoundManager.shared.playErrorThud(); HapticsManager.shared.lockedError()
                say("Subterranean meteorological bulkhead is deadbolted. Pick Cavern Bulkhead Key from your toolbox first!", "地下气象洞库防爆门紧锁着，请先点右侧工具箱拿起「洞库防爆门钥匙」！")
            }
        case "r50_turnBulkheadKey":
            performPropTurn(propID: "r50_bkey_in") {
                self.flags.insert("r50_door_open"); self.hintSpot = nil
                self.say("Heavy brass deadbolt unlatched! Subterranean cavern door swings outward into crisp North Atlantic mountain air — Room 50 escaped!", "重型防爆锁舌回缩！地下气象洞库门敞向北大西洋清冽山风——第 50 室逃脱成功！", ok: true)
                self.markRoomEscaped()
            }

        // === ROOM 51: The Chancellery Safe Room ===
        case "r51_readDispatchMemo":
            SoundManager.shared.playBrassClick()
            overlay = .note(
                titleEN: "1966 Vienna Chancellery Dispatch Memo", titleZH: "1966 维也纳大使馆机密筛选备忘录",
                subEN: "ROOM 51 · DIPLOMATIC MICROFICHE PROTOCOL", subZH: "51 号机密密室 · 缩微电报筛选规范",
                bodyEN: "EMBASSY ARCHIVE EXTRACTION PROCEDURE:\n\n1. Sandwich the Diplomatic Microfiche Film inside the Glass Carrier before loading the desktop reader.\n2. Filter projected frames STRICTLY for:\n   • CLASS: TOP SECRET   AND   DEST: VIENNA\n   • Discard CONFIDENTIAL or BERN/GENEVA decoys.\n3. Order surviving Page-Line-Word (P-L-W) indices chronologically:\n   Mar → Jun → Sep → Dec\n4. Look up each P-L-W word in the 'Treatise on Vienna Protocol' on the walnut bookshelf to form the 4-digit hearth mantel dial!",
                bodyZH: "大使馆密室撤离操作规程：\n\n1. 务必先将「外交缩微平片」夹入「缩微玻璃载片夹」平整装帧，再放入桌面阅读器。\n2. 在投影的 6 份电报中严格筛选同时满足以下条件的电文：\n   • 密级：TOP SECRET（绝密） 且 目的地：VIENNA（维也纳）\n   • 剔除 CONFIDENTIAL（机密）与 BERN（伯尔尼）干扰项。\n3. 将保留的 4 组「页-行-词（P-L-W）」坐标按时间升序排列：三月 → 六月 → 九月 → 十二月。\n4. 对照胡桃木书架上的《维也纳外交礼宾书》查出四个数字词，组成壁炉暗格四位密码！"
            )
        case "r51_openProtocolBook":
            SoundManager.shared.playBrassClick(); overlay = .r51ProtocolBook
        case "r51_takeMicrofiche":
            flags.insert("r51_film_taken"); hintSpot = nil; addItem("microficheCard")
        case "r51_takeGlassCarrier":
            flags.insert("r51_carrier_taken"); hintSpot = nil; addItem("glassCarrier")
        case "r51_combineFiche":
            if flags.contains("r51_fiche_framed") {
                say("Framed Microfiche Carrier is already sandwiched flat and ready for projection!", "装帧缩微载片已经夹平装好了！")
            } else if (selectedItem == "microficheCard" || selectedItem == "glassCarrier") && inv.contains("microficheCard") && inv.contains("glassCarrier") {
                removeItem("microficheCard"); removeItem("glassCarrier")
                flags.insert("r51_fiche_framed")
                if !inv.contains("loadedMicrofiche") { inv.append("loadedMicrofiche") }
                overlay = nil; hintSpot = nil
                SoundManager.shared.playCraft(); HapticsManager.shared.unlockSuccess()
                say("Sandwiched Diplomatic Microfiche Film flat inside the hinged Glass Carrier! Framed Microfiche Carrier added to toolbox.", "外交缩微平片平整夹入双层玻璃载片夹！「装帧缩微载片」已入工具箱。", ok: true)
            } else {
                SoundManager.shared.playErrorThud(); HapticsManager.shared.lockedError()
                say("Pick Diplomatic Microfiche Film from your right toolbox first, then tap the Glass Carrier above!", "请先点右侧工具箱选中「外交缩微平片」，再点击上方玻璃载片夹装帧！")
            }
        case "r51_loadViewer":
            if selectedItem == "loadedMicrofiche" {
                removeItem("loadedMicrofiche"); flags.insert("r51_viewer_loaded"); hintSpot = nil
                SoundManager.shared.playBrassClick(); HapticsManager.shared.heavyMechanism()
                say("Slid Framed Microfiche Carrier onto the optical reader platen! Tap again to power the amber halogen lamp & tune focus.", "装帧缩微载片已平稳滑入阅读器光学托盘！再点一次点亮琥珀卤素灯并调焦投影。", ok: true)
            } else if selectedItem == "glassCarrier" || selectedItem == "microficheCard" {
                SoundManager.shared.playErrorThud(); HapticsManager.shared.lockedError()
                say("Loose film curls out of focus! Combine Microfiche Glass Carrier + Diplomatic Microfiche Film in your toolbox first.", "裸露胶片卷曲无法对焦！请先在工具箱将「缩微玻璃载片夹」与「外交缩微平片」装帧。")
            } else {
                SoundManager.shared.playBrassClick(); overlay = .r51MicroficheViewer
            }
        case "r51_powerViewer":
            performPropTurn(propID: "r51_fiche_in") {
                self.flags.insert("r51_viewer_lit"); self.hintSpot = nil
                SoundManager.shared.playUnlockChime(); HapticsManager.shared.unlockSuccess()
                self.say("Amber halogen lamp illuminates six crisp 1966 diplomatic cable frames! Filter strictly for TOP SECRET · VIENNA.", "琥珀卤素灯点亮，屏幕清晰投射出 6 份 1966 年外交电报！严格筛选 TOP SECRET 且 VIENNA 的四份。", ok: true)
                self.overlay = .r51MicroficheViewer
            }
        case "r51_openViewer":
            SoundManager.shared.playBrassClick(); overlay = .r51MicroficheViewer
        case "r51_openHearthKeypad":
            keypadInput = ""; keypadError = false; SoundManager.shared.playBrassClick()
            overlay = .keypad(
                id: "r51_hearth", targetCode: "7492", digits: 4,
                titleEN: "Marble Hearth Concealed Mantel Dial", titleZH: "大理石壁炉隐藏密码拨盘",
                subEN: "Enter the 4 digits decoded via Treatise on Vienna Protocol (Mar · Jun · Sep · Dec).",
                subZH: "输入按时间顺序（三/六/九/十二月）查《维也纳礼宾书》破译的四位密码。",
                labels: ["Mar", "Jun", "Sep", "Dec"]
            )
        case "r51_takeChuteCrank":
            flags.insert("r51_crank_taken"); hintSpot = nil; addItem("chuteCrank")
        case "r51_inspectHearth":
            SoundManager.shared.playBrassClick()
            say("The brass hearth cubby is open and empty — fit the Iron Flue Ratchet Crank into the concealed cast-iron fireback chute!", "壁炉黄铜暗格已清空——快用「烟道棘轮摇柄」开启旁边的铸铁逃生暗道！", ok: true)
        case "r51_insertCrank":
            if selectedItem == "chuteCrank" {
                removeItem("chuteCrank"); flags.insert("r51_chute_crank_in"); hintSpot = nil
                SoundManager.shared.playBrassClick(); HapticsManager.shared.heavyMechanism()
                say("Seated Iron Flue Ratchet Crank onto the square gear arbor behind the ash plate! Tap again to crank 180° & pivot the fireback inward.", "烟道棘轮摇柄已稳稳套上方轴！再点一次旋转 180° 推开铸铁防火背板。", ok: true)
            } else {
                SoundManager.shared.playErrorThud(); HapticsManager.shared.lockedError()
                say("A recessed square gear arbor sits behind the cast-iron fireback. Pick Iron Flue Ratchet Crank from your toolbox first!", "铸铁背板后藏着一只方孔齿轮轴。请先点右侧工具箱拿起「烟道棘轮摇柄」！")
            }
        case "r51_turnCrank":
            performPropTurn(propID: "r51_crank_in") {
                self.flags.insert("r51_chute_open"); self.hintSpot = nil
                self.say("Cast-iron fireback pivoted cleanly inward (wide view updated), exposing the lit Vienna embassy extraction chute — Room 51 escaped!", "铸铁防火背板轰然内旋（全景已同步），露出灯火通明的大使馆秘密撤离通道——第 51 室逃脱成功！", ok: true)
                self.markRoomEscaped()
            }

        // === ROOM 52: NORAD Sector Four Bunker ===
        case "r52_openRadarPlot":
            SoundManager.shared.playBrassClick(); overlay = .r52RadarPlot
        case "r52_takeKeyA":
            flags.insert("r52_keya_taken"); hintSpot = nil; addItem("launchKeyA")
        case "r52_takeExtensionRod":
            flags.insert("r52_rod_taken"); hintSpot = nil; addItem("extensionRod")
        case "r52_openLockerKeypad":
            keypadInput = ""; keypadError = false; SoundManager.shared.playBrassClick()
            overlay = .keypad(
                id: "r52_locker", targetCode: "120080", digits: 6,
                titleEN: "Deputy Officer Key Security Locker", titleZH: "副官密钥安全储物柜",
                subEN: "Enter 6-digit T=02 min constant-velocity intercept [Azimuth 3 digits][Range 3 digits].",
                subZH: "输入匀速目标在 T=02 分钟的六位极坐标拦截码 [方位角三位][距离三位]。",
                labels: ["A1", "A2", "A3", "R1", "R2", "R3"]
            )
        case "r52_takeKeyB":
            flags.insert("r52_keyb_taken"); hintSpot = nil; addItem("launchKeyB")
        case "r52_inspectLocker":
            SoundManager.shared.playBrassClick()
            say("Deputy Officer Locker is open — combine Deputy Officer Key B with the Telescoping Linkage Rod to bridge the dual console!", "副官储物柜已敞开——快在工具箱将「副官B号启动钥匙」与「伸缩机械同步连杆」组装！", ok: true)
        case "r52_combineKeyB":
            if flags.contains("r52_keyb_linked") {
                say("Linkage-Armed Key B is already pinned to its telescoping rod!", "连杆联动B号钥匙已经装配牢固了！")
            } else if (selectedItem == "extensionRod" || selectedItem == "launchKeyB") && inv.contains("extensionRod") && inv.contains("launchKeyB") {
                removeItem("extensionRod"); removeItem("launchKeyB")
                flags.insert("r52_keyb_linked")
                if !inv.contains("linkedLaunchKey") { inv.append("linkedLaunchKey") }
                overlay = nil; hintSpot = nil
                SoundManager.shared.playCraft(); HapticsManager.shared.unlockSuccess()
                say("Pinned Telescoping Linkage Rod through Deputy Officer Key B's slotted bow! Linkage-Armed Key B added to toolbox.", "伸缩机械同步连杆稳稳锁定在 B 号钥匙柄槽上！「连杆联动B号钥匙」已入工具箱。", ok: true)
            } else {
                SoundManager.shared.playErrorThud(); HapticsManager.shared.lockedError()
                say("Pick Telescoping Linkage Rod from your right toolbox first, then tap Deputy Officer Key B above!", "请先点右侧工具箱选中「伸缩机械同步连杆」，再点击上方副官B号启动钥匙组装！")
            }
        case "r52_tapConsole":
            if selectedItem == "launchKeyA" && !flags.contains("r52_keya_in") {
                removeItem("launchKeyA"); flags.insert("r52_keya_in"); hintSpot = nil
                SoundManager.shared.playBrassClick(); HapticsManager.shared.heavyMechanism()
                if flags.contains("r52_keyb_in") {
                    say("Both launch keys seated across the 2-meter span! Dial True Course Heading & CPA range and pull the synchronized override.", "A、B 两把启动钥匙已跨距就位！现在拨准真实航向与最近接近距并同步拧转！", ok: true)
                    overlay = .r52DualConsole
                } else {
                    say("Seated Commander Key A into Station A! Now seat Linkage-Armed Key B into Station B.", "指挥官 A 号启动钥匙已插入 A 位！请再将「连杆联动B号钥匙」插入 B 位。", ok: true)
                }
            } else if selectedItem == "linkedLaunchKey" && !flags.contains("r52_keyb_in") {
                removeItem("linkedLaunchKey"); flags.insert("r52_keyb_in"); hintSpot = nil
                SoundManager.shared.playBrassClick(); HapticsManager.shared.heavyMechanism()
                if flags.contains("r52_keya_in") {
                    say("Both launch keys seated across the 2-meter span! Dial True Course Heading & CPA range and pull the synchronized override.", "A、B 两把启动钥匙已跨距就位！现在拨准真实航向与最近接近距并同步拧转！", ok: true)
                    overlay = .r52DualConsole
                } else {
                    say("Seated Linkage-Armed Key B into Station B! Now insert Commander Key A into Station A.", "连杆联动 B 号钥匙已装入 B 位！请再把「指挥官A号启动钥匙」插进 A 位。", ok: true)
                }
            } else if selectedItem == "launchKeyB" || selectedItem == "extensionRod" {
                SoundManager.shared.playErrorThud(); HapticsManager.shared.lockedError()
                say("Stations A & B are 2 meters apart — solo arms can't turn both within 2 seconds! Combine Key B + Telescoping Linkage Rod in your toolbox first.", "A/B 双台相距两米，单人无法在 2 秒内同时拧转！请先在工具箱将「副官B号钥匙」与「伸缩同步连杆」组合。")
            } else {
                SoundManager.shared.playBrassClick(); overlay = .r52DualConsole
            }
        case "r52_tapLockedBlastDoor":
            SoundManager.shared.playErrorThud(); HapticsManager.shared.lockedError()
            say("Pneumatic DEFCON lockdown pin holds the ribbed steel blast door dead-locked! Complete the dual-key synchronized override at the console first.", "气动战备联锁销牢牢卡死了防爆门！请先在双人控制台完成同步钥匙授权解除联锁。")
        case "r52_spinBlastWheel":
            flags.insert("r52_wheel_spun"); hintSpot = nil
            SoundManager.shared.playGearMesh(); HapticsManager.shared.heavyMechanism()
            say("Pneumatic blast pin retracted — spun the spoked steel handwheel three full counter-clockwise turns! Tap again to haul the blast door open.", "气动锁销已缩回——逆时针连转三圈钢制手轮解开全部门爪！再点一次拉开防爆大门。", ok: true)
        case "r52_openBlastDoor":
            flags.insert("r52_door_open"); hintSpot = nil
            SoundManager.shared.playGearMesh()
            say("Heavy NORAD Sector 4 steel blast door hauls open onto the sunlit Cheyenne exit shaft — Room 52 escaped!", "沉重的北美防空第四扇区防爆钢门轰然敞开，阳光涌入通道——第 52 室逃脱成功！", ok: true)
            markRoomEscaped()

        // === ROOM 53: The Wilson Cloud Chamber ===
        case "r53_openGeigerLog":
            SoundManager.shared.playBrassClick(); overlay = .r53GeigerLog
        case "r53_takeCoilFuse":
            flags.insert("r53_fuse_taken"); hintSpot = nil; addItem("coilFuse")
        case "r53_takeCopperBusbar":
            flags.insert("r53_busbar_taken"); hintSpot = nil; addItem("copperBusbar")
        case "r53_combineBridge":
            if flags.contains("r53_bridge_built") {
                say("Fused Helmholtz Power Bridge is already clipped together!", "亥姆霍兹励磁桥已经装配牢固了！")
            } else if (selectedItem == "copperBusbar" || selectedItem == "coilFuse") && inv.contains("copperBusbar") && inv.contains("coilFuse") {
                removeItem("copperBusbar"); removeItem("coilFuse")
                flags.insert("r53_bridge_built")
                if !inv.contains("magnetBridge") { inv.append("magnetBridge") }
                overlay = nil; hintSpot = nil
                SoundManager.shared.playCraft(); HapticsManager.shared.unlockSuccess()
                say("Snapped Ceramic Coil Fuse onto the Copper Terminal Busbar clips! Fused Helmholtz Power Bridge added to toolbox.", "陶瓷高压保险丝稳稳卡入紫铜汇流排铜夹！「亥姆霍兹励磁桥」已入工具箱。", ok: true)
            } else {
                SoundManager.shared.playErrorThud(); HapticsManager.shared.lockedError()
                say("Pick Copper Terminal Busbar from your right toolbox first, then tap Ceramic Coil Fuse above!", "请先点右侧工具箱选中「紫铜励磁汇流排」，再点击上方陶瓷保险丝装配！")
            }
        case "r53_clampBridge":
            if selectedItem == "magnetBridge" {
                removeItem("magnetBridge"); flags.insert("r53_bridge_in"); hintSpot = nil
                SoundManager.shared.playBrassClick(); HapticsManager.shared.heavyMechanism()
                say("Clamped Fused Helmholtz Power Bridge onto the coil binding posts! Tap again to throw the knife switch & ignite the arc lamp.", "亥姆霍兹励磁桥已紧固在励磁接线柱上！再点一次合上刀闸启动磁场与弧光灯。", ok: true)
            } else if selectedItem == "coilFuse" || selectedItem == "copperBusbar" {
                SoundManager.shared.playErrorThud(); HapticsManager.shared.lockedError()
                say("Incomplete exciter circuit! Combine Ceramic Coil Fuse + Copper Terminal Busbar in your toolbox first.", "励磁桥尚未装配！请先在工具箱将「陶瓷高压线圈保险丝」与「紫铜励磁汇流排」组合。")
            } else {
                SoundManager.shared.playBrassClick(); overlay = .r53CloudChamber
            }
        case "r53_throwKnifeSwitch":
            performPropTurn(propID: "r53_bridge_clamped") {
                self.flags.insert("r53_chamber_lit"); self.hintSpot = nil
                SoundManager.shared.playUnlockChime(); HapticsManager.shared.unlockSuccess()
                self.say("Knife switch thrown — blue-white arc lamp & inward B-field ignite (wide view updated)! Four vapor tracks (#9, #4, #7, #2) streak across the Wilson chamber!", "合上刀闸——蓝白弧光与垂直向内磁场瞬间点亮（全景已同步）！云室中浮现 #9、#4、#7、#2 四条清晰白色粒子径迹！", ok: true)
                self.overlay = .r53CloudChamber
            }
        case "r53_openChamber":
            SoundManager.shared.playBrassClick(); overlay = .r53CloudChamber
        case "r53_openSafeKeypad":
            keypadInput = ""; keypadError = false; SoundManager.shared.playBrassClick()
            overlay = .keypad(
                id: "r53_safe", targetCode: "9472", digits: 4,
                titleEN: "Lead-Lined Isotope Safe Dial", titleZH: "铅衬同位素保险柜密码锁",
                subEN: "Enter cloud-chamber Track Numbers in INCREASING stopping shield order: Paper → 1mm Al → 5mm Cu → 50mm Pb.",
                subZH: "按粒子穿透力由弱到强（0.1mm纸 → 1mm铝 → 5mm铜 → 50mm铅）依次输入四条径迹编号。",
                labels: ["Pap", "Al", "Cu", "Pb"]
            )
        case "r53_takeLeadKey":
            flags.insert("r53_key_taken"); hintSpot = nil; addItem("leadExitKey")
        case "r53_inspectSafe":
            SoundManager.shared.playBrassClick()
            say("Lead-lined isotope safe stands open — use the Shielded Lab Master Key on the heavy laboratory steel door!", "铅衬同位素保险柜已敞开——快拿「核物理实验室总钥匙」打开重型钢门！", ok: true)
        case "r53_insertLeadKey":
            if selectedItem == "leadExitKey" {
                removeItem("leadExitKey"); flags.insert("r53_door_key_in"); hintSpot = nil
                SoundManager.shared.playBrassClick(); HapticsManager.shared.heavyMechanism()
                say("Inserted Shielded Lab Master Key into the lead-clad steel cylinder! Tap again to draw the deadbolt & exit.", "核物理实验室总钥匙已插入铅衬钢门锁芯！再点一次转动撤栓离开实验室。", ok: true)
            } else {
                SoundManager.shared.playErrorThud(); HapticsManager.shared.lockedError()
                say("Radiation-shielded laboratory door is deadbolted. Pick Shielded Lab Master Key from your toolbox first!", "核物理实验室铅衬钢门紧锁着，请先在工具箱选中「核物理实验室总钥匙」！")
            }
        case "r53_turnLeadKey":
            performPropTurn(propID: "r53_lkey_in") {
                self.flags.insert("r53_door_open"); self.hintSpot = nil
                self.say("Heavy lead-clad deadbolt retracted! 1958 nuclear physics basement door swings wide — Room 53 escaped!", "重型铅衬死栓回缩！1958 年大学地下核物理实验室钢门敞开——第 53 室逃脱成功！", ok: true)
                self.markRoomEscaped()
            }

        // === ROOM 54: Permafrost Seed Cryo-Vault ===
        case "r54_readCryoProtocol":
            SoundManager.shared.playBrassClick()
            overlay = .note(
                titleEN: "Svalbard Cryo-Preservation & Seed-Bay Protocol", titleZH: "斯瓦尔巴低温保存与种子库规程",
                subEN: "CRYO 54 · KELVIN THRESHOLDS & 4×4 LATIN BAY", subZH: "54 号低温库 · 开尔文换算与 4×4 种子方阵",
                bodyEN: "KELVIN THERMOSTAT CALIBRATION (K = °C + 273):\n• Chamber 1 (Seed Bay):    18°C BELOW freezing (0°C)\n• Chamber 2 (Buffer Lock): 15°C WARMER than Seed Bay\n• Chamber 3 (De-Icer Coil): 39°C ABOVE freezing (0°C)\n\n4×4 HERITAGE GRAIN DRAWER RULES:\n• Place Wheat (W), Rye (R), Barley (B), and Oats (O) exactly ONCE in:\n  – Every row\n  – Every column\n  – Every 2×2 aluminum sub-quadrant\n• Six specimen drawers are bolted permanently in place.\n\nWARNING: Blast hatch reader is encased in permafrost rime — power & clamp the Thermal De-Icer at the wall junction first!",
                bodyZH: "开尔文温控仪校准标准（K = °C + 273）：\n• 1号舱（种子舱）：冰点（0°C）以下 18°C\n• 2号舱（缓冲气闸）：比种子舱温暖 15°C\n• 3号舱（除霜电热丝）：冰点（0°C）以上 39°C\n\n4×4 农作物种子标本抽屉法则：\n• 小麦(W)、黑麦(R)、大麦(B)、燕麦(O) 在每一行、每一列以及每一个 2×2 铝制子象限中均必须恰好出现一次。\n• 其中 6 个抽屉已用螺栓永久固定。\n\n警告：防爆舱门读卡器结满永冻厚霜——必须先在墙壁除霜接线箱接通「通电除霜装置」融冰！"
            )
        case "r54_takeBattery":
            flags.insert("r54_battery_taken"); hintSpot = nil; addItem("batteryPack")
        case "r54_openThermostat":
            SoundManager.shared.playBrassClick(); overlay = .r54Thermostat
        case "r54_takeCartridge":
            flags.insert("r54_cartridge_taken"); hintSpot = nil; addItem("heatCartridge")
        case "r54_combineDeicer":
            if flags.contains("r54_deicer_built") {
                say("Powered Thermal De-Icer is already charged and ready for the wall bus socket!", "通电除霜装置已经装好耐寒锂电池组了！")
            } else if (selectedItem == "batteryPack" || selectedItem == "heatCartridge") && inv.contains("batteryPack") && inv.contains("heatCartridge") {
                removeItem("batteryPack"); removeItem("heatCartridge")
                flags.insert("r54_deicer_built")
                if !inv.contains("poweredDeicer") { inv.append("poweredDeicer") }
                overlay = nil; hintSpot = nil
                SoundManager.shared.playCraft(); HapticsManager.shared.unlockSuccess()
                say("Locked 24V Cryo Lithium Battery into the Thermal De-Icer Cartridge socket! Powered Thermal De-Icer added to toolbox.", "24V 耐寒锂电池组严密扣入电热除霜芯接口！「通电除霜装置」已入工具箱。", ok: true)
            } else {
                SoundManager.shared.playErrorThud(); HapticsManager.shared.lockedError()
                say("Pick 24V Cryo Lithium Battery from your right toolbox first, then tap Thermal De-Icer Cartridge above!", "请先点右侧工具箱选中「24V耐寒锂电池组」，再点击上方电热除霜芯通电！")
            }
        case "r54_openSeedGrid":
            SoundManager.shared.playBrassClick(); overlay = .r54SeedGrid
        case "r54_takeKeycard":
            flags.insert("r54_keycard_taken"); hintSpot = nil; addItem("vaultKeycard")
        case "r54_plugDeicer":
            if selectedItem == "poweredDeicer" {
                removeItem("poweredDeicer"); flags.insert("r54_heater_plugged"); hintSpot = nil
                SoundManager.shared.playBrassClick(); HapticsManager.shared.heavyMechanism()
                say("Clamped Powered Thermal De-Icer squarely into the door-frame junction bus! Tap again to flip the amber heater toggle & thaw the door.", "通电除霜装置已紧固接入舱门除霜接线盒！再点一次扳起琥珀加热开关融化永冻厚霜。", ok: true)
            } else if selectedItem == "heatCartridge" || selectedItem == "batteryPack" {
                SoundManager.shared.playErrorThud(); HapticsManager.shared.lockedError()
                say("The heater cartridge has no power! Combine Thermal De-Icer Cartridge + 24V Cryo Lithium Battery in your toolbox first.", "除霜芯没有电源！请先在工具箱将「电热除霜芯」与「24V耐寒锂电池组」组装。")
            } else {
                SoundManager.shared.playErrorThud(); HapticsManager.shared.lockedError()
                say("The wall door-seal de-icer bus is empty. Pick Powered Thermal De-Icer from your toolbox first!", "墙上除霜接线盒空着。请先点右侧工具箱拿起「通电除霜装置」！")
            }
        case "r54_igniteDeicer":
            performPropTurn(propID: "r54_deicer_in") {
                self.flags.insert("r54_door_thawed"); self.hintSpot = nil
                SoundManager.shared.playSteamHiss(); SoundManager.shared.playUnlockChime(); HapticsManager.shared.unlockSuccess()
                self.say("Amber de-icer coils roar to +39°C (wide view updated)! Sheets of permafrost rime crack and melt cleanly off the blast hatch card reader!", "琥珀色电热丝瞬间升温至 +39°C（全景已同步）！舱门读卡器上的永冻厚霜嘶嘶融解脱落！", ok: true)
            }
        case "r54_inspectHeater":
            SoundManager.shared.playSteamHiss()
            say("De-icer bus coils glow steady amber — the cryo blast door card reader is thawed and ready for your Cryo-Override Keycard!", "除霜电热丝持续散发暖光——防爆舱门读卡器已经解冻，快去刷「低温库门禁卡」！", ok: true)
        case "r54_insertKeycard":
            if !flags.contains("r54_door_thawed") {
                SoundManager.shared.playErrorThud(); HapticsManager.shared.lockedError()
                say("Solid permafrost ice completely seals the steel card reader! Clamp & ignite the Powered Thermal De-Icer at the wall junction first.", "厚重的永冻寒冰彻底封死了读卡槽！请先在墙壁除霜接线箱接通并开启「通电除霜装置」。")
            } else if selectedItem == "vaultKeycard" {
                removeItem("vaultKeycard"); flags.insert("r54_door_card_in"); hintSpot = nil
                SoundManager.shared.playBrassClick(); HapticsManager.shared.heavyMechanism()
                say("Inserted Cryo-Override Keycard into the thawed steel card reader! Tap again to vent the pneumatic seal & open the Arctic hatch.", "低温库门禁卡已插入解冻后的钢制读卡器！再点一次释放气动密封推开极地舱门。", ok: true)
            } else {
                SoundManager.shared.playErrorThud(); HapticsManager.shared.lockedError()
                say("Thawed steel card reader awaits authorization. Solve the 4×4 Svalbard seed grid and pick Cryo-Override Keycard from your toolbox!", "解冻后的读卡器等待刷卡授权。请解开 4×4 种子方阵并在工具箱选中「低温库门禁卡」！")
            }
        case "r54_openCryoHatch":
            performPropTurn(propID: "r54_card_in") {
                self.flags.insert("r54_door_open"); self.hintSpot = nil
                SoundManager.shared.playSteamHiss()
                self.say("Pneumatic compression seal hissed free! Heavy Arctic blast hatch swings wide under Svalbard's aurora sky — Room 54 escaped!", "气动密封圈嘶鸣释压！极地保温防爆舱门敞向斯瓦尔巴极光夜空——第 54 室逃脱成功！", ok: true)
                self.markRoomEscaped()
            }

        // === ROOM 55: The Rain-Slicked Casefile ===
        case "r55_readNoirDeskNote":
            SoundManager.shared.playBrassClick()
            overlay = .note(
                titleEN: "1947 Detective's Case Notes — Pier 4 Heist", titleZH: "1947 侦探案情手记——四号码头失窃案",
                subEN: "OFFICE 55 · LOS ANGELES NOIR", subZH: "55 号侦探事务所 · 压痕与不在场证明",
                bodyEN: "CASE #47-09 — PIER / DOCK 4 HEIST (10:00–10:15 PM):\n\n• Whoever tore the top sheet off my yellow legal pad pressed hard — grab the Indented Legal Notepad and rub it sideways with a soft 4B Charcoal Pencil to lift the carbon impression!\n• Match the exact blind slat angle to line up the amber neon streetlamp bars across the cork evidence board.\n• Once the top oak dossier drawer opens, cross-check all four sworn witness affidavits against the hard exhibits on the corkboard to nail the lone liar.",
                bodyZH: "47-09 号卷宗——四号码头失窃案（晚 10:00–10:15）：\n\n• 撕走黄色便签纸首页的人下笔极重——收起「压痕黄色便签纸」，用软木板旁的「4B软炭绘图铅笔」侧涂显影隐藏指令！\n• 严格按便条角度调节金属百叶窗，让窗外琥珀霓虹光条精准扫过软木证据板。\n• 打开橡木档案柜顶抽屉后，将四份证人证词与软木板上的铁证逐一比对，揪出唯一撒谎者。"
            )
        case "r55_takeIndentedPad":
            flags.insert("r55_pad_taken"); hintSpot = nil; addItem("indentedPad")
        case "r55_takeCharcoalPencil":
            flags.insert("r55_pencil_taken"); hintSpot = nil; addItem("charcoalPencil")
        case "r55_combineMemo":
            if flags.contains("r55_memo_rubbed") {
                say("Carbon impression is already shaded clear: SLAT ANGLE = 45° — READ ONLY AMBER LIT BANDS TOP TO BOTTOM — SKIP RED-PINNED DECOYS!", "压痕便条已显影清晰：百叶窗 45°——只读琥珀光带由上至下数字——跳过红钉干扰项！")
            } else if (selectedItem == "charcoalPencil" || selectedItem == "indentedPad") && inv.contains("charcoalPencil") && inv.contains("indentedPad") {
                removeItem("charcoalPencil"); removeItem("indentedPad")
                flags.insert("r55_memo_rubbed")
                if !inv.contains("revealedMemo") { inv.append("revealedMemo") }
                hintSpot = nil
                SoundManager.shared.playCraft(); HapticsManager.shared.unlockSuccess()
                say("Shaded sideways with 4B charcoal! Hidden message lifts off the paper: 'SLAT ANGLE = 45 DEG — READ AMBER LIT BANDS TOP TO BOTTOM — SKIP RED-PINNED DECOYS'!", "4B 软炭侧涂显影成功！纸面浮现隐藏指令：「百叶窗 45° — 由上至下只读琥珀光带 — 跳过红钉干扰项」！", ok: true)
                overlay = .inspectNotepad
            } else {
                SoundManager.shared.playErrorThud(); HapticsManager.shared.lockedError()
                say("Pick 4B Drafting Charcoal Pencil from your right toolbox first, then rub across the Indented Legal Notepad above!", "请先点右侧工具箱选中「4B软炭绘图铅笔」，再点击上方压痕便签纸侧涂显影！")
            }
        case "r55_openBlinds":
            SoundManager.shared.playBrassClick(); overlay = .r55BlindsControl
        case "r55_openCaseBoard":
            SoundManager.shared.playBrassClick(); overlay = .r55CaseBoard
        case "r55_openDrawerKeypad":
            keypadInput = ""; keypadError = false; SoundManager.shared.playBrassClick()
            overlay = .keypad(
                id: "r55_drawer", targetCode: "8316", digits: 4,
                titleEN: "Oak Filing Cabinet — Top Dossier Drawer", titleZH: "橡木档案柜顶层卷宗锁",
                subEN: "Enter the 4 unpinned amber-lit corkboard digits top-to-bottom (at 45° blinds, skipping red-pinned decoys).",
                subZH: "输入 45° 百叶窗琥珀光带照亮的四个无红钉数字（由上至下，跳过红钉干扰项）。",
                labels: ["1st", "2nd", "3rd", "4th"]
            )
        case "r55_readAffidavits":
            SoundManager.shared.playBrassClick()
            overlay = .note(
                titleEN: "Sworn Witness Affidavits & Strongbox Plaque", titleZH: "四份宣誓证词与内藏铁箱铭牌",
                subEN: "OFFICE 55 · CROSS-CHECK AGAINST CORKBOARD EXHIBITS", subZH: "55 号事务所 · 对照软木板铁证揪出伪证",
                bodyEN: "SWORN AFFIDAVITS (DOCK 4 HEIST 10:00–10:15 PM):\n• Victor (#1): Took the 9:45 PM ferry from Dock 4 and reached Midtown Hotel dry at 10:08 PM.\n• Clara (#4): Stayed inside Midtown Hotel from 9:55 PM and answered the 10:02–10:07 PM call.\n• Arthur (#8): Checked in at 9:30 PM and sat in the Midtown Hotel lobby all evening.\n• Hugo (#9): Claims he drove across the Drawbridge out of Dock 4 at 10:05 PM right after rain started at 10:00 PM, reaching Midtown at 10:12 PM.\n\nINNER STRONGBOX PLAQUE:\nEnter the 3 Exhibit Numbers that refute the lying witness in CHRONOLOGICAL order of their start times, followed by the Liar's Suspect Number!",
                bodyZH: "四份宣誓证词（四号码头失窃时段 10:00–10:15 PM）：\n• 维克多 (#1)：乘 9:45 渡轮离港，10:08 身上干燥抵达中城酒店。\n• 克拉拉 (#4)：9:55 起一直在中城酒店，并于 10:02–10:07 接听了来电。\n• 亚瑟 (#8)：9:30 入住后全程坐在中城酒店大堂未离开。\n• 雨果 (#9)：声称 10:00 下雨后，于 10:05 驾车通过吊桥离开四号码头，10:12 抵达中城。\n\n内藏密码铁箱铭牌：\n按证据起始时间「从早到晚」依次输入驳倒说谎者的 3 份证据编号，最后一位输入说谎者的嫌疑人编号！"
            )
        case "r55_openStrongboxKeypad":
            keypadInput = ""; keypadError = false; SoundManager.shared.playBrassClick()
            overlay = .keypad(
                id: "r55_strongbox", targetCode: "7539", digits: 4,
                titleEN: "Inner Detective Strongbox Lock", titleZH: "档案柜内藏密码铁箱",
                subEN: "Enter the 3 refuting Exhibit #s in chronological start-time order + the Liar's Suspect #.",
                subZH: "按起始时间从早到晚输入驳倒伪证的 3 个证据编号 + 说谎者嫌疑人编号。",
                labels: ["Ex1", "Ex2", "Ex3", "ID"]
            )
        case "r55_takeOfficeKey":
            flags.insert("r55_key_taken"); hintSpot = nil; addItem("officeExitKey")
        case "r55_insertOfficeKey":
            if selectedItem == "officeExitKey" {
                removeItem("officeExitKey"); flags.insert("r55_door_key_in"); hintSpot = nil
                SoundManager.shared.playBrassClick(); HapticsManager.shared.heavyMechanism()
                say("Inserted Corridor Office Key into the frosted-glass night-latch cylinder! Tap again to turn & step out into the rainy 1947 corridor.", "事务所走廊钥匙已插进磨砂玻璃门黄铜夜锁！再点一次拧开锁舌步入雨夜走廊。", ok: true)
            } else {
                SoundManager.shared.playErrorThud(); HapticsManager.shared.lockedError()
                say("Frosted-glass office door is night-latched. Pick Corridor Office Key from your toolbox first!", "磨砂玻璃事务所大门反锁着，请先在工具箱选中「事务所走廊钥匙」！")
            }
        case "r55_turnOfficeKey":
            performPropTurn(propID: "r55_okey_in") {
                self.flags.insert("r55_door_open"); self.hintSpot = nil
                self.say("Brass night-latch clicked free! Frosted-glass door opens onto the rain-slicked 1947 Los Angeles hallway — Room 55 escaped!", "黄铜夜锁咔嗒回弹！推开磨砂玻璃门步入 1947 年雨夜洛杉矶走廊——第 55 室逃脱成功！", ok: true)
                self.markRoomEscaped()
            }

        // === ROOM 56: Studio B Control Room ===
        case "r56_readEngineerSheet":
            SoundManager.shared.playBrassClick()
            overlay = .note(
                titleEN: "1974 Studio B Chief Engineer Track Sheet", titleZH: "1974 录音棚 B 总录音师分轨单",
                subEN: "STUDIO 56 · ANALOG SOLO & VU GAIN RULES", subZH: "56 号控制室 · 载波轨筛选与电平总和",
                bodyEN: "MASTER TAPE DECK ENGINEER LOG:\n\n1. Solo each of the 8 walnut mixing console channels to inspect its visual bus-tag readout (NOISE vs CARRIER) and peak VU gain.\n2. Outboard Rack Lock = the 4 CARRIER channel numbers in ASCENDING order.\n3. Compressor Relay Trigger Threshold = SUM of the 4 isolated CARRIER channel dB gains.\n4. Repair the stripped Shielded Audio Cable with the Brass 1/4-Inch TRS Plug from the rack before wiring the TT patch bay!",
                bodyZH: "两英寸母带机录音师记录单：\n\n1. 在八通道胡桃木调音台逐轨切换独奏（SOLO），核查各轨总线标识（NOISE 噪声 vs CARRIER 载波）及 VU 峰值增益。\n2. 外置机架四位密码 = 4 条 CARRIER 载波轨通道编号（按升序排列）。\n3. 压限器门禁触发阈值 = 4 条 CARRIER 载波轨的 dB 增益总和。\n4. 从机架取出「黄铜6.35mm音频插头」与「屏蔽音频线」压接修复后，再接入跳线矩阵板！"
            )
        case "r56_takeBareCable":
            flags.insert("r56_cable_taken"); hintSpot = nil; addItem("bareCable")
        case "r56_openMixingConsole":
            SoundManager.shared.playBrassClick(); overlay = .r56MixingConsole
        case "r56_openRackKeypad":
            keypadInput = ""; keypadError = false; SoundManager.shared.playBrassClick()
            overlay = .keypad(
                id: "r56_rack", targetCode: "2467", digits: 4,
                titleEN: "Outboard Compressor Rack Lock", titleZH: "外置压限器机架密码锁",
                subEN: "Enter the 4 CARRIER channel numbers from the 8-channel mixing desk in ascending order.",
                subZH: "按升序输入八通道调音台中 4 条 CARRIER 载波通道编号。",
                labels: ["C1", "C2", "C3", "C4"]
            )
        case "r56_readSignalDiagram":
            SoundManager.shared.playBrassClick()
            overlay = .note(
                titleEN: "TT Patch-Bay Signal-Flow Constraints", titleZH: "6.35mm 跳线矩阵信号流约束图",
                subEN: "STUDIO 56 · DRY TRIGGER ROUTING", subZH: "56 号控制室 · 干声触发链路规范",
                bodyEN: "ROUTE 3 INTERMEDIATE PROCESSORS BETWEEN TAPE OUT → LOCK IN:\n\n1. Signal starts at TAPE OUT and terminates at LOCK IN.\n2. PREAMP must IMMEDIATELY follow TAPE.\n3. EQ must PRECEDE COMP so compression acts on equalized tone.\n4. BYPASS REVERB and BUS — wet ambience corrupts the trigger tone.\n5. Dial COMP threshold to the EXACT summed VU gain of all 4 CARRIER tracks!",
                bodyZH: "在 TAPE OUT → LOCK IN 之间串联 3 级中间处理器：\n\n1. 信号由 TAPE OUT 出发，终点接入 LOCK IN。\n2. PREAMP（话放）必须紧跟在 TAPE 之后。\n3. EQ（均衡）必须位于 COMP（压限）之前，确保对均衡后音色压限。\n4. 必须旁路 REVERB 与 BUS——湿声混响会破坏门禁触发音！\n5. 将 COMP 阈值旋钮拨至 4 条 CARRIER 载波轨的 VU 增益总和！"
            )
        case "r56_takeTrsPlug":
            flags.insert("r56_plug_taken"); hintSpot = nil; addItem("trsPlug")
        case "r56_combineCable":
            if flags.contains("r56_cable_soldered") {
                say("Soldered TRS Patch Cable is already crimped and continuity-tested!", "修复 6.35mm 跳线已经压接导通完毕！")
            } else if (selectedItem == "trsPlug" || selectedItem == "bareCable") && inv.contains("trsPlug") && inv.contains("bareCable") {
                removeItem("trsPlug"); removeItem("bareCable")
                flags.insert("r56_cable_soldered")
                if !inv.contains("repairedPatchCable") { inv.append("repairedPatchCable") }
                overlay = nil; hintSpot = nil
                SoundManager.shared.playCraft(); HapticsManager.shared.unlockSuccess()
                say("Crimped Brass 1/4-Inch TRS Plug tightly onto the stripped shielded leads! Soldered TRS Patch Cable added to toolbox.", "黄铜 6.35mm 音频插头严密压接在屏蔽线铜芯上！「修复6.35mm跳线」已入工具箱。", ok: true)
            } else {
                SoundManager.shared.playErrorThud(); HapticsManager.shared.lockedError()
                say("Pick Brass 1/4-Inch TRS Plug from your right toolbox first, then tap Shielded Audio Cable above!", "请先点右侧工具箱选中「黄铜6.35mm音频插头」，再点击上方屏蔽音频线压接！")
            }
        case "r56_tapPatchBay":
            if !flags.contains("r56_cable_wired") {
                if selectedItem == "repairedPatchCable" {
                    removeItem("repairedPatchCable"); flags.insert("r56_cable_wired"); hintSpot = nil
                    SoundManager.shared.playBrassClick(); HapticsManager.shared.heavyMechanism()
                    say("Plugged Soldered TRS Patch Cable into the TT patch bay! Now route the 3 dry processors TAPE → ... → LOCK and dial +dB threshold.", "修复 6.35mm 跳线已接入矩阵板！现在按信号流串联 3 级干声处理器并调准压限阈值。", ok: true)
                    overlay = .r56PatchBay
                } else if selectedItem == "bareCable" || selectedItem == "trsPlug" {
                    SoundManager.shared.playErrorThud(); HapticsManager.shared.lockedError()
                    say("Stripped cable can't seat in a 1/4-inch jack! Combine Shielded Audio Cable + Brass TRS Plug in your toolbox first.", "裸线无法插入音频母座！请先在工具箱将「屏蔽音频线」与「黄铜6.35mm音频插头」压接修复。")
                } else {
                    SoundManager.shared.playBrassClick(); overlay = .r56PatchBay
                }
            } else {
                SoundManager.shared.playBrassClick(); overlay = .r56PatchBay
            }
        case "r56_takeAirlockKey":
            flags.insert("r56_key_taken"); hintSpot = nil; addItem("airlockStudioKey")
        case "r56_insertAirlockKey":
            if selectedItem == "airlockStudioKey" {
                removeItem("airlockStudioKey"); flags.insert("r56_door_key_in"); hintSpot = nil
                SoundManager.shared.playBrassClick(); HapticsManager.shared.heavyMechanism()
                say("Inserted Acoustic Airlock Key into the soundproof compression deadbolt! Tap again to drop the acoustic lever & exit Studio B.", "隔音气密门钥匙已插入消音门死栓！再点一次扳下压紧手柄走出 B 号控制室。", ok: true)
            } else {
                SoundManager.shared.playErrorThud(); HapticsManager.shared.lockedError()
                say("Heavy acoustic airlock door is deadbolted. Pick Acoustic Airlock Key from your toolbox first!", "重型隔音气密门紧锁着，请先在工具箱选中「隔音气密门钥匙」！")
            }
        case "r56_turnAirlockKey":
            performPropTurn(propID: "r56_akey_in") {
                self.flags.insert("r56_door_open"); self.hintSpot = nil
                self.say("Acoustic compression lever dropped! Soundproof airlock door opens onto the 1974 recording lounge — Room 56 escaped!", "隔音压紧门闩顺畅落下！推开气密门步入 1974 年录音棚走廊——第 56 室逃脱成功！", ok: true)
                self.markRoomEscaped()
            }

        // === ROOM 57: Atelier Saint-Honore ===
        case "r57_openPatternTable":
            SoundManager.shared.playBrassClick(); overlay = .r57PatternTable
        case "r57_openMirrorSpec":
            SoundManager.shared.playBrassClick(); overlay = .r57MirrorSpec
        case "r57_takeIvoryHook":
            flags.insert("r57_tip_taken"); hintSpot = nil; addItem("ivoryHookTip")
        case "r57_openCabinetKeypad":
            keypadInput = ""; keypadError = false; SoundManager.shared.playBrassClick()
            overlay = .keypad(
                id: "r57_cabinet", targetCode: "3726", digits: 4,
                titleEN: "Gilded Parisian Sewing Cabinet", titleZH: "巴黎高定鎏金裁缝柜锁",
                subEN: "Align kraft pattern notches edge-to-edge and enter [Bust in inches][Waist in inches].",
                subZH: "将牛皮纸版型剪口两两对齐拼出尺寸，输入 [胸围英寸][腰围英寸]。",
                labels: ["B1", "B2", "W1", "W2"]
            )
        case "r57_takeEbonyHandle":
            flags.insert("r57_handle_taken"); hintSpot = nil; addItem("ebonyHandle")
        case "r57_inspectCabinet":
            SoundManager.shared.playBrassClick()
            say("Gilded sewing cabinet stands open — assemble Ivory Clasp Hook Blade + Turned Ebony Handle in your toolbox!", "鎏金裁缝柜已敞开——快在工具箱将「象牙暗扣钩头」与「黑檀木旋纹握柄」组装！", ok: true)
        case "r57_combineHook":
            if flags.contains("r57_hook_built") {
                say("Couture Bust Clasp Tool is already fitted tight into its ebony ferrule!", "高定胸衣暗扣起子已经装配牢固了！")
            } else if (selectedItem == "ebonyHandle" || selectedItem == "ivoryHookTip") && inv.contains("ebonyHandle") && inv.contains("ivoryHookTip") {
                removeItem("ebonyHandle"); removeItem("ivoryHookTip")
                flags.insert("r57_hook_built")
                if !inv.contains("corsetClaspKey") { inv.append("corsetClaspKey") }
                overlay = nil; hintSpot = nil
                SoundManager.shared.playCraft(); HapticsManager.shared.unlockSuccess()
                say("Seated Ivory Clasp Hook Blade securely into the Turned Ebony Ferrule Handle! Couture Bust Clasp Tool added to toolbox.", "象牙暗扣钩头严密旋入黑檀木旋纹握柄！「高定胸衣暗扣起子」已入工具箱。", ok: true)
            } else {
                SoundManager.shared.playErrorThud(); HapticsManager.shared.lockedError()
                say("Pick Turned Ebony Ferrule Handle from your right toolbox first, then tap Ivory Clasp Hook Blade above!", "请先点右侧工具箱选中「黑檀木旋纹握柄」，再点击上方象牙暗扣钩头组装！")
            }
        case "r57_openMannequinDials":
            SoundManager.shared.playBrassClick(); overlay = .r57MannequinDials
        case "r57_insertClaspTool":
            if selectedItem == "corsetClaspKey" {
                removeItem("corsetClaspKey"); flags.insert("r57_hook_in"); hintSpot = nil
                SoundManager.shared.playBrassClick(); HapticsManager.shared.heavyMechanism()
                say("Slipped Couture Bust Clasp Tool cleanly beneath the velvet bodice seam! Tap again to lever open the hidden mahogany bust.", "高定胸衣暗扣起子已精准挑入丝绒胸衣暗缝！再点一次撬开红木人台暗舱。", ok: true)
            } else if selectedItem == "ivoryHookTip" || selectedItem == "ebonyHandle" {
                SoundManager.shared.playErrorThud(); HapticsManager.shared.lockedError()
                say("Bare hook blade lacks leverage! Combine Ivory Clasp Hook Blade + Turned Ebony Handle in your toolbox first.", "单凭钩头无法发力撬开暗扣！请先在工具箱将「象牙暗扣钩头」与「黑檀木旋纹握柄」组合。")
            } else {
                SoundManager.shared.playErrorThud(); HapticsManager.shared.lockedError()
                say("Metric tension dials (94-66-61-38 cm) freed the hidden bodice catch! Pick Couture Bust Clasp Tool from your toolbox to lever it open.", "厘米刻度轮（94-66-61-38 cm）已解开内部张力锁！请先在工具箱选中「高定胸衣暗扣起子」撬开暗缝。")
            }
        case "r57_leverMannequin":
            performPropTurn(propID: "r57_clasp_in") {
                self.flags.insert("r57_mannequin_open"); self.hintSpot = nil
                SoundManager.shared.playUnlockChime(); HapticsManager.shared.unlockSuccess()
                self.say("Mahogany couture bust split cleanly along its brass seam (wide view updated), exposing the Gilded Atelier Salon Key on crimson velvet!", "高定红木人台沿隐秘黄铜缝优雅绽开（全景已同步），绯红丝绒垫上闪耀着「鎏金工坊沙龙钥匙」！", ok: true)
            }
        case "r57_takeSalonKey":
            flags.insert("r57_key_taken"); hintSpot = nil; addItem("coutureSalonKey")
        case "r57_inspectMannequin":
            SoundManager.shared.playBrassClick()
            say("The split mahogany couture mannequin gleams open — unlock the paneled French salon door with your Gilded Atelier Salon Key!", "高定人台暗舱已敞开——快用「鎏金工坊沙龙钥匙」打开法式雕花沙龙门！", ok: true)
        case "r57_insertSalonKey":
            if selectedItem == "coutureSalonKey" {
                removeItem("coutureSalonKey"); flags.insert("r57_door_key_in"); hintSpot = nil
                SoundManager.shared.playBrassClick(); HapticsManager.shared.heavyMechanism()
                say("Inserted Gilded Atelier Salon Key into the ornate bronze keyhole! Tap again to unbolt the Rue Saint-Honoré salon door.", "鎏金工坊沙龙钥匙已插进雕花青铜锁孔！再点一次转动开门步入圣奥诺雷街。", ok: true)
            } else {
                SoundManager.shared.playErrorThud(); HapticsManager.shared.lockedError()
                say("Paneled French salon exit door is bolted. Pick Gilded Atelier Salon Key from your toolbox first!", "法式雕花沙龙门紧锁着，请先在工具箱选中「鎏金工坊沙龙钥匙」！")
            }
        case "r57_turnSalonKey":
            performPropTurn(propID: "r57_skey_in") {
                self.flags.insert("r57_door_open"); self.hintSpot = nil
                self.say("Ornate bronze bolt glides free! French salon doors open onto sunlit Rue Saint-Honoré — Room 57 escaped!", "青铜门栓优雅回缩！法式沙龙门敞向晨光柔和的巴黎圣奥诺雷街——第 57 室逃脱成功！", ok: true)
                self.markRoomEscaped()
            }

        // === ROOM 58: La Brigade Copper Kitchen ===
        case "r58_openRecipeLedger":
            SoundManager.shared.playBrassClick(); overlay = .r58RecipeLedger
        case "r58_takeBrassHandle":
            flags.insert("r58_lever_taken"); hintSpot = nil; addItem("brassHandle")
        case "r58_openPantryKeypad":
            keypadInput = ""; keypadError = false; SoundManager.shared.playBrassClick()
            overlay = .keypad(
                id: "r58_pantry", targetCode: "2075", digits: 4,
                titleEN: "Dry-Store Pantry Safe", titleZH: "干货储藏室密码保险柜",
                subEN: "Scale all 4 Truffle Jus sauce ingredients from 6 covers to 25 covers and enter the total sum.",
                subZH: "将六人份黑松露酱汁四味主料按 25/6 比例放大至二十五人份，输入四者总和。",
                labels: ["1K", "100", "10", "1"]
            )
        case "r58_takePowerCord":
            flags.insert("r58_cord_taken"); hintSpot = nil; addItem("powerCord")
        case "r58_inspectPantry":
            SoundManager.shared.playBrassClick()
            say("Dry-store pantry safe is open — plug the Waterproof Heater Power Cord into the stainless sous-vide bath!", "干货密码柜已敞开——快把「防水恒温棒电源线」接上不锈钢低温慢煮水浴槽！", ok: true)
        case "r58_tapSousVide":
            if !flags.contains("r58_cord_in") {
                if selectedItem == "powerCord" {
                    removeItem("powerCord"); flags.insert("r58_cord_in"); hintSpot = nil
                    SoundManager.shared.playBrassClick(); HapticsManager.shared.heavyMechanism()
                    say("Seated Waterproof Heater Power Cord into the immersion circulator head! Program the 3-stage Celsius ramp (Duck → Egg → Carrots).", "防水恒温棒电源线已接妥！现在按华氏换算摄氏度设定三段升温曲线（鸭胸 → 蛋黄 → 胡萝卜）。", ok: true)
                    overlay = .r58SousVide
                } else {
                    SoundManager.shared.playBrassClick(); overlay = .r58SousVide
                }
            } else {
                SoundManager.shared.playBrassClick(); overlay = .r58SousVide
            }
        case "r58_takeClevisPin":
            flags.insert("r58_pin_taken"); hintSpot = nil; addItem("latchClevisPin")
        case "r58_combineLatch":
            if flags.contains("r58_latch_built") {
                say("Complete Brass Freezer Handle is already clevis-pinned tight!", "完整黄铜冷库门把手已经穿销锁定好了！")
            } else if (selectedItem == "latchClevisPin" || selectedItem == "brassHandle") && inv.contains("latchClevisPin") && inv.contains("brassHandle") {
                removeItem("latchClevisPin"); removeItem("brassHandle")
                flags.insert("r58_latch_built")
                if !inv.contains("assembledFreezerLatch") { inv.append("assembledFreezerLatch") }
                overlay = nil; hintSpot = nil
                SoundManager.shared.playCraft(); HapticsManager.shared.unlockSuccess()
                say("Locked Brass Latch Clevis Pin cleanly through the Cast-Brass Freezer Lever eyelet! Complete Brass Freezer Handle added to toolbox.", "黄铜门闩固定销稳稳穿锁进铸铜把手铰链孔！「完整黄铜冷库门把手」已入工具箱。", ok: true)
            } else {
                SoundManager.shared.playErrorThud(); HapticsManager.shared.lockedError()
                say("Pick Brass Latch Clevis Pin from your right toolbox first, then tap Cast-Brass Freezer Lever above!", "请先点右侧工具箱选中「黄铜门闩固定销」，再点击上方铸铜冷库门把手杆装配！")
            }
        case "r58_mountFreezerLatch":
            if selectedItem == "assembledFreezerLatch" {
                removeItem("assembledFreezerLatch"); flags.insert("r58_door_latch_in"); hintSpot = nil
                SoundManager.shared.playBrassClick(); HapticsManager.shared.heavyMechanism()
                say("Bolted Complete Brass Freezer Handle squarely onto the heavy cold-room cam spindle! Tap again to pull the weighted lever & crack the frozen gasket.", "完整黄铜冷库门把手已牢牢装上冷库门凸轮主轴！再点一次下拉把手破开橡胶密封条。", ok: true)
            } else if selectedItem == "brassHandle" || selectedItem == "latchClevisPin" {
                SoundManager.shared.playErrorThud(); HapticsManager.shared.lockedError()
                say("Without its clevis pin the lever slips right off the cam spindle! Combine Cast-Brass Freezer Lever + Brass Latch Clevis Pin in your toolbox first.", "少了固定销的把手一拉就会脱轴！请先在工具箱将「铸铜冷库门把手杆」与「黄铜门闩固定销」组合。")
            } else {
                SoundManager.shared.playErrorThud(); HapticsManager.shared.lockedError()
                say("Riveted walk-in brass cold-room door is missing its cam lever handle. Pick Complete Brass Freezer Handle from your toolbox first!", "重型黄铜步入式冷库门少了门把手杆。请先在工具箱选中「完整黄铜冷库门把手」！")
            }
        case "r58_pullFreezerLatch":
            performPropTurn(propID: "r58_latch_in") {
                self.flags.insert("r58_door_open"); self.hintSpot = nil
                SoundManager.shared.playSteamHiss()
                self.say("Weighted brass lever cracked the frozen rubber gasket! Walk-in cold-room door swings wide onto the Paris service arcade — Wave 6 Room 58 escaped!", "重型黄铜拉杆猛然撬开冻紧的胶条！步入式冷库大门豁然洞开——第 58 室完美通关！", ok: true)
                self.markRoomEscaped()
            }

        default:
            return false
        }
        return true
    }

    // MARK: - Wave 6 Keypad Evaluation (All 9 Keypads · Wave6_Integration.md §7)
    func evaluateKeypadW6(id: String) -> Bool {
        switch id {
        case "r49_terminal": return evaluateKeypadW6(id: id, code: "7294")
        case "r51_hearth": return evaluateKeypadW6(id: id, code: "7492")
        case "r52_locker": return evaluateKeypadW6(id: id, code: "120080")
        case "r53_safe": return evaluateKeypadW6(id: id, code: "9472")
        case "r55_drawer": return evaluateKeypadW6(id: id, code: "8316")
        case "r55_strongbox": return evaluateKeypadW6(id: id, code: "7539")
        case "r56_rack": return evaluateKeypadW6(id: id, code: "2467")
        case "r57_cabinet": return evaluateKeypadW6(id: id, code: "3726")
        case "r58_pantry": return evaluateKeypadW6(id: id, code: "2075")
        default: return false
        }
    }

    func evaluateKeypadW6(id: String, code: String) -> Bool {
        switch id {
        case "r49_terminal":
            guard code == "7294" else { return false }
            flags.insert("r49_terminal_open")
            say("7294 verified (corrected 7-bit ASCII 55/50/57/52)! Under-desk tape vault unlocks revealing the 10.5-Inch Magnetic Tape Reel!", "7294 验证通过（修正后 7 位 ASCII：55/50/57/52）！终端下方磁带库开启，露出「10.5英寸磁带盘」！", ok: true)
            return true
        case "r51_hearth":
            guard code == "7492" else { return false }
            flags.insert("r51_hearth_open")
            say("7492 accepted (seven · four · nine · two from Treatise on Vienna Protocol)! Concealed marble hearth cubby opens revealing the Iron Flue Ratchet Crank!", "7492 验证通过（《维也纳礼宾书》四词：seven·four·nine·two）！壁炉暗格弹开，露出「烟道棘轮摇柄」！", ok: true)
            return true
        case "r52_locker":
            guard code == "120080" else { return false }
            flags.insert("r52_locker_open")
            say("120080 verified (T=02 min intercept: Azimuth 120°, Range 080 km)! Deputy Officer Locker pops open revealing Deputy Officer Key B!", "120080 验证通过（T=02 拦截点：方位 120°、距离 080 km）！副官储物柜弹开，露出「副官B号启动钥匙」！", ok: true)
            return true
        case "r53_safe":
            guard code == "9472" else { return false }
            flags.insert("r53_safe_open")
            say("9472 verified (Paper #9 Alpha → Al #4 Proton → Cu #7 Beta⁻ → Pb #2 Gamma)! Lead-lined isotope safe unlocks revealing the Shielded Lab Master Key!", "9472 验证通过（纸#9α → 铝#4质子 → 铜#7β⁻ → 铅#2γ）！铅衬保险柜开启，露出「核物理实验室总钥匙」！", ok: true)
            return true
        case "r55_drawer":
            guard code == "8316" else { return false }
            flags.insert("r55_drawer_open")
            say("8316 accepted (amber-lit corkboard digits skipping red-pinned decoys)! Top dossier drawer slides open — inspect the 4 sworn witness affidavits & inner strongbox!", "8316 验证通过（45° 琥珀光带四位真数）！档案柜顶抽屉滑开，露出四份证人宣誓证词与内藏密码铁箱！", ok: true)
            overlay = .note(
                titleEN: "Sworn Witness Affidavits & Strongbox Plaque", titleZH: "四份宣誓证词与内藏铁箱铭牌",
                subEN: "OFFICE 55 · CROSS-CHECK AGAINST CORKBOARD EXHIBITS", subZH: "55 号事务所 · 对照软木板铁证揪出伪证",
                bodyEN: "SWORN AFFIDAVITS (DOCK 4 HEIST 10:00–10:15 PM):\n• Victor (#1): Took the 9:45 PM ferry from Dock 4 and reached Midtown Hotel dry at 10:08 PM.\n• Clara (#4): Stayed inside Midtown Hotel from 9:55 PM and answered the 10:02–10:07 PM call.\n• Arthur (#8): Checked in at 9:30 PM and sat in the Midtown Hotel lobby all evening.\n• Hugo (#9): Claims he drove across the Drawbridge out of Dock 4 at 10:05 PM right after rain started at 10:00 PM, reaching Midtown at 10:12 PM.\n\nINNER STRONGBOX PLAQUE:\nEnter the 3 Exhibit Numbers that refute the lying witness in CHRONOLOGICAL order of their start times, followed by the Liar's Suspect Number!",
                bodyZH: "四份宣誓证词（四号码头失窃时段 10:00–10:15 PM）：\n• 维克多 (#1)：乘 9:45 渡轮离港，10:08 身上干燥抵达中城酒店。\n• 克拉拉 (#4)：9:55 起一直在中城酒店，并于 10:02–10:07 接听了来电。\n• 亚瑟 (#8)：9:30 入住后全程坐在中城酒店大堂未离开。\n• 雨果 (#9)：声称 10:00 下雨后，于 10:05 驾车通过吊桥离开四号码头，10:12 抵达中城。\n\n内藏密码铁箱铭牌：\n按证据起始时间「从早到晚」依次输入驳倒说谎者的 3 份证据编号，最后一位输入说谎者的嫌疑人编号！"
            )
            return true
        case "r55_strongbox":
            guard code == "7539" else { return false }
            flags.insert("r55_strongbox_open")
            say("7539 verified (Exhibits #7 9:50 · #5 10:02 · #3 10:10 refute Hugo #9)! Inner strongbox pops open revealing the Corridor Office Key!", "7539 验证通过（证据 #7、#5、#3 铁证驳倒雨果 #9）！内藏密码铁箱弹开，露出「事务所走廊钥匙」！", ok: true)
            return true
        case "r56_rack":
            guard code == "2467" else { return false }
            flags.insert("r56_rack_open")
            say("2467 verified (isolated CARRIER channels 2, 4, 6, 7)! Outboard rack swings open revealing the Brass 1/4-Inch TRS Plug & Signal-Flow Diagram!", "2467 验证通过（载波通道 2、4、6、7）！外置机架弹开，露出「黄铜6.35mm音频插头」与信号流约束图！", ok: true)
            return true
        case "r57_cabinet":
            guard code == "3726" else { return false }
            flags.insert("r57_cabinet_open")
            say("3726 accepted (Bust 37 in · Waist 26 in)! Gilded Parisian sewing cabinet opens revealing the Turned Ebony Ferrule Handle!", "3726 验证通过（胸围 37 英寸 · 腰围 26 英寸）！鎏金裁缝柜开启，露出「黑檀木旋纹握柄」！", ok: true)
            return true
        case "r58_pantry":
            guard code == "2075" else { return false }
            flags.insert("r58_pantry_open")
            say("2075 verified (1000 + 625 + 375 + 75 = 2075 for 25 covers)! Dry-store pantry safe unlocks revealing the Waterproof Heater Power Cord!", "2075 验证通过（25 人份四料缩放总和 1000+625+375+75）！干货密码柜弹开，露出「防水恒温棒电源线」！", ok: true)
            return true
        default:
            return false
        }
    }

    // MARK: - Wave 6 Interactive Puzzle Callbacks (All 25 Contract Signatures · Wave6_Integration.md §4)

    // Room 49 (1): 8-Bit ASCII Punch-Card 2D Even-Parity Error Correction (row 0..3, col 0..7; target (2, 5))
    func r49ToggleParityBit(row: Int, col: Int) {
        guard (0..<4).contains(row), (0..<8).contains(col) else { return }
        if flags.contains("r49_parity_fixed") {
            SoundManager.shared.playBrassClick()
            say("Row 3 Col 5 parity chad is already corrected — decoded 7-bit ASCII rows read 7294!", "第 3 行第 5 列穿孔错位已修复——四行 7 位 ASCII 译码为 7294！", ok: true)
            return
        }
        if row == 2 && col == 5 {
            r49ParityFlipped = true
            flags.insert("r49_parity_fixed")
            hintSpot = nil
            SoundManager.shared.playUnlockChime(); HapticsManager.shared.unlockSuccess()
            say("Row 3 · Col 5 chad flipped (1 → 0)! Both row & LRC column parity pass EVEN — 7-bit ASCII rows decode 55('7'), 50('2'), 57('9'), 52('4') → 7294!", "第 3 行第 5 列（位权 4）穿孔位由 1 翻 0！行列偶校验全部通过——四行 7 位 ASCII 译出 55('7')、50('2')、57('9')、52('4') → 7294！", ok: true)
        } else {
            SoundManager.shared.playErrorThud(); HapticsManager.shared.lockedError()
            if row != 2 && col != 5 {
                say("Row \(row + 1) and Col \(col) already hold EVEN parity — locate the single row and single LRC column with ODD 1-bit counts!", "第 \(row + 1) 行与第 \(col) 列原本都满足偶校验——请找出唯一呈奇数个 1 的坏行与坏列交点！")
            } else if row == 2 {
                say("Row 3 has ODD parity (5 ones), but Col \(col) already matches EVEN LRC parity — check which column sums to an odd count!", "第 3 行确实有 5 个 1（奇校验报错），但第 \(col) 列的纵向 LRC 校验已经为偶数——再查哪一列总和为奇数！")
            } else {
                say("Col 5 (bit value 4) has ODD LRC parity, but Row \(row + 1) already has an even 1-bit count — intersect Col 5 with the bad row!", "第 5 列（位权 4）确实报奇校验错，但第 \(row + 1) 行本身已是偶数个 1——找出第 5 列与坏行的交点！")
            }
        }
    }

    // Room 49 (2): Front-Panel 9-Bit Octal Boot Switch Register (idx 0..8; requires r49_tape_booted; Octal 536 = 101 011 110)
    func r49ToggleBootBit(_ idx: Int) {
        guard (0..<9).contains(idx) else { return }
        guard !flags.contains("r49_switches_done") else { return }
        guard flags.contains("r49_tape_booted") else {
            SoundManager.shared.playErrorThud(); HapticsManager.shared.lockedError()
            say("Console is in PARITY HALT — arm, mount, and thread the 9-track magnetic tape reel first to load the octal boot header!", "主控台正处于停机状态——请先装环并上机启动九轨磁带盘，读取八进制引导字头！")
            return
        }
        r49BootBits[idx].toggle()
        SoundManager.shared.playTumblerTick(); HapticsManager.shared.tumblerTick()
        if r49BootBits == [true, false, true, false, true, true, true, true, false] {
            flags.insert("r49_switches_done"); overlay = nil; hintSpot = nil
            SoundManager.shared.playGearMesh(); SoundManager.shared.playUnlockChime(); HapticsManager.shared.unlockSuccess()
            say("101 · 011 · 110 (Octal 536) cleared the halt register! The operator console ejects the System Operator Punch Badge!", "101 · 011 · 110（八进制 536）精准清空停机寄存器！主控台弹出「系统操作员穿孔磁卡」！", ok: true)
        }
    }

    // Room 50 (3): Helium Regulator Pressure Stepper (1000..7000 kPa step 250; requires r50_valve_seated)
    func r50StepPressure(_ delta: Int) {
        guard !flags.contains("r50_balloon_inflated") else { return }
        guard flags.contains("r50_valve_seated") else {
            SoundManager.shared.playErrorThud(); HapticsManager.shared.lockedError()
            say("Regulator stem is bare! Combine Cast-Iron Valve Handwheel + Copper Seal Gasket and seat the Sealed Regulator Valve first.", "氦气阀杆还空着！请先将「铸铁气阀手轮」与「紫铜密封垫圈」组合并装上汇流阀。")
            return
        }
        r50RegPressure = max(1000, min(7000, r50RegPressure + delta))
        SoundManager.shared.playTumblerTick(); HapticsManager.shared.tumblerTick()
    }

    // Room 50 (4): Commit Helium Transfer Pressure (requires r50_valve_seated; exact 5000 kPa -> r50_balloon_inflated)
    func r50CommitHelium() {
        guard !flags.contains("r50_balloon_inflated") else { return }
        guard flags.contains("r50_valve_seated") else {
            SoundManager.shared.playErrorThud(); HapticsManager.shared.lockedError()
            say("Seat the Sealed Regulator Valve onto the helium stem before opening the transfer valve!", "请先将「密封调压阀轮」安装到氦气汇流阀杆上再通气！")
            return
        }
        if r50RegPressure == 5000 {
            flags.insert("r50_balloon_inflated"); overlay = nil; hintSpot = nil
            SoundManager.shared.playSteamHiss(); SoundManager.shared.playUnlockChime(); HapticsManager.shared.unlockSuccess()
            say("5000 kPa (120 mol He → 3000 g gross lift) hoisted the gantry counterweight cleanly (wide view updated)! Raised Eye = 988 hPa plaque revealed & barometer pin freed!", "5000 kPa（120 mol 氦气 → 3000 g 总浮力）精准拉起配重（全景已同步）！配重下方露出 Eye = 988 hPa 铭牌，同时释放气压计锁销！", ok: true)
        } else if r50RegPressure < 5000 {
            SoundManager.shared.playErrorThud(); HapticsManager.shared.lockedError()
            say("\(r50RegPressure) kPa is too weak to hoist the 2250 g trip counterweight (+750 g dry tare)! Re-check n = 3000 / 25 and P = nRT / V.", "\(r50RegPressure) kPa 浮力不足，无法拉起 2250 g 配重（加 750 g 干重共需 3000 g）！请重算 n = 3000 / 25 与 P = nRT / V。")
        } else {
            SoundManager.shared.playErrorThud(); HapticsManager.shared.lockedError()
            say("Safety burst valve hissed at \(r50RegPressure) kPa — overpressure would rupture the latex balloon! Target exact n = 120 mol at V = 60 L.", "\(r50RegPressure) kPa 超压触发安全泄压阀——继续充气会胀破乳胶气球！请按 n = 120 mol、V = 60 L 精确计算压力。")
        }
    }

    // Room 50 (5): North Atlantic Isobar Steepest-to-Calmest Vent Ranking (sector 1..4; target [2, 3, 4, 1])
    func r50PickVent(_ sector: Int) {
        guard (1...4).contains(sector) else { return }
        guard !flags.contains("r50_barometer_open") else { return }
        if let existing = r50VentOrder.firstIndex(of: sector) {
            r50VentOrder.remove(at: existing)
            SoundManager.shared.playBrassClick(); HapticsManager.shared.brassTap()
            return
        }
        guard r50VentOrder.count < 4 else { return }
        r50VentOrder.append(sector)
        SoundManager.shared.playBrassClick(); HapticsManager.shared.tumblerTick()
        if r50VentOrder.count == 4 {
            if r50VentOrder == [2, 3, 4, 1] {
                say("Vent ranking 2 → 3 → 4 → 1 (10 > 8 > 5 > 4 hPa/100 km) set! Dial the Fortin cistern vernier and commit.", "风门顺序 2 → 3 → 4 → 1（10 > 8 > 5 > 4 hPa/100 km）已就位！再拨准福廷气压计游标并提交。", ok: true)
            } else {
                SoundManager.shared.playErrorThud(); HapticsManager.shared.lockedError()
                say("Sector ranking isn't steepest → calmest! Compute G = ΔP / (distance in 100 km) per sector and tap Clear or a sector to adjust.", "扇区梯度排序有误！请计算每百公里压降 G = ΔP / (距离/100 km)，点清除或单个扇区重排。")
            }
        }
    }

    // Room 50 (6): Clear Sector Vent Ranking
    func r50ClearVents() {
        guard !flags.contains("r50_barometer_open") else { return }
        r50VentOrder = []
        SoundManager.shared.playBrassClick(); HapticsManager.shared.brassTap()
    }

    // Room 50 (7): Fortin Brass Barometer Vernier Stepper (980..1030 hPa; requires r50_balloon_inflated)
    func r50StepBaro(_ delta: Int) {
        guard !flags.contains("r50_barometer_open") else { return }
        guard flags.contains("r50_balloon_inflated") else {
            SoundManager.shared.playErrorThud(); HapticsManager.shared.lockedError()
            say("The Fortin barometer vernier is pinned by the slack gantry cable! Inflate the helium balloon to 5000 kPa first.", "气球未升空时配重拉索卡死了气压计游标！请先用 5000 kPa 氦气充起气球。")
            return
        }
        r50BaroHpa = max(980, min(1030, r50BaroHpa + delta))
        SoundManager.shared.playTumblerTick(); HapticsManager.shared.tumblerTick()
    }

    // Room 50 (8): Commit Fortin Barometer Cistern Release (requires r50_balloon_inflated; [2,3,4,1] && 1015 -> r50_barometer_open)
    func r50CommitBarometer() {
        guard !flags.contains("r50_barometer_open") else { return }
        guard flags.contains("r50_balloon_inflated") else {
            SoundManager.shared.playErrorThud(); HapticsManager.shared.lockedError()
            say("Inflate the radiosonde balloon at the helium manifold first to free the barometer cistern catch!", "请先在氦气汇流阀充起气象气球以释放气压计锁定销！")
            return
        }
        if r50VentOrder == [2, 3, 4, 1] && r50BaroHpa == 1015 {
            flags.insert("r50_barometer_open"); overlay = nil; hintSpot = nil
            SoundManager.shared.playGearMesh(); SoundManager.shared.playUnlockChime(); HapticsManager.shared.unlockSuccess()
            say("Vents 2-3-4-1 & Fortin vernier 1015 hPa (988 + 4 + 10 + 8 + 5) unlocked the mercury cistern catch! Collect the Cavern Bulkhead Key!", "风门 2-3-4-1 与福廷游标 1015 hPa（988 + 4 + 10 + 8 + 5）精准解开水银槽暗锁！快拾取「洞库防爆门钥匙」！", ok: true)
        } else if r50VentOrder != [2, 3, 4, 1] {
            r50VentOrder = []
            SoundManager.shared.playErrorThud(); HapticsManager.shared.lockedError()
            say("Sector vent sequence reset — rank all 4 sectors from STEEPEST to CALMEST pressure gradient (hPa per 100 km)!", "扇区风门顺序不对已重置——请严格按气压梯度从最陡到最缓（hPa / 100 km）依次点选四扇区！")
        } else {
            SoundManager.shared.playErrorThud(); HapticsManager.shared.lockedError()
            say("Vent order 2-3-4-1 is right, but \(r50BaroHpa) hPa is off! Add all four gradients (4 + 10 + 8 + 5) to the 988 hPa Low-Pressure Eye.", "风门排序 2-3-4-1 正确，但 \(r50BaroHpa) hPa 偏差了！请将四扇区梯度之和加到低压眼 988 hPa 上。")
        }
    }

    // Room 51 (9): Microfiche Diplomatic Cable Filter (idx 0..5; requires r51_viewer_lit; Set([0, 2, 4, 5]) -> r51_cables_filtered)
    func r51ToggleCable(_ idx: Int) {
        guard (0..<6).contains(idx) else { return }
        guard !flags.contains("r51_cables_filtered") else { return }
        guard flags.contains("r51_viewer_lit") else {
            SoundManager.shared.playErrorThud(); HapticsManager.shared.lockedError()
            say("Microfiche screen is dark! Sandwich Diplomatic Microfiche Film inside Glass Carrier, load the platen, and power the halogen lamp first.", "缩微阅读器屏幕漆黑！请先将「外交缩微平片」夹入「缩微玻璃载片夹」装帧上机并点亮卤素灯。")
            return
        }
        if let existing = r51SelectedCables.firstIndex(of: idx) {
            r51SelectedCables.remove(at: existing)
        } else {
            r51SelectedCables.append(idx)
        }
        SoundManager.shared.playBrassClick(); HapticsManager.shared.tumblerTick()
        if Set(r51SelectedCables) == Set([0, 2, 4, 5]) {
            flags.insert("r51_cables_filtered"); hintSpot = nil
            SoundManager.shared.playUnlockChime(); HapticsManager.shared.unlockSuccess()
            say("All 4 TOP SECRET · VIENNA cables isolated! Chronological P-L-W keys: Mar (14-2-3), Jun (27-1-5), Sep (42-3-2), Dec (68-2-4) — look them up in Treatise on Vienna Protocol!", "四份 TOP SECRET · VIENNA 绝密电报筛选完成！按时间升序坐标：3月(14-2-3)、6月(27-1-5)、9月(42-3-2)、12月(68-2-4)——快查《维也纳外交礼宾书》！", ok: true)
        }
    }

    // Room 52 (10): Dual-Console True Course Heading Stepper (0..350 wrap step 10; target 150°)
    func r52StepHeading(_ delta: Int) {
        guard !flags.contains("r52_override_on") else { return }
        r52HeadingDeg = ((r52HeadingDeg + delta) % 360 + 360) % 360
        SoundManager.shared.playTumblerTick(); HapticsManager.shared.tumblerTick()
    }

    // Room 52 (11): Dual-Console Closest Point of Approach Range Stepper (10..90 km step 5; target 40 km)
    func r52StepCpa(_ delta: Int) {
        guard !flags.contains("r52_override_on") else { return }
        r52CpaKm = max(10, min(90, r52CpaKm + delta))
        SoundManager.shared.playTumblerTick(); HapticsManager.shared.tumblerTick()
    }

    // Room 52 (12): Synchronized Dual-Operator Launch Key Override (requires r52_keya_in && r52_keyb_in; 150° & 40 km -> r52_override_on)
    func r52EngageSyncKeys() {
        guard !flags.contains("r52_override_on") else { return }
        guard flags.contains("r52_keya_in") && flags.contains("r52_keyb_in") else {
            SoundManager.shared.playErrorThud(); HapticsManager.shared.lockedError()
            if !flags.contains("r52_keya_in") && !flags.contains("r52_keyb_in") {
                say("Both key stations are empty! Seat Commander Key A (Station A) and Linkage-Armed Key B (Station B) on the console first.", "双人钥匙孔均空置！请先将「指挥官A号启动钥匙」与「连杆联动B号钥匙」分别插入控制台。")
            } else if !flags.contains("r52_keya_in") {
                say("Station A is empty! Insert Commander Key A from the radar scope before attempting a synchronized turn.", "A 台仍空着！请先将雷达台拾取的「指挥官A号启动钥匙」插入 A 位。")
            } else {
                say("Station B is empty! Combine Deputy Officer Key B + Telescoping Linkage Rod and insert Linkage-Armed Key B first.", "B 台仍空着！请先将「副官B号启动钥匙」与「伸缩机械同步连杆」组合后插入 B 位。")
            }
            return
        }
        if r52HeadingDeg == 150 && r52CpaKm == 40 {
            flags.insert("r52_override_on"); overlay = nil; hintSpot = nil
            SoundManager.shared.playGearMesh(); SoundManager.shared.playUnlockChime(); HapticsManager.shared.unlockSuccess()
            say("150° Heading · 40 km CPA authenticated! Synchronized dual-key turn trips inside 0.4 s (wide view flips to GREEN OVERRIDE) — blast door pneumatic pin retracted!", "航向 150° · 最近接近距 40 km 授权通过！双钥匙同步扭转成功（全景切换绿色解除状态）——防爆门气动锁销已缩回！", ok: true)
        } else {
            SoundManager.shared.playErrorThud(); HapticsManager.shared.lockedError()
            let hStr = String(format: "%03d", r52HeadingDeg)
            say("Auth rejected (\(hStr)° / \(r52CpaKm) km)! Check velocity vector (+20√3 East, −60 North) → 30° E of South for True Heading, and check dot(P₁, v) = 0 for CPA.", "授权码 \(hStr)° / \(r52CpaKm) km 未通过！速度向量（东 +20√3、北 −60）对应南偏东 30° 真航向，且 P₁ 与速度正交即最近接近距。")
        }
    }

    // Room 53 (13): Wilson Cloud Chamber Track Species Classifier (idx 0..3 for [#9,#4,#7,#2]; requires r53_chamber_lit; [1,2,3,4] -> r53_tracks_classified)
    func r53CycleTrackTag(_ idx: Int) {
        guard (0..<4).contains(idx) else { return }
        guard !flags.contains("r53_tracks_classified") else { return }
        guard flags.contains("r53_chamber_lit") else {
            SoundManager.shared.playErrorThud(); HapticsManager.shared.lockedError()
            say("Cloud chamber is dark and unmagnetized! Clamp Fused Helmholtz Power Bridge onto the coil posts and throw the knife switch first.", "云室黑暗无磁场！请先将「亥姆霍兹励磁桥」装上接线柱并合上刀闸。")
            return
        }
        r53TrackTags[idx] = (r53TrackTags[idx] % 4) + 1
        SoundManager.shared.playBrassClick(); HapticsManager.shared.tumblerTick()
        if r53TrackTags == [1, 2, 3, 4] {
            flags.insert("r53_tracks_classified"); hintSpot = nil
            SoundManager.shared.playUnlockChime(); HapticsManager.shared.unlockSuccess()
            say("All 4 Lorentz particle tracks verified! #9 = Alpha (r=8 cm Left), #4 = Proton (r=4 cm Left), #7 = Beta⁻ (r=2 cm Right), #2 = Gamma (V-fork) — now order by Paper → Al → Cu → Pb shielding!", "四条洛伦兹粒子径迹全部分类无误！#9=α、#4=质子、#7=β⁻、#2=γ——快对照盖革屏蔽表按纸→铝→铜→铅输入铅柜密码！", ok: true)
        }
    }

    // Room 54 (14): Cryo-Thermostat Kelvin Dials (index 0..2, 240..330 K; [255, 270, 312] -> r54_thermo_open)
    func r54StepKelvin(index: Int, delta: Int) {
        guard (0..<3).contains(index) else { return }
        guard !flags.contains("r54_thermo_open") else { return }
        r54KelvinDials[index] = max(240, min(330, r54KelvinDials[index] + delta))
        SoundManager.shared.playTumblerTick(); HapticsManager.shared.tumblerTick()
        if r54KelvinDials == [255, 270, 312] {
            flags.insert("r54_thermo_open"); overlay = nil; hintSpot = nil
            SoundManager.shared.playUnlockChime(); HapticsManager.shared.unlockSuccess()
            say("255 K (−18°C) · 270 K (−3°C) · 312 K (+39°C) locked! Thermostat service bay pops open revealing the Thermal De-Icer Cartridge!", "255 K（−18°C）· 270 K（−3°C）· 312 K（+39°C）精准校准！温控仪暗仓弹开，露出「电热除霜芯」！", ok: true)
        }
    }

    // Room 54 (15): 4×4 Orthogonal-Quadrant Heritage Grain Latin Square (idx 0..15; skips bolted {0,3,4,6,10,13}; solves -> r54_grid_open)
    func r54CycleSeedCell(_ idx: Int) {
        guard (0..<16).contains(idx) else { return }
        guard !flags.contains("r54_grid_open") else { return }
        let bolted: Set<Int> = [0, 3, 4, 6, 10, 13]
        if bolted.contains(idx) {
            SoundManager.shared.playErrorThud(); HapticsManager.shared.lockedError()
            say("That heritage grain drawer is bolted permanently in place — solve the 10 unlocked drawers around it!", "这格种子标本抽屉已用螺栓永久锁定——请围绕它填入其余 10 格！")
            return
        }
        r54SeedGrid[idx] = (r54SeedGrid[idx] % 4) + 1
        SoundManager.shared.playBrassClick(); HapticsManager.shared.tumblerTick()
        let solution = [1, 3, 2, 4, 2, 4, 1, 3, 3, 1, 4, 2, 4, 2, 3, 1]
        if r54SeedGrid == solution {
            flags.insert("r54_grid_open"); overlay = nil; hintSpot = nil
            SoundManager.shared.playGearMesh(); SoundManager.shared.playUnlockChime(); HapticsManager.shared.unlockSuccess()
            say("4×4 Svalbard Latin-Quadrant verified (WBRO / ROWB / BWOR / ORBW)! Emerald vault relays drop the Cryo-Override Keycard!", "4×4 斯瓦尔巴种子拉丁子象限方阵完美通过（WBRO / ROWB / BWOR / ORBW）！翠绿指示灯亮起并弹出「低温库门禁卡」！", ok: true)
        }
    }

    // Room 55 (16): Venetian Blinds Step 1 — Unhook Cord Cleat -> r55_cord_unhooked
    func r55UnhookCord() {
        guard !flags.contains("r55_cord_unhooked") else { return }
        flags.insert("r55_cord_unhooked"); hintSpot = nil
        SoundManager.shared.playBrassClick(); HapticsManager.shared.heavyMechanism()
        say("Unhooked the brass venetian-blind cord from the wall cleat! The slat tilt wand is free — angle the slats to 45°.", "黄铜百叶窗拉绳已从羊角栓解下！旋转调角杆将百叶窗叶片倾斜至 45°。", ok: true)
    }

    // Room 55 (17): Venetian Blinds Step 2 — Angle Slats 0..90° step 15 (requires r55_cord_unhooked; 45° -> r55_blinds_aligned)
    func r55StepSlatAngle(_ delta: Int) {
        guard !flags.contains("r55_blinds_aligned") else { return }
        guard flags.contains("r55_cord_unhooked") else {
            SoundManager.shared.playErrorThud(); HapticsManager.shared.lockedError()
            say("The metal slats are tied tight to the wall cleat! Unhook the brass blind cord first.", "金属百叶窗叶片被墙上的羊角栓死死拉住了！请先解下黄铜拉绳。")
            return
        }
        r55SlatAngle = max(0, min(90, r55SlatAngle + delta))
        SoundManager.shared.playTumblerTick(); HapticsManager.shared.tumblerTick()
        if r55SlatAngle == 45 {
            flags.insert("r55_blinds_aligned"); overlay = nil; hintSpot = nil
            SoundManager.shared.playUnlockChime(); HapticsManager.shared.unlockSuccess()
            say("45° slats locked! Razor-sharp amber neon bars slice across the opposite corkboard (wide view updated), framing four unpinned digits!", "百叶窗精准定格 45°！窗外琥珀霓虹光条笔直切过对面软木证据板（全景已同步），照亮四位真数！", ok: true)
        }
    }

    // Room 56 (18): 8-Channel Mixing Console Solo Isolator (chIdx 0..7; Ch2,4,6,7 -> r56_carriers_found)
    func r56ToggleSolo(_ chIdx: Int) {
        guard (0..<8).contains(chIdx) else { return }
        r56SoloCh[chIdx].toggle()
        SoundManager.shared.playBrassClick(); HapticsManager.shared.tumblerTick()
        let targetSolo = [false, true, false, true, false, true, true, false]
        if !flags.contains("r56_carriers_found") && r56SoloCh == targetSolo {
            flags.insert("r56_carriers_found"); hintSpot = nil
            SoundManager.shared.playUnlockChime(); HapticsManager.shared.unlockSuccess()
            say("Four CARRIER channels isolated (Ch2 +3, Ch4 +6, Ch6 +5, Ch7 +4 dB)! Outboard rack code: 2467 · Summed VU trigger threshold: +18 dB!", "四条 CARRIER 载波轨精准独奏（2轨+3、4轨+6、6轨+5、7轨+4 dB）！外置机架密码 2467 · 压限阈值总和 +18 dB！", ok: true)
        }
    }

    // Room 56 (19): TT Patch-Bay Signal Chain Node Selector (requires r56_cable_wired; up to 3 intermediate jacks)
    func r56TapPatchNode(_ node: String) {
        let validNodes = ["PREAMP", "EQ", "COMP", "REVERB", "BUS"]
        guard validNodes.contains(node) else { return }
        guard !flags.contains("r56_relay_tripped") else { return }
        guard flags.contains("r56_cable_wired") else {
            SoundManager.shared.playErrorThud(); HapticsManager.shared.lockedError()
            say("Missing the 4th patch cable! Repair Shielded Audio Cable + Brass TRS Plug in your toolbox and connect it to the patch bay first.", "还缺第四根音频跳线！请先在工具箱将「屏蔽音频线」与「黄铜6.35mm音频插头」压接后插入矩阵板。")
            return
        }
        if let existing = r56SignalChain.firstIndex(of: node) {
            r56SignalChain.remove(at: existing)
            SoundManager.shared.playBrassClick(); HapticsManager.shared.brassTap()
            return
        }
        if r56SignalChain.count >= 3 {
            SoundManager.shared.playErrorThud(); HapticsManager.shared.lockedError()
            say("All 3 intermediate processor jacks are filled — tap a patched jack or Clear to re-route!", "三级中间处理器插孔已插满——请点击已选插孔或清除重连！")
            return
        }
        r56SignalChain.append(node)
        SoundManager.shared.playBrassClick(); HapticsManager.shared.tumblerTick()
    }

    // Room 56 (20): Clear Patch-Bay Signal Chain
    func r56ClearPatch() {
        guard !flags.contains("r56_relay_tripped") else { return }
        r56SignalChain = []
        SoundManager.shared.playBrassClick(); HapticsManager.shared.brassTap()
    }

    // Room 56 (21): Compressor Threshold dB Stepper (6..24 dB; requires r56_cable_wired; target +18 dB)
    func r56StepCompDb(_ delta: Int) {
        guard !flags.contains("r56_relay_tripped") else { return }
        guard flags.contains("r56_cable_wired") else {
            SoundManager.shared.playErrorThud(); HapticsManager.shared.lockedError()
            say("Connect your Soldered TRS Patch Cable to the patch bay before dialing the compressor threshold!", "请先将「修复6.35mm跳线」接入跳线矩阵板再调节压限阈值！")
            return
        }
        r56CompDb = max(6, min(24, r56CompDb + delta))
        SoundManager.shared.playTumblerTick(); HapticsManager.shared.tumblerTick()
    }

    // Room 56 (22): Trigger Acoustic Airlock Relay (requires r56_cable_wired; ["PREAMP","EQ","COMP"] && +18 dB -> r56_relay_tripped)
    func r56TriggerRelay() {
        guard !flags.contains("r56_relay_tripped") else { return }
        guard flags.contains("r56_cable_wired") else {
            SoundManager.shared.playErrorThud(); HapticsManager.shared.lockedError()
            say("Signal chain is open-circuit! Plug the Soldered TRS Patch Cable into the patch bay first.", "跳线回路未闭合！请先插入「修复6.35mm跳线」。")
            return
        }
        if r56SignalChain == ["PREAMP", "EQ", "COMP"] && r56CompDb == 18 {
            flags.insert("r56_relay_tripped"); overlay = nil; hintSpot = nil
            SoundManager.shared.playGearMesh(); SoundManager.shared.playUnlockChime(); HapticsManager.shared.unlockSuccess()
            say("TAPE → PREAMP → EQ → COMP → LOCK @ +18 dB tripped the airlock relay! Red ON AIR light extinguished (wide view updated) — collect the Acoustic Airlock Key!", "TAPE → PREAMP → EQ → COMP → LOCK @ +18 dB 完美触发声学继电器！ON AIR 红灯熄灭（全景已同步），弹出「隔音气密门钥匙」！", ok: true)
        } else if r56SignalChain != ["PREAMP", "EQ", "COMP"] {
            SoundManager.shared.playErrorThud(); HapticsManager.shared.lockedError()
            say("Signal routing rejected! Bypass REVERB & BUS, put PREAMP right after TAPE, and run EQ before COMP.", "信号路由不合规范！请旁路 REVERB 与 BUS，让 PREAMP 紧跟 TAPE，且 EQ 置于 COMP 之前。")
        } else {
            SoundManager.shared.playErrorThud(); HapticsManager.shared.lockedError()
            say("Dry signal chain is exact, but +\(r56CompDb) dB won't trip the threshold! Sum the 4 isolated CARRIER channel VU gains.", "干声链路完全正确，但 +\(r56CompDb) dB 未达触发阈值！请将四条载波通道的 VU 增益相加。")
        }
    }

    // Room 57 (23): Dressmaker Kraft Pattern Balance Notch Aligner (idx 0..3; all true -> r57_patterns_aligned)
    func r57ToggleNotch(_ idx: Int) {
        guard (0..<4).contains(idx) else { return }
        guard !flags.contains("r57_patterns_aligned") else { return }
        r57NotchAligned[idx] = true
        SoundManager.shared.playBrassClick(); HapticsManager.shared.tumblerTick()
        if r57NotchAligned.allSatisfy({ $0 }) {
            flags.insert("r57_patterns_aligned"); hintSpot = nil
            SoundManager.shared.playUnlockChime(); HapticsManager.shared.unlockSuccess()
            say("All 4 couture seam balance notches joined! Bust 37 in · Waist 26 in · Sleeve 24 in · Shoulder 15 in — gilded sewing cabinet code is 3726!", "四组高定对位剪口无缝拼接！胸围 37 in · 腰围 26 in · 袖长 24 in · 肩宽 15 in——鎏金裁缝柜密码 3726！", ok: true)
        }
    }

    // Room 57 (24): Mannequin Metric Brass Tension Dials (index 0..3, 20..120 cm; [94, 66, 61, 38] -> r57_dials_aligned)
    func r57StepMetricDial(index: Int, delta: Int) {
        guard (0..<4).contains(index) else { return }
        guard !flags.contains("r57_dials_aligned") else { return }
        r57MetricDials[index] = max(20, min(120, r57MetricDials[index] + delta))
        SoundManager.shared.playTumblerTick(); HapticsManager.shared.tumblerTick()
        if r57MetricDials == [94, 66, 61, 38] {
            flags.insert("r57_dials_aligned"); overlay = nil; hintSpot = nil
            SoundManager.shared.playGearMesh(); SoundManager.shared.playUnlockChime(); HapticsManager.shared.unlockSuccess()
            say("94 · 66 · 61 · 38 cm (37/26/24/15 in × 2.54) clicked home! The velvet bodice bust clasp unlatched — slip in your Couture Bust Clasp Tool!", "94 · 66 · 61 · 38 cm（37/26/24/15 英寸 × 2.54 四舍五入）精准咬合！人台暗扣张力释放——快用「高定胸衣暗扣起子」撬开暗缝！", ok: true)
        }
    }

    // Room 58 (25): Sous-Vide 3-Stage Celsius Thermal Ramp (index 0..2, 40..100 °C step 5; requires r58_cord_in; [55, 65, 85] -> r58_wax_melted)
    func r58StepRamp(index: Int, delta: Int) {
        guard (0..<3).contains(index) else { return }
        guard !flags.contains("r58_wax_melted") else { return }
        guard flags.contains("r58_cord_in") else {
            SoundManager.shared.playErrorThud(); HapticsManager.shared.lockedError()
            say("Immersion circulator is unpowered! Unlock the dry-store pantry safe and plug in the Waterproof Heater Power Cord first.", "低温慢煮恒温棒未通电！请先打开干货密码柜取出并插上「防水恒温棒电源线」。")
            return
        }
        r58RampTemps[index] = max(40, min(100, r58RampTemps[index] + delta))
        SoundManager.shared.playTumblerTick(); HapticsManager.shared.tumblerTick()
        if r58RampTemps == [55, 65, 85] {
            flags.insert("r58_wax_melted"); overlay = nil; hintSpot = nil
            SoundManager.shared.playSteamHiss(); SoundManager.shared.playUnlockChime(); HapticsManager.shared.unlockSuccess()
            say("55°C (131°F) → 65°C (149°F) → 85°C (185°F) ramp completed! Steam rises across the copper pans (wide view updated), melting the beeswax seal to free the Brass Latch Clevis Pin!", "55°C（131°F）→ 65°C（149°F）→ 85°C（185°F）三段升温完成！蒸汽腾起（全景已同步），融化蜂蜡密封筒释放「黄铜门闩固定销」！", ok: true)
        }
    }

    // MARK: - Wave 6 Context-Aware Progressive Hints (Rooms 49–58)
    var currentHintW6: HintResult? { nextHintW6() }

    func nextHintW6() -> HintResult? {
        switch currentRoom {
        case .room49:
            if !flags.contains("r49_ring_taken") {
                return HintResult(textEN: "Zoom into the left Hollerith punch-card hopper to collect the plastic Write-Enable Ring and examine the jammed 5×8 parity card.", textZH: "点左侧穿孔卡片槽放大，拾取「塑料写允许环」并检视卡纸的 5×8 偶校验穿孔卡。", spotView: "room", spotX: 0.11, spotY: 0.66)
            }
            if !flags.contains("r49_parity_fixed") {
                return HintResult(textEN: "On the Hollerith card, Row 3 has 5 ones (ODD) and Col 5 (bit 4) has 3 ones including LRC (ODD) — click (Row 3, Col 5) to flip 1→0 and decode 7294!", textZH: "在穿孔卡中，第 3 行有 5 个 1（奇错），第 5 列（位权 4）含 LRC 共 3 个 1（奇错）——点击（第 3 行，第 5 列）由 1 翻 0 译出 7294！", spotView: "hopper", spotX: 0.36, spotY: 0.50)
            }
            if !flags.contains("r49_terminal_open") {
                return HintResult(textEN: "Zoom into the under-desk terminal vault and enter corrected 7-bit ASCII digits 55('7'), 50('2'), 57('9'), 52('4') → 7294!", textZH: "点终端下方磁带库放大，输入修复后四行 ASCII 码 55('7')、50('2')、57('9')、52('4') → 7294！", spotView: "room", spotX: 0.31, spotY: 0.68)
            }
            if !flags.contains("r49_reel_taken") {
                return HintResult(textEN: "Collect the 10.5-Inch Magnetic Tape Reel from the unlocked under-desk tape vault.", textZH: "从打开的终端磁带库里拾取「10.5英寸磁带盘」。", spotView: "terminal", spotX: 0.50, spotY: 0.68)
            }
            if !flags.contains("r49_tape_armed") {
                return HintResult(textEN: "Tap 🔍 on 10.5-Inch Magnetic Tape Reel in toolbox, pick Write-Enable Ring, and snap them into the Armed Magnetic Tape Reel!", textZH: "点道具栏「10.5英寸磁带盘」的 🔍，再选中「塑料写允许环」卡合制成「装环磁带盘」！", spotView: nil, spotX: 0.5, spotY: 0.5)
            }
            if !flags.contains("r49_tape_mounted") && !flags.contains("r49_tape_booted") {
                return HintResult(textEN: "Zoom into the center 9-track tape drive, pick Armed Magnetic Tape Reel, and seat it onto the upper supply spindle.", textZH: "点中央立式九轨磁带机放大，选中「装环磁带盘」装上上主轴。", spotView: "room", spotX: 0.51, spotY: 0.52)
            }
            if !flags.contains("r49_tape_booted") {
                return HintResult(textEN: "Tap the mounted tape reel again to thread the leader across the vacuum columns and print the OCTAL 536 boot header!", textZH: "再点一次磁带盘穿过真空柱启动读取，打印八进制 536 引导字头！", spotView: "tapedrive", spotX: 0.42, spotY: 0.42)
            }
            if !flags.contains("r49_switches_done") {
                return HintResult(textEN: "Zoom into the toggle-switch console and convert Octal 536 to three [4 2 1] binary triads: 5=101, 3=011, 6=110 → 101 011 110!", textZH: "点拨动开关主控台放大，将八进制 536 逐位转为 [4 2 1] 三位二进制：5=101、3=011、6=110 → 101 011 110！", spotView: "room", spotX: 0.71, spotY: 0.66)
            }
            if !flags.contains("r49_badge_taken") {
                return HintResult(textEN: "Collect the System Operator Punch Badge ejected from the cleared console slot.", textZH: "拾取主控台弹出的「系统操作员穿孔磁卡」。", spotView: "console", spotX: 0.76, spotY: 0.78)
            }
            if !flags.contains("r49_door_card_in") {
                return HintResult(textEN: "Zoom into the right cleanroom exit door, pick System Operator Punch Badge, and insert it into the brass card slot.", textZH: "点右侧防尘钢门放大，选中「系统操作员穿孔磁卡」插进黄铜读卡槽。", spotView: "room", spotX: 0.90, spotY: 0.52)
            }
            return HintResult(textEN: "Tap the inserted Operator Punch Badge again to release the magnetic bolt and exit System/68!", textZH: "再点一下穿孔磁卡解除电磁锁栓，走出 1968 大型机磁带室！", spotView: "door", spotX: 0.38, spotY: 0.56)

        case .room50:
            if !flags.contains("r50_wheel_taken") {
                return HintResult(textEN: "Zoom into the left North Atlantic isobar map to inspect the four pressure-gradient sectors and collect the Cast-Iron Valve Handwheel.", textZH: "点左侧等压线天气图放大，检视四扇区气压梯度并拾取「铸铁气阀手轮」。", spotView: "room", spotX: 0.11, spotY: 0.48)
            }
            if !flags.contains("r50_gasket_taken") {
                return HintResult(textEN: "Zoom into the balloon counterweight gantry to read the ideal-gas buoyancy plaque and collect the Copper Seal Gasket.", textZH: "点探空气球配重架放大，阅读理想气体浮力铭牌并拾取「紫铜密封垫圈」。", spotView: "room", spotX: 0.31, spotY: 0.52)
            }
            if !flags.contains("r50_valve_sealed") {
                return HintResult(textEN: "Tap 🔍 on Cast-Iron Valve Handwheel in toolbox, pick Copper Seal Gasket, and assemble the Sealed Regulator Valve!", textZH: "点道具栏「铸铁气阀手轮」的 🔍，再选中「紫铜密封垫圈」组合成「密封调压阀轮」！", spotView: nil, spotX: 0.5, spotY: 0.5)
            }
            if !flags.contains("r50_valve_seated") {
                return HintResult(textEN: "Zoom into the center helium regulator manifold, pick Sealed Regulator Valve, and seat it onto the stem.", textZH: "点中央高压氦气汇流阀放大，选中「密封调压阀轮」装上阀杆。", spotView: "room", spotX: 0.51, spotY: 0.66)
            }
            if !flags.contains("r50_balloon_inflated") {
                return HintResult(textEN: "Gross lift = 750 + 2250 = 3000 g → n = 3000 / 25 = 120 mol He → P = (120 × 2500) / 60 = 5000 kPa! Dial 5000 kPa & commit!", textZH: "总浮力 750+2250=3000 g → n=3000/25=120 mol → P=(120×2500)/60=5000 kPa！拨准 5000 kPa 并充气！", spotView: "manifold", spotX: 0.50, spotY: 0.52)
            }
            if !flags.contains("r50_barometer_open") {
                return HintResult(textEN: "Sector gradients (hPa/100 km): S1=4, S2=10, S3=8, S4=5 → steepest-to-calmest 2-3-4-1; Eye 988 + (4+10+8+5) = 1015 hPa on the Fortin barometer!", textZH: "四扇区梯度（hPa/100km）：S1=4、S2=10、S3=8、S4=5 → 由陡至缓 2-3-4-1；气压 988+27 = 1015 hPa！", spotView: "room", spotX: 0.70, spotY: 0.54)
            }
            if !flags.contains("r50_key_taken") {
                return HintResult(textEN: "Collect the Cavern Bulkhead Key released by the mercury Fortin barometer cistern catch.", textZH: "拾取福廷气压计水银槽弹出的「洞库防爆门钥匙」。", spotView: "barometer", spotX: 0.76, spotY: 0.78)
            }
            if !flags.contains("r50_door_key_in") {
                return HintResult(textEN: "Zoom into the right cavern bulkhead door, pick Cavern Bulkhead Key, and insert it into the brass escutcheon.", textZH: "点右侧防爆钢门放大，选中「洞库防爆门钥匙」插入锁孔。", spotView: "room", spotX: 0.89, spotY: 0.52)
            }
            return HintResult(textEN: "Tap the inserted Bulkhead Key to turn & escape the Subterranean Radiosonde Vault!", textZH: "再点一下防爆门钥匙转动开门逃出地下气象实验室！", spotView: "door", spotX: 0.41, spotY: 0.60)

        case .room51:
            if !flags.contains("r51_film_taken") {
                return HintResult(textEN: "Zoom into the left ambassador's walnut desk to read the filtering dispatch memo and collect the Diplomatic Microfiche Film.", textZH: "点左侧胡桃木大使书桌放大，阅读筛选备忘录并拾取「外交缩微平片」。", spotView: "room", spotX: 0.12, spotY: 0.68)
            }
            if !flags.contains("r51_carrier_taken") {
                return HintResult(textEN: "Zoom into the carved marble hearth and pick up the Microfiche Glass Carrier resting on the mantel.", textZH: "点雕花大理石壁炉放大，拾取壁炉台上的「缩微玻璃载片夹」。", spotView: "room", spotX: 0.69, spotY: 0.52)
            }
            if !flags.contains("r51_fiche_framed") {
                return HintResult(textEN: "Tap 🔍 on Microfiche Glass Carrier in toolbox, pick Diplomatic Microfiche Film, and sandwich the Framed Microfiche Carrier!", textZH: "点道具栏「缩微玻璃载片夹」的 🔍，再选中「外交缩微平片」装帧成「装帧缩微载片」！", spotView: nil, spotX: 0.5, spotY: 0.5)
            }
            if !flags.contains("r51_viewer_loaded") && !flags.contains("r51_viewer_lit") {
                return HintResult(textEN: "Zoom into the desktop microfiche reader, pick Framed Microfiche Carrier, and slide it onto the glass platen.", textZH: "点桌面缩微阅读器放大，选中「装帧缩微载片」滑入光学托盘。", spotView: "room", spotX: 0.50, spotY: 0.64)
            }
            if !flags.contains("r51_viewer_lit") {
                return HintResult(textEN: "Tap the loaded microfiche reader again to ignite the amber halogen lamp and project the 6 diplomatic cables!", textZH: "再点一下阅读器点亮琥珀卤素灯，投影 6 份外交电报！", spotView: "viewer", spotX: 0.50, spotY: 0.54)
            }
            if !flags.contains("r51_cables_filtered") {
                return HintResult(textEN: "Inside the lit microfiche viewer, select ONLY the 4 TOP SECRET · VIENNA cables (skip CONFIDENTIAL Apr 03 and BERN Aug 19)!", textZH: "在阅读器中仅勾选同时满足 TOP SECRET 与 VIENNA 的 4 份电报（排除 CONFIDENTIAL 与 BERN）！", spotView: "viewer", spotX: 0.50, spotY: 0.50)
            }
            if !flags.contains("r51_hearth_open") {
                return HintResult(textEN: "Open Treatise on Vienna Protocol on the bookshelf: Mar(14-2-3)='seven', Jun(27-1-5)='four', Sep(42-3-2)='nine', Dec(68-2-4)='two' → enter 7492 on the marble hearth!", textZH: "查阅书架《维也纳礼宾书》：3月(14-2-3)=seven、6月(27-1-5)=four、9月(42-3-2)=nine、12月(68-2-4)=two → 壁炉密码 7492！", spotView: "room", spotX: 0.69, spotY: 0.52)
            }
            if !flags.contains("r51_crank_taken") {
                return HintResult(textEN: "Collect the Iron Flue Ratchet Crank from inside the unlocked marble hearth cubby.", textZH: "拾取打开的壁炉暗格里的「烟道棘轮摇柄」。", spotView: "hearth", spotX: 0.52, spotY: 0.66)
            }
            if !flags.contains("r51_chute_crank_in") {
                return HintResult(textEN: "Zoom into the right cast-iron fireplace chute, pick Iron Flue Ratchet Crank, and seat it onto the square gear arbor.", textZH: "点右侧铸铁逃生暗道放大，选中「烟道棘轮摇柄」套上方孔齿轮轴。", spotView: "room", spotX: 0.89, spotY: 0.56)
            }
            return HintResult(textEN: "Tap the seated Flue Ratchet Crank to rotate 180° and pivot the cast-iron fireback open!", textZH: "再点一下烟道棘轮摇柄旋转 180° 推开铸铁防火背板逃脱！", spotView: "chute", spotX: 0.52, spotY: 0.58)

        case .room52:
            if !flags.contains("r52_keya_taken") {
                return HintResult(textEN: "Zoom into the left PPI CRT radar scope to inspect sweeps T=00/T=01 and collect Commander Key A.", textZH: "点左侧绿磷光 PPI 雷达屏放大，记录 T=00/T=01 扫描点并拾取「指挥官A号启动钥匙」。", spotView: "room", spotX: 0.11, spotY: 0.56)
            }
            if !flags.contains("r52_rod_taken") {
                return HintResult(textEN: "Zoom into the polar plotting table to collect the Telescoping Linkage Rod.", textZH: "点极坐标标绘台放大，拾取「伸缩机械同步连杆」。", spotView: "room", spotX: 0.31, spotY: 0.68)
            }
            if !flags.contains("r52_locker_open") {
                return HintResult(textEN: "Constant velocity v = (+20√3, −60) from P₀(0,80) → P₁(20√3,20) → P₂(40√3,−40): Range = 80 km, Azimuth = 120° → enter 120080 on the locker!", textZH: "匀速位移：P₀(0,80)→P₁(20√3,20)→P₂(40√3,−40)，距离 80 km、方位 120° → 储物柜输入 120080！", spotView: "room", spotX: 0.50, spotY: 0.52)
            }
            if !flags.contains("r52_keyb_taken") {
                return HintResult(textEN: "Collect Deputy Officer Key B revealed inside the unlocked security locker.", textZH: "拾取打开的副官储物柜里的「副官B号启动钥匙」。", spotView: "locker", spotX: 0.50, spotY: 0.62)
            }
            if !flags.contains("r52_keyb_linked") {
                return HintResult(textEN: "Tap 🔍 on Deputy Officer Key B in toolbox, pick Telescoping Linkage Rod, and assemble Linkage-Armed Key B!", textZH: "点道具栏「副官B号启动钥匙」的 🔍，再选中「伸缩机械同步连杆」组合成「连杆联动B号钥匙」！", spotView: nil, spotX: 0.5, spotY: 0.5)
            }
            if !flags.contains("r52_keya_in") || !flags.contains("r52_keyb_in") {
                return HintResult(textEN: "Zoom into the dual-operator launch console and insert BOTH Commander Key A and Linkage-Armed Key B.", textZH: "点双人安全钥匙控制台放大，依次插入「指挥官A号启动钥匙」与「连杆联动B号钥匙」。", spotView: "room", spotX: 0.69, spotY: 0.66)
            }
            if !flags.contains("r52_override_on") {
                return HintResult(textEN: "Velocity (+20√3 East, −60 North) = 30° E of South → Heading 150°; dot(P₁, v)=0 → CPA = 40 km! Dial 150° / 40 km and engage sync keys!", textZH: "速度（东+20√3、北−60）为南偏东 30° → 真航向 150°；P₁ 与速度正交 → 最近接近距 40 km！拨准后同步拧转！", spotView: "console", spotX: 0.50, spotY: 0.52)
            }
            if !flags.contains("r52_wheel_spun") {
                return HintResult(textEN: "Blast pin retracted! Zoom into the right steel blast door and spin the spoked handwheel three turns.", textZH: "气动锁销已缩回！点右侧防爆钢门放大，先逆时针转动钢制手轮。", spotView: "room", spotX: 0.89, spotY: 0.52)
            }
            return HintResult(textEN: "Handwheel spun clear! Tap the ribbed steel blast door again to haul it open and exit NORAD Sector 4!", textZH: "门爪已全开！再点一下拉起防爆钢门走出冷战雷达地堡！", spotView: "door", spotX: 0.50, spotY: 0.52)

        case .room53:
            if !flags.contains("r53_fuse_taken") || !flags.contains("r53_busbar_taken") {
                return HintResult(textEN: "Zoom into the left shielding plate rack to read the Geiger CPM log and collect BOTH Ceramic Coil Fuse and Copper Terminal Busbar.", textZH: "点左侧屏蔽板架放大，查阅盖革计数日志并拾取「陶瓷高压线圈保险丝」与「紫铜励磁汇流排」。", spotView: "room", spotX: 0.12, spotY: 0.56)
            }
            if !flags.contains("r53_bridge_built") {
                return HintResult(textEN: "Tap 🔍 on Ceramic Coil Fuse in toolbox, pick Copper Terminal Busbar, and assemble the Fused Helmholtz Power Bridge!", textZH: "点道具栏「陶瓷高压线圈保险丝」的 🔍，再选中「紫铜励磁汇流排」组装成「亥姆霍兹励磁桥」！", spotView: nil, spotX: 0.5, spotY: 0.5)
            }
            if !flags.contains("r53_bridge_in") && !flags.contains("r53_chamber_lit") {
                return HintResult(textEN: "Zoom into the Wilson cloud chamber, pick Fused Helmholtz Power Bridge, and clamp it onto the coil binding posts.", textZH: "点中央威尔逊云室放大，选中「亥姆霍兹励磁桥」卡紧到线圈接线柱。", spotView: "room", spotX: 0.51, spotY: 0.56)
            }
            if !flags.contains("r53_chamber_lit") {
                return HintResult(textEN: "Tap the clamped Helmholtz Power Bridge again to throw the knife switch and illuminate all four particle vapor tracks!", textZH: "再点一下励磁桥合上刀闸，点亮磁场与蓝白弧光显示四条粒子径迹！", spotView: "chamber", spotX: 0.45, spotY: 0.52)
            }
            if !flags.contains("r53_tracks_classified") {
                return HintResult(textEN: "Inward B deflects + Left and − Right; r ∝ m/|q|: #9 (r=8 Left)=Alpha, #4 (r=4 Left)=Proton, #7 (r=2 Right)=Beta⁻, #2 (V-fork)=Gamma!", textZH: "向内磁场使正电荷左偏、负电荷右偏且 r ∝ m/|q|：#9=α、#4=质子、#7=β⁻、#2=γ！", spotView: "chamber", spotX: 0.50, spotY: 0.50)
            }
            if !flags.contains("r53_safe_open") {
                return HintResult(textEN: "Order by stopping shield Paper → Al → Cu → Pb: Alpha(#9) → Proton(#4) → Beta⁻(#7) → Gamma(#2) → enter 9472 on the lead isotope safe!", textZH: "按阻挡屏蔽由弱到强（纸→铝→铜→铅）：α(#9)→质子(#4)→β⁻(#7)→γ(#2) → 铅衬保险柜输入 9472！", spotView: "room", spotX: 0.71, spotY: 0.58)
            }
            if !flags.contains("r53_key_taken") {
                return HintResult(textEN: "Collect the Shielded Lab Master Key inside the unlocked lead-lined isotope safe.", textZH: "拾取打开的铅衬保险柜里的「核物理实验室总钥匙」。", spotView: "safe", spotX: 0.50, spotY: 0.64)
            }
            if !flags.contains("r53_door_key_in") {
                return HintResult(textEN: "Zoom into the right steel laboratory door, pick Shielded Lab Master Key, and insert it into the cylinder.", textZH: "点右侧核物理实验室钢门放大，选中「核物理实验室总钥匙」插进锁芯。", spotView: "room", spotX: 0.89, spotY: 0.52)
            }
            return HintResult(textEN: "Tap the inserted Lab Master Key to draw the lead-clad bolt and escape the Wilson Cloud Chamber!", textZH: "再点一下实验室总钥匙转动撤栓，走出复古粒子云室实验室！", spotView: "door", spotX: 0.39, spotY: 0.60)

        case .room54:
            if !flags.contains("r54_battery_taken") {
                return HintResult(textEN: "Zoom into the left cryo bench to read the Kelvin & Latin-square protocols and collect the 24V Cryo Lithium Battery.", textZH: "点左侧标本台放大，阅读开尔文与拉丁方阵规程并拾取「24V耐寒锂电池组」。", spotView: "room", spotX: 0.11, spotY: 0.68)
            }
            if !flags.contains("r54_thermo_open") {
                return HintResult(textEN: "Zoom into the cryo-thermostat (K = °C + 273): Seed −18°C = 255 K, Buffer −3°C = 270 K, De-Icer +39°C = 312 K → dial 255 / 270 / 312 K!", textZH: "点低温温控仪放大（K = °C + 273）：种子 −18°C=255 K、缓冲 −3°C=270 K、除霜 +39°C=312 K！", spotView: "room", spotX: 0.30, spotY: 0.50)
            }
            if !flags.contains("r54_cartridge_taken") {
                return HintResult(textEN: "Collect the Thermal De-Icer Cartridge revealed inside the unlocked thermostat compartment.", textZH: "拾取打开的温控仪暗仓里的「电热除霜芯」。", spotView: "thermo", spotX: 0.50, spotY: 0.72)
            }
            if !flags.contains("r54_deicer_built") {
                return HintResult(textEN: "Tap 🔍 on Thermal De-Icer Cartridge in toolbox, pick 24V Cryo Lithium Battery, and assemble the Powered Thermal De-Icer!", textZH: "点道具栏「电热除霜芯」的 🔍，再选中「24V耐寒锂电池组」拼装成「通电除霜装置」！", spotView: nil, spotX: 0.5, spotY: 0.5)
            }
            if !flags.contains("r54_heater_plugged") && !flags.contains("r54_door_thawed") {
                return HintResult(textEN: "Zoom into the wall de-icer junction box, pick Powered Thermal De-Icer, and clamp it into the bus socket.", textZH: "点墙壁除霜接线箱放大，选中「通电除霜装置」卡入接线接口。", spotView: "room", spotX: 0.70, spotY: 0.58)
            }
            if !flags.contains("r54_door_thawed") {
                return HintResult(textEN: "Tap the plugged Thermal De-Icer again to flip the amber toggle and melt permafrost rime off the blast hatch!", textZH: "再点一下除霜装置扳起琥珀加热开关，融化防爆舱门上的永冻厚霜！", spotView: "heater", spotX: 0.50, spotY: 0.54)
            }
            if !flags.contains("r54_grid_open") {
                return HintResult(textEN: "Zoom into the 4×4 seed drawer array and solve the unique 2×2 quadrant Latin square (1=W,2=R,3=B,4=O): WBRO / ROWB / BWOR / ORBW!", textZH: "点 4×4 种子抽屉阵放大，补全唯一 2×2 子象限拉丁方阵：WBRO / ROWB / BWOR / ORBW！", spotView: "room", spotX: 0.50, spotY: 0.54)
            }
            if !flags.contains("r54_keycard_taken") {
                return HintResult(textEN: "Collect the Cryo-Override Keycard released by the solved 4×4 Svalbard seed bay.", textZH: "拾取 4×4 种子抽屉阵弹出的「低温库门禁卡」。", spotView: "grid", spotX: 0.78, spotY: 0.80)
            }
            if !flags.contains("r54_door_card_in") {
                return HintResult(textEN: "Zoom into the right thawed cryo blast hatch, pick Cryo-Override Keycard, and insert it into the steel reader.", textZH: "点右侧解冻后的防爆舱门放大，选中「低温库门禁卡」插进读卡槽。", spotView: "room", spotX: 0.89, spotY: 0.52)
            }
            return HintResult(textEN: "Tap the inserted Cryo Keycard again to vent the pneumatic seal and step out under Svalbard's sky!", textZH: "再点一下门禁卡释放气动密封，推开北极冻土低温库舱门！", spotView: "door", spotX: 0.36, spotY: 0.55)

        case .room55:
            if !flags.contains("r55_pad_taken") {
                return HintResult(textEN: "Zoom into the left mahogany detective desk to collect the Indented Legal Notepad.", textZH: "点左侧红木侦探书桌放大，拾取「压痕黄色便签纸」。", spotView: "room", spotX: 0.11, spotY: 0.68)
            }
            if !flags.contains("r55_pencil_taken") {
                return HintResult(textEN: "Zoom into the cork evidence board to inspect the Pier 4 heist exhibits and collect the 4B Drafting Charcoal Pencil.", textZH: "点中央软木案情板放大，查看四号码头铁证并拾取「4B软炭绘图铅笔」。", spotView: "room", spotX: 0.51, spotY: 0.48)
            }
            if !flags.contains("r55_memo_rubbed") {
                return HintResult(textEN: "Tap 🔍 on Indented Legal Notepad in toolbox, pick 4B Charcoal Pencil, and rub sideways to lift the 45° blind instruction!", textZH: "点道具栏「压痕黄色便签纸」的 🔍，再选中「4B软炭绘图铅笔」侧涂显影 45° 百叶窗线索！", spotView: nil, spotX: 0.5, spotY: 0.5)
            }
            if !flags.contains("r55_cord_unhooked") {
                return HintResult(textEN: "Zoom into the metal venetian blinds and unhook the brass blind cord from its wall cleat first.", textZH: "点金属百叶窗放大，先从墙上羊角栓解下黄铜拉绳。", spotView: "room", spotX: 0.31, spotY: 0.44)
            }
            if !flags.contains("r55_blinds_aligned") {
                return HintResult(textEN: "Tilt the freed venetian blind slats strictly to 45° so amber neon stripes align across the opposite corkboard!", textZH: "将百叶窗叶片精确拨至 45°，让琥珀霓虹光条精准照亮软木案情板！", spotView: "blinds", spotX: 0.50, spotY: 0.50)
            }
            if !flags.contains("r55_drawer_open") {
                return HintResult(textEN: "Read the 4 unpinned amber-lit corkboard digits top-to-bottom (skip red-pinned 4 & 9) → enter 8316 on the oak filing cabinet!", textZH: "由上至下读出琥珀光带内无红钉的四位数字（跳过红钉 4 和 9）→ 橡木档案柜输入 8316！", spotView: "room", spotX: 0.70, spotY: 0.58)
            }
            if !flags.contains("r55_strongbox_open") {
                return HintResult(textEN: "Hugo (#9) is refuted chronologically by Exhibit #7 (Drawbridge raised 9:50), #5 (Dock 4 call 10:02), and #3 (Rain began 10:10) → enter 7539!", textZH: "雨果(#9)被三份铁证按时间先后驳倒：#7(9:50吊桥升起)、#5(10:02码头来电)、#3(10:10才下雨) → 铁箱输入 7539！", spotView: "cabinet", spotX: 0.70, spotY: 0.50)
            }
            if !flags.contains("r55_key_taken") {
                return HintResult(textEN: "Collect the Corridor Office Key from the unlocked inner strongbox.", textZH: "拾取打开的内藏密码铁箱里的「事务所走廊钥匙」。", spotView: "cabinet", spotX: 0.68, spotY: 0.68)
            }
            if !flags.contains("r55_door_key_in") {
                return HintResult(textEN: "Zoom into the right frosted-glass corridor door, pick Corridor Office Key, and insert it into the night-latch.", textZH: "点右侧磨砂玻璃门放大，选中「事务所走廊钥匙」插进夜锁孔。", spotView: "room", spotX: 0.89, spotY: 0.52)
            }
            return HintResult(textEN: "Tap the inserted Corridor Office Key to turn the night-latch and step out into rainy 1947 LA!", textZH: "再点一下走廊钥匙拧开夜锁，走出黑色电影侦探事务所！", spotView: "door", spotX: 0.38, spotY: 0.60)

        case .room56:
            if !flags.contains("r56_cable_taken") {
                return HintResult(textEN: "Zoom into the left 2-inch master tape deck to read the Chief Engineer sheet and collect the Shielded Audio Cable.", textZH: "点左侧两英寸母带机放大，阅读总录音师分轨单并拾取「屏蔽音频线」。", spotView: "room", spotX: 0.11, spotY: 0.54)
            }
            if !flags.contains("r56_carriers_found") {
                return HintResult(textEN: "Zoom into the 8-channel walnut mixing desk and solo ONLY the 4 CARRIER channels: Ch 2 (+3), Ch 4 (+6), Ch 6 (+5), Ch 7 (+4) → 2467 & +18 dB!", textZH: "点八通道调音台放大，仅独奏 4 条 CARRIER 载波轨：2(+3)、4(+6)、6(+5)、7(+4) → 2467 且增益和 +18 dB！", spotView: "room", spotX: 0.32, spotY: 0.66)
            }
            if !flags.contains("r56_rack_open") {
                return HintResult(textEN: "Zoom into the locked outboard compressor rack and enter ascending CARRIER channels 2467!", textZH: "点外置压限器机架放大，输入升序载波通道号 2467！", spotView: "room", spotX: 0.52, spotY: 0.56)
            }
            if !flags.contains("r56_plug_taken") {
                return HintResult(textEN: "Collect the Brass 1/4-Inch TRS Plug and inspect the Signal-Flow Diagram inside the unlocked rack.", textZH: "拾取外置机架里的「黄铜6.35mm音频插头」，并阅读信号流约束图。", spotView: "rack", spotX: 0.64, spotY: 0.68)
            }
            if !flags.contains("r56_cable_soldered") {
                return HintResult(textEN: "Tap 🔍 on Shielded Audio Cable in toolbox, pick Brass 1/4-Inch TRS Plug, and crimp the Soldered TRS Patch Cable!", textZH: "点道具栏「屏蔽音频线」的 🔍，再选中「黄铜6.35mm音频插头」压接成「修复6.35mm跳线」！", spotView: nil, spotX: 0.5, spotY: 0.5)
            }
            if !flags.contains("r56_cable_wired") {
                return HintResult(textEN: "Zoom into the TT patch-bay matrix, pick Soldered TRS Patch Cable, and plug it in to complete the 4-cable chain.", textZH: "点 6.35mm 跳线矩阵板放大，选中「修复6.35mm跳线」接入矩阵板。", spotView: "room", spotX: 0.70, spotY: 0.54)
            }
            if !flags.contains("r56_relay_tripped") {
                return HintResult(textEN: "Patch TAPE → PREAMP → EQ → COMP → LOCK (bypass REVERB/BUS), set compressor threshold to +18 dB (3+6+5+4), and trigger the relay!", textZH: "串联 PREAMP → EQ → COMP（旁路 REVERB/BUS），压限阈值拨准 +18 dB（3+6+5+4）并触发继电器！", spotView: "patch", spotX: 0.36, spotY: 0.48)
            }
            if !flags.contains("r56_key_taken") {
                return HintResult(textEN: "Collect the Acoustic Airlock Key popped from the tripped patch-bay tray.", textZH: "拾取跳线板暗槽弹出的「隔音气密门钥匙」。", spotView: "patch", spotX: 0.76, spotY: 0.80)
            }
            if !flags.contains("r56_door_key_in") {
                return HintResult(textEN: "Zoom into the right heavy acoustic airlock door, pick Acoustic Airlock Key, and insert it into the deadbolt.", textZH: "点右侧重型隔音气密门放大，选中「隔音气密门钥匙」插入死栓。", spotView: "room", spotX: 0.89, spotY: 0.52)
            }
            return HintResult(textEN: "Tap the inserted Acoustic Airlock Key to drop the compression lever and step out of Studio B!", textZH: "再点一下隔音气密门钥匙转动开门走出 B 号录音棚控制室！", spotView: "door", spotX: 0.40, spotY: 0.58)

        case .room57:
            if !flags.contains("r57_tip_taken") {
                return HintResult(textEN: "Zoom into the left oak pattern-cutting table to collect the Ivory Clasp Hook Blade.", textZH: "点左侧橡木裁剪台放大，拾取「象牙暗扣钩头」。", spotView: "room", spotX: 0.12, spotY: 0.68)
            }
            if !flags.contains("r57_patterns_aligned") {
                return HintResult(textEN: "On the cutting table, align all 4 tailoring balance notches (Single/Double/Triple/Diamond) to reconstruct Bust 37, Waist 26, Sleeve 24, Shoulder 15 inches!", textZH: "在裁剪台对齐全部 4 组对位剪口（单/双/三/菱形），拼出胸围 37、腰围 26、袖长 24、肩宽 15 英寸！", spotView: "table", spotX: 0.35, spotY: 0.42)
            }
            if !flags.contains("r57_cabinet_open") {
                return HintResult(textEN: "Zoom into the gilded Parisian sewing cabinet and enter [Bust in][Waist in] = 3726!", textZH: "点鎏金裁缝柜放大，输入 [胸围英寸][腰围英寸] = 3726！", spotView: "room", spotX: 0.49, spotY: 0.56)
            }
            if !flags.contains("r57_handle_taken") {
                return HintResult(textEN: "Collect the Turned Ebony Ferrule Handle revealed inside the unlocked sewing cabinet.", textZH: "拾取打开的鎏金裁缝柜里的「黑檀木旋纹握柄」。", spotView: "cabinet", spotX: 0.50, spotY: 0.66)
            }
            if !flags.contains("r57_hook_built") {
                return HintResult(textEN: "Tap 🔍 on Ivory Clasp Hook Blade in toolbox, pick Turned Ebony Handle, and assemble the Couture Bust Clasp Tool!", textZH: "点道具栏「象牙暗扣钩头」的 🔍，再选中「黑檀木旋纹握柄」装配成「高定胸衣暗扣起子」！", spotView: nil, spotX: 0.5, spotY: 0.5)
            }
            if !flags.contains("r57_dials_aligned") {
                return HintResult(textEN: "Check the gilded mirror spec card (1 in = 2.54 cm) and dial the mannequin's 4 metric wheels: 37→94, 26→66, 24→61, 15→38 cm!", textZH: "查看鎏金试衣镜换算卡（1 英寸 = 2.54 厘米），在人台拨准 4 组厘米刻度轮：94 · 66 · 61 · 38 cm！", spotView: "room", spotX: 0.69, spotY: 0.54)
            }
            if !flags.contains("r57_hook_in") && !flags.contains("r57_mannequin_open") {
                return HintResult(textEN: "Pick Couture Bust Clasp Tool from your toolbox and slip it beneath the unlatched velvet bodice seam on the mannequin.", textZH: "选中工具箱里的「高定胸衣暗扣起子」，挑入人台丝绒胸衣暗缝。", spotView: "mannequin", spotX: 0.50, spotY: 0.48)
            }
            if !flags.contains("r57_mannequin_open") {
                return HintResult(textEN: "Tap the inserted Bust Clasp Tool again to lever open the split mahogany couture bust!", textZH: "再点一下暗扣起子撬开红木人台暗舱！", spotView: "mannequin", spotX: 0.50, spotY: 0.48)
            }
            if !flags.contains("r57_key_taken") {
                return HintResult(textEN: "Collect the Gilded Atelier Salon Key resting on crimson velvet inside the split mannequin.", textZH: "拾取打开的人台暗舱红绒垫上的「鎏金工坊沙龙钥匙」。", spotView: "mannequin", spotX: 0.50, spotY: 0.52)
            }
            if !flags.contains("r57_door_key_in") {
                return HintResult(textEN: "Zoom into the right paneled French salon door, pick Gilded Atelier Salon Key, and insert it into the bronze keyhole.", textZH: "点右侧法式雕花沙龙门放大，选中「鎏金工坊沙龙钥匙」插入青铜锁孔。", spotView: "room", spotX: 0.89, spotY: 0.52)
            }
            return HintResult(textEN: "Tap the inserted Salon Key to unbolt the French doors and step out onto Rue Saint-Honoré!", textZH: "再点一下工坊沙龙钥匙转动开门，步入巴黎圣奥诺雷街！", spotView: "door", spotX: 0.42, spotY: 0.58)

        case .room58:
            if !flags.contains("r58_lever_taken") {
                return HintResult(textEN: "Zoom into the left butcher-block prep island to study the 6-cover Truffle Jus recipe and collect the Cast-Brass Freezer Lever.", textZH: "点左侧实木砧板料理岛放大，查阅六人份酱汁配方并拾取「铸铜冷库门把手杆」。", spotView: "room", spotX: 0.12, spotY: 0.68)
            }
            if !flags.contains("r58_pantry_open") {
                return HintResult(textEN: "Scale 6-cover sauce base (240+150+90+18 = 498) by 25/6 → 1000+625+375+75 = 2075! Enter 2075 on the dry-store pantry safe!", textZH: "将六人份四料（240+150+90+18 = 498）乘以 25/6 → 1000+625+375+75 = 2075！在干货密码柜输入 2075！", spotView: "room", spotX: 0.51, spotY: 0.54)
            }
            if !flags.contains("r58_cord_taken") {
                return HintResult(textEN: "Collect the Waterproof Heater Power Cord revealed inside the unlocked dry-store pantry safe.", textZH: "拾取打开的干货密码柜里的「防水恒温棒电源线」。", spotView: "pantry", spotX: 0.50, spotY: 0.66)
            }
            if !flags.contains("r58_cord_in") {
                return HintResult(textEN: "Zoom into the stainless sous-vide water bath, pick Waterproof Heater Power Cord, and plug it into the circulator head.", textZH: "点不锈钢低温慢煮水浴槽放大，选中「防水恒温棒电源线」插上恒温棒。", spotView: "room", spotX: 0.70, spotY: 0.64)
            }
            if !flags.contains("r58_wax_melted") {
                return HintResult(textEN: "Convert C = (F − 32) × 5/9: Duck 131°F = 55°C, Egg 149°F = 65°C, Carrots 185°F = 85°C → program 55 / 65 / 85 °C!", textZH: "按 C = (F − 32) × 5/9 换算：鸭胸 131°F=55°C、蛋黄 149°F=65°C、胡萝卜 185°F=85°C → 设定 55 / 65 / 85 °C！", spotView: "sousvide", spotX: 0.36, spotY: 0.50)
            }
            if !flags.contains("r58_pin_taken") {
                return HintResult(textEN: "Collect the Brass Latch Clevis Pin freed from the melted beeswax capsule in the steaming sous-vide bath.", textZH: "从冒热气的低温慢煮槽里拾取融化蜂蜡释出的「黄铜门闩固定销」。", spotView: "sousvide", spotX: 0.76, spotY: 0.74)
            }
            if !flags.contains("r58_latch_built") {
                return HintResult(textEN: "Tap 🔍 on Cast-Brass Freezer Lever in toolbox, pick Brass Latch Clevis Pin, and assemble the Complete Brass Freezer Handle!", textZH: "点道具栏「铸铜冷库门把手杆」的 🔍，再选中「黄铜门闩固定销」拼装成「完整黄铜冷库门把手」！", spotView: nil, spotX: 0.5, spotY: 0.5)
            }
            if !flags.contains("r58_door_latch_in") {
                return HintResult(textEN: "Zoom into the right walk-in brass cold-room door, pick Complete Brass Freezer Handle, and bolt it onto the cam spindle.", textZH: "点右侧黄铜步入式冷库门放大，选中「完整黄铜冷库门把手」装上凸轮主轴。", spotView: "room", spotX: 0.89, spotY: 0.52)
            }
            return HintResult(textEN: "Tap the bolted Brass Freezer Handle to pull down the weighted lever, crack the seal, and exit La Brigade Kitchen!", textZH: "再点一下黄铜冷库门把手用力下拉破开胶条，走出米其林红铜主厨厨房！", spotView: "door", spotX: 0.38, spotY: 0.54)

        default:
            return nil
        }
    }

    // MARK: - Wave 6 Integration Checklist Convenience Aliases (Wave6_Integration.md §8)
    func activeWave6Scene() -> String? { currentPhotoNameW6 }
    func wave6Hotspots() -> [HitZone]? { currentHitZonesW6 }
    func wave6Props() -> [ScenePropOverlay] { currentScenePropsW6 }
    func wave6Hint() -> HintResult? { nextHintW6() }
}
