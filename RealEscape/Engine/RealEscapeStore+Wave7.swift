import SwiftUI

// MARK: - Wave 7 (Rooms 59–68 · Act 7 Luxury Hospitality, Culinary & Artisanal Suites + Act 8 Extreme Expeditions & Subterranean) Photorealistic Escape Engine
extension RealEscapeStore {

    // MARK: - Wave 7 Transient State Reset (14 @Published Properties · Wave7_Integration.md §3)
    func resetWave7State() {
        r59Pitch = [30, 25, 20, 15]
        r59Punt = [12, 12, 12, 12]
        r61KeySlots = [101, 101, 101, 101]
        r62KumikoPos = [[2, 0], [1, 2], [0, 2], [1, 4], [4, 3], [3, 2]]
        r63CalLeap = 0
        r63CalMonth = 2
        r63CalDay = 28
        r63CalWeekday = 3
        r64MirrorAngle = 90
        r65Coils = [false, false, false, false, false]
        r66Bays = [false, false, false, false, false]
        r67PrismAngles = [20, 25, 32]
        r67MethanePct = [15, 15, 15]
        r68FumaroleOrder = []
    }

    // MARK: - Wave 7 Room Intro Narration (Rooms 59–68)
    func wave7IntroNarration() {
        switch currentRoom {
        case .room59:
            say("Les Crayères Champagne Vault — calculate the leap-year disgorgement date on the chalk wall, align all four oak pupitre riddling rows, assemble the ceremonial sabre, and shear the reserve Magnum.", "香槟白垩岩地窖——推算跨越闰年的除渣日期打开橡木珍藏匣、校准四排橡木转瓶架角度与瓶底钟点，组装香槟军刀开瓶取出铁门钥匙。")
        case .room60:
            say("Salon Privé Monte Carlo — sum opposite European single-zero roulette sectors, assemble the mahogany croupier rake to unveil the Hold'em board, and rank the four VIP hands to unlock the gilded doors.", "蒙特卡洛高额沙龙——计算欧式单零轮盘对径扇区之和、拼装红木荷官长柄耙掀开扑克幕布，并精确排序四位贵宾的最佳五张牌。")
        case .room61:
            say("The Grand Concierge Desk — route four VIP keys onto the 6×9 pigeonhole rack by dual-modulus math, sweep the July check-in/out occupancy intervals, and crank open the oak service dumbwaiter.", "大酒店首席礼宾台——按双模数公式将四把贵宾钥匙挂上 6×9 钥匙架、扫描七月入住退房重叠区间解锁传菜梯，并摇开橡木升降井。")
        case .room62:
            say("The Hinoki Kaiseki Kitchen — deduce the seasonal Shun vessel order from the tokonoma scroll, interlock the cedar joinery key, solve the 5×5 kumiko sliding box, and part the indigo noren.", "京都桧木怀石料理厨房——依床之间挂轴推理四季怀石器皿顺序、榫卯组合桧木钥匙解开 5×5 组子机关盒，再拨开靛蓝暖帘推开桧木拉门。")
        case .room63:
            say("Atelier d'Horlogerie Genève — calibrate the perpetual calendar 500 days past February 28, 2024, lift the master watchmaker's latent thumbprint, and audit every functional ruby jewel in Calibre 63.", "日内瓦高级制表金库——将万年历精准校准至 2024 年 2 月 28 日后第 500 天、用石墨粉拓印表镜指纹，并在显微镜下清点 63 号陀飞轮功能红宝石。")
        case .room64:
            say("No. 14 Savile Row — grade the four wool swatches from coarsest to finest by IWTO micron standard, lock the triptych tailor mirror to 60° for five reflections, and decode the parity sightline.", "伦敦萨维尔街定制试衣间——按 IWTO 微米细度由粗到细排序羊毛面料、将三面立镜锁定在 60° 形成五重镜像，并破译奇偶反射视差密码。")
        case .room65:
            say("Antarctic Glaciology Ice-Core Lab — mount the polarizing loupe to date the 69.5 m volcanic tephra layer, balance the 1880 W melt coils, and assemble the thermal lance to thaw the frozen bulkhead.", "南极冰芯冰川实验室——装上偏光显微镜测定 69.5 米火山灰地层年代、配平 1880 W 熔芯电热丝，再组装热能除冰枪融化防爆舱门厚霜。")
        case .room66:
            say("Deep-Earth Geothermal Shaft Control — fit the brass valve key to route the 340°C brine down to 216°C, extrapolate the 3.60 km lithostatic pressure, and bolt together the armored blast-valve wheel.", "深地地热竖井控制室——装上黄铜阀门扳键将 340°C 卤水精确冷却至 216°C、外推 3.60 公里深地岩石静压，并组装装甲防爆阀手轮。")
        case .room67:
            say("Underground Salt-Mine Chapel — align all three halite prisms via Snell's Law (n = 1.54), place the Davy safety lamp to extrapolate the blue methane cap curve, and assemble the timber hoist brake.", "地下盐矿圣堂——依斯涅耳折射定律（n = 1.54）校准三座岩盐棱镜点亮圣堂、置入戴维安全灯外推甲烷蓝焰高度，再组装绞车制动柄。")
        case .room68:
            say("Volcanic Observatory Thermal Bunker — thread the germanium IR lens to rank five caldera fumaroles by Wien's Law, solve the triple sulfur-vent modular surge, and program the ceramic seismic key.", "火山观测站热力地堡——旋上锗晶体红外滤镜依维恩位移定律排序五座喷气孔、破解三路硫磺脉冲同余周期，再组装编程防震越权钥匙。")
        default:
            break
        }
    }

    // MARK: - Wave 7 Bidirectional Manual Toolbox Combines (10 Pairs · Wave7_Integration.md §6)
    func selectWave7Combine(_ id: String) -> Bool {
        // R59: Engraved Champagne Sabre Blade + Napoleon Brass Sabre Hilt -> .inspectSabreBlade
        if ((selectedItem == "sabreBlade" && id == "brassHilt") || (selectedItem == "brassHilt" && id == "sabreBlade")) && overlay != .inspectSabreBlade {
            if selectedItem == "sabreBlade" { selectedItem = "brassHilt" }
            overlay = .inspectSabreBlade
            SoundManager.shared.playBrassClick()
            say("Inspecting Engraved Champagne Sabre Blade — tap the steel tang with Napoleon Brass Sabre Hilt to lock the Ceremonial Champagne Sabre!", "放大雕花精钢香槟军刀刃——直接点击刀茎套上拿破仑黄铜刀柄护手！")
            return true
        }
        // R60: Brass Croupier Rake Head + Threaded Mahogany Rake Shaft -> .inspectRakeHead
        if ((selectedItem == "brassCroupierRake" && id == "mahoganyShaft") || (selectedItem == "mahoganyShaft" && id == "brassCroupierRake")) && overlay != .inspectRakeHead {
            if selectedItem == "brassCroupierRake" { selectedItem = "mahoganyShaft" }
            overlay = .inspectRakeHead
            SoundManager.shared.playBrassClick()
            say("Inspecting Brass Croupier Rake Head — tap the brass ferrule with Threaded Mahogany Rake Shaft to screw together the Full-Length Croupier Rake!", "放大黄铜荷官筹码耙头——直接点击黄铜螺套旋紧螺纹红木耙柄！")
            return true
        }
        // R61: Dumbwaiter Pulley Shaft + Spoked Brass Pulley Wheel -> .inspectPulleyShaft
        if ((selectedItem == "brassCrankShaft" && id == "brassCrankWheel") || (selectedItem == "brassCrankWheel" && id == "brassCrankShaft")) && overlay != .inspectPulleyShaft {
            if selectedItem == "brassCrankShaft" { selectedItem = "brassCrankWheel" }
            overlay = .inspectPulleyShaft
            SoundManager.shared.playBrassClick()
            say("Inspecting Dumbwaiter Pulley Shaft — tap the square keyway with Spoked Brass Pulley Wheel to assemble the Dumbwaiter Hoist Crank!", "放大传菜梯滑轮方轴——直接点击方键槽锁上黄铜辐条手轮！")
            return true
        }
        // R62: Dovetail Joinery Spline + Carved Cedar Alignment Dowel -> .inspectJoinerySpline
        if ((selectedItem == "hinokiWedge" && id == "kumikoPin") || (selectedItem == "kumikoPin" && id == "hinokiWedge")) && overlay != .inspectJoinerySpline {
            if selectedItem == "hinokiWedge" { selectedItem = "kumikoPin" }
            overlay = .inspectJoinerySpline
            SoundManager.shared.playBrassClick()
            say("Inspecting Dovetail Joinery Spline — tap the mortise pinhole with Carved Cedar Alignment Dowel to interlock the Cedar Joinery Key!", "放大燕尾榫木契——直接点击卯眼插牢雕花桧木定位销！")
            return true
        }
        // R63: Smudged Sapphire Watch Crystal + Graphite Powder & Lifting Tape Kit -> .inspectWatchCrystal
        if ((selectedItem == "smudgedCrystal" && id == "graphiteBrush") || (selectedItem == "graphiteBrush" && id == "smudgedCrystal")) && overlay != .inspectWatchCrystal {
            if selectedItem == "smudgedCrystal" { selectedItem = "graphiteBrush" }
            overlay = .inspectWatchCrystal
            SoundManager.shared.playBrassClick()
            say("Inspecting Smudged Sapphire Watch Crystal — tap the thumbprint with Graphite Powder & Lifting Tape Kit to lift the Master Watchmaker's Print!", "放大留有指纹的蓝宝石表镜——直接点击指纹印用石墨粉刷与拓印胶膜提取指纹！")
            return true
        }
        // R64: Mirror Hinge Locking Pin + Engraved Brass Key Handle -> .inspectHingePin
        if ((selectedItem == "brassProtractorPin" && id == "hingeTorqueBow") || (selectedItem == "hingeTorqueBow" && id == "brassProtractorPin")) && overlay != .inspectHingePin {
            if selectedItem == "brassProtractorPin" { selectedItem = "hingeTorqueBow" }
            overlay = .inspectHingePin
            SoundManager.shared.playBrassClick()
            say("Inspecting Mirror Hinge Locking Pin — tap the cross-pin collar with Engraved Brass Key Handle to forge the Calibrated Mirror Hinge Key!", "放大试衣镜铰链定角销——直接点击横销孔套上雕花黄铜铰链匙柄！")
            return true
        }
        // R65: De-Icer Lance Barrel + Lithium Cryo-Cell -> .inspectLanceBarrel
        if ((selectedItem == "lanceBarrel" && id == "cryoCell") || (selectedItem == "cryoCell" && id == "lanceBarrel")) && overlay != .inspectLanceBarrel {
            if selectedItem == "lanceBarrel" { selectedItem = "cryoCell" }
            overlay = .inspectLanceBarrel
            SoundManager.shared.playBrassClick()
            say("Inspecting De-Icer Lance Barrel — tap the rear battery breech with Lithium Cryo-Cell to energize the Powered Thermal Lance!", "放大除冰热枪枪管——直接点击尾部电池仓扣入低温锂电池芯！")
            return true
        }
        // R66: Cast-Iron Wheel Rim + Hex Drive Hub -> .inspectWheelRim
        if ((selectedItem == "wheelRim" && id == "driveHub") || (selectedItem == "driveHub" && id == "wheelRim")) && overlay != .inspectWheelRim {
            if selectedItem == "wheelRim" { selectedItem = "driveHub" }
            overlay = .inspectWheelRim
            SoundManager.shared.playBrassClick()
            say("Inspecting Cast-Iron Wheel Rim — tap the center bore with Hex Drive Hub to bolt the Assembled Blast-Valve Wheel!", "放大铸铁阀轮外环——直接点击中心轴孔紧固六角驱动轮毂！")
            return true
        }
        // R67: Oak Brake Lever Bar + Iron Ratchet Pawl -> .inspectBrakeBar
        if ((selectedItem == "brakeBar" && id == "ratchetPawl") || (selectedItem == "ratchetPawl" && id == "brakeBar")) && overlay != .inspectBrakeBar {
            if selectedItem == "brakeBar" { selectedItem = "ratchetPawl" }
            overlay = .inspectBrakeBar
            SoundManager.shared.playBrassClick()
            say("Inspecting Oak Brake Lever Bar — tap the mortised pivot with Iron Ratchet Pawl to pin the Engaged Hoist Brake Handle!", "放大橡木制动杠杆——直接点击榫槽铰链孔卡入锻铁棘轮棘爪！")
            return true
        }
        // R68: Ceramic Key Housing + Seismic Override Chip -> .inspectKeyHousing
        if ((selectedItem == "keyHousing" && id == "overrideChip") || (selectedItem == "overrideChip" && id == "keyHousing")) && overlay != .inspectKeyHousing {
            if selectedItem == "keyHousing" { selectedItem = "overrideChip" }
            overlay = .inspectKeyHousing
            SoundManager.shared.playBrassClick()
            say("Inspecting Ceramic Key Housing — tap the insulated chip bay with Seismic Override Chip to seat the Programmed Seismic Key!", "放大耐热陶瓷钥匙壳——直接点击隔热芯片槽嵌入防震越权芯片！")
            return true
        }
        return false
    }

    // MARK: - Wave 7 Item Magnifying-Glass Inspection (All Combine Ingredients + Assembled Results)
    func inspectWave7Item(_ id: String) -> Bool {
        switch id {
        case "sabreBlade", "brassHilt", "champagneSabre":
            overlay = .inspectSabreBlade; return true
        case "brassCroupierRake", "mahoganyShaft", "croupierRake":
            overlay = .inspectRakeHead; return true
        case "brassCrankShaft", "brassCrankWheel", "dumbwaiterCrank":
            overlay = .inspectPulleyShaft; return true
        case "hinokiWedge", "kumikoPin", "kumikoSlideKey":
            overlay = .inspectJoinerySpline; return true
        case "smudgedCrystal", "graphiteBrush", "liftedPrintFilm":
            overlay = .inspectWatchCrystal; return true
        case "brassProtractorPin", "hingeTorqueBow", "mirrorHingeKey":
            overlay = .inspectHingePin; return true
        case "lanceBarrel", "cryoCell", "thermalLance":
            overlay = .inspectLanceBarrel; return true
        case "wheelRim", "driveHub", "blastWheel":
            overlay = .inspectWheelRim; return true
        case "brakeBar", "ratchetPawl", "hoistHandle":
            overlay = .inspectBrakeBar; return true
        case "keyHousing", "overrideChip", "seismicKey":
            overlay = .inspectKeyHousing; return true
        default:
            return false
        }
    }

    // MARK: - Wave 7 Close-Up View Titles (Rooms 59–68)
    var currentViewTitleW7: String? {
        switch (currentRoom, view) {
        case (.room59, "barrel"): return L("Candlelit Champagne Tasting Barrel", "烛光品酒橡木桶")
        case (.room59, "chalk"): return L("Chalk-Carved Chef de Cave Ledger", "白垩岩壁除渣账册")
        case (.room59, "casket"): return L("Oak Vintage Disgorgement Casket", "橡木年份珍藏匣")
        case (.room59, "pupitre"): return L("Oak A-Frame Pupitre Riddling Rack", "橡木人字转瓶架与大瓶香槟")
        case (.room59, "door"): return L("Wrought-Iron Chalk Cellar Gate", "白垩岩地窖锻铁大门")

        case (.room60, "portrait"): return L("Gilded Belle Époque Portrait Alcove", "鎏金肖像壁龛与沙龙规则")
        case (.room60, "roulette"): return L("European Single-Zero Roulette Wheel", "欧式单零祖母绿轮盘桌")
        case (.room60, "poker"): return L("Inlaid Mahogany Texas Hold'em Table", "镶嵌红木德州扑克桌")
        case (.room60, "podium"): return L("Croupier's Mahogany Chip-Tray Safe", "荷官红木筹码盘密码保险箱")
        case (.room60, "door"): return L("Gilded Monte Carlo Double Salon Doors", "蒙特卡洛鎏金双开沙龙门")

        case (.room61, "ledger"): return L("Leather-Bound 1928 Guest Ledger", "1928 真皮宾客登记簿")
        case (.room61, "pigeonhole"): return L("6×9 Brass-Numbered Key Pigeonhole Rack", "6×9 黄铜编号钥匙信箱架")
        case (.room61, "tube"): return L("Brass Pneumatic Dispatch Tube", "黄铜气动传信筒")
        case (.room61, "dumbwaiter"): return L("Paneled Oak Service Dumbwaiter Shaft", "橡木传菜升降井")
        case (.room61, "door"): return L("Brass-Grilled Grand Lobby Exit Door", "黄铜格栅大堂大门")

        case (.room62, "counter"): return L("Unvarnished Hinoki Kaiseki Counter", "京都素木桧木怀石吧台")
        case (.room62, "tokonoma"): return L("Tokonoma Seasonal Calligraphy Alcove", "床之间四季怀石挂轴壁龛")
        case (.room62, "hearth"): return L("Clay Donabe Hearth & Spice Drawer", "陶土土锅灶台与密码抽屉")
        case (.room62, "kumiko"): return L("5×5 Kumiko Himitsu-Bako Puzzle Box", "5×5 组子细工机关木盒")
        case (.room62, "door"): return L("Indigo Noren & Slatted Cedar Shoji", "靛蓝暖帘与桧木格栅拉门")

        case (.room63, "bench"): return L("Burr-Walnut Master Watchmaker's Bench", "树瘤胡桃木制表大师工作台")
        case (.room63, "calendar"): return L("Grand Complication Perpetual Calendar", "万年历精密天文台座钟")
        case (.room63, "microscope"): return L("Calibre 63 Flying Tourbillon Microscope", "63 号陀飞轮照明显微镜")
        case (.room63, "case"): return L("Biometric Bullet-Resistant Glass Dome", "生物识别防弹玻璃展柜")
        case (.room63, "door"): return L("Geneva Platinum-Locked Vault Door", "日内瓦铂金制表金库门")

        case (.room64, "jacket"): return L("Chalk-Marked Bespoke Tuxedo Stand", "雪松木架划粉定制礼服")
        case (.room64, "swatches"): return L("Walnut IWTO Wool-Swatch Library", "胡桃木羊毛面料样本柜")
        case (.room64, "mirror"): return L("Three-Way Brass-Hinged Tailor Mirror", "黄铜铰链三面定制立镜")
        case (.room64, "pedestal"): return L("Velvet Bespoke Fitting Pedestal", "天鹅绒定制试衣密码台")
        case (.room64, "wardrobe"): return L("Seamless Oak Bespoke Wardrobe Exit", "无缝橡木衣柜暗门出口")

        case (.room65, "bench"): return L("Dome C Glaciology Stratigraphy Bench", "南极冰穹C冰芯地层实验台")
        case (.room65, "core"): return L("Backlit Acrylic Ice-Core Trough", "背光亚克力冰芯观察槽")
        case (.room65, "locker"): return L("Cryo-Archive Volcanic Epoch Locker", "低温火山纪年档案柜")
        case (.room65, "extractor"): return L("Thermal Core-Extractor Coil Bank", "热能熔芯电热丝控制槽")
        case (.room65, "door"): return L("Frost-Encrusted Polar Steel Bulkhead", "厚霜封冻极地钢质气密舱门")

        case (.room66, "rack"): return L("Borehole Engineering Clipboard Rack", "深地钻井工况图纸架")
        case (.room66, "manifold"): return L("Copper Heat-Exchanger Cooling Manifold", "铜制地热冷却汇流阀组")
        case (.room66, "telemetry"): return L("Lithostatic Pressure Telemetry Console", "地层岩石静压遥测台")
        case (.room66, "door"): return L("Armored Geothermal Blast-Valve Door", "装甲地热竖井防爆阀舱门")

        case (.room67, "bench"): return L("Salt-Mine Lamp & Firedamp Chart Bench", "盐矿戴维灯与甲烷刻度长凳")
        case (.room67, "altar"): return L("Carved Halite Crystal Prism Altar", "雕凿石盐棱镜光学祭坛")
        case (.room67, "vent"): return L("Sealed Brass Firedamp Gas Chimney", "黄铜甲烷火焰检测灯筒")
        case (.room67, "hoist"): return L("Oak Timber Mine-Shaft Hoist Cage", "原木矿井提升绞车笼门")

        case (.room68, "case"): return L("Caldera Field Pelican Gear Case", "火山口科考装备箱")
        case (.room68, "flir"): return L("FLIR Infrared Thermal Spectrometer Wall", "FLIR 红外热成像光谱墙")
        case (.room68, "sulfur"): return L("Triple Sulfur-Vent Scrubber Bank", "三路硫磺排气净化阀组")
        case (.room68, "shutter"): return L("Armored Steel Seismic Blast Shutter", "重型防震钢制卷帘闸门")

        default: return nil
        }
    }

    // MARK: - Wave 7 Photo Assets (Exact 90 Scenes from design/wave7_shot_plan.json)
    var currentPhotoNameW7: String? {
        switch currentRoom {
        case .room59:
            switch view {
            case "room": return flags.contains("r59_pupitre_aligned") ? "r59_room_racked" : "r59_room_main"
            case "barrel": return "r59_barrel_idle"
            case "chalk": return "r59_chalk_idle"
            case "casket": return flags.contains("r59_casket_open") ? "r59_casket_open" : "r59_casket_closed"
            case "pupitre": return "r59_pupitre_idle"
            case "door": return flags.contains("r59_door_open") ? "r59_door_open" : "r59_door_closed"
            default: return flags.contains("r59_pupitre_aligned") ? "r59_room_racked" : "r59_room_main"
            }

        case .room60:
            switch view {
            case "room": return flags.contains("r60_top_unlocked") ? "r60_room_tray_open" : "r60_room_main"
            case "portrait": return "r60_portrait_idle"
            case "roulette": return "r60_roulette_idle"
            case "poker": return flags.contains("r60_poker_revealed") ? "r60_poker_revealed" : "r60_poker_shrouded"
            case "podium": return "r60_podium_idle"
            case "door": return flags.contains("r60_door_open") ? "r60_door_open" : "r60_door_closed"
            default: return flags.contains("r60_top_unlocked") ? "r60_room_tray_open" : "r60_room_main"
            }

        case .room61:
            switch view {
            case "room": return flags.contains("r61_dumbwaiter_open") ? "r61_room_dumbwaiter_open" : "r61_room_main"
            case "ledger": return "r61_ledger_idle"
            case "pigeonhole": return "r61_pigeonhole_idle"
            case "tube": return "r61_tube_idle"
            case "dumbwaiter": return flags.contains("r61_dumbwaiter_open") ? "r61_dumbwaiter_open" : "r61_dumbwaiter_closed"
            case "door": return flags.contains("r61_door_open") ? "r61_door_open" : "r61_door_closed"
            default: return flags.contains("r61_dumbwaiter_open") ? "r61_room_dumbwaiter_open" : "r61_room_main"
            }

        case .room62:
            switch view {
            case "room": return flags.contains("r62_noren_parted") ? "r62_room_noren_parted" : "r62_room_main"
            case "counter": return "r62_counter_idle"
            case "tokonoma": return "r62_tokonoma_idle"
            case "hearth": return flags.contains("r62_hearth_open") ? "r62_hearth_open" : "r62_hearth_closed"
            case "kumiko": return "r62_kumiko_idle"
            case "door": return flags.contains("r62_door_open") ? "r62_door_open" : "r62_door_closed"
            default: return flags.contains("r62_noren_parted") ? "r62_room_noren_parted" : "r62_room_main"
            }

        case .room63:
            switch view {
            case "room": return flags.contains("r63_case_open") ? "r63_room_case_open" : "r63_room_main"
            case "bench": return "r63_bench_idle"
            case "calendar": return "r63_calendar_idle"
            case "microscope": return "r63_microscope_idle"
            case "case": return flags.contains("r63_case_open") ? "r63_case_open" : "r63_case_closed"
            case "door": return flags.contains("r63_door_open") ? "r63_door_open" : "r63_door_closed"
            default: return flags.contains("r63_case_open") ? "r63_room_case_open" : "r63_room_main"
            }

        case .room64:
            switch view {
            case "room": return flags.contains("r64_wardrobe_open") ? "r64_room_wardrobe_open" : "r64_room_main"
            case "jacket": return "r64_jacket_idle"
            case "swatches": return "r64_swatches_idle"
            case "mirror": return flags.contains("r64_mirror_aligned") ? "r64_mirror_aligned" : "r64_mirror_idle"
            case "pedestal": return "r64_pedestal_idle"
            case "wardrobe": return flags.contains("r64_wardrobe_open") ? "r64_wardrobe_open" : "r64_wardrobe_closed"
            default: return flags.contains("r64_wardrobe_open") ? "r64_room_wardrobe_open" : "r64_room_main"
            }

        case .room65:
            switch view {
            case "room": return flags.contains("r65_door_thawed") ? "r65_room_thawed" : "r65_room_main"
            case "bench": return "r65_bench_idle"
            case "core": return "r65_core_idle"
            case "locker": return flags.contains("r65_locker_open") ? "r65_locker_open" : "r65_locker_closed"
            case "extractor": return "r65_extractor_idle"
            case "door": return flags.contains("r65_door_open") ? "r65_door_open" : "r65_door_closed"
            default: return flags.contains("r65_door_thawed") ? "r65_room_thawed" : "r65_room_main"
            }

        case .room66:
            switch view {
            case "room": return flags.contains("r66_manifold_solved") ? "r66_room_vented" : "r66_room_main"
            case "rack": return "r66_rack_idle"
            case "manifold": return flags.contains("r66_manifold_solved") ? "r66_manifold_solved" : "r66_manifold_idle"
            case "telemetry": return flags.contains("r66_telemetry_open") ? "r66_telemetry_open" : "r66_telemetry_closed"
            case "door": return flags.contains("r66_door_open") ? "r66_door_open" : "r66_door_closed"
            default: return flags.contains("r66_manifold_solved") ? "r66_room_vented" : "r66_room_main"
            }

        case .room67:
            switch view {
            case "room": return flags.contains("r67_prism_aligned") ? "r67_room_lit" : "r67_room_main"
            case "bench": return "r67_bench_idle"
            case "altar": return flags.contains("r67_prism_aligned") ? "r67_altar_aligned" : "r67_altar_idle"
            case "vent": return flags.contains("r67_lamp_placed") ? "r67_vent_lit" : "r67_vent_idle"
            case "hoist": return flags.contains("r67_hoist_open") ? "r67_hoist_open" : "r67_hoist_closed"
            default: return flags.contains("r67_prism_aligned") ? "r67_room_lit" : "r67_room_main"
            }

        case .room68:
            switch view {
            case "room": return flags.contains("r68_sulfur_cleared") ? "r68_room_cleared" : "r68_room_main"
            case "case": return "r68_case_idle"
            case "flir": return flags.contains("r68_flir_solved") ? "r68_flir_solved" : "r68_flir_idle"
            case "sulfur": return flags.contains("r68_sulfur_cleared") ? "r68_sulfur_cleared" : "r68_sulfur_idle"
            case "shutter": return flags.contains("r68_shutter_open") ? "r68_shutter_open" : "r68_shutter_closed"
            default: return flags.contains("r68_sulfur_cleared") ? "r68_room_cleared" : "r68_room_main"
            }

        default:
            return nil
        }
    }

    // MARK: - Wave 7 Transparent PNG Prop Overlays (Strictly Wave7_Integration.md §5 Assets)
    var currentScenePropsW7: [ScenePropOverlay] {
        var props: [ScenePropOverlay] = []
        switch (currentRoom, view) {
        // === ROOM 59: Les Crayeres Champagne Vault ===
        case (.room59, "barrel"):
            if !flags.contains("r59_blade_taken") {
                props.append(ScenePropOverlay(id: "r59_blade", assetName: "prop_sabre_blade", x: 0.34, y: 0.54, width: 0.28, height: 0.22, rotation: -14))
            }
        case (.room59, "casket"):
            if flags.contains("r59_casket_open") && !flags.contains("r59_hilt_taken") {
                props.append(ScenePropOverlay(id: "r59_hilt", assetName: "prop_sabre_hilt", x: 0.50, y: 0.44, width: 0.20, height: 0.20, rotation: -6))
            }
        case (.room59, "pupitre"):
            if flags.contains("r59_sabre_aligned") && !flags.contains("r59_magnum_sabred") {
                props.append(ScenePropOverlay(id: "r59_sabre_in", assetName: "prop_champagne_sabre", x: 0.45, y: 0.55, width: 0.24, height: 0.22, rotation: -16, isInsertedLock: true, turnDegrees: -48))
            }
            if flags.contains("r59_magnum_sabred") && !flags.contains("r59_key_taken") {
                props.append(ScenePropOverlay(id: "r59_ckey", assetName: "prop_cellar_key", x: 0.48, y: 0.60, width: 0.16, height: 0.18, rotation: 64))
            }
        case (.room59, "door"):
            if flags.contains("r59_door_key_in") && !flags.contains("r59_door_open") {
                props.append(ScenePropOverlay(id: "r59_ckey_in", assetName: "prop_cellar_key", x: 0.53, y: 0.73, width: 0.10, height: 0.16, rotation: 0, isInsertedLock: true, turnDegrees: 90))
            }

        // === ROOM 60: Salon Prive Monte Carlo ===
        case (.room60, "portrait"):
            if !flags.contains("r60_rake_head_taken") {
                props.append(ScenePropOverlay(id: "r60_rake_head", assetName: "prop_rake_head", x: 0.60, y: 0.90, width: 0.20, height: 0.14, rotation: -12))
            }
        case (.room60, "roulette"):
            if !flags.contains("r60_shaft_taken") {
                props.append(ScenePropOverlay(id: "r60_shaft", assetName: "prop_mahogany_shaft", x: 0.87, y: 0.52, width: 0.18, height: 0.44, rotation: 78))
            }
        case (.room60, "poker"):
            if flags.contains("r60_rake_hooked") && !flags.contains("r60_poker_revealed") {
                props.append(ScenePropOverlay(id: "r60_rake_in", assetName: "prop_croupier_rake", x: 0.56, y: 0.44, width: 0.28, height: 0.24, rotation: 14, isInsertedLock: true, turnDegrees: -32))
            }
        case (.room60, "podium"):
            if flags.contains("r60_safe_open") && !flags.contains("r60_key_taken") {
                props.append(ScenePropOverlay(id: "r60_mkey", assetName: "prop_gold_key", x: 0.67, y: 0.58, width: 0.18, height: 0.20, rotation: 18))
            }
        case (.room60, "door"):
            if flags.contains("r60_door_key_in") && !flags.contains("r60_door_open") {
                props.append(ScenePropOverlay(id: "r60_mkey_in", assetName: "prop_gold_key", x: 0.51, y: 0.56, width: 0.10, height: 0.16, rotation: 0, isInsertedLock: true, turnDegrees: 90))
            }

        // === ROOM 61: The Grand Concierge Desk ===
        case (.room61, "ledger"):
            if !flags.contains("r61_shaft_taken") {
                props.append(ScenePropOverlay(id: "r61_shaft", assetName: "prop_crank_shaft", x: 0.73, y: 0.59, width: 0.22, height: 0.20, rotation: -14))
            }
        case (.room61, "tube"):
            if flags.contains("r61_pigeonhole_open") && !flags.contains("r61_wheel_taken") {
                props.append(ScenePropOverlay(id: "r61_wheel", assetName: "prop_pulley_wheel", x: 0.53, y: 0.76, width: 0.19, height: 0.22, rotation: 8))
            }
        case (.room61, "dumbwaiter"):
            if flags.contains("r61_crank_in") && !flags.contains("r61_dumbwaiter_open") {
                props.append(ScenePropOverlay(id: "r61_crank_seated", assetName: "prop_dumbwaiter_crank", x: 0.71, y: 0.65, width: 0.16, height: 0.22, rotation: 10, isInsertedLock: true, turnDegrees: 180))
            }
            if flags.contains("r61_dumbwaiter_open") && !flags.contains("r61_key_taken") {
                props.append(ScenePropOverlay(id: "r61_lkey", assetName: "prop_faberge_key", x: 0.43, y: 0.78, width: 0.16, height: 0.16, rotation: 10))
            }
        case (.room61, "door"):
            if flags.contains("r61_door_key_in") && !flags.contains("r61_door_open") {
                props.append(ScenePropOverlay(id: "r61_lkey_in", assetName: "prop_faberge_key", x: 0.60, y: 0.50, width: 0.10, height: 0.16, rotation: 0, isInsertedLock: true, turnDegrees: 90))
            }

        // === ROOM 62: The Hinoki Kaiseki Kitchen ===
        case (.room62, "counter"):
            if !flags.contains("r62_pin_taken") {
                props.append(ScenePropOverlay(id: "r62_pin", assetName: "prop_kumiko_pin", x: 0.64, y: 0.56, width: 0.18, height: 0.20, rotation: -16))
            }
        case (.room62, "hearth"):
            if flags.contains("r62_hearth_open") && !flags.contains("r62_wedge_taken") {
                props.append(ScenePropOverlay(id: "r62_wedge", assetName: "prop_hinoki_wedge", x: 0.50, y: 0.71, width: 0.20, height: 0.15, rotation: -6))
            }
        case (.room62, "kumiko"):
            if flags.contains("r62_kumiko_key_in") && !flags.contains("r62_kumiko_open") {
                props.append(ScenePropOverlay(id: "r62_kkey_in", assetName: "prop_kumiko_key", x: 0.71, y: 0.46, width: 0.14, height: 0.16, rotation: -8, isInsertedLock: true, turnDegrees: 30))
            }
            if flags.contains("r62_kumiko_open") && !flags.contains("r62_key_taken") {
                props.append(ScenePropOverlay(id: "r62_skey", assetName: "prop_fusuma_key", x: 0.50, y: 0.32, width: 0.16, height: 0.16, rotation: 32))
            }
        case (.room62, "door"):
            if flags.contains("r62_door_key_in") && !flags.contains("r62_door_open") {
                props.append(ScenePropOverlay(id: "r62_skey_in", assetName: "prop_fusuma_key", x: 0.50, y: 0.86, width: 0.11, height: 0.16, rotation: 0, isInsertedLock: true, turnDegrees: 90))
            }

        // === ROOM 63: Atelier d'Horlogerie Geneve ===
        case (.room63, "bench"):
            if !flags.contains("r63_crystal_taken") {
                props.append(ScenePropOverlay(id: "r63_crystal", assetName: "prop_watch_crystal", x: 0.49, y: 0.58, width: 0.18, height: 0.22, rotation: -8))
            }
        case (.room63, "calendar"):
            if flags.contains("r63_calendar_open") && !flags.contains("r63_brush_taken") {
                props.append(ScenePropOverlay(id: "r63_brush", assetName: "prop_graphite_kit", x: 0.50, y: 0.82, width: 0.20, height: 0.16, rotation: 4))
            }
        case (.room63, "case"):
            if flags.contains("r63_print_placed") && !flags.contains("r63_case_open") {
                props.append(ScenePropOverlay(id: "r63_print_in", assetName: "prop_lifted_print", x: 0.60, y: 0.84, width: 0.11, height: 0.14, rotation: 0, isInsertedLock: true, turnDegrees: 14))
            }
            if flags.contains("r63_case_open") && !flags.contains("r63_key_taken") {
                props.append(ScenePropOverlay(id: "r63_vkey", assetName: "prop_silver_key", x: 0.50, y: 0.47, width: 0.16, height: 0.18, rotation: 42))
            }
        case (.room63, "door"):
            if flags.contains("r63_door_key_in") && !flags.contains("r63_door_open") {
                props.append(ScenePropOverlay(id: "r63_vkey_in", assetName: "prop_silver_key", x: 0.50, y: 0.50, width: 0.12, height: 0.18, rotation: 0, isInsertedLock: true, turnDegrees: 90))
            }

        // === ROOM 64: No. 14 Savile Row ===
        case (.room64, "jacket"):
            if !flags.contains("r64_pin_taken") {
                props.append(ScenePropOverlay(id: "r64_pin", assetName: "prop_protractor_pin", x: 0.72, y: 0.68, width: 0.16, height: 0.18, rotation: -14))
            }
        case (.room64, "swatches"):
            if flags.contains("r64_swatches_open") && !flags.contains("r64_bow_taken") {
                props.append(ScenePropOverlay(id: "r64_bow", assetName: "prop_hinge_bow", x: 0.50, y: 0.78, width: 0.16, height: 0.18, rotation: 8))
            }
        case (.room64, "mirror"):
            if flags.contains("r64_mirror_key_in") && !flags.contains("r64_mirror_aligned") {
                props.append(ScenePropOverlay(id: "r64_mkey_in", assetName: "prop_mirror_hinge_key", x: 0.50, y: 0.42, width: 0.12, height: 0.18, rotation: -4, isInsertedLock: true, turnDegrees: 60))
            }
        case (.room64, "pedestal"):
            if flags.contains("r64_pedestal_open") && !flags.contains("r64_key_taken") {
                props.append(ScenePropOverlay(id: "r64_wkey", assetName: "prop_loft_key", x: 0.64, y: 0.36, width: 0.16, height: 0.17, rotation: 24))
            }
        case (.room64, "wardrobe"):
            if flags.contains("r64_wardrobe_key_in") && !flags.contains("r64_wardrobe_open") {
                props.append(ScenePropOverlay(id: "r64_wkey_in", assetName: "prop_loft_key", x: 0.60, y: 0.60, width: 0.11, height: 0.17, rotation: 0, isInsertedLock: true, turnDegrees: 90))
            }

        // === ROOM 65: Antarctic Glaciology Ice-Core Lab ===
        case (.room65, "bench"):
            if !flags.contains("r65_loupe_taken") {
                props.append(ScenePropOverlay(id: "r65_loupe", assetName: "prop_vernier_loupe", x: 0.68, y: 0.50, width: 0.20, height: 0.24, rotation: -10))
            }
        case (.room65, "core"):
            if flags.contains("r65_loupe_mounted") {
                props.append(ScenePropOverlay(id: "r65_loupe_in", assetName: "prop_vernier_loupe", x: 0.475, y: 0.235, width: 0.14, height: 0.22, rotation: 0, isInsertedLock: !flags.contains("r65_core_read"), turnDegrees: 14))
            }
        case (.room65, "locker"):
            if flags.contains("r65_locker_open") && !flags.contains("r65_cell_taken") {
                props.append(ScenePropOverlay(id: "r65_cell", assetName: "prop_cryo_cell", x: 0.50, y: 0.65, width: 0.18, height: 0.22, rotation: -4))
            }
        case (.room65, "extractor"):
            if flags.contains("r65_extractor_open") && !flags.contains("r65_barrel_taken") {
                props.append(ScenePropOverlay(id: "r65_barrel", assetName: "prop_lance_barrel", x: 0.73, y: 0.61, width: 0.24, height: 0.20, rotation: -14))
            }
        case (.room65, "door"):
            if flags.contains("r65_door_thawed") && !flags.contains("r65_door_open") {
                props.append(ScenePropOverlay(id: "r65_lance_in", assetName: "prop_thermal_lance", x: 0.50, y: 0.50, width: 0.20, height: 0.22, rotation: -20, isInsertedLock: true, turnDegrees: -32))
            }

        // === ROOM 66: Deep-Earth Geothermal Shaft Control ===
        case (.room66, "rack"):
            if !flags.contains("r66_vkey_taken") {
                props.append(ScenePropOverlay(id: "r66_vkey", assetName: "prop_valve_key", x: 0.68, y: 0.73, width: 0.22, height: 0.20, rotation: -12))
            }
        case (.room66, "manifold"):
            if flags.contains("r66_valve_seated") && !flags.contains("r66_manifold_solved") {
                props.append(ScenePropOverlay(id: "r66_vkey_in", assetName: "prop_valve_key", x: 0.18, y: 0.405, width: 0.18, height: 0.24, rotation: 0, isInsertedLock: true, turnDegrees: 90))
            }
            if flags.contains("r66_manifold_solved") && !flags.contains("r66_rim_taken") {
                props.append(ScenePropOverlay(id: "r66_rim", assetName: "prop_wheel_rim", x: 0.615, y: 0.765, width: 0.20, height: 0.28, rotation: 8))
            }
        case (.room66, "telemetry"):
            if flags.contains("r66_telemetry_open") && !flags.contains("r66_hub_taken") {
                props.append(ScenePropOverlay(id: "r66_hub", assetName: "prop_drive_hub", x: 0.50, y: 0.77, width: 0.16, height: 0.18, rotation: 6))
            }
        case (.room66, "door"):
            if flags.contains("r66_wheel_mounted") && !flags.contains("r66_door_open") {
                props.append(ScenePropOverlay(id: "r66_wheel_in", assetName: "prop_assembled_wheel", x: 0.50, y: 0.575, width: 0.22, height: 0.36, rotation: 0, isInsertedLock: true, turnDegrees: -180))
            }

        // === ROOM 67: Underground Salt-Mine Chapel ===
        case (.room67, "bench"):
            if !flags.contains("r67_lamp_taken") {
                props.append(ScenePropOverlay(id: "r67_lamp", assetName: "prop_davy_lamp", x: 0.64, y: 0.575, width: 0.18, height: 0.32, rotation: 0))
            }
        case (.room67, "altar"):
            if flags.contains("r67_prism_aligned") && !flags.contains("r67_pawl_taken") {
                props.append(ScenePropOverlay(id: "r67_pawl", assetName: "prop_ratchet_pawl", x: 0.50, y: 0.77, width: 0.18, height: 0.22, rotation: -6))
            }
        case (.room67, "vent"):
            if flags.contains("r67_lamp_placed") {
                props.append(ScenePropOverlay(id: "r67_lamp_in", assetName: "prop_davy_lamp", x: 0.365, y: 0.555, width: 0.15, height: 0.34, rotation: 0, isInsertedLock: !flags.contains("r67_vent_open"), turnDegrees: 10))
            }
            if flags.contains("r67_vent_open") && !flags.contains("r67_bar_taken") {
                props.append(ScenePropOverlay(id: "r67_bar", assetName: "prop_brake_bar", x: 0.68, y: 0.59, width: 0.28, height: 0.18, rotation: -2))
            }
        case (.room67, "hoist"):
            if flags.contains("r67_handle_slotted") && !flags.contains("r67_hoist_open") {
                props.append(ScenePropOverlay(id: "r67_handle_in", assetName: "prop_hoist_handle", x: 0.70, y: 0.44, width: 0.20, height: 0.32, rotation: 0, isInsertedLock: true, turnDegrees: -40))
            }

        // === ROOM 68: Volcanic Observatory Thermal Bunker ===
        case (.room68, "case"):
            if !flags.contains("r68_lens_taken") {
                props.append(ScenePropOverlay(id: "r68_lens", assetName: "prop_ir_lens", x: 0.52, y: 0.60, width: 0.20, height: 0.28, rotation: 0))
            }
        case (.room68, "flir"):
            if flags.contains("r68_lens_mounted") && !flags.contains("r68_flir_solved") {
                props.append(ScenePropOverlay(id: "r68_lens_in", assetName: "prop_ir_lens", x: 0.24, y: 0.49, width: 0.16, height: 0.28, rotation: 0, isInsertedLock: true, turnDegrees: 45))
            }
            if flags.contains("r68_flir_solved") && !flags.contains("r68_chip_taken") {
                props.append(ScenePropOverlay(id: "r68_chip", assetName: "prop_override_chip", x: 0.685, y: 0.80, width: 0.16, height: 0.14, rotation: 4))
            }
        case (.room68, "sulfur"):
            if flags.contains("r68_sulfur_cleared") && !flags.contains("r68_housing_taken") {
                props.append(ScenePropOverlay(id: "r68_housing", assetName: "prop_key_housing", x: 0.745, y: 0.64, width: 0.14, height: 0.20, rotation: 0))
            }
        case (.room68, "shutter"):
            if flags.contains("r68_key_seated") && !flags.contains("r68_shutter_open") {
                props.append(ScenePropOverlay(id: "r68_skey_in", assetName: "prop_seismic_key", x: 0.90, y: 0.53, width: 0.08, height: 0.14, rotation: 0, isInsertedLock: true, turnDegrees: 90))
            }

        default:
            break
        }
        return props
    }

    // MARK: - Wave 7 Invisible Non-Overlapping Hit Zones (Rooms 59–68)
    var currentHitZonesW7: [HitZone]? {
        switch currentRoom {
        // === ROOM 59: Les Crayeres Champagne Vault ===
        case .room59:
            switch view {
            case "room":
                return [
                    hz("zoom:barrel", 4, 50, 26, 48),
                    hz("zoom:chalk", 16, 12, 20, 34),
                    hz("zoom:casket", 31, 47, 16, 18),
                    hz("zoom:pupitre", 50, 28, 24, 64),
                    hz("zoom:door", 78, 15, 20, 74)
                ]
            case "barrel":
                var arr = [hz("r59_readRemuageCard", 56, 46, 32, 38)]
                if !flags.contains("r59_blade_taken") {
                    arr.append(hz("r59_takeSabreBlade", 13, 36, 42, 36))
                }
                return arr
            case "chalk":
                return [hz("r59_openChalkLedger", 26, 20, 48, 54)]
            case "casket":
                if !flags.contains("r59_casket_open") { return [hz("r59_openCasketKeypad", 24, 38, 52, 38)] }
                if !flags.contains("r59_hilt_taken") { return [hz("r59_takeBrassHilt", 30, 30, 40, 28)] }
                return [hz("r59_inspectCasket", 24, 24, 52, 54)]
            case "pupitre":
                if !flags.contains("r59_pupitre_aligned") {
                    return [hz("r59_openPupitreRack", 10, 8, 80, 84)]
                }
                if !flags.contains("r59_sabre_aligned") && !flags.contains("r59_magnum_sabred") {
                    return [hz("r59_alignSabre", 28, 30, 44, 48)]
                }
                if flags.contains("r59_sabre_aligned") && !flags.contains("r59_magnum_sabred") {
                    return [hz("r59_strikeMagnum", 28, 30, 44, 48)]
                }
                if !flags.contains("r59_key_taken") {
                    return [hz("r59_takeCellarKey", 32, 44, 36, 32)]
                }
                return [hz("r59_inspectPupitre", 20, 18, 60, 64)]
            case "door":
                if flags.contains("r59_door_open") { return [hz("finishEscape", 30, 12, 40, 84)] }
                if !flags.contains("r59_door_key_in") { return [hz("r59_insertCellarKey", 42, 58, 20, 26)] }
                return [hz("r59_turnCellarKey", 42, 58, 20, 26)]
            default: return []
            }

        // === ROOM 60: Salon Prive Monte Carlo ===
        case .room60:
            switch view {
            case "room":
                return [
                    hz("zoom:portrait", 4, 15, 18, 74),
                    hz("zoom:roulette", 23, 58, 21, 36),
                    hz("zoom:door", 45, 24, 11, 45),
                    hz("zoom:poker", 56, 52, 22, 28),
                    hz("zoom:podium", 79, 58, 20, 40)
                ]
            case "portrait":
                var arr = [hz("r60_openHouseRules", 32, 4, 36, 74)]
                if !flags.contains("r60_rake_head_taken") {
                    arr.append(hz("r60_takeRakeHead", 42, 81, 36, 17))
                }
                return arr
            case "roulette":
                var arr = [hz("r60_openRouletteWheel", 6, 6, 68, 88)]
                if !flags.contains("r60_shaft_taken") {
                    arr.append(hz("r60_takeMahoganyShaft", 76, 16, 22, 72))
                }
                return arr
            case "poker":
                if !flags.contains("r60_rake_hooked") && !flags.contains("r60_poker_revealed") {
                    return [hz("r60_hookShroud", 20, 18, 62, 58)]
                }
                if flags.contains("r60_rake_hooked") && !flags.contains("r60_poker_revealed") {
                    return [hz("r60_pullShroud", 20, 18, 62, 58)]
                }
                return [hz("r60_openPokerTable", 16, 36, 70, 34)]
            case "podium":
                if !flags.contains("r60_top_unlocked") {
                    return [hz("r60_openTopDialKeypad", 10, 10, 42, 66)]
                }
                if !flags.contains("r60_safe_open") {
                    return [hz("r60_openInnerSafeKeypad", 10, 10, 42, 66)]
                }
                if !flags.contains("r60_key_taken") {
                    return [hz("r60_takeMonteCarloKey", 48, 36, 38, 44)]
                }
                return [hz("r60_inspectPodium", 14, 14, 72, 72)]
            case "door":
                if flags.contains("r60_door_open") { return [hz("finishEscape", 34, 10, 32, 84)] }
                if !flags.contains("r60_door_key_in") { return [hz("r60_insertMonteCarloKey", 40, 38, 20, 30)] }
                return [hz("r60_turnMonteCarloKey", 40, 38, 20, 30)]
            default: return []
            }

        // === ROOM 61: The Grand Concierge Desk ===
        case .room61:
            switch view {
            case "room":
                return [
                    hz("zoom:ledger", 4, 52, 38, 38),
                    hz("zoom:pigeonhole", 20, 16, 20, 35),
                    hz("zoom:tube", 46, 8, 12, 59),
                    hz("zoom:dumbwaiter", 59, 25, 15, 38),
                    hz("zoom:door", 84, 18, 16, 66)
                ]
            case "ledger":
                var arr = [hz("r61_openGuestLedger", 6, 30, 44, 54)]
                if !flags.contains("r61_shaft_taken") {
                    arr.append(hz("r61_takeCrankShaft", 54, 38, 38, 42))
                }
                return arr
            case "pigeonhole":
                return [hz("r61_openPigeonholeRack", 7, 6, 86, 90)]
            case "tube":
                if !flags.contains("r61_pigeonhole_open") {
                    return [hz("r61_inspectEmptyTube", 30, 10, 44, 78)]
                }
                var arr = [hz("r61_readDispatchSlip", 34, 6, 32, 48)]
                if !flags.contains("r61_wheel_taken") {
                    arr.append(hz("r61_takePulleyWheel", 34, 56, 40, 36))
                }
                return arr
            case "dumbwaiter":
                if !flags.contains("r61_dial_open") {
                    return [hz("r61_openDumbwaiterKeypad", 24, 18, 56, 68)]
                }
                if !flags.contains("r61_crank_in") && !flags.contains("r61_dumbwaiter_open") {
                    return [hz("r61_seatDumbwaiterCrank", 24, 18, 56, 68)]
                }
                if flags.contains("r61_crank_in") && !flags.contains("r61_dumbwaiter_open") {
                    return [hz("r61_windDumbwaiter", 24, 18, 56, 68)]
                }
                if !flags.contains("r61_key_taken") {
                    return [hz("r61_takeLobbyKey", 30, 62, 26, 26)]
                }
                return [hz("r61_inspectDumbwaiter", 24, 18, 52, 68)]
            case "door":
                if flags.contains("r61_door_open") { return [hz("finishEscape", 38, 12, 26, 80)] }
                if !flags.contains("r61_door_key_in") { return [hz("r61_insertLobbyKey", 52, 38, 16, 28)] }
                return [hz("r61_turnLobbyKey", 52, 38, 16, 28)]
            default: return []
            }

        // === ROOM 62: The Hinoki Kaiseki Kitchen ===
        case .room62:
            switch view {
            case "room":
                return [
                    hz("zoom:tokonoma", 6, 15, 24, 45),
                    hz("zoom:counter", 2, 62, 42, 36),
                    hz("zoom:hearth", 45, 49, 13, 32),
                    hz("zoom:kumiko", 58, 65, 17, 27),
                    hz("zoom:door", 76, 18, 20, 72)
                ]
            case "counter":
                var arr = [hz("r62_readCourseCard", 5, 30, 28, 38)]
                if !flags.contains("r62_pin_taken") {
                    arr.append(hz("r62_takeKumikoPin", 48, 38, 34, 34))
                }
                return arr
            case "tokonoma":
                return [hz("r62_openTokonomaScroll", 24, 10, 52, 78)]
            case "hearth":
                if !flags.contains("r62_hearth_open") { return [hz("r62_openHearthKeypad", 20, 54, 60, 38)] }
                if !flags.contains("r62_wedge_taken") { return [hz("r62_takeHinokiWedge", 30, 60, 40, 22)] }
                return [hz("r62_inspectHearth", 24, 16, 52, 70)]
            case "kumiko":
                if !flags.contains("r62_kumiko_key_in") && !flags.contains("r62_kumiko_open") {
                    return [hz("r62_tapKumiko", 20, 20, 60, 62)]
                }
                if flags.contains("r62_kumiko_key_in") && !flags.contains("r62_kumiko_open") {
                    return [hz("r62_openKumikoBox", 20, 20, 60, 62)]
                }
                if !flags.contains("r62_key_taken") {
                    return [hz("r62_takeShojiKey", 36, 20, 28, 24)]
                }
                return [hz("r62_inspectKumiko", 20, 22, 60, 58)]
            case "door":
                if flags.contains("r62_door_open") { return [hz("finishEscape", 31, 14, 38, 84)] }
                if !flags.contains("r62_noren_parted") { return [hz("r62_partNoren", 12, 12, 76, 52)] }
                if !flags.contains("r62_door_key_in") { return [hz("r62_insertShojiKey", 40, 72, 20, 26)] }
                return [hz("r62_turnShojiKey", 40, 72, 20, 26)]
            default: return []
            }

        // === ROOM 63: Atelier d'Horlogerie Geneve ===
        case .room63:
            switch view {
            case "room":
                return [
                    hz("zoom:bench", 0, 38, 26, 58),
                    hz("zoom:calendar", 27, 23, 11, 58),
                    hz("zoom:microscope", 41, 34, 20, 32),
                    hz("zoom:case", 62, 27, 13, 68),
                    hz("zoom:door", 77, 21, 19, 58)
                ]
            case "bench":
                var arr = [hz("r63_readObservatoryPlaque", 18, 12, 28, 28)]
                if !flags.contains("r63_crystal_taken") {
                    arr.append(hz("r63_takeWatchCrystal", 34, 42, 32, 32))
                }
                return arr
            case "calendar":
                var arr = [hz("r63_openPerpetualCal", 22, 16, 56, 48)]
                if flags.contains("r63_calendar_open") && !flags.contains("r63_brush_taken") {
                    arr.append(hz("r63_takeGraphiteBrush", 30, 72, 40, 22))
                }
                return arr
            case "microscope":
                return [hz("r63_openTourbillonScope", 26, 6, 48, 88)]
            case "case":
                if !flags.contains("r63_code_open") {
                    return [hz("r63_openCaseKeypad", 24, 24, 52, 72)]
                }
                if !flags.contains("r63_print_placed") && !flags.contains("r63_case_open") {
                    return [hz("r63_placePrintFilm", 24, 24, 52, 72)]
                }
                if flags.contains("r63_print_placed") && !flags.contains("r63_case_open") {
                    return [hz("r63_liftGlassCase", 24, 24, 52, 72)]
                }
                if !flags.contains("r63_key_taken") {
                    return [hz("r63_takeVaultKey", 36, 34, 28, 28)]
                }
                return [hz("r63_inspectCase", 30, 16, 40, 76)]
            case "door":
                if flags.contains("r63_door_open") { return [hz("finishEscape", 36, 18, 36, 80)] }
                if !flags.contains("r63_door_key_in") { return [hz("r63_insertVaultKey", 38, 32, 24, 36)] }
                return [hz("r63_turnVaultKey", 38, 32, 24, 36)]
            default: return []
            }

        // === ROOM 64: No. 14 Savile Row ===
        case .room64:
            switch view {
            case "room":
                return [
                    hz("zoom:jacket", 4, 21, 20, 74),
                    hz("zoom:swatches", 25, 52, 15, 28),
                    hz("zoom:mirror", 41, 18, 26, 56),
                    hz("zoom:pedestal", 45, 76, 18, 18),
                    hz("zoom:wardrobe", 82, 14, 14, 72)
                ]
            case "jacket":
                var arr = [hz("r64_readJacketCards", 16, 42, 26, 28)]
                if !flags.contains("r64_pin_taken") {
                    arr.append(hz("r64_takeProtractorPin", 56, 52, 34, 34))
                }
                return arr
            case "swatches":
                var arr = [hz("r64_openWoolSwatches", 4, 8, 92, 42)]
                if !flags.contains("r64_swatches_open") {
                    arr.append(hz("r64_openSwatchesKeypad", 38, 51, 24, 15))
                } else if !flags.contains("r64_bow_taken") {
                    arr.append(hz("r64_takeHingeBow", 32, 66, 36, 26))
                }
                return arr
            case "mirror":
                if !flags.contains("r64_mirror_key_in") && !flags.contains("r64_mirror_aligned") {
                    return [hz("r64_tapMirror", 32, 28, 36, 44)]
                }
                return [hz("r64_openTriptychMirror", 22, 24, 56, 66)]
            case "pedestal":
                if !flags.contains("r64_pedestal_open") { return [hz("r64_openPedestalKeypad", 16, 22, 68, 68)] }
                if !flags.contains("r64_key_taken") { return [hz("r64_takeWardrobeKey", 48, 22, 34, 28)] }
                return [hz("r64_inspectPedestal", 20, 20, 60, 64)]
            case "wardrobe":
                if flags.contains("r64_wardrobe_open") { return [hz("finishEscape", 38, 10, 26, 84)] }
                if !flags.contains("r64_wardrobe_key_in") { return [hz("r64_insertWardrobeKey", 52, 38, 16, 28)] }
                return [hz("r64_pivotWardrobe", 52, 38, 16, 28)]
            default: return []
            }

        // === ROOM 65: Antarctic Glaciology Ice-Core Lab ===
        case .room65:
            switch view {
            case "room":
                return [
                    hz("zoom:bench", 0, 60, 28, 40),
                    hz("zoom:core", 20, 45, 31, 14),
                    hz("zoom:locker", 52, 30, 22, 28),
                    hz("zoom:extractor", 50, 59, 26, 41),
                    hz("zoom:door", 78, 21, 20, 66)
                ]
            case "bench":
                var arr = [hz("r65_readDrillLog", 4, 10, 41, 78)]
                if !flags.contains("r65_loupe_taken") {
                    arr.append(hz("r65_takeCoreLoupe", 52, 34, 34, 34))
                }
                return arr
            case "core":
                if !flags.contains("r65_loupe_mounted") {
                    return [hz("r65_mountCoreLoupe", 14, 12, 74, 68)]
                }
                return [hz("r65_openCoreTrough", 14, 12, 74, 68)]
            case "locker":
                if !flags.contains("r65_locker_open") { return [hz("r65_openLockerKeypad", 22, 16, 56, 70)] }
                if !flags.contains("r65_cell_taken") { return [hz("r65_takeCryoCell", 34, 48, 32, 32)] }
                return [hz("r65_inspectLocker", 22, 16, 56, 70)]
            case "extractor":
                var arr = [hz("r65_openThermalExtractor", 12, 10, 42, 78)]
                if flags.contains("r65_extractor_open") && !flags.contains("r65_barrel_taken") {
                    arr.append(hz("r65_takeLanceBarrel", 54, 44, 38, 36))
                }
                return arr
            case "door":
                if flags.contains("r65_door_open") { return [hz("finishEscape", 38, 20, 34, 78)] }
                if !flags.contains("r65_door_thawed") { return [hz("r65_thawBulkhead", 34, 36, 32, 58)] }
                return [hz("r65_openBulkhead", 34, 36, 32, 58)]
            default: return []
            }

        // === ROOM 66: Deep-Earth Geothermal Shaft Control ===
        case .room66:
            switch view {
            case "room":
                return [
                    hz("zoom:rack", 4, 28, 19, 44),
                    hz("zoom:manifold", 25, 7, 26, 79),
                    hz("zoom:telemetry", 52, 47, 17, 33),
                    hz("zoom:door", 70, 21, 29, 64)
                ]
            case "rack":
                var arr = [hz("r66_readReturnSpec", 16, 18, 28, 66)]
                if !flags.contains("r66_vkey_taken") {
                    arr.append(hz("r66_takeValveKey", 48, 60, 40, 26))
                }
                return arr
            case "manifold":
                if !flags.contains("r66_valve_seated") && !flags.contains("r66_manifold_solved") {
                    return [hz("r66_tapManifold", 8, 12, 86, 44)]
                }
                if !flags.contains("r66_manifold_solved") {
                    return [hz("r66_openManifoldControl", 8, 12, 86, 44)]
                }
                var arr = [hz("r66_openManifoldControl", 14, 6, 78, 46)]
                if !flags.contains("r66_rim_taken") {
                    arr.append(hz("r66_takeWheelRim", 46, 56, 32, 38))
                }
                return arr
            case "telemetry":
                var arr = [hz("r66_openPressureLog", 16, 20, 68, 22)]
                if !flags.contains("r66_telemetry_open") {
                    arr.append(hz("r66_openTelemetryKeypad", 14, 43, 32, 20))
                } else if !flags.contains("r66_hub_taken") {
                    arr.append(hz("r66_takeDriveHub", 32, 66, 36, 26))
                }
                return arr
            case "door":
                if flags.contains("r66_door_open") { return [hz("finishEscape", 32, 24, 36, 64)] }
                if !flags.contains("r66_wheel_mounted") { return [hz("r66_mountBlastWheel", 34, 34, 32, 48)] }
                return [hz("r66_spinBlastWheel", 34, 34, 32, 48)]
            default: return []
            }

        // === ROOM 67: Underground Salt-Mine Chapel ===
        case .room67:
            switch view {
            case "room":
                return [
                    hz("zoom:bench", 3, 30, 23, 66),
                    hz("zoom:altar", 35, 34, 27, 59),
                    hz("zoom:vent", 63, 32, 11, 49),
                    hz("zoom:hoist", 75, 21, 23, 71)
                ]
            case "bench":
                var arr = [hz("r67_readFiredampChart", 20, 2, 53, 32)]
                if !flags.contains("r67_lamp_taken") {
                    arr.append(hz("r67_takeDavyLamp", 50, 38, 28, 40))
                }
                return arr
            case "altar":
                var arr = [hz("r67_openHalitePrism", 13, 7, 73, 38)]
                if flags.contains("r67_prism_aligned") && !flags.contains("r67_pawl_taken") {
                    arr.append(hz("r67_takeRatchetPawl", 34, 56, 32, 38))
                }
                return arr
            case "vent":
                if !flags.contains("r67_lamp_placed") {
                    return [hz("r67_tapChimney", 24, 8, 24, 80)]
                }
                var arr = [hz("r67_openDavyChimney", 24, 8, 55, 38)]
                if flags.contains("r67_vent_open") && !flags.contains("r67_bar_taken") {
                    arr.append(hz("r67_takeBrakeBar", 49, 48, 37, 36))
                }
                return arr
            case "hoist":
                if flags.contains("r67_hoist_open") { return [hz("finishEscape", 20, 22, 36, 72)] }
                if !flags.contains("r67_handle_slotted") { return [hz("r67_slotHoistHandle", 20, 20, 62, 74)] }
                return [hz("r67_throwHoistLever", 20, 20, 62, 74)]
            default: return []
            }

        // === ROOM 68: Volcanic Observatory Thermal Bunker ===
        case .room68:
            switch view {
            case "room":
                return [
                    hz("zoom:case", 6, 47, 29, 41),
                    hz("zoom:flir", 36, 47, 16, 22),
                    hz("zoom:sulfur", 54, 16, 13, 61),
                    hz("zoom:shutter", 70, 27, 26, 54)
                ]
            case "case":
                var arr = [hz("r68_readWienPlaque", 32, 8, 28, 20)]
                if !flags.contains("r68_lens_taken") {
                    arr.append(hz("r68_takeIrLens", 38, 37, 28, 42))
                }
                return arr
            case "flir":
                if !flags.contains("r68_lens_mounted") && !flags.contains("r68_flir_solved") {
                    return [hz("r68_tapFlir", 14, 16, 36, 58)]
                }
                var arr = [hz("r68_openFlirSpectra", 14, 12, 72, 54)]
                if flags.contains("r68_flir_solved") && !flags.contains("r68_chip_taken") {
                    arr.append(hz("r68_takeOverrideChip", 55, 68, 27, 24))
                }
                return arr
            case "sulfur":
                var arr = [hz("r68_openSulfurChart", 16, 26, 28, 54)]
                if !flags.contains("r68_sulfur_cleared") {
                    arr.append(hz("r68_openSulfurKeypad", 48, 26, 20, 38))
                } else if !flags.contains("r68_housing_taken") {
                    arr.append(hz("r68_takeKeyHousing", 65, 48, 19, 32))
                }
                return arr
            case "shutter":
                if flags.contains("r68_shutter_open") { return [hz("finishEscape", 19, 20, 62, 72)] }
                if !flags.contains("r68_key_seated") { return [hz("r68_seatSeismicKey", 19, 18, 79, 74)] }
                return [hz("r68_raiseShutter", 19, 18, 79, 74)]
            default: return []
            }

        default:
            return nil
        }
    }

    // MARK: - Wave 7 Action Dispatcher
    func handleActionW7(_ act: String) -> Bool {
        switch act {
        // === ROOM 59: Les Crayeres Champagne Vault ===
        case "r59_readRemuageCard":
            SoundManager.shared.playBrassClick()
            overlay = .note(
                titleEN: "Barrel Remuage Riddling Schedule", titleZH: "品酒桶转瓶（Remuage）工艺单",
                subEN: "VAULT 59 · OAK PUPITRE CALIBRATION", subZH: "59 号地窖 · 橡木人字转瓶架校准表",
                bodyEN: "REIMS CHALK CELLAR REMUAGE LOG\n(All punts start chalk-marked at 12 o'clock = 0°, rotated CLOCKWISE):\n\n• Row A (1988): starts 30° pitch, +15°/wk for 3 wks;\n  rotated 1/8 turn (45°)/day for 6 days.\n• Row B (1990): starts 25° pitch, +10°/wk for 4 wks;\n  rotated 1/4 turn (90°)/day for 5 days.\n• Row C (1996): starts 20° pitch, +15°/wk for 4 wks;\n  rotated 1/8 turn (45°)/day for 4 days.\n• Row D (2002): starts 15° pitch, +10°/wk for 3 wks;\n  rotated 1/4 turn (90°)/day for 4 days.\n\nSet all four oak pupitre rows to their final sur pointe pitch & punt clock hour to release the hidden reserve Magnum!",
                bodyZH: "兰斯白垩岩地窖手工转瓶记录\n（所有瓶底白垩记号均始于 12 点钟 = 0°，顺时针旋转）：\n\n• A 排 (1988)：初始倾角 30°，每周 +15° 共 3 周；\n  每日顺时针转 1/8 圈（45°）共 6 天。\n• B 排 (1990)：初始倾角 25°，每周 +10° 共 4 周；\n  每日顺时针转 1/4 圈（90°）共 5 天。\n• C 排 (1996)：初始倾角 20°，每周 +15° 共 4 周；\n  每日顺时针转 1/8 圈（45°）共 4 天。\n• D 排 (2002)：初始倾角 15°，每周 +10° 共 3 周；\n  每日顺时针转 1/4 圈（90°）共 4 天。\n\n将四排转瓶架均调至最终倾角与瓶底钟点，即可触发橡木配重机关露出冰镇珍藏大瓶！"
            )
        case "r59_takeSabreBlade":
            flags.insert("r59_blade_taken"); hintSpot = nil; addItem("sabreBlade")
        case "r59_openChalkLedger":
            SoundManager.shared.playBrassClick(); overlay = .r59ChalkLedger
        case "r59_openCasketKeypad":
            keypadInput = ""; keypadError = false; SoundManager.shared.playBrassClick()
            overlay = .keypad(
                id: "r59_casket", targetCode: "0409", digits: 4,
                titleEN: "Oak Vintage Disgorgement Casket", titleZH: "橡木珍藏匣除渣日期锁",
                subEN: "Enter exact Disgorgement Month & Day (MMDD): Jan 25, 2016 + 4 years + 75 days.",
                subZH: "输入精确除渣月日（MMDD）：2016 年 1 月 25 日起陈酿 4 年零 75 天。",
                labels: ["M1", "M2", "D1", "D2"]
            )
        case "r59_takeBrassHilt":
            flags.insert("r59_hilt_taken"); hintSpot = nil; addItem("brassHilt")
        case "r59_inspectCasket":
            SoundManager.shared.playBrassClick()
            say("The oak vintage casket stands open — assemble Sabre Blade + Napoleon Brass Hilt in your toolbox for ceremonial sabrage!", "橡木珍藏匣已开启——快在工具箱将「雕花精钢香槟军刀刃」与「拿破仑黄铜刀柄护手」组装！", ok: true)
        case "r59_combineSabre":
            if flags.contains("r59_sabre_built") {
                say("Ceremonial Champagne Sabre already has its Napoleon brass hilt locked tight!", "仪式香槟军刀已经装配牢固了！")
            } else if (selectedItem == "brassHilt" || selectedItem == "sabreBlade") && inv.contains("brassHilt") && inv.contains("sabreBlade") {
                removeItem("brassHilt"); removeItem("sabreBlade")
                flags.insert("r59_sabre_built")
                if !inv.contains("champagneSabre") { inv.append("champagneSabre") }
                overlay = nil; hintSpot = nil
                SoundManager.shared.playCraft(); HapticsManager.shared.unlockSuccess()
                say("Locked Napoleon Brass Sabre Hilt onto the engraved steel tang! Ceremonial Champagne Sabre added to toolbox.", "拿破仑黄铜护手稳稳锁紧在精钢刀茎上！「仪式香槟军刀」已入工具箱。", ok: true)
            } else {
                SoundManager.shared.playErrorThud(); HapticsManager.shared.lockedError()
                say("Pick Napoleon Brass Sabre Hilt from your right toolbox first, then tap the Sabre Blade above!", "请先点右侧工具箱选中「拿破仑黄铜刀柄护手」，再点击上方刀刃装配！")
            }
        case "r59_openPupitreRack":
            SoundManager.shared.playBrassClick(); overlay = .r59PupitreRack
        case "r59_alignSabre":
            if selectedItem == "champagneSabre" {
                removeItem("champagneSabre"); flags.insert("r59_sabre_aligned"); hintSpot = nil
                SoundManager.shared.playBrassClick(); HapticsManager.shared.heavyMechanism()
                say("Aligned the dull spine of Ceremonial Champagne Sabre flush along the vertical glass bottle seam! Tap again to strike & shear the lip cleanly.", "仪式香槟军刀的钝背已紧贴大瓶香槟玻璃合模线！再点一次利落挥刀削开瓶口。", ok: true)
            } else if selectedItem == "sabreBlade" || selectedItem == "brassHilt" {
                SoundManager.shared.playErrorThud(); HapticsManager.shared.lockedError()
                say("Bare tang lacks balance for clean sabrage! Combine Engraved Sabre Blade + Napoleon Brass Hilt in your toolbox first.", "裸露刀茎缺乏配重无法完成军刀开瓶！请先在工具箱将「雕花精钢香槟军刀刃」与「拿破仑黄铜刀柄护手」组合。")
            } else {
                SoundManager.shared.playErrorThud(); HapticsManager.shared.lockedError()
                say("A chilled wax-sealed reserve Magnum rests inside the pivoted pupitre niche! Pick Ceremonial Champagne Sabre from your toolbox first.", "转瓶架暗格中静卧着一瓶冰镇蜡封珍藏大瓶香槟！请先在工具箱选中「仪式香槟军刀」。")
            }
        case "r59_strikeMagnum":
            performPropTurn(propID: "r59_sabre_in") {
                self.flags.insert("r59_magnum_sabred"); self.hintSpot = nil
                SoundManager.shared.playSteamHiss(); SoundManager.shared.playUnlockChime(); HapticsManager.shared.unlockSuccess()
                self.say("Crisp sabrage stroke sheared the glass lip in one clean pop! A Wrought-Iron Cellar Key slides out from the hollow neck cavity!", "利落一击削落瓶口伴随清脆气响！中空瓶颈暗槽滑出一把「锻铁地窖门钥匙」！", ok: true)
            }
        case "r59_takeCellarKey":
            flags.insert("r59_key_taken"); hintSpot = nil; addItem("cellarGateKey")
        case "r59_inspectPupitre":
            SoundManager.shared.playBrassClick()
            say("All four oak pupitre rows are calibrated and the Magnum is sabred — unlock the wrought-iron cellar gate!", "橡木转瓶架已校准且大瓶香槟已削开——快用「锻铁地窖门钥匙」打开地窖铁门！", ok: true)
        case "r59_insertCellarKey":
            if selectedItem == "cellarGateKey" {
                removeItem("cellarGateKey"); flags.insert("r59_door_key_in"); hintSpot = nil
                SoundManager.shared.playBrassClick(); HapticsManager.shared.heavyMechanism()
                say("Inserted Wrought-Iron Cellar Key into the antique iron padlock! Tap again to unclasp the gate & ascend into Reims.", "锻铁地窖门钥匙已插进古董铁挂锁！再点一次转动开锁走出香槟白垩岩地窖。", ok: true)
            } else {
                SoundManager.shared.playErrorThud(); HapticsManager.shared.lockedError()
                say("Heavy wrought-iron vineyard gate is padlocked shut. Pick Wrought-Iron Cellar Key from your toolbox first!", "锻铁地窖大门挂锁紧扣，请先在工具箱选中「锻铁地窖门钥匙」！")
            }
        case "r59_turnCellarKey":
            performPropTurn(propID: "r59_ckey_in") {
                self.flags.insert("r59_door_open"); self.hintSpot = nil
                self.say("Iron padlock unclasped! The wrought-iron gate swings open toward sunlit Reims chalk stairs — Room 59 escaped!", "铁挂锁清脆弹开！锻铁大门敞向兰斯阳光石阶——第 59 室逃脱成功！", ok: true)
                self.markRoomEscaped()
            }

        // === ROOM 60: Salon Prive Monte Carlo ===
        case "r60_openHouseRules":
            SoundManager.shared.playBrassClick(); overlay = .r60HouseRules
        case "r60_takeRakeHead":
            flags.insert("r60_rake_head_taken"); hintSpot = nil; addItem("brassCroupierRake")
        case "r60_openRouletteWheel":
            SoundManager.shared.playBrassClick(); overlay = .r60RouletteWheel
        case "r60_takeMahoganyShaft":
            flags.insert("r60_shaft_taken"); hintSpot = nil; addItem("mahoganyShaft")
        case "r60_combineRake":
            if flags.contains("r60_rake_built") {
                say("Full-Length Croupier Rake is already threaded tight!", "荷官长柄筹码耙已经旋紧装配好了！")
            } else if (selectedItem == "mahoganyShaft" || selectedItem == "brassCroupierRake") && inv.contains("mahoganyShaft") && inv.contains("brassCroupierRake") {
                removeItem("mahoganyShaft"); removeItem("brassCroupierRake")
                flags.insert("r60_rake_built")
                if !inv.contains("croupierRake") { inv.append("croupierRake") }
                overlay = nil; hintSpot = nil
                SoundManager.shared.playCraft(); HapticsManager.shared.unlockSuccess()
                say("Screwed Threaded Mahogany Rake Shaft firmly into the Brass Croupier Rake Head ferrule! Full-Length Croupier Rake added to toolbox.", "螺纹红木耙柄稳稳旋入黄铜筹码耙头螺套！「荷官长柄筹码耙」已入工具箱。", ok: true)
            } else {
                SoundManager.shared.playErrorThud(); HapticsManager.shared.lockedError()
                say("Pick Threaded Mahogany Rake Shaft from your right toolbox first, then tap Brass Croupier Rake Head above!", "请先点右侧工具箱选中「螺纹红木耙柄」，再点击上方黄铜荷官筹码耙头装配！")
            }
        case "r60_hookShroud":
            if selectedItem == "croupierRake" {
                removeItem("croupierRake"); flags.insert("r60_rake_hooked"); hintSpot = nil
                SoundManager.shared.playBrassClick(); HapticsManager.shared.heavyMechanism()
                say("Extended Full-Length Croupier Rake across the emerald baize and hooked the weighted velvet shroud ring! Tap again to pull the shroud aside.", "荷官长柄筹码耙越过祖母绿台呢稳稳勾住绒布铜环！再点一次拉开丝绒幕布露出全部底牌与公共牌。", ok: true)
            } else if selectedItem == "brassCroupierRake" || selectedItem == "mahoganyShaft" {
                SoundManager.shared.playErrorThud(); HapticsManager.shared.lockedError()
                say("You can't reach the center shroud ring with an unassembled part! Combine Brass Croupier Rake Head + Mahogany Shaft in your toolbox first.", "零散部件够不到牌桌中央的幕布铜环！请先在工具箱将「黄铜荷官筹码耙头」与「螺纹红木耙柄」组合。")
            } else {
                SoundManager.shared.playErrorThud(); HapticsManager.shared.lockedError()
                say("A weighted velvet shroud covers the center Hold'em pot across the wide emerald table. Pick Full-Length Croupier Rake from your toolbox first!", "宽大牌桌中央的德州扑克台面被沉重丝绒幕布罩住。请先在工具箱选中「荷官长柄筹码耙」！")
            }
        case "r60_pullShroud":
            performPropTurn(propID: "r60_rake_in") {
                self.flags.insert("r60_poker_revealed"); self.hintSpot = nil
                SoundManager.shared.playSteamHiss(); SoundManager.shared.playUnlockChime(); HapticsManager.shared.unlockSuccess()
                self.say("Pulled the weighted velvet shroud clean off the Hold'em table! Full 5-card double-paired board and all four VIP seats' hole cards are now exposed!", "丝绒幕布应声滑落！双公对五张公共牌与四位贵宾的底牌悉数展现！", ok: true)
                self.overlay = .r60PokerTable
            }
        case "r60_openPokerTable":
            SoundManager.shared.playBrassClick(); overlay = .r60PokerTable
        case "r60_openTopDialKeypad":
            keypadInput = ""; keypadError = false; SoundManager.shared.playBrassClick()
            overlay = .keypad(
                id: "r60_top_dial", targetCode: "4935", digits: 4,
                titleEN: "Croupier Chip-Tray Top Dial", titleZH: "荷官筹码盘顶盖密码锁",
                subEN: "Enter [Ivory Ball 19 Opposite 2-Pocket Sum][Gold Ball 36 Opposite 2-Pocket Sum].",
                subZH: "输入欧式单零轮盘 [象牙球19对径双格之和][金球36对径双格之和]。",
                labels: ["I1", "I2", "G1", "G2"]
            )
        case "r60_openInnerSafeKeypad":
            keypadInput = ""; keypadError = false; SoundManager.shared.playBrassClick()
            overlay = .keypad(
                id: "r60_inner_safe", targetCode: "4926", digits: 4,
                titleEN: "Recessed Salon Inner Brass Safe", titleZH: "沙龙内嵌黄铜保险箱",
                subEN: "Rank the 4 VIP Texas Hold'em Seat Numbers strictly from 1st (strongest 5-card hand) to 4th (weakest).",
                subZH: "按德州扑克最佳五张牌牌力由强到弱（第 1 名 → 第 4 名）依次输入四位贵宾座位号。",
                labels: ["1st", "2nd", "3rd", "4th"]
            )
        case "r60_takeMonteCarloKey":
            flags.insert("r60_key_taken"); hintSpot = nil; addItem("monteCarloKey")
        case "r60_inspectPodium":
            SoundManager.shared.playBrassClick()
            say("Both the chip-tray cover and recessed brass safe are open — unlock the gilded Monte Carlo double doors!", "红木筹码盘与内嵌保险箱均已开启——快用「贵宾沙龙鎏金钥匙」打开鎏金双开门！", ok: true)
        case "r60_insertMonteCarloKey":
            if selectedItem == "monteCarloKey" {
                removeItem("monteCarloKey"); flags.insert("r60_door_key_in"); hintSpot = nil
                SoundManager.shared.playBrassClick(); HapticsManager.shared.heavyMechanism()
                say("Inserted Salon Privé Gilded Key into the ornate bronze French lock! Tap again to unbolt the double doors.", "贵宾沙龙鎏金钥匙已插进法式青铜锁孔！再点一次转动撤栓步出蒙特卡洛露台。", ok: true)
            } else {
                SoundManager.shared.playErrorThud(); HapticsManager.shared.lockedError()
                say("Gilded Monte Carlo double doors are bolted. Pick Salon Privé Gilded Key from your toolbox first!", "蒙特卡洛鎏金双开门紧锁着，请先在工具箱选中「贵宾沙龙鎏金钥匙」！")
            }
        case "r60_turnMonteCarloKey":
            performPropTurn(propID: "r60_mkey_in") {
                self.flags.insert("r60_door_open"); self.hintSpot = nil
                self.say("Bronze French latch glides free! Gilded double doors open onto the moonlit Mediterranean terrace — Room 60 escaped!", "法式青铜门栓顺滑撤回！鎏金双开门敞向地中海月色露台——第 60 室逃脱成功！", ok: true)
                self.markRoomEscaped()
            }

        // === ROOM 61: The Grand Concierge Desk ===
        case "r61_openGuestLedger":
            SoundManager.shared.playBrassClick(); overlay = .r61GuestLedger
        case "r61_takeCrankShaft":
            flags.insert("r61_shaft_taken"); hintSpot = nil; addItem("brassCrankShaft")
        case "r61_openPigeonholeRack":
            SoundManager.shared.playBrassClick(); overlay = .r61PigeonholeRack
        case "r61_inspectEmptyTube":
            SoundManager.shared.playBrassClick()
            say("The brass pneumatic dispatch tube is silent and empty. Route all 4 golden VIP keys onto the 6×9 pigeonhole rack to trigger the return canister!", "黄铜气动传信筒目前空空如也。请先按双模数公式在 6×9 钥匙架挂准全部四把贵宾钥匙以触发回传筒！")
        case "r61_readDispatchSlip":
            SoundManager.shared.playBrassClick()
            overlay = .note(
                titleEN: "Pneumatic Canister Dispatch Slip", titleZH: "气动传信筒回传调度单",
                subEN: "DESK 61 · DUMBWAITER INTERVAL FORMULA", subZH: "61 号礼宾台 · 传菜升降梯区间密码规则",
                bodyEN: "GRAND HOTEL NIGHT-AUDIT DISPATCH SLIP:\n\nUse the July Penthouse Wing Guest Ledger (Check-in S to Check-out E occupies half-open nights S through E − 1):\n\n  DUMBWAITER 4-DIGIT LOCK:\n  • Digits 1–2: Unique Peak Night Day in July (2 digits, e.g. 08)\n  • Digit 3:    Maximum Simultaneous Guests on that peak night\n  • Digit 4:    Total Nights with ≥ 4 Simultaneous Guests\n\nCombine the Spoked Brass Pulley Wheel from this canister with your Dumbwaiter Pulley Shaft to hoist the oak shutter once unlocked!",
                bodyZH: "大酒店夜审气动回传调度单：\n\n依据《1928 宾客登记簿》七月顶层套房入住表（入住日 S 至退房日 E 占用半开区间 [S, E) 共 S 到 E−1 晚）：\n\n  传菜升降梯四位密码：\n  • 第 1–2 位：唯一客流峰值夜日期（两位，如 08）\n  • 第 3 位：峰值当晚同时在住宾客人数\n  • 第 4 位：同时在住人数 ≥ 4 人的总晚数\n\n记得取出气动筒里的「黄铜辐条手轮」，与「传菜梯滑轮方轴」组合摇开橡木传菜井！"
            )
        case "r61_takePulleyWheel":
            flags.insert("r61_wheel_taken"); hintSpot = nil; addItem("brassCrankWheel")
        case "r61_combineCrank":
            if flags.contains("r61_crank_built") {
                say("Dumbwaiter Hoist Crank is already keyed together!", "传菜梯升降摇柄已经装配紧固了！")
            } else if (selectedItem == "brassCrankWheel" || selectedItem == "brassCrankShaft") && inv.contains("brassCrankWheel") && inv.contains("brassCrankShaft") {
                removeItem("brassCrankWheel"); removeItem("brassCrankShaft")
                flags.insert("r61_crank_built")
                if !inv.contains("dumbwaiterCrank") { inv.append("dumbwaiterCrank") }
                overlay = nil; hintSpot = nil
                SoundManager.shared.playCraft(); HapticsManager.shared.unlockSuccess()
                say("Keyed Spoked Brass Pulley Wheel onto the Dumbwaiter Pulley Shaft! Dumbwaiter Hoist Crank added to toolbox.", "黄铜辐条手轮稳稳契入滑轮方轴键槽！「传菜梯升降摇柄」已入工具箱。", ok: true)
            } else {
                SoundManager.shared.playErrorThud(); HapticsManager.shared.lockedError()
                say("Pick Spoked Brass Pulley Wheel from your right toolbox first, then tap Dumbwaiter Pulley Shaft above!", "请先点右侧工具箱选中「黄铜辐条手轮」，再点击上方传菜梯滑轮方轴装配！")
            }
        case "r61_openDumbwaiterKeypad":
            keypadInput = ""; keypadError = false; SoundManager.shared.playBrassClick()
            overlay = .keypad(
                id: "r61_dumbwaiter", targetCode: "0853", digits: 4,
                titleEN: "Oak Dumbwaiter Brass Dial", titleZH: "橡木传菜梯黄铜密码锁",
                subEN: "Enter [Peak Night Day (2 digits)][Max Guests][Nights with ≥ 4 Guests] from the July ledger.",
                subZH: "输入七月入住区间扫描结果：[峰值夜日期两位][最大同时人数][≥4 人晚数]。",
                labels: ["P1", "P2", "Max", "4+"]
            )
        case "r61_seatDumbwaiterCrank":
            if selectedItem == "dumbwaiterCrank" {
                removeItem("dumbwaiterCrank"); flags.insert("r61_crank_in"); hintSpot = nil
                SoundManager.shared.playBrassClick(); HapticsManager.shared.heavyMechanism()
                say("Seated Dumbwaiter Hoist Crank squarely onto the unlocked brass hoist arbor! Tap again to wind the oak shutter upward.", "传菜梯升降摇柄已套牢解锁后的黄铜主轴！再点一次摇升橡木传菜井闸门。", ok: true)
            } else if selectedItem == "brassCrankShaft" || selectedItem == "brassCrankWheel" {
                SoundManager.shared.playErrorThud(); HapticsManager.shared.lockedError()
                say("You need the full crank for torque! Combine Dumbwaiter Pulley Shaft + Spoked Brass Pulley Wheel in your toolbox first.", "单个零件无法摇动沉重的传菜梯配重！请先在工具箱将「传菜梯滑轮方轴」与「黄铜辐条手轮」组合。")
            } else {
                SoundManager.shared.playErrorThud(); HapticsManager.shared.lockedError()
                say("The 0853 lock released the square hoist arbor, but the crank is missing. Pick Dumbwaiter Hoist Crank from your toolbox first!", "0853 密码已释放方轴，但缺少摇柄。请先在工具箱选中「传菜梯升降摇柄」！")
            }
        case "r61_windDumbwaiter":
            performPropTurn(propID: "r61_crank_seated") {
                self.flags.insert("r61_dumbwaiter_open"); self.hintSpot = nil
                SoundManager.shared.playGearMesh(); SoundManager.shared.playUnlockChime(); HapticsManager.shared.unlockSuccess()
                self.say("Wound the oak dumbwaiter shutter high (wide view updated)! The lit brass service cab holds the Grand Lobby Master Key!", "橡木传菜井闸门轰隆升起（全景已同步）！明亮的黄铜轿厢托盘上放着「大堂黄铜总钥匙」！", ok: true)
            }
        case "r61_takeLobbyKey":
            flags.insert("r61_key_taken"); hintSpot = nil; addItem("lobbyMasterKey")
        case "r61_inspectDumbwaiter":
            SoundManager.shared.playBrassClick()
            say("The illuminated brass dumbwaiter cab stands open — unlock the brass-grilled grand lobby exit door!", "橡木传菜井已敞开——快用「大堂黄铜总钥匙」打开黄铜格栅大堂门！", ok: true)
        case "r61_insertLobbyKey":
            if selectedItem == "lobbyMasterKey" {
                removeItem("lobbyMasterKey"); flags.insert("r61_door_key_in"); hintSpot = nil
                SoundManager.shared.playBrassClick(); HapticsManager.shared.heavyMechanism()
                say("Inserted Grand Lobby Master Key into the gilded mortise lock! Tap again to unbolt the brass-grilled exit.", "大堂黄铜总钥匙已插进鎏金插芯锁！再点一次转动开门走出 1928 传奇大酒店。", ok: true)
            } else {
                SoundManager.shared.playErrorThud(); HapticsManager.shared.lockedError()
                say("Brass-grilled lobby exit door is locked. Pick Grand Lobby Master Key from your toolbox first!", "黄铜格栅大堂门紧锁着，请先在工具箱选中「大堂黄铜总钥匙」！")
            }
        case "r61_turnLobbyKey":
            performPropTurn(propID: "r61_lkey_in") {
                self.flags.insert("r61_door_open"); self.hintSpot = nil
                self.say("Gilded brass grill unbolted! The 1928 Grand Hotel marble foyer gleams ahead — Room 61 escaped!", "黄铜格栅门栓回缩！1928 年欧洲大酒店大理石正厅豁然展现——第 61 室逃脱成功！", ok: true)
                self.markRoomEscaped()
            }

        // === ROOM 62: The Hinoki Kaiseki Kitchen ===
        case "r62_readCourseCard":
            SoundManager.shared.playBrassClick()
            overlay = .note(
                titleEN: "Kyoto Kaiseki Course-Order Menu Card", titleZH: "京都怀石料理四季菜单卡",
                subEN: "KITCHEN 62 · SHUN VESSEL KILN PROTOCOL", subZH: "62 号厨房 · 旬味器皿与窑号顺序",
                bodyEN: "KAISEKI FOUR-COURSE PROGRESSION:\n  1st Course: Sakizuke (Appetizer)\n  2nd Course: Wanmono (Lidded Broth)\n  3rd Course: Yakimono (Charcoal-Grilled)\n  4th Course: Gohan (Clay-Pot Rice)\n\nFOUR REGISTERED CERAMIC VESSELS:\n  • Celadon Bowl (#3)    • Oribe Dish (#5)\n  • Bamboo Basket (#7)   • Lacquer Box (#8)\n\nCross-reference the Tokonoma Calligraphy Scroll to assign each Season, Shun Ingredient, Vessel Kiln Number, and Course, then enter the 4 Kiln Numbers in Course Order (1st → 2nd → 3rd → 4th) on the clay hearth drawer!",
                bodyZH: "京都怀石四道上菜顺序：\n  第一道：先付 (Sakizuke)\n  第二道：椀物 (Wanmono)\n  第三道：烧物 (Yakimono)\n  第四道：御饭 (Gohan)\n\n四件名窑器皿编号：\n  • 青瓷碗 (#3)    • 织部盘 (#5)\n  • 竹编篮 (#7)    • 漆器盒 (#8)\n\n结合床之间季节挂轴的八条规则推理四季、旬材、器皿与菜序，按上菜顺序（第 1 → 第 4 道）将四位窑号输入土锅灶台密码抽屉！"
            )
        case "r62_takeKumikoPin":
            flags.insert("r62_pin_taken"); hintSpot = nil; addItem("kumikoPin")
        case "r62_openTokonomaScroll":
            SoundManager.shared.playBrassClick(); overlay = .r62TokonomaScroll
        case "r62_openHearthKeypad":
            keypadInput = ""; keypadError = false; SoundManager.shared.playBrassClick()
            overlay = .keypad(
                id: "r62_hearth", targetCode: "3875", digits: 4,
                titleEN: "Clay Donabe Hearth Drawer", titleZH: "陶土土锅灶台密码抽屉",
                subEN: "Enter the 4 Vessel Kiln Numbers in Kaiseki Course Order (1:Sakizuke → 2:Wanmono → 3:Yakimono → 4:Gohan).",
                subZH: "按怀石上菜顺序（先付 → 椀物 → 烧物 → 御饭）输入四件器皿的窑号。",
                labels: ["1st", "2nd", "3rd", "4th"]
            )
        case "r62_takeHinokiWedge":
            flags.insert("r62_wedge_taken"); hintSpot = nil; addItem("hinokiWedge")
        case "r62_inspectHearth":
            SoundManager.shared.playBrassClick()
            say("The hearth spice drawer stands open — interlock Dovetail Joinery Spline + Carved Cedar Alignment Dowel in your toolbox!", "土锅灶台抽屉已开启——快在工具箱将「燕尾榫木契」与「雕花桧木定位销」榫卯组合！", ok: true)
        case "r62_combineKumiko":
            if flags.contains("r62_kumiko_key_built") {
                say("Interlocked Cedar Joinery Key is already doweled tight!", "榫卯组合木钥已经严丝合缝地卡牢了！")
            } else if (selectedItem == "kumikoPin" || selectedItem == "hinokiWedge") && inv.contains("kumikoPin") && inv.contains("hinokiWedge") {
                removeItem("kumikoPin"); removeItem("hinokiWedge")
                flags.insert("r62_kumiko_key_built")
                if !inv.contains("kumikoSlideKey") { inv.append("kumikoSlideKey") }
                overlay = nil; hintSpot = nil
                SoundManager.shared.playCraft(); HapticsManager.shared.unlockSuccess()
                say("Pinned Carved Cedar Alignment Dowel flush through the Dovetail Joinery Spline! Interlocked Cedar Joinery Key added to toolbox.", "雕花桧木定位销严丝合缝嵌入燕尾榫木契卯眼！「榫卯组合木钥」已入工具箱。", ok: true)
            } else {
                SoundManager.shared.playErrorThud(); HapticsManager.shared.lockedError()
                say("Pick Carved Cedar Alignment Dowel from your right toolbox first, then tap Dovetail Joinery Spline above!", "请先点右侧工具箱选中「雕花桧木定位销」，再点击上方燕尾榫木契组合！")
            }
        case "r62_tapKumiko":
            if selectedItem == "kumikoSlideKey" {
                removeItem("kumikoSlideKey"); flags.insert("r62_kumiko_key_in"); hintSpot = nil
                SoundManager.shared.playBrassClick(); HapticsManager.shared.heavyMechanism()
                say("Seated Interlocked Cedar Joinery Key into the kumiko side dovetail! The jammed hinoki tracks click free — tap the box again to slide the red-cedar key block out!", "榫卯组合木钥已卡入组子木盒侧面燕尾槽，锁死的木轨清脆松脱！再点一次木盒展开 5×5 滑块机关。", ok: true)
            } else if selectedItem == "kumikoPin" || selectedItem == "hinokiWedge" {
                SoundManager.shared.playErrorThud(); HapticsManager.shared.lockedError()
                say("An incomplete joinery piece won't engage the dovetail release! Combine Dovetail Joinery Spline + Cedar Alignment Dowel in your toolbox first.", "零散木件无法顶开燕尾暗闩！请先在工具箱将「燕尾榫木契」与「雕花桧木定位销」组合。")
            } else {
                SoundManager.shared.playBrassClick(); overlay = .r62KumikoBox
            }
        case "r62_openKumikoBox":
            SoundManager.shared.playBrassClick(); overlay = .r62KumikoBox
        case "r62_takeShojiKey":
            flags.insert("r62_key_taken"); hintSpot = nil; addItem("shojiLatchKey")
        case "r62_inspectKumiko":
            SoundManager.shared.playBrassClick()
            say("The 5×5 kumiko himitsu-bako lid rests open — part the indigo noren curtain and unlock the slatted cedar shoji exit!", "组子机关盒已开启——快去拨开靛蓝暖帘，用「暖帘拉门铜钥」推开桧木格栅拉门！", ok: true)
        case "r62_partNoren":
            flags.insert("r62_noren_parted"); hintSpot = nil
            SoundManager.shared.playSteamHiss(); HapticsManager.shared.brassTap()
            say("Parted the indigo dyed linen noren curtain aside (wide view updated), exposing the recessed brass flush mortise on the cedar shoji screen!", "拨开靛蓝麻布暖帘（全景已同步），露出桧木格栅拉门上的暗嵌黄铜锁孔！", ok: true)
        case "r62_insertShojiKey":
            if selectedItem == "shojiLatchKey" {
                removeItem("shojiLatchKey"); flags.insert("r62_door_key_in"); hintSpot = nil
                SoundManager.shared.playBrassClick(); HapticsManager.shared.heavyMechanism()
                say("Inserted Brass Noren Partition Key into the flush cedar mortise! Tap again to turn & slide the shoji screen open.", "暖帘拉门铜钥已插进桧木暗嵌锁孔！再点一次转动并推开格栅拉门。", ok: true)
            } else {
                SoundManager.shared.playErrorThud(); HapticsManager.shared.lockedError()
                say("The slatted cedar shoji latch is locked tight beneath the parted noren. Pick Brass Noren Partition Key from your toolbox first!", "暖帘后的桧木拉门暗锁紧扣，请先在工具箱选中「暖帘拉门铜钥」！")
            }
        case "r62_turnShojiKey":
            performPropTurn(propID: "r62_skey_in") {
                self.flags.insert("r62_door_open"); self.hintSpot = nil
                self.say("Brass latch clicked clear and the slatted hinoki shoji glides open onto a tranquil Kyoto moss garden — Room 62 escaped!", "黄铜暗锁清脆解开，桧木拉门轻滑敞向静谧的京都苔庭——第 62 室逃脱成功！", ok: true)
                self.markRoomEscaped()
            }

        // === ROOM 63: Atelier d'Horlogerie Geneve ===
        case "r63_readObservatoryPlaque":
            SoundManager.shared.playBrassClick()
            overlay = .note(
                titleEN: "Geneva Observatory 500-Day Perpetual Plaque", titleZH: "日内瓦天文台 500 天万年历校准铭牌",
                subEN: "VAULT 63 · STRICT GREGORIAN LEAP CAM", subZH: "63 号制表金库 · 格里高利闰年凸轮规范",
                bodyEN: "GENEVA OBSERVATORY GRAND COMPLICATION BENCHMARK:\n\nCalibrate the 4-window Mechanical Perpetual Calendar:\n  [Leap Cam (L / 1 / 2 / 3)  ·  Month  ·  Date  ·  Weekday]\n\nto the EXACT date 500 DAYS AFTER:\n  Wednesday, February 28, 2024\n\n• Follow strict Gregorian rules (2024 is a leap year with 366 days).\n• Leap Cam states: L = leap year, 1 = +1 yr, 2 = +2 yr, 3 = +3 yr.\n• Advance weekday modulo 7 from Wednesday.\n\nNotice the latent thumbprint smudged across the sapphire watch crystal on this bench — dust & lift it once you unlock the calendar drawer!",
                bodyZH: "日内瓦天文台大复杂万年历校准标准：\n\n请将四窗机械万年历：\n  [闰年凸轮 (L / 1 / 2 / 3) · 月份 · 日期 · 星期]\n\n精准校准至以下基准日之后「整整 500 天」：\n  2024 年 2 月 28 日（星期三）\n\n• 严格遵循格里高利历（2024 年为闰年，全年 366 天）。\n• 闰年凸轮：L = 闰年，1 = 闰后第 1 年，2 = 第 2 年，3 = 第 3 年。\n• 星期按 500 mod 7 由星期三顺推。\n\n注意台面蓝宝石表镜上留有制表大师的模糊拇指印——打开万年历抽屉取出石墨粉刷即可拓印！"
            )
        case "r63_takeWatchCrystal":
            flags.insert("r63_crystal_taken"); hintSpot = nil; addItem("smudgedCrystal")
        case "r63_openPerpetualCal":
            SoundManager.shared.playBrassClick(); overlay = .r63PerpetualCal
        case "r63_takeGraphiteBrush":
            flags.insert("r63_brush_taken"); hintSpot = nil; addItem("graphiteBrush")
        case "r63_combinePrint":
            if flags.contains("r63_print_lifted") {
                say("Master Watchmaker's Lifted Print is already sealed cleanly onto silicone transfer film!", "制表大师指纹拓膜已经完整提取好了！")
            } else if (selectedItem == "graphiteBrush" || selectedItem == "smudgedCrystal") && inv.contains("graphiteBrush") && inv.contains("smudgedCrystal") {
                removeItem("graphiteBrush"); removeItem("smudgedCrystal")
                flags.insert("r63_print_lifted")
                if !inv.contains("liftedPrintFilm") { inv.append("liftedPrintFilm") }
                overlay = nil; hintSpot = nil
                SoundManager.shared.playCraft(); HapticsManager.shared.unlockSuccess()
                say("Dusted fine graphite across the sapphire crystal and peeled an ultra-crisp thumbprint! Master Watchmaker's Lifted Print added to toolbox.", "细密石墨粉显影出清晰的制表大师拇指纹，胶膜完美拓印！「制表大师指纹拓膜」已入工具箱。", ok: true)
            } else {
                SoundManager.shared.playErrorThud(); HapticsManager.shared.lockedError()
                say("Pick Graphite Powder & Lifting Tape Kit from your right toolbox first, then tap Smudged Watch Crystal above!", "请先点右侧工具箱选中「石墨粉刷与拓印胶膜」，再点击上方蓝宝石表镜拓印！")
            }
        case "r63_openTourbillonScope":
            SoundManager.shared.playBrassClick(); overlay = .r63TourbillonScope
        case "r63_openCaseKeypad":
            keypadInput = ""; keypadError = false; SoundManager.shared.playBrassClick()
            overlay = .keypad(
                id: "r63_case", targetCode: "6845", digits: 4,
                titleEN: "Biometric Glass Pedestal Movement Keypad", titleZH: "生物识别玻璃展柜机芯密码盘",
                subEN: "Audit functional ruby bearings in Calibre 63 energy-flow order: [Twin Barrel][Going Train][Escapement][Balance].",
                subZH: "按 63 号陀飞轮能量传递顺序输入各组功能红宝石轴承数：[双发条盒][传动轮系][擒纵机构][摆轮游丝]。",
                labels: ["Bar", "Trn", "Esc", "Bal"]
            )
        case "r63_placePrintFilm":
            if selectedItem == "liftedPrintFilm" {
                removeItem("liftedPrintFilm"); flags.insert("r63_print_placed"); hintSpot = nil
                SoundManager.shared.playBrassClick(); HapticsManager.shared.heavyMechanism()
                say("Pressed Master Watchmaker's Lifted Print flush onto the glowing optical biometric scanner! Tap again to trigger the hydraulic lift.", "制表大师指纹拓膜已平整贴合光学指纹仪！再点一次触发认证并启动液压升起玻璃罩。", ok: true)
            } else if selectedItem == "smudgedCrystal" || selectedItem == "graphiteBrush" {
                SoundManager.shared.playErrorThud(); HapticsManager.shared.lockedError()
                say("The optical reader can't read a curved sapphire crystal directly! Dust & lift the print with your Graphite Kit in the toolbox first.", "光学指纹仪无法直接读取曲面表镜！请先在工具箱用「石墨粉刷与拓印胶膜」将指纹拓印到平面胶膜上。")
            } else {
                SoundManager.shared.playErrorThud(); HapticsManager.shared.lockedError()
                say("Movement keypad 6845 verified, now awaiting Master Watchmaker biometric match! Pick Master Watchmaker's Lifted Print from your toolbox first.", "机芯密码 6845 已通过，正在等待大师指纹生物识别！请先在工具箱选中「制表大师指纹拓膜」。")
            }
        case "r63_liftGlassCase":
            performPropTurn(propID: "r63_print_in") {
                self.flags.insert("r63_case_open"); self.hintSpot = nil
                SoundManager.shared.playSteamHiss(); SoundManager.shared.playUnlockChime(); HapticsManager.shared.unlockSuccess()
                self.say("Optical biometric match 99.8%! Steel hydraulic pistons elevate the bullet-resistant dome in warm gold light (wide view updated), revealing the Platinum Vault Winding Key!", "指纹比对 99.8% 通过！液压活塞在暖金灯光中升起防弹玻璃罩（全景已同步），露出「铂金金库上链钥匙」！", ok: true)
            }
        case "r63_takeVaultKey":
            flags.insert("r63_key_taken"); hintSpot = nil; addItem("vaultChronometerKey")
        case "r63_inspectCase":
            SoundManager.shared.playBrassClick()
            say("The bullet-resistant dome stands elevated — unlock the Geneva steel vault door with your Platinum Vault Winding Key!", "防弹玻璃罩已升起——快用「铂金金库上链钥匙」打开日内瓦制表金库门！", ok: true)
        case "r63_insertVaultKey":
            if selectedItem == "vaultChronometerKey" {
                removeItem("vaultChronometerKey"); flags.insert("r63_door_key_in"); hintSpot = nil
                SoundManager.shared.playBrassClick(); HapticsManager.shared.heavyMechanism()
                say("Seated Platinum Vault Winding Key onto the precision square door arbor! Tap again to wind 360° & retract the locking lugs.", "铂金金库上链钥匙已套上精密方轴！再点一次旋转 360° 撤回全部锁舌。", ok: true)
            } else {
                SoundManager.shared.playErrorThud(); HapticsManager.shared.lockedError()
                say("Geneva haute-horlogerie steel vault door is locked. Pick Platinum Vault Winding Key from your toolbox first!", "日内瓦高级制表金库钢门紧锁着，请先在工具箱选中「铂金金库上链钥匙」！")
            }
        case "r63_turnVaultKey":
            performPropTurn(propID: "r63_vkey_in") {
                self.flags.insert("r63_door_open"); self.hintSpot = nil
                self.say("Swiss-milled locking lugs retract with chronometer precision! The vault opens onto Rue du Rhône — Room 63 escaped!", "瑞士精铣锁舌如天文台表般丝滑回缩！金库大门敞向日内瓦罗纳街——第 63 室逃脱成功！", ok: true)
                self.markRoomEscaped()
            }

        // === ROOM 64: No. 14 Savile Row ===
        case "r64_readJacketCards":
            SoundManager.shared.playBrassClick()
            overlay = .note(
                titleEN: "Savile Row Breast-Pocket IWTO & Optics Cards", titleZH: "萨维尔街礼服胸袋 IWTO 与光学密卡",
                subEN: "PARLOR 64 · SUPER S WOOL & 60° MIRROR PARITY", subZH: "64 号试衣间 · 羊毛支数与三面镜奇偶反转",
                bodyEN: "CARD 1 — IWTO SUPER S WOOL GRADING:\n• Super 100s = 18.75 µm; every 0.5 µm FINER raises grade by +10s:\n  Super S = 100 + 20 × (18.75 − microns)\n• Arrange the 4 Swatch Cabinet Tag Digits from COARSEST to FINEST:\n  Super 120s → Super 140s → Super 160s → Super 180s\n\nCARD 2 — TRIPTYCH TAILOR MIRROR OPTICS:\n• Two angled wings at interior angle α form N = (360 / α) − 1 reflections.\n• Lock both wings to the unique angle yielding EXACTLY N = 5 reflections.\n• Along the vertical sightline:\n  – 1× (odd-bounce) 7-segment chalk digits are horizontally MIRROR-REVERSED (5 ↔ 2).\n  – 2× (even-bounce) reflections remain UN-FLIPPED!",
                bodyZH: "卡片一 — IWTO 超细羊毛支数标准：\n• Super 100s = 18.75 微米；纤维每细 0.5 微米支数提高 +10s：\n  Super S = 100 + 20 × (18.75 − 微米数)\n• 将样本柜四枚黄铜标号按「最粗 → 最细」排序：\n  Super 120s → Super 140s → Super 160s → Super 180s\n\n卡片二 — 三面定制立镜光学法则：\n• 两面夹角 α 的平面镜产生 N = (360 / α) − 1 个虚像。\n• 将左右镜翼锁定在恰好产生 N = 5 个虚像的唯一角度。\n• 中轴视差密码中：\n  – 1×（奇数次反射）七段划粉数字会左右镜像翻转（5 ↔ 2）。\n  – 2×（偶数次反射）数字保持正向不变！"
            )
        case "r64_takeProtractorPin":
            flags.insert("r64_pin_taken"); hintSpot = nil; addItem("brassProtractorPin")
        case "r64_openWoolSwatches":
            SoundManager.shared.playBrassClick(); overlay = .r64WoolSwatches
        case "r64_openSwatchesKeypad":
            keypadInput = ""; keypadError = false; SoundManager.shared.playBrassClick()
            overlay = .keypad(
                id: "r64_swatches", targetCode: "6924", digits: 4,
                titleEN: "Walnut Wool-Swatch Cabinet Lock", titleZH: "胡桃木羊毛样本柜密码锁",
                subEN: "Order Swatch Tag Digits from COARSEST to FINEST: Super 120s → 140s → 160s → 180s.",
                subZH: "按羊毛由粗到细（Super 120s → 140s → 160s → 180s）依次输入四格黄铜标号。",
                labels: ["120", "140", "160", "180"]
            )
        case "r64_takeHingeBow":
            flags.insert("r64_bow_taken"); hintSpot = nil; addItem("hingeTorqueBow")
        case "r64_combineHinge":
            if flags.contains("r64_hinge_key_built") {
                say("Calibrated Mirror Hinge Key is already pinned together!", "校准试衣镜调角匙已经装配完毕！")
            } else if (selectedItem == "hingeTorqueBow" || selectedItem == "brassProtractorPin") && inv.contains("hingeTorqueBow") && inv.contains("brassProtractorPin") {
                removeItem("hingeTorqueBow"); removeItem("brassProtractorPin")
                flags.insert("r64_hinge_key_built")
                if !inv.contains("mirrorHingeKey") { inv.append("mirrorHingeKey") }
                overlay = nil; hintSpot = nil
                SoundManager.shared.playCraft(); HapticsManager.shared.unlockSuccess()
                say("Pinned Engraved Brass Key Handle onto the Mirror Hinge Locking Pin! Calibrated Mirror Hinge Key added to toolbox.", "雕花黄铜铰链匙柄稳稳套锁在试衣镜定角销上！「校准试衣镜调角匙」已入工具箱。", ok: true)
            } else {
                SoundManager.shared.playErrorThud(); HapticsManager.shared.lockedError()
                say("Pick Engraved Brass Key Handle from your right toolbox first, then tap Mirror Hinge Locking Pin above!", "请先点右侧工具箱选中「雕花黄铜铰链匙柄」，再点击上方定角销装配！")
            }
        case "r64_tapMirror":
            if selectedItem == "mirrorHingeKey" {
                removeItem("mirrorHingeKey"); flags.insert("r64_mirror_key_in"); hintSpot = nil
                SoundManager.shared.playBrassClick(); HapticsManager.shared.heavyMechanism()
                say("Seated Calibrated Mirror Hinge Key into the brass protractor hinge! Tap the triptych mirror again to swing both wings to the N = 5 angle.", "校准试衣镜调角匙已插入黄铜分度铰链！再点一次立镜调整左右镜翼至 N = 5 反射角。", ok: true)
            } else if selectedItem == "brassProtractorPin" || selectedItem == "hingeTorqueBow" {
                SoundManager.shared.playErrorThud(); HapticsManager.shared.lockedError()
                say("You need the full torque key to turn the heavy brass hinge! Combine Mirror Hinge Locking Pin + Engraved Brass Key Handle in your toolbox first.", "单凭零件拧不动沉重的黄铜立镜铰链！请先在工具箱将「试衣镜铰链定角销」与「雕花黄铜铰链匙柄」组合。")
            } else {
                SoundManager.shared.playBrassClick(); overlay = .r64TriptychMirror
            }
        case "r64_openTriptychMirror":
            SoundManager.shared.playBrassClick(); overlay = .r64TriptychMirror
        case "r64_openPedestalKeypad":
            keypadInput = ""; keypadError = false; SoundManager.shared.playBrassClick()
            overlay = .keypad(
                id: "r64_pedestal", targetCode: "2956", digits: 4,
                titleEN: "Velvet Bespoke Fitting Pedestal", titleZH: "天鹅绒定制试衣台密码锁",
                subEN: "Decode the 60° mirror vertical sightline (1× odd flips 5↔2; 2× even stays un-flipped).",
                subZH: "破译 60° 三面镜中轴数字（1× 奇数反射 5↔2 左右翻转，2× 偶数反射不变）。",
                labels: ["1x", "2x", "1x", "2x"]
            )
        case "r64_takeWardrobeKey":
            flags.insert("r64_key_taken"); hintSpot = nil; addItem("wardrobeToggleKey")
        case "r64_inspectPedestal":
            SoundManager.shared.playBrassClick()
            say("The fitting pedestal cubby stands open — use Savile Row Toggle Latch Key on the concealed oak wardrobe!", "试衣台暗格已敞开——快用「萨维尔暗门衣钩钥匙」开启右侧橡木衣柜暗门！", ok: true)
        case "r64_insertWardrobeKey":
            if selectedItem == "wardrobeToggleKey" {
                removeItem("wardrobeToggleKey"); flags.insert("r64_wardrobe_key_in"); hintSpot = nil
                SoundManager.shared.playBrassClick(); HapticsManager.shared.heavyMechanism()
                say("Inserted Savile Row Toggle Latch Key into the concealed brass coat-hook cylinder! Tap again to depress the hook & pivot the oak wardrobe.", "萨维尔暗门衣钩钥匙已插入衣柜内侧暗藏黄铜衣钩锁芯！再点一次下压衣钩旋开整座橡木衣柜。", ok: true)
            } else {
                SoundManager.shared.playErrorThud(); HapticsManager.shared.lockedError()
                say("The seamless English oak suit wardrobe conceals a brass coat-hook lock. Pick Savile Row Toggle Latch Key from your toolbox first!", "无缝橡木衣柜里藏着一只黄铜衣钩暗锁。请先在工具箱选中「萨维尔暗门衣钩钥匙」！")
            }
        case "r64_pivotWardrobe":
            performPropTurn(propID: "r64_wkey_in") {
                self.flags.insert("r64_wardrobe_open"); self.hintSpot = nil
                SoundManager.shared.playGearMesh()
                self.say("Coat-hook toggle depressed! The entire paneled English oak wardrobe pivots silently open onto a lit Mayfair passage (wide view updated) — Act VII Room 64 escaped!", "黄铜衣钩清脆下压！整面英式橡木衣柜无声旋开露出灯火温暖的梅菲尔密道（全景已同步）——第七幕第 64 室完美逃脱！", ok: true)
                self.markRoomEscaped()
            }

        // === ROOM 65: Antarctic Glaciology Ice-Core Lab ===
        case "r65_readDrillLog":
            SoundManager.shared.playBrassClick()
            overlay = .note(
                titleEN: "Dome C Stratigraphy & Thermodynamics Log", titleZH: "冰穹 C 冰芯地层与热力学日志",
                subEN: "LAB 65 · VOLCANIC DATING & MELT POWER", subZH: "65 号极地冷库 · 火山纪年与熔芯功率",
                bodyEN: "1. ICE-CORE STRATIGRAPHY DRILL LOG:\n• Surface Datum Year = 1986 CE\n• Stratum 1 (0.0 – 24.0 m):  8 cm/yr\n• Stratum 2 (24.0 – 51.5 m): 5 cm/yr\n• Stratum 3 (51.5 – 69.5 m): 3 cm/yr\nMount the Polarizing Core Loupe on the ice-core trough to confirm the target volcanic tephra band depth, then date its CE year (4 digits) for the Cryo-Archive Locker!\n\n2. THERMAL EXTRACTOR THERMODYNAMICS:\n• c_ice = 2100 J/(kg·K),   L_f = 334,000 J/kg\n• Required Constant Power:  P = (m·c·ΔT + m·L_f) / t\n• Over-wattage trips the breaker; read capsule mass, initial temp & melt time on the core specimen gauge!",
                bodyZH: "一、冰芯分段沉积速率日志：\n• 冰表基准年代 = 公元 1986 年\n• 第一层（0.0 – 24.0 m）：8 cm/年\n• 第二层（24.0 – 51.5 m）：5 cm/年\n• 第三层（51.5 – 69.5 m）：3 cm/年\n将「偏光冰芯显微镜」夹上冰芯观察槽测定目标火山灰深层，换算公元年份（四位）输入低温档案柜！\n\n二、热能熔芯热力学公式：\n• 冰比热容 c_ice = 2100 J/(kg·K)，熔解潜热 L_f = 334,000 J/kg\n• 恒定功率 P = (m·c·ΔT + m·L_f) / t\n• 超功率会触发断路器跳闸；请在冰芯槽读取冰囊质量、初温与限定熔解时间！"
            )
        case "r65_takeCoreLoupe":
            flags.insert("r65_loupe_taken"); hintSpot = nil; addItem("coreLoupe")
        case "r65_mountCoreLoupe":
            if selectedItem == "coreLoupe" {
                removeItem("coreLoupe"); flags.insert("r65_loupe_mounted"); hintSpot = nil
                SoundManager.shared.playBrassClick(); HapticsManager.shared.heavyMechanism()
                say("Clamped Polarizing Core Loupe squarely onto the backlit ice-core rail! Tap the ice core again to inspect the volcanic tephra layers & specimen gauge.", "偏光冰芯显微镜已卡紧在背光冰芯槽导轨上！再点一次冰芯槽读取火山灰深度与冰囊热力学参数。", ok: true)
            } else {
                SoundManager.shared.playErrorThud(); HapticsManager.shared.lockedError()
                say("Fine volcanic tephra layers inside the -35°C ice core are invisible to the naked eye! Pick Polarizing Core Loupe from your toolbox first.", "零下 35°C 冰芯中的细微火山灰层肉眼难以分辨！请先在工具箱选中「偏光冰芯显微镜」。")
            }
        case "r65_openCoreTrough":
            flags.insert("r65_core_read"); SoundManager.shared.playBrassClick(); overlay = .r65CoreTrough
        case "r65_openLockerKeypad":
            keypadInput = ""; keypadError = false; SoundManager.shared.playBrassClick()
            overlay = .keypad(
                id: "r65_locker", targetCode: "0536", digits: 4,
                titleEN: "Cryo-Archive Volcanic Epoch Locker", titleZH: "低温火山纪年档案柜",
                subEN: "Enter the 4-digit CE year of the 69.5 m volcanic ash spike (1986 CE minus total elapsed strata years).",
                subZH: "输入 69.5 米火山灰层对应的四位公元年份（1986 年减去三段沉积总年数）。",
                labels: ["Y1", "Y2", "Y3", "Y4"]
            )
        case "r65_takeCryoCell":
            flags.insert("r65_cell_taken"); hintSpot = nil; addItem("cryoCell")
        case "r65_inspectLocker":
            SoundManager.shared.playBrassClick()
            say("Cryo-archive locker stands open — pair the Lithium Cryo-Cell with the De-Icer Lance Barrel from the thermal extractor!", "低温档案柜已敞开——将「低温锂电池芯」与熔芯台取出的「除冰热枪枪管」组合！", ok: true)
        case "r65_openThermalExtractor":
            SoundManager.shared.playBrassClick(); overlay = .r65ThermalExtractor
        case "r65_takeLanceBarrel":
            flags.insert("r65_barrel_taken"); hintSpot = nil; addItem("lanceBarrel")
        case "r65_combineLance":
            if flags.contains("r65_lance_built") {
                say("Powered Thermal Lance is already charged and glowing amber!", "通电热能除冰枪已经通电待发了！")
            } else if (selectedItem == "cryoCell" || selectedItem == "lanceBarrel") && inv.contains("cryoCell") && inv.contains("lanceBarrel") {
                removeItem("cryoCell"); removeItem("lanceBarrel")
                flags.insert("r65_lance_built")
                if !inv.contains("thermalLance") { inv.append("thermalLance") }
                overlay = nil; hintSpot = nil
                SoundManager.shared.playCraft(); HapticsManager.shared.unlockSuccess()
                say("Locked Lithium Cryo-Cell into the De-Icer Lance Barrel breech! Powered Thermal Lance hums to life in your toolbox.", "低温锂电池芯啪嗒锁入除冰热枪尾仓！「通电热能除冰枪」已蓄能收入工具箱。", ok: true)
            } else {
                SoundManager.shared.playErrorThud(); HapticsManager.shared.lockedError()
                say("Pick Lithium Cryo-Cell from your right toolbox first, then tap De-Icer Lance Barrel above!", "请先点右侧工具箱选中「低温锂电池芯」，再点击上方除冰热枪枪管装配！")
            }
        case "r65_thawBulkhead":
            if selectedItem == "thermalLance" {
                removeItem("thermalLance"); flags.insert("r65_door_thawed"); hintSpot = nil
                SoundManager.shared.playSteamHiss(); HapticsManager.shared.heavyMechanism()
                say("Swept Powered Thermal Lance across the frozen locking dog collar — crystalline frost melts into steam and amber defrost beacons ignite (wide view updated)! Tap the red dog-wheel to open.", "通电热能除冰枪横扫冻死的舱门锁环——厚重冰霜化作蒸汽，琥珀除霜灯亮起（全景已同步）！再点一次旋转红色门轮开门。", ok: true)
            } else if selectedItem == "lanceBarrel" || selectedItem == "cryoCell" {
                SoundManager.shared.playErrorThud(); HapticsManager.shared.lockedError()
                say("An unpowered barrel can't melt -35°C glacial ice! Combine De-Icer Lance Barrel + Lithium Cryo-Cell in your toolbox first.", "未装电池的枪管无法融化零下 35°C 的坚冰！请先在工具箱将「除冰热枪枪管」与「低温锂电池芯」组合。")
            } else {
                SoundManager.shared.playErrorThud(); HapticsManager.shared.lockedError()
                say("Thick crystalline permafrost seals the red bulkhead dog-wheel solid! Pick Powered Thermal Lance from your toolbox first.", "厚重冰霜将红色气密舱门转轮彻底冻死！请先在工具箱选中「通电热能除冰枪」。")
            }
        case "r65_openBulkhead":
            performPropTurn(propID: "r65_lance_in") {
                self.flags.insert("r65_door_open"); self.hintSpot = nil
                SoundManager.shared.playGearMesh()
                self.say("Red bulkhead dog-wheel spins free! Heavy steel hatch swings open onto the sunlit Dome C Antarctic station corridor — Room 65 escaped!", "红色气密门轮畅快旋开！重型钢舱门敞向阳光耀眼的南极冰穹 C 科考廊道——第 65 室逃脱成功！", ok: true)
                self.markRoomEscaped()
            }

        // === ROOM 66: Deep-Earth Geothermal Shaft Control ===
        case "r66_readReturnSpec":
            SoundManager.shared.playBrassClick()
            overlay = .note(
                titleEN: "Deep-Earth Geothermal Loop & Shaft Spec", titleZH: "深地地热循环与竖井深度工况卡",
                subEN: "SHAFT 66 · −3.60 KM BOREHOLE CONTROL", subZH: "66 号地热井 · 地下 3.60 公里控制规程",
                bodyEN: "1. HEAT-EXCHANGER COOLING SPECIFICATION:\n• Geothermal Brine Inlet Temperature = 340°C\n• Required Turbine Return Temperature = 216°C\n• Five independent cooling-coil bays (ON or Bypass):\n  Bay 1 (−72°C) · Bay 2 (−46°C) · Bay 3 (−33°C) · Bay 4 (−19°C) · Bay 5 (−12°C)\nFit the Brass Valve Key onto seized Bay 1 to route the exact −124°C loop!\n\n2. STATION DEPTH PLAQUE:\n• Active Bulkhead Borehole Depth = 3.60 km\nExtrapolate the linear lithostatic pressure (in bar) on the Telemetry Console to release the Hex Drive Hub.",
                bodyZH: "一、铜制热交换冷却循环规程：\n• 深地卤水进液温度 = 340°C\n• 涡轮回流目标温度 = 216°C（需精确降温 124°C）\n• 五路独立冷却盘管（开启或旁路）：\n  1号 (−72°C) · 2号 (−46°C) · 3号 (−33°C) · 4号 (−19°C) · 5号 (−12°C)\n先用「黄铜阀门扳键」装上卡死的 1 号阀杆，再组合出精确 −124°C 回路！\n\n二、竖井深度铭牌：\n• 当前防爆舱门所在钻井深度 = 3.60 km\n在遥测台依线性岩石静压梯度外推 3.60 km 处的压力（bar）以取出「六角驱动轮毂」。"
            )
        case "r66_takeValveKey":
            flags.insert("r66_vkey_taken"); hintSpot = nil; addItem("valveKey")
        case "r66_tapManifold":
            if selectedItem == "valveKey" {
                removeItem("valveKey"); flags.insert("r66_valve_seated"); hintSpot = nil
                SoundManager.shared.playBrassClick(); HapticsManager.shared.heavyMechanism()
                say("Fitted Brass Valve Key squarely onto Bay 1's seized square stem! Tap the manifold again to route cooling bays to exact 216°C return.", "黄铜阀门扳键已卡牢 1 号冷却阀方杆！再点一次汇流阀组切换冷却盘管至精确 216°C。", ok: true)
            } else {
                SoundManager.shared.playBrassClick(); overlay = .r66ManifoldControl
            }
        case "r66_openManifoldControl":
            SoundManager.shared.playBrassClick(); overlay = .r66ManifoldControl
        case "r66_takeWheelRim":
            flags.insert("r66_rim_taken"); hintSpot = nil; addItem("wheelRim")
        case "r66_openPressureLog":
            SoundManager.shared.playBrassClick(); overlay = .r66PressureLog
        case "r66_openTelemetryKeypad":
            keypadInput = ""; keypadError = false; SoundManager.shared.playBrassClick()
            overlay = .keypad(
                id: "r66_telemetry", targetCode: "1036", digits: 4,
                titleEN: "Lithostatic Pressure Telemetry Lock", titleZH: "地层岩石静压遥测密码锁",
                subEN: "Extrapolate linear borehole pressure (bar) at Active Bulkhead Depth 3.60 km.",
                subZH: "按线性地层压力梯度外推 3.60 公里深处的岩石静压（bar）。",
                labels: ["1K", "100", "10", "1"]
            )
        case "r66_takeDriveHub":
            flags.insert("r66_hub_taken"); hintSpot = nil; addItem("driveHub")
        case "r66_combineWheel":
            if flags.contains("r66_wheel_built") {
                say("Assembled Blast-Valve Wheel already has its Hex Drive Hub bolted tight!", "组装防爆阀手轮已经紧固完毕！")
            } else if (selectedItem == "driveHub" || selectedItem == "wheelRim") && inv.contains("driveHub") && inv.contains("wheelRim") {
                removeItem("driveHub"); removeItem("wheelRim")
                flags.insert("r66_wheel_built")
                if !inv.contains("blastWheel") { inv.append("blastWheel") }
                overlay = nil; hintSpot = nil
                SoundManager.shared.playCraft(); HapticsManager.shared.unlockSuccess()
                say("Bolted Hex Drive Hub squarely into the Cast-Iron Wheel Rim bore! Assembled Blast-Valve Wheel added to toolbox.", "六角驱动轮毂严密栓入铸铁阀轮外环轴孔！「组装防爆阀手轮」已入工具箱。", ok: true)
            } else {
                SoundManager.shared.playErrorThud(); HapticsManager.shared.lockedError()
                say("Pick Hex Drive Hub from your right toolbox first, then tap Cast-Iron Wheel Rim above!", "请先点右侧工具箱选中「六角驱动轮毂」，再点击上方铸铁阀轮外环装配！")
            }
        case "r66_mountBlastWheel":
            if selectedItem == "blastWheel" {
                removeItem("blastWheel"); flags.insert("r66_wheel_mounted"); hintSpot = nil
                SoundManager.shared.playBrassClick(); HapticsManager.shared.heavyMechanism()
                say("Mounted Assembled Blast-Valve Wheel onto the armored splined spindle! Tap again to spin counter-clockwise & unseal the shaft lift door.", "组装防爆阀手轮已牢牢装上花键防爆主轴！再点一次逆时针旋转手轮开启竖井电梯门。", ok: true)
            } else if selectedItem == "wheelRim" || selectedItem == "driveHub" {
                SoundManager.shared.playErrorThud(); HapticsManager.shared.lockedError()
                say("A hollow rim won't grip the splined shaft! Combine Cast-Iron Wheel Rim + Hex Drive Hub in your toolbox first.", "空心外环咬不住花键主轴！请先在工具箱将「铸铁阀轮外环」与「六角驱动轮毂」组合。")
            } else {
                SoundManager.shared.playErrorThud(); HapticsManager.shared.lockedError()
                say("Armored geothermal blast-valve door is missing its wheel assembly. Pick Assembled Blast-Valve Wheel from your toolbox first!", "装甲防爆阀舱门缺少手轮总成。请先在工具箱选中「组装防爆阀手轮」！")
            }
        case "r66_spinBlastWheel":
            performPropTurn(propID: "r66_wheel_in") {
                self.flags.insert("r66_door_open"); self.hintSpot = nil
                SoundManager.shared.playSteamHiss(); SoundManager.shared.playGearMesh()
                self.say("Blast-valve wheel spun full counter-clockwise! Pressurized shaft lift doors open for ascent from −3.60 km — Room 66 escaped!", "防爆阀手轮逆时针旋到底！增压竖井电梯门豁然洞开，驶离地下 3.60 公里——第 66 室逃脱成功！", ok: true)
                self.markRoomEscaped()
            }

        // === ROOM 67: Underground Salt-Mine Chapel ===
        case "r67_readFiredampChart":
            SoundManager.shared.playBrassClick()
            overlay = .note(
                titleEN: "Salt-Mine Davy Lamp & Halite Optics Chart", titleZH: "盐矿戴维甲烷刻度与岩盐折射表",
                subEN: "CHAPEL 67 · −130 M HALITE NAVE", subZH: "67 号地下盐矿圣堂 · 地下 130 米",
                bodyEN: "1. HISTORIC DAVY-LAMP FIREDAMP SCALE:\n• 1.5% CH₄  →  12 mm blue flame cap\n• 2.0% CH₄  →  20 mm blue flame cap\n• 2.5% CH₄  →  32 mm blue flame cap\n• 3.0% CH₄  →  48 mm blue flame cap\n(Note the constant second-order step growth per +0.5% CH₄!)\nPlace the lit Davy Safety Lamp inside the brass test chimney to read West Gallery, Crown Seam, and Sump Drift flame caps.\n\n2. HALITE (NaCl) OPTICAL INDEX:\n• Refractive index n = 1.54,  Snell's Law: sin(θ_r) = sin(θ_i) / n\nAlign the three salt-altar receiver prisms to ignite the halite chandelier!",
                bodyZH: "一、复古戴维安全灯甲烷（CH₄）蓝焰对照表：\n• 1.5% CH₄ → 12 mm 蓝色焰帽\n• 2.0% CH₄ → 20 mm 蓝色焰帽\n• 2.5% CH₄ → 32 mm 蓝色焰帽\n• 3.0% CH₄ → 48 mm 蓝色焰帽\n（注意每增加 0.5% 浓度，焰帽高度增量的二阶差为定值！）\n将「矿工戴维安全灯」置入黄铜灯筒，读取西巷道、穹顶缝与集水巷三处焰帽高度。\n\n二、石盐（NaCl）晶体折射参数：\n• 折射率 n = 1.54，斯涅耳定律：sin(θ_r) = sin(θ_i) / n\n校准祭坛三座石盐接收棱镜即可点亮水晶吊灯！"
            )
        case "r67_takeDavyLamp":
            flags.insert("r67_lamp_taken"); hintSpot = nil; addItem("davyLamp")
        case "r67_openHalitePrism":
            SoundManager.shared.playBrassClick(); overlay = .r67HalitePrism
        case "r67_takeRatchetPawl":
            flags.insert("r67_pawl_taken"); hintSpot = nil; addItem("ratchetPawl")
        case "r67_tapChimney":
            if selectedItem == "davyLamp" {
                removeItem("davyLamp"); flags.insert("r67_lamp_placed"); hintSpot = nil
                SoundManager.shared.playBrassClick(); HapticsManager.shared.heavyMechanism()
                say("Seated Miner's Davy Safety Lamp inside the sealed brass gas chimney! Blue methane flame halos shimmer at 20 mm, 48 mm, and 68 mm — tap again to dial ventilation!", "矿工戴维安全灯已置入密封黄铜灯筒！蓝焰高度分别显现 20 mm、48 mm 与 68 mm——再点一次设定通风浓度拨盘！", ok: true)
            } else {
                SoundManager.shared.playBrassClick(); overlay = .r67DavyChimney
            }
        case "r67_openDavyChimney":
            SoundManager.shared.playBrassClick(); overlay = .r67DavyChimney
        case "r67_takeBrakeBar":
            flags.insert("r67_bar_taken"); hintSpot = nil; addItem("brakeBar")
        case "r67_combineHoist":
            if flags.contains("r67_hoist_built") {
                say("Engaged Hoist Brake Handle already has its Iron Ratchet Pawl pinned!", "完整绞车制动柄已经装好棘轮棘爪了！")
            } else if (selectedItem == "ratchetPawl" || selectedItem == "brakeBar") && inv.contains("ratchetPawl") && inv.contains("brakeBar") {
                removeItem("ratchetPawl"); removeItem("brakeBar")
                flags.insert("r67_hoist_built")
                if !inv.contains("hoistHandle") { inv.append("hoistHandle") }
                overlay = nil; hintSpot = nil
                SoundManager.shared.playCraft(); HapticsManager.shared.unlockSuccess()
                say("Pinned Iron Ratchet Pawl cleanly into the Oak Brake Lever Bar mortise! Engaged Hoist Brake Handle added to toolbox.", "锻铁棘轮棘爪稳稳卡入橡木制动杠杆榫槽！「完整绞车制动柄」已入工具箱。", ok: true)
            } else {
                SoundManager.shared.playErrorThud(); HapticsManager.shared.lockedError()
                say("Pick Iron Ratchet Pawl from your right toolbox first, then tap Oak Brake Lever Bar above!", "请先点右侧工具箱选中「锻铁棘轮棘爪」，再点击上方橡木制动杠杆装配！")
            }
        case "r67_slotHoistHandle":
            if selectedItem == "hoistHandle" {
                removeItem("hoistHandle"); flags.insert("r67_handle_slotted"); hintSpot = nil
                SoundManager.shared.playBrassClick(); HapticsManager.shared.heavyMechanism()
                say("Slotted Engaged Hoist Brake Handle squarely into the iron brake quadrant! Tap again to throw the lever & release the timber hoist cage.", "完整绞车制动柄已准确卡入锻铁制动扇形齿盘！再点一次拉动杠杆释放原木提升绞车笼门。", ok: true)
            } else if selectedItem == "brakeBar" || selectedItem == "ratchetPawl" {
                SoundManager.shared.playErrorThud(); HapticsManager.shared.lockedError()
                say("Without the Iron Ratchet Pawl the brake bar slips right off the quadrant teeth! Combine Oak Brake Lever Bar + Ratchet Pawl in your toolbox first.", "没有棘轮棘爪的木杆咬不住扇形齿盘！请先在工具箱将「橡木制动杠杆」与「锻铁棘轮棘爪」组合。")
            } else {
                SoundManager.shared.playErrorThud(); HapticsManager.shared.lockedError()
                say("Oak timber mine-shaft hoist cage is locked by an empty iron brake quadrant. Pick Engaged Hoist Brake Handle from your toolbox first!", "原木矿井提升绞车制动齿盘缺少制动杠杆。请先在工具箱选中「完整绞车制动柄」！")
            }
        case "r67_throwHoistLever":
            performPropTurn(propID: "r67_handle_in") {
                self.flags.insert("r67_hoist_open"); self.hintSpot = nil
                SoundManager.shared.playGearMesh()
                self.say("Ratchet pawl disengaged the counterweight drum! The timber mine-hoist gate swings open for the climb out of −130 m halite — Room 67 escaped!", "棘爪清脆脱开配重卷筒！原木矿井绞车笼门敞开，驶离地下 130 米盐矿圣堂——第 67 室逃脱成功！", ok: true)
                self.markRoomEscaped()
            }

        // === ROOM 68: Volcanic Observatory Thermal Bunker ===
        case "r68_readWienPlaque":
            SoundManager.shared.playBrassClick()
            overlay = .note(
                titleEN: "Volcanic Observatory Wien & Scrubber Spec", titleZH: "火山观测站维恩定律与净化规程",
                subEN: "BUNKER 68 · CALDERA RIM TELEMETRY", subZH: "68 号火山地堡 · 火山口边缘热力观测",
                bodyEN: "1. FLIR BLACKBODY SPECTROMETRY (WIEN'S DISPLACEMENT LAW):\n• λ_max · T = 2898 µm·K   →   T = 2898 / λ_max\n• Shorter peak emission wavelength λ_max means HOTTER blackbody temperature!\nThread the Germanium IR Filter Lens onto the FLIR wall objective to resolve all 5 caldera fumaroles (Α, Β, Γ, Δ, Ε) and rank them HOTTEST → COOLEST.\n\n2. SULFUR-VENT SCRUBBER SYNCHRONIZATION:\n• Inspect the 3 periodic SO₂ vent surge phases on the scrubber strip-chart and enter the unique simultaneous purge time (1–140 s) to clear the yellow sulfur haze!",
                bodyZH: "一、FLIR 红外黑体光谱（维恩位移定律）：\n• λ_max · T = 2898 µm·K   →   T = 2898 / λ_max\n• 峰值辐射波长 λ_max 越短，喷气孔黑体温度越高！\n将「锗晶体红外滤镜」旋上红外光谱墙物镜，解析 Α、Β、Γ、Δ、Ε 五座喷气孔并按「最热 → 最冷」排序。\n\n二、三路硫磺净化阀同步泄压：\n• 检视净化台记录纸上三路 SO₂ 排气管的周期脉冲相位，算出 1–140 秒内唯一的同步泄压时刻以清除黄色硫磺烟雾！"
            )
        case "r68_takeIrLens":
            flags.insert("r68_lens_taken"); hintSpot = nil; addItem("irLens")
        case "r68_tapFlir":
            if selectedItem == "irLens" {
                removeItem("irLens"); flags.insert("r68_lens_mounted"); hintSpot = nil
                SoundManager.shared.playBrassClick(); HapticsManager.shared.heavyMechanism()
                say("Threaded Germanium IR Filter Lens onto the FLIR thermal objective! All 5 caldera fumarole wavelengths snap sharp — tap again to rank hottest → coolest.", "锗晶体红外滤镜已旋紧在 FLIR 热成像物镜上！五座火山喷气孔峰值波长清晰显现——再点一次按由热到冷排序。", ok: true)
            } else {
                SoundManager.shared.playBrassClick(); overlay = .r68FlirSpectra
            }
        case "r68_openFlirSpectra":
            SoundManager.shared.playBrassClick(); overlay = .r68FlirSpectra
        case "r68_takeOverrideChip":
            flags.insert("r68_chip_taken"); hintSpot = nil; addItem("overrideChip")
        case "r68_openSulfurChart":
            SoundManager.shared.playBrassClick(); overlay = .r68SulfurChart
        case "r68_openSulfurKeypad":
            keypadInput = ""; keypadError = false; SoundManager.shared.playBrassClick()
            overlay = .keypad(
                id: "r68_sulfur", targetCode: "138", digits: 3,
                titleEN: "Sulfur Scrubber Simultaneous Purge Timer", titleZH: "三路硫磺净化同步泄压计时器",
                subEN: "Solve simultaneous surge in 1..140 s: t ≡ 3 (mod 5), t ≡ 5 (mod 7), t ≡ 2 (mod 4).",
                subZH: "求解 1–140 秒内唯一同步时刻：t ≡ 3 (mod 5)、t ≡ 5 (mod 7)、t ≡ 2 (mod 4)。",
                labels: ["100", "10", "1"]
            )
        case "r68_takeKeyHousing":
            flags.insert("r68_housing_taken"); hintSpot = nil; addItem("keyHousing")
        case "r68_combineSeismic":
            if flags.contains("r68_seismic_built") {
                say("Programmed Seismic Key already has its Seismic Override Chip seated!", "编程防震越权钥匙已经嵌入防震越权芯片了！")
            } else if (selectedItem == "overrideChip" || selectedItem == "keyHousing") && inv.contains("overrideChip") && inv.contains("keyHousing") {
                removeItem("overrideChip"); removeItem("keyHousing")
                flags.insert("r68_seismic_built")
                if !inv.contains("seismicKey") { inv.append("seismicKey") }
                overlay = nil; hintSpot = nil
                SoundManager.shared.playCraft(); HapticsManager.shared.unlockSuccess()
                say("Seated Seismic Override Chip into the Ceramic Key Housing insulated bay! Programmed Seismic Key added to toolbox.", "防震越权芯片精准嵌入耐热陶瓷钥匙壳隔热槽！「编程防震越权钥匙」已入工具箱。", ok: true)
            } else {
                SoundManager.shared.playErrorThud(); HapticsManager.shared.lockedError()
                say("Pick Seismic Override Chip from your right toolbox first, then tap Ceramic Key Housing above!", "请先点右侧工具箱选中「防震越权芯片」，再点击上方耐热陶瓷钥匙壳装配！")
            }
        case "r68_seatSeismicKey":
            if selectedItem == "seismicKey" {
                removeItem("seismicKey"); flags.insert("r68_key_seated"); hintSpot = nil
                SoundManager.shared.playBrassClick(); HapticsManager.shared.heavyMechanism()
                say("Inserted Programmed Seismic Key into the hydraulic override socket! Tap again to pull the hydraulic release & raise the steel seismic shutter.", "编程防震越权钥匙已插入液压越权插槽！再点一次拉动液压释放杆升起钢制防震卷帘闸门。", ok: true)
            } else if selectedItem == "keyHousing" || selectedItem == "overrideChip" {
                SoundManager.shared.playErrorThud(); HapticsManager.shared.lockedError()
                say("Unprogrammed ceramic housing fails seismic handshake! Combine Ceramic Key Housing + Seismic Override Chip in your toolbox first.", "未装芯片的陶瓷钥匙壳无法通过防震握手校验！请先在工具箱将「耐热陶瓷钥匙壳」与「防震越权芯片」组合。")
            } else {
                SoundManager.shared.playErrorThud(); HapticsManager.shared.lockedError()
                say("Armored steel seismic blast shutter requires a programmed override key. Pick Programmed Seismic Key from your toolbox first!", "重型防震钢制卷帘闸门需要编程越权钥匙放行。请先在工具箱选中「编程防震越权钥匙」！")
            }
        case "r68_raiseShutter":
            performPropTurn(propID: "r68_skey_in") {
                self.flags.insert("r68_shutter_open"); self.hintSpot = nil
                SoundManager.shared.playSteamHiss(); SoundManager.shared.playGearMesh()
                self.say("Hydraulic rams hoist the armored seismic shutter clear of the caldera evacuation tunnel — Wave 7 Room 68 escaped!", "液压千斤顶轰隆升起装甲防震卷帘闸门，火山口撤离隧道豁然展现——第七波第 68 室完美通关！", ok: true)
                self.markRoomEscaped()
            }

        default:
            return false
        }
        return true
    }

    // MARK: - Wave 7 Keypad Evaluation (All 11 Keypads · Wave7_Integration.md §7)
    func evaluateKeypadW7(id: String) -> Bool {
        switch id {
        case "r59_casket": return evaluateKeypadW7(id: id, code: "0409")
        case "r60_top_dial": return evaluateKeypadW7(id: id, code: "4935")
        case "r60_inner_safe": return evaluateKeypadW7(id: id, code: "4926")
        case "r61_dumbwaiter": return evaluateKeypadW7(id: id, code: "0853")
        case "r62_hearth": return evaluateKeypadW7(id: id, code: "3875")
        case "r63_case": return evaluateKeypadW7(id: id, code: "6845")
        case "r64_swatches": return evaluateKeypadW7(id: id, code: "6924")
        case "r64_pedestal": return evaluateKeypadW7(id: id, code: "2956")
        case "r65_locker": return evaluateKeypadW7(id: id, code: "0536")
        case "r66_telemetry": return evaluateKeypadW7(id: id, code: "1036")
        case "r68_sulfur": return evaluateKeypadW7(id: id, code: "138")
        default: return false
        }
    }

    func evaluateKeypadW7(id: String, code: String) -> Bool {
        switch id {
        case "r59_casket":
            guard code == "0409" else { return false }
            flags.insert("r59_casket_open")
            say("0409 verified (Jan 25, 2020 + 6 Jan + 29 leap Feb + 31 Mar + 9 Apr = April 9)! Oak vintage casket unlocks revealing the Napoleon Brass Sabre Hilt!", "0409 验证通过（跨越 2020 闰年二月 29 天 → 4 月 9 日）！橡木珍藏匣弹开，露出「拿破仑黄铜刀柄护手」！", ok: true)
            return true
        case "r60_top_dial":
            guard code == "4935" else { return false }
            flags.insert("r60_top_unlocked")
            say("4935 verified (Ivory 19 opposite 16+33 = 49 · Gold 36 opposite 7+28 = 35)! Mahogany chip-tray retracts (wide view updated), exposing the recessed brass safe!", "4935 验证通过（象牙球19对径 16+33=49 · 金球36对径 7+28=35）！红木筹码盘滑开（全景已同步），露出内嵌黄铜保险箱！", ok: true)
            return true
        case "r60_inner_safe":
            guard code == "4926" else { return false }
            flags.insert("r60_safe_open")
            say("4926 verified (Seat 4 KKKTT > Seat 9 TTTKK > Seat 2 KKQQT > Seat 6 KKTTA)! Inner brass safe unlocks revealing the Salon Privé Gilded Key!", "4926 验证通过（4座KKKTT > 9座TTTKK > 2座KKQQT > 6座KKTTA）！内嵌保险箱弹开，露出「贵宾沙龙鎏金钥匙」！", ok: true)
            return true
        case "r61_dumbwaiter":
            guard code == "0853" else { return false }
            flags.insert("r61_dial_open")
            say("0853 verified (Peak Jul 08 · 5 simultaneous guests · 3 nights ≥ 4 guests)! Dumbwaiter hoist brake disengages — mount your Dumbwaiter Hoist Crank!", "0853 验证通过（峰值 7 月 08 日 · 5 位同时在住 · 3 晚 ≥ 4 人）！传菜梯制动解除——快装上「传菜梯升降摇柄」！", ok: true)
            return true
        case "r62_hearth":
            guard code == "3875" else { return false }
            flags.insert("r62_hearth_open")
            say("3875 verified (1:Spring #3 → 2:Winter #8 → 3:Summer #7 → 4:Autumn #5)! Clay hearth drawer glides open revealing the Dovetail Joinery Spline!", "3875 验证通过（先付春#3 → 椀物冬#8 → 烧物夏#7 → 御饭秋#5）！土锅灶台抽屉滑开，露出「燕尾榫木契」！", ok: true)
            return true
        case "r63_case":
            guard code == "6845" else { return false }
            flags.insert("r63_code_open")
            say("6845 verified (6 Barrel · 8 Train · 4 Escapement · 5 Balance = 23 ruby jewels)! Biometric scanner arms — press Master Watchmaker's Lifted Print onto the glass pad!", "6845 验证通过（发条6·轮系8·擒纵4·摆轮5 = 23 颗功能红宝石）！光学指纹仪已就绪——贴上「制表大师指纹拓膜」！", ok: true)
            return true
        case "r64_swatches":
            guard code == "6924" else { return false }
            flags.insert("r64_swatches_open")
            say("6924 verified (Super 120s #6 · 140s #9 · 160s #2 · 180s #4)! Walnut swatch cabinet unlocks revealing the Engraved Brass Key Handle!", "6924 验证通过（Super 120s #6 · 140s #9 · 160s #2 · 180s #4）！胡桃木样本柜弹开，露出「雕花黄铜铰链匙柄」！", ok: true)
            return true
        case "r64_pedestal":
            guard code == "2956" else { return false }
            flags.insert("r64_pedestal_open")
            say("2956 verified (1×:5→2, 2×:9→9, 1×:2→5, 2×:6→6)! Velvet fitting pedestal opens revealing the Savile Row Toggle Latch Key!", "2956 验证通过（1×:5→2、2×:9→9、1×:2→5、2×:6→6）！天鹅绒试衣台弹开，露出「萨维尔暗门衣钩钥匙」！", ok: true)
            return true
        case "r65_locker":
            guard code == "0536" else { return false }
            flags.insert("r65_locker_open")
            say("0536 verified (1986 − [300 + 550 + 600] = 536 CE volcanic winter)! Cryo-archive locker clicks open revealing the Lithium Cryo-Cell!", "0536 验证通过（1986 − 1450 = 公元 536 年火山寒冬）！低温档案柜弹开，露出「低温锂电池芯」！", ok: true)
            return true
        case "r66_telemetry":
            guard code == "1036" else { return false }
            flags.insert("r66_telemetry_open")
            say("1036 bar verified (gradient 270 bar/km → 793 + 0.90 × 270 = 1036 bar)! Armored telemetry drawer unlocks revealing the Hex Drive Hub!", "1036 bar 验证通过（梯度 270 bar/km → 793 + 0.90 × 270 = 1036 bar）！遥测台装甲抽屉开启，露出「六角驱动轮毂」！", ok: true)
            return true
        case "r68_sulfur":
            guard code == "138" else { return false }
            flags.insert("r68_sulfur_cleared")
            SoundManager.shared.playSteamHiss()
            say("138 s purge verified (138 ≡ 3 mod 5 · 5 mod 7 · 2 mod 4)! Yellow sulfur haze scrubs clean (wide view updated), unlocking the Ceramic Key Housing!", "138 秒同步泄压验证通过（满足三路同余方程）！黄色硫磺烟雾彻底排净（全景已同步），弹出「耐热陶瓷钥匙壳」！", ok: true)
            return true
        default:
            return false
        }
    }

    // MARK: - Wave 7 Interactive Puzzle Callbacks (All 26 Contract Signatures · Wave7_Integration.md §4)

    // Room 59 (1): Pupitre Riddling-Rack Bottle Pitch Stepper (row 0..3, clamps 15..85 step 5)
    func r59StepPitch(row: Int, delta: Int) {
        guard (0..<4).contains(row), r59Pitch.count == 4 else { return }
        guard !flags.contains("r59_pupitre_aligned") else { return }
        r59Pitch[row] = max(15, min(85, r59Pitch[row] + delta))
        SoundManager.shared.playTumblerTick(); HapticsManager.shared.tumblerTick()
    }

    // Room 59 (2): Pupitre Riddling-Rack Punt Clock Cycler (row 0..3: 12 -> 3 -> 6 -> 9 -> 12)
    func r59CyclePunt(row: Int) {
        guard (0..<4).contains(row), r59Punt.count == 4 else { return }
        guard !flags.contains("r59_pupitre_aligned") else { return }
        let nextClock: Int
        switch r59Punt[row] {
        case 12: nextClock = 3
        case 3:  nextClock = 6
        case 6:  nextClock = 9
        default: nextClock = 12
        }
        r59Punt[row] = nextClock
        SoundManager.shared.playBrassClick(); HapticsManager.shared.tumblerTick()
    }

    // Room 59 (3): Commit Oak Pupitre Alignment ([75, 65, 80, 45] & [9, 3, 6, 12] -> r59_pupitre_aligned)
    func r59CommitPupitre() {
        guard !flags.contains("r59_pupitre_aligned") else { return }
        if r59Pitch == [75, 65, 80, 45] && r59Punt == [9, 3, 6, 12] {
            flags.insert("r59_pupitre_aligned"); overlay = nil; hintSpot = nil
            SoundManager.shared.playGearMesh(); SoundManager.shared.playUnlockChime(); HapticsManager.shared.unlockSuccess()
            say("All four pupitre rows aligned sur pointe (A:75°/9h, B:65°/3h, C:80°/6h, D:45°/12h)! Counterweight pivots the oak rack open (wide view updated), exposing the chilled reserve Magnum!", "四排橡木转瓶架全部精准归位（A:75°/9点、B:65°/3点、C:80°/6点、D:45°/12点）！暗藏配重弹开（全景已同步），露出冰镇蜡封珍藏大瓶香槟！", ok: true)
        } else {
            SoundManager.shared.playErrorThud(); HapticsManager.shared.lockedError()
            say("Pupitre counterweight won't trip — check each row's final pitch (start + rate×weeks) and clockwise punt rotation mod 360° from 12 o'clock!", "橡木转瓶架配重纹丝不动——请重新核对每排的最终倾角（初始 + 每周增量×周数）与从 12 点顺时针旋转后的瓶底钟点！")
        }
    }

    // Room 61 (4): Pigeonhole VIP Key Floor Stepper (keyIndex 0..3, Floor 1..6 wrapping)
    func r61StepFloor(keyIndex: Int, delta: Int) {
        guard (0..<4).contains(keyIndex), r61KeySlots.count == 4 else { return }
        guard !flags.contains("r61_pigeonhole_open") else { return }
        let floor = r61KeySlots[keyIndex] / 100
        let unit = r61KeySlots[keyIndex] % 100
        let newFloor = ((floor - 1 + delta) % 6 + 6) % 6 + 1
        r61KeySlots[keyIndex] = newFloor * 100 + unit
        SoundManager.shared.playTumblerTick(); HapticsManager.shared.tumblerTick()
    }

    // Room 61 (5): Pigeonhole VIP Key Unit Stepper (keyIndex 0..3, Unit 1..9 wrapping)
    func r61StepUnit(keyIndex: Int, delta: Int) {
        guard (0..<4).contains(keyIndex), r61KeySlots.count == 4 else { return }
        guard !flags.contains("r61_pigeonhole_open") else { return }
        let floor = r61KeySlots[keyIndex] / 100
        let unit = r61KeySlots[keyIndex] % 100
        let newUnit = ((unit - 1 + delta) % 9 + 9) % 9 + 1
        r61KeySlots[keyIndex] = floor * 100 + newUnit
        SoundManager.shared.playTumblerTick(); HapticsManager.shared.tumblerTick()
    }

    // Room 61 (6): Commit 6×9 Pigeonhole VIP Keys ([309, 208, 603, 401] -> r61_pigeonhole_open)
    func r61CommitKeys() {
        guard !flags.contains("r61_pigeonhole_open") else { return }
        if r61KeySlots == [309, 208, 603, 401] {
            flags.insert("r61_pigeonhole_open"); overlay = nil; hintSpot = nil
            SoundManager.shared.playSteamHiss(); SoundManager.shared.playUnlockChime(); HapticsManager.shared.unlockSuccess()
            say("VIP Keys A:309, B:208, C:603, D:401 closed the rack circuit! A brass canister whooshes down the pneumatic tube carrying the Spoked Brass Pulley Wheel & dispatch slip!", "四把贵宾钥匙（A:309、B:208、C:603、D:401）精准闭合信箱电路！气动传信筒呼啸送来「黄铜辐条手轮」与调度纸条！", ok: true)
        } else {
            SoundManager.shared.playErrorThud(); HapticsManager.shared.lockedError()
            say("Rack circuit stayed open — verify Floor = (N mod 6) + 1 and Unit = (N mod 9) + 1 for serials 152, 205, 317, and 423!", "钥匙架回路未闭合——请核对序列号 152、205、317、423 的 Floor = (N mod 6) + 1 与 Unit = (N mod 9) + 1！")
        }
    }

    // Room 62 (7): 5×5 Kumiko Himitsu-Bako Joinery Sliding Block (requires r62_kumiko_key_in; boss (0,4); exit K=[2,3])
    func r62SlideKumiko(piece: Int, delta: Int) {
        guard (0..<6).contains(piece), delta != 0, r62KumikoPos.count == 6 else { return }
        guard !flags.contains("r62_kumiko_open") else { return }
        guard flags.contains("r62_kumiko_key_in") else {
            SoundManager.shared.playErrorThud(); HapticsManager.shared.lockedError()
            say("The kumiko timber tracks are jammed shut! Combine Dovetail Joinery Spline + Cedar Alignment Dowel and seat Interlocked Cedar Joinery Key in the side dovetail first.", "组子木盒滑轨被侧面燕尾暗闩卡死了！请先组合并插上「榫卯组合木钥」。")
            return
        }
        let step = delta > 0 ? 1 : -1
        let isHorizontal = (piece % 2 == 0) // 0=K(H), 1=A(V), 2=B(H), 3=C(V), 4=D(H), 5=E(V)
        let cur = r62KumikoPos[piece]
        let nr = isHorizontal ? cur[0] : cur[0] + step
        let nc = isHorizontal ? cur[1] + step : cur[1]
        let c1 = (nr, nc)
        let c2 = isHorizontal ? (nr, nc + 1) : (nr + 1, nc)

        guard c1.0 >= 0 && c1.0 <= 4 && c1.1 >= 0 && c1.1 <= 4 &&
              c2.0 >= 0 && c2.0 <= 4 && c2.1 >= 0 && c2.1 <= 4 else {
            SoundManager.shared.playErrorThud(); HapticsManager.shared.lockedError()
            say("Timber bar hits the solid hinoki frame edge!", "木条顶到桧木盒边框了！")
            return
        }
        if c1 == (0, 4) || c2 == (0, 4) {
            SoundManager.shared.playErrorThud(); HapticsManager.shared.lockedError()
            say("Blocked by the fixed brass corner boss at (0, 4)!", "被右上角 (0, 4) 固定黄铜铆钉挡住了！")
            return
        }
        for i in 0..<6 where i != piece {
            let oh = (i % 2 == 0)
            let oc = r62KumikoPos[i]
            let o1 = (oc[0], oc[1])
            let o2 = oh ? (oc[0], oc[1] + 1) : (oc[0] + 1, oc[1])
            if c1 == o1 || c1 == o2 || c2 == o1 || c2 == o2 {
                SoundManager.shared.playErrorThud(); HapticsManager.shared.lockedError()
                say("Blocked by an interlocking cedar bar — slide the obstructing piece out of the track first!", "被相邻的桧木榫条卡住了——请先移开挡路的木条！")
                return
            }
        }

        r62KumikoPos[piece] = [nr, nc]
        SoundManager.shared.playBrassClick(); HapticsManager.shared.tumblerTick()

        if r62KumikoPos[0] == [2, 3] {
            flags.insert("r62_kumiko_open"); overlay = nil; hintSpot = nil
            SoundManager.shared.playGearMesh(); SoundManager.shared.playUnlockChime(); HapticsManager.shared.unlockSuccess()
            say("Red-cedar key block K slid cleanly into the right mortise (2,3)-(2,4)! The kumiko himitsu-bako lid springs open revealing the Brass Noren Partition Key!", "红杉主钥块 K 顺滑推入右侧卯口 (2,3)-(2,4)！组子细工机关盒弹开，露出「暖帘拉门铜钥」！", ok: true)
        }
    }

    // Room 62 (8): Reset 5×5 Kumiko Box to Initial Positions
    func r62ResetKumiko() {
        guard !flags.contains("r62_kumiko_open") else { return }
        r62KumikoPos = [[2, 0], [1, 2], [0, 2], [1, 4], [4, 3], [3, 2]]
        SoundManager.shared.playBrassClick(); HapticsManager.shared.brassTap()
    }

    // Room 63 (9): Perpetual Calendar Leap Cam Cycler (0=L, 1=1, 2=2, 3=3)
    func r63CycleLeap() {
        guard !flags.contains("r63_calendar_open") else { return }
        r63CalLeap = (r63CalLeap + 1) % 4
        SoundManager.shared.playTumblerTick(); HapticsManager.shared.tumblerTick()
    }

    // Room 63 (10): Perpetual Calendar Month Stepper (wraps 1..12)
    func r63StepMonth(_ delta: Int) {
        guard !flags.contains("r63_calendar_open") else { return }
        r63CalMonth = ((r63CalMonth - 1 + delta) % 12 + 12) % 12 + 1
        SoundManager.shared.playTumblerTick(); HapticsManager.shared.tumblerTick()
    }

    // Room 63 (11): Perpetual Calendar Day Stepper (wraps 1..31)
    func r63StepDay(_ delta: Int) {
        guard !flags.contains("r63_calendar_open") else { return }
        r63CalDay = ((r63CalDay - 1 + delta) % 31 + 31) % 31 + 1
        SoundManager.shared.playTumblerTick(); HapticsManager.shared.tumblerTick()
    }

    // Room 63 (12): Perpetual Calendar Weekday Stepper (wraps 0=SUN..6=SAT)
    func r63StepWeekday(_ delta: Int) {
        guard !flags.contains("r63_calendar_open") else { return }
        r63CalWeekday = ((r63CalWeekday + delta) % 7 + 7) % 7
        SoundManager.shared.playTumblerTick(); HapticsManager.shared.tumblerTick()
    }

    // Room 63 (13): Commit Perpetual Calendar (1 - 07 - 12 - SAT -> r63_calendar_open)
    func r63CommitCalendar() {
        guard !flags.contains("r63_calendar_open") else { return }
        if r63CalLeap == 1 && r63CalMonth == 7 && r63CalDay == 12 && r63CalWeekday == 6 {
            flags.insert("r63_calendar_open"); overlay = nil; hintSpot = nil
            SoundManager.shared.playGearMesh(); SoundManager.shared.playUnlockChime(); HapticsManager.shared.unlockSuccess()
            say("Perpetual calendar calibrated to 1 · JUL 12 · SAT (2025, +500 days from Wed Feb 28, 2024)! The burr-walnut bezel drawer pops open revealing the Graphite Powder & Lifting Tape Kit!", "万年历精准校准至 1 · 7月12日 · 周六（2024年2月28日后第 500 天）！胡桃木表座暗屉弹开，露出「石墨粉刷与拓印胶膜」！", ok: true)
        } else {
            SoundManager.shared.playErrorThud(); HapticsManager.shared.lockedError()
            say("Calendar escapement rejected — remember 2024 is a 366-day leap year (307 days left after Feb 28 → 193 days into 2025) and 500 mod 7 = 3!", "万年历机构未通过校验——别忘了 2024 为 366 天闰年（2 月 28 日后余 307 天 → 跨入 2025 年第 193 天），且 500 mod 7 = 3！")
        }
    }

    // Room 64 (14): Triptych Mirror Angle Stepper (requires r64_mirror_key_in; clamps 30..120 step 15)
    func r64StepMirrorAngle(_ delta: Int) {
        guard !flags.contains("r64_mirror_aligned") else { return }
        guard flags.contains("r64_mirror_key_in") else {
            SoundManager.shared.playErrorThud(); HapticsManager.shared.lockedError()
            say("The heavy brass protractor hinge is locked! Combine Mirror Hinge Locking Pin + Engraved Brass Key Handle and seat Calibrated Mirror Hinge Key first.", "沉重的黄铜分度铰链锁死了！请先组合并插上「校准试衣镜调角匙」。")
            return
        }
        r64MirrorAngle = max(30, min(120, r64MirrorAngle + delta))
        SoundManager.shared.playTumblerTick(); HapticsManager.shared.tumblerTick()
    }

    // Room 64 (15): Lock Triptych Mirror Wings (requires r64_mirror_key_in; 60° -> r64_mirror_aligned)
    func r64LockMirror() {
        guard !flags.contains("r64_mirror_aligned") else { return }
        guard flags.contains("r64_mirror_key_in") else {
            SoundManager.shared.playErrorThud(); HapticsManager.shared.lockedError()
            say("Seat the Calibrated Mirror Hinge Key into the brass protractor hinge before locking the wings!", "请先将「校准试衣镜调角匙」插入黄铜分度铰链后再锁定角度！")
            return
        }
        if r64MirrorAngle == 60 {
            flags.insert("r64_mirror_aligned"); hintSpot = nil
            SoundManager.shared.playGearMesh(); SoundManager.shared.playUnlockChime(); HapticsManager.shared.unlockSuccess()
            say("60° triptych wings locked (N = 360/60 − 1 = 5 reflections)! Four bounce-tagged chalk digits snap into vertical parallax: 1×:5, 2×:9, 1×:2, 2×:6 — decode odd/even parity!", "三面镜翼精准锁定 60°（N = 360/60 − 1 = 5 重虚像）！中轴浮现四位带反射次数的划粉数字：1×:5、2×:9、1×:2、2×:6——快按奇偶翻转破译！", ok: true)
        } else {
            SoundManager.shared.playErrorThud(); HapticsManager.shared.lockedError()
            let reflections = max(0, (360 / max(1, r64MirrorAngle)) - 1)
            say("At \(r64MirrorAngle)° the mirrors produce \(reflections) reflections — solve N = (360 / α) − 1 = 5 so the chalk sightline locks into phase!", "当前 \(r64MirrorAngle)° 夹角仅形成约 \(reflections) 个虚像——请解方程 N = (360 / α) − 1 = 5 找到精确角度！")
        }
    }

    // Room 65 (16): Thermal Core-Extractor Heating Coil Toggle (idx 0..4: [1200, 600, 320, 160, 80] W)
    func r65ToggleCoil(_ idx: Int) {
        guard (0..<5).contains(idx), r65Coils.count == 5 else { return }
        guard !flags.contains("r65_extractor_open") else { return }
        r65Coils[idx].toggle()
        SoundManager.shared.playBrassClick(); HapticsManager.shared.tumblerTick()
    }

    // Room 65 (17): Commit Thermal Core-Extractor Wattage (exact 1880 W -> r65_extractor_open)
    func r65CommitExtractor() {
        guard !flags.contains("r65_extractor_open") else { return }
        let watts = [1200, 600, 320, 160, 80]
        let total = zip(watts, r65Coils).reduce(0) { $0 + ($1.1 ? $1.0 : 0) }
        if total == 1880 {
            flags.insert("r65_extractor_open"); overlay = nil; hintSpot = nil
            SoundManager.shared.playSteamHiss(); SoundManager.shared.playUnlockChime(); HapticsManager.shared.unlockSuccess()
            say("1880 W (1200 + 600 + 80 W = 564,000 J / 300 s) melted the 1.5 kg ice capsule cleanly! Collect the De-Icer Lance Barrel!", "1880 W（1200 + 600 + 80 W = 564,000 J / 300 s）精准融化 1.5 kg 冰囊！快拾取「除冰热枪枪管」！", ok: true)
        } else if total > 1880 {
            SoundManager.shared.playErrorThud(); HapticsManager.shared.lockedError()
            say("Thermal breaker tripped at \(total) W! Over-wattage risks boiling the specimen — compute P = (m·c·ΔT + m·L_f) / 300 s exactly.", "\(total) W 超载触发热断路器跳闸！请精确计算 P = (1.5×2100×20 + 1.5×334000) / 300。")
        } else {
            SoundManager.shared.playErrorThud(); HapticsManager.shared.lockedError()
            say("\(total) W is too weak to melt the 1.5 kg −20°C ice capsule within 300 s! Add sensible heat (63 kJ) + latent heat (501 kJ) and divide by 300 s.", "\(total) W 功率不足，无法在 300 秒内完全融化 1.5 kg 零下 20°C 冰囊！请将显热与潜热相加后除以 300 秒。")
        }
    }

    // Room 66 (18): Geothermal Heat-Exchanger Bay Toggle (requires r66_valve_seated; idx 0..4: [-72, -46, -33, -19, -12] °C)
    func r66ToggleBay(_ idx: Int) {
        guard (0..<5).contains(idx), r66Bays.count == 5 else { return }
        guard !flags.contains("r66_manifold_solved") else { return }
        guard flags.contains("r66_valve_seated") else {
            SoundManager.shared.playErrorThud(); HapticsManager.shared.lockedError()
            say("Bay 1's square stem is seized solid! Collect the Brass Valve Key from the clipboard rack and seat it on the manifold first.", "1 号冷却盘管方杆锈死了！请先从图纸架拾取并装上「黄铜阀门扳键」。")
            return
        }
        r66Bays[idx].toggle()
        SoundManager.shared.playGearMesh(); HapticsManager.shared.tumblerTick()
    }

    // Room 66 (19): Commit Geothermal Manifold Cooling Route (requires r66_valve_seated; 340 - 124 = 216°C -> r66_manifold_solved)
    func r66CommitManifold() {
        guard !flags.contains("r66_manifold_solved") else { return }
        guard flags.contains("r66_valve_seated") else {
            SoundManager.shared.playErrorThud(); HapticsManager.shared.lockedError()
            say("Seat the Brass Valve Key onto Bay 1's square stem before routing the geothermal brine loop!", "请先将「黄铜阀门扳键」装上 1 号阀杆再切换冷却回路！")
            return
        }
        let drops = [72, 46, 33, 19, 12]
        let totalDrop = zip(drops, r66Bays).reduce(0) { $0 + ($1.1 ? $1.0 : 0) }
        let returnTemp = 340 - totalDrop
        if returnTemp == 216 {
            flags.insert("r66_manifold_solved"); overlay = nil; hintSpot = nil
            SoundManager.shared.playSteamHiss(); SoundManager.shared.playUnlockChime(); HapticsManager.shared.unlockSuccess()
            say("Bays 1 + 3 + 4 (−72 − 33 − 19 = −124°C) hit exact 216°C return! Overhead steam clears (wide view updated), releasing the Cast-Iron Wheel Rim!", "1 + 3 + 4 号盘管（−72 − 33 − 19 = −124°C）精确达成 216°C 回流！室顶蒸汽瞬间排空（全景已同步），弹出「铸铁阀轮外环」！", ok: true)
        } else {
            SoundManager.shared.playErrorThud(); HapticsManager.shared.lockedError()
            say("Turbine return reads \(returnTemp)°C (drop −\(totalDrop)°C) — target exact 216°C (−124°C drop from 340°C inlet)!", "当前回流温度为 \(returnTemp)°C（总降温 −\(totalDrop)°C）——必须精确降至 216°C（从 340°C 降温 124°C）！")
        }
    }

    // Room 67 (20): Halite Crystal Prism Snell Receiver Stepper (index 0..2, clamps 15..45 deg)
    func r67StepPrism(index: Int, delta: Int) {
        guard (0..<3).contains(index), r67PrismAngles.count == 3 else { return }
        guard !flags.contains("r67_prism_aligned") else { return }
        r67PrismAngles[index] = max(15, min(45, r67PrismAngles[index] + delta))
        SoundManager.shared.playTumblerTick(); HapticsManager.shared.tumblerTick()
    }

    // Room 67 (21): Commit Halite Snell Refraction Prisms ([24, 30, 37] -> r67_prism_aligned)
    func r67CommitPrisms() {
        guard !flags.contains("r67_prism_aligned") else { return }
        if r67PrismAngles == [24, 30, 37] {
            flags.insert("r67_prism_aligned"); overlay = nil; hintSpot = nil
            SoundManager.shared.playGearMesh(); SoundManager.shared.playUnlockChime(); HapticsManager.shared.unlockSuccess()
            say("Halite refractions 24° · 30° · 37° locked (sin θ_r = sin θ_i / 1.54)! A golden beam ignites the rock-salt chandelier (wide view updated) and opens the salt reliquary holding the Iron Ratchet Pawl!", "石盐折射角 24° · 30° · 37° 完美校准（sin θ_r = sin θ_i / 1.54）！金色光束点亮盐矿水晶吊灯（全景已同步），圣龛弹开露出「锻铁棘轮棘爪」！", ok: true)
        } else {
            SoundManager.shared.playErrorThud(); HapticsManager.shared.lockedError()
            say("Refracted rays miss the chandelier crystal (\(r67PrismAngles[0])° / \(r67PrismAngles[1])° / \(r67PrismAngles[2])°)! Divide sin(38.0°)=0.616, sin(50.4°)=0.770, sin(67.5°)=0.924 by n = 1.54.", "折射光束偏离水晶吊灯（当前 \(r67PrismAngles[0])° / \(r67PrismAngles[1])° / \(r67PrismAngles[2])°）！请用折射率 n = 1.54 分别除以 0.616、0.770、0.924 查表。")
        }
    }

    // Room 67 (22): Davy-Lamp Methane Ventilation Dial Stepper (requires r67_lamp_placed; index 0..2, clamps 10..40 tenths of %)
    func r67StepMethane(index: Int, delta: Int) {
        guard (0..<3).contains(index), r67MethanePct.count == 3 else { return }
        guard !flags.contains("r67_vent_open") else { return }
        guard flags.contains("r67_lamp_placed") else {
            SoundManager.shared.playErrorThud(); HapticsManager.shared.lockedError()
            say("Chimney is dark and unmeasured! Place the Miner's Davy Safety Lamp inside the brass test chimney first.", "检测灯筒里没有光源！请先将「矿工戴维安全灯」置入密封黄铜灯筒。")
            return
        }
        r67MethanePct[index] = max(10, min(40, r67MethanePct[index] + delta))
        SoundManager.shared.playTumblerTick(); HapticsManager.shared.tumblerTick()
    }

    // Room 67 (23): Commit Davy-Lamp Methane Ventilation Settings (requires r67_lamp_placed; [20, 30, 35] -> r67_vent_open)
    func r67CommitMethane() {
        guard !flags.contains("r67_vent_open") else { return }
        guard flags.contains("r67_lamp_placed") else {
            SoundManager.shared.playErrorThud(); HapticsManager.shared.lockedError()
            say("Place the Miner's Davy Safety Lamp inside the brass chimney to measure all three blue flame caps first!", "请先置入「矿工戴维安全灯」观测三处蓝焰高度后再提交！")
            return
        }
        if r67MethanePct == [20, 30, 35] {
            flags.insert("r67_vent_open"); overlay = nil; hintSpot = nil
            SoundManager.shared.playSteamHiss(); SoundManager.shared.playUnlockChime(); HapticsManager.shared.unlockSuccess()
            say("2.0% · 3.0% · 3.5% CH₄ verified (20 / 48 / 68 mm caps; +8, +12, +16, +20 mm)! The gas-cage chest unlocks revealing the Oak Brake Lever Bar!", "2.0% · 3.0% · 3.5% 甲烷浓度校准通过（焰帽增量 +8/+12/+16/+20 mm → 68 mm）！气栅锁箱弹开，露出「橡木制动杠杆」！", ok: true)
        } else {
            SoundManager.shared.playErrorThud(); HapticsManager.shared.lockedError()
            let p0 = String(format: "%.1f", Double(r67MethanePct[0]) / 10.0)
            let p1 = String(format: "%.1f", Double(r67MethanePct[1]) / 10.0)
            let p2 = String(format: "%.1f", Double(r67MethanePct[2]) / 10.0)
            say("Readings \(p0)% / \(p1)% / \(p2)% rejected! Check the bench scale (12 → 20 → 32 → 48 mm) and extrapolate the +20 mm step to 68 mm.", "设定值 \(p0)% / \(p1)% / \(p2)% 未通过！请核对刻度表（12 → 20 → 32 → 48 mm），外推下一阶 +20 mm 对应 68 mm。")
        }
    }

    // Room 68 (24): FLIR Fumarole Thermal Ranking Picker (requires r68_lens_mounted; code in ["A","B","G","D","E"])
    func r68PickFumarole(_ code: String) {
        let valid = ["A", "B", "G", "D", "E"]
        guard valid.contains(code) else { return }
        guard !flags.contains("r68_flir_solved") else { return }
        guard flags.contains("r68_lens_mounted") else {
            SoundManager.shared.playErrorThud(); HapticsManager.shared.lockedError()
            say("Infrared objective is unfiltered! Collect Germanium IR Filter Lens from the Pelican case and thread it onto the FLIR wall first.", "红外物镜缺少锗晶滤镜！请先从装备箱拾取「锗晶体红外滤镜」并旋上光谱墙。")
            return
        }
        if let existing = r68FumaroleOrder.firstIndex(of: code) {
            r68FumaroleOrder.remove(at: existing)
            SoundManager.shared.playBrassClick(); HapticsManager.shared.brassTap()
            return
        }
        guard r68FumaroleOrder.count < 5 else { return }
        r68FumaroleOrder.append(code)
        SoundManager.shared.playBrassClick(); HapticsManager.shared.tumblerTick()
    }

    // Room 68 (25): Clear FLIR Fumarole Sequence
    func r68ClearFumaroles() {
        guard !flags.contains("r68_flir_solved") else { return }
        r68FumaroleOrder = []
        SoundManager.shared.playBrassClick(); HapticsManager.shared.brassTap()
    }

    // Room 68 (26): Commit FLIR Blackbody Ranking (requires r68_lens_mounted; ["G","A","E","B","D"] -> r68_flir_solved)
    func r68CommitFlir() {
        guard !flags.contains("r68_flir_solved") else { return }
        guard flags.contains("r68_lens_mounted") else {
            SoundManager.shared.playErrorThud(); HapticsManager.shared.lockedError()
            say("Thread the Germanium IR Filter Lens onto the FLIR camera objective before committing thermal rankings!", "请先将「锗晶体红外滤镜」旋上红外物镜再提交温度排序！")
            return
        }
        if r68FumaroleOrder == ["G", "A", "E", "B", "D"] {
            flags.insert("r68_flir_solved"); overlay = nil; hintSpot = nil
            SoundManager.shared.playGearMesh(); SoundManager.shared.playUnlockChime(); HapticsManager.shared.unlockSuccess()
            say("Γ(1260 K) > Α(1035 K) > Ε(828 K) > Β(690 K) > Δ(630 K) verified via Wien's Law! The FLIR console pops its chip slot revealing the Seismic Override Chip!", "依维恩位移定律验证通过：Γ(1260 K) > Α(1035 K) > Ε(828 K) > Β(690 K) > Δ(630 K)！红外控台弹出「防震越权芯片」！", ok: true)
        } else {
            r68FumaroleOrder = []
            SoundManager.shared.playErrorThud(); HapticsManager.shared.lockedError()
            say("Thermal ranking mismatch — remember T = 2898 / λ_max: SHORTER wavelength is HOTTER! Rank Γ(2.3), Α(2.8), Ε(3.5), Β(4.2), Δ(4.6) µm.", "黑体温度排序有误已重置——牢记 T = 2898 / λ_max，峰值波长越短温度越高！请按由热到冷重排。")
        }
    }

    // MARK: - Wave 7 Context-Aware Progressive Hints (Rooms 59–68)
    var currentHintW7: HintResult? { nextHintW7() }

    func nextHintW7() -> HintResult? {
        switch currentRoom {
        case .room59:
            if !flags.contains("r59_blade_taken") {
                return HintResult(textEN: "Zoom into the left candlelit tasting barrel to read the Remuage riddling schedule and collect the Engraved Champagne Sabre Blade.", textZH: "点左侧烛光品酒木桶放大，阅读转瓶工艺单并拾取「雕花精钢香槟军刀刃」。", spotView: "room", spotX: 0.11, spotY: 0.68)
            }
            if !flags.contains("r59_casket_open") {
                return HintResult(textEN: "Inspect the chalk wall ledger: Jan 25, 2016 + 4 yrs = Jan 25, 2020 (leap year: Feb has 29 days!). +75 days = 6 Jan + 29 Feb + 31 Mar + 9 Apr → enter 0409 on the oak casket!", textZH: "查阅白垩岩壁账册：2016/1/25 + 4 年 = 2020/1/25（2020 为闰年，2 月 29 天！），再加 75 天 = 4 月 9 日 → 橡木匣输入 0409！", spotView: "room", spotX: 0.50, spotY: 0.66)
            }
            if !flags.contains("r59_hilt_taken") {
                return HintResult(textEN: "Collect the Napoleon Brass Sabre Hilt inside the unlocked oak vintage casket.", textZH: "从打开的橡木珍藏匣里拾取「拿破仑黄铜刀柄护手」。", spotView: "casket", spotX: 0.50, spotY: 0.62)
            }
            if !flags.contains("r59_sabre_built") {
                return HintResult(textEN: "Tap 🔍 on Sabre Blade in toolbox, pick Napoleon Brass Sabre Hilt, and assemble the Ceremonial Champagne Sabre!", textZH: "点道具栏「雕花精钢香槟军刀刃」的 🔍，再选中「拿破仑黄铜刀柄护手」组装成「仪式香槟军刀」！", spotView: nil, spotX: 0.5, spotY: 0.5)
            }
            if !flags.contains("r59_pupitre_aligned") {
                return HintResult(textEN: "Zoom into the oak pupitre rack and align all 4 rows: A: 75° / 9h, B: 65° / 3h, C: 80° / 6h, D: 45° / 12h!", textZH: "点橡木人字转瓶架放大，校准四排倾角与瓶底钟点：A 75°/9点、B 65°/3点、C 80°/6点、D 45°/12点！", spotView: "room", spotX: 0.70, spotY: 0.56)
            }
            if !flags.contains("r59_sabre_aligned") && !flags.contains("r59_magnum_sabred") {
                return HintResult(textEN: "Pick Ceremonial Champagne Sabre in your toolbox and align its dull spine along the chilled Magnum's glass seam!", textZH: "在工具箱选中「仪式香槟军刀」，将其钝背对准冰镇大瓶香槟的合模线！", spotView: "pupitre", spotX: 0.50, spotY: 0.52)
            }
            if !flags.contains("r59_magnum_sabred") {
                return HintResult(textEN: "Tap the aligned Champagne Sabre again to shear the Magnum's glass lip cleanly!", textZH: "再点一下已对准的香槟军刀利落削开大瓶瓶口！", spotView: "pupitre", spotX: 0.52, spotY: 0.44)
            }
            if !flags.contains("r59_key_taken") {
                return HintResult(textEN: "Collect the Wrought-Iron Cellar Key revealed inside the sabred Magnum neck cavity.", textZH: "拾取大瓶香槟瓶颈暗槽中滑出的「锻铁地窖门钥匙」。", spotView: "pupitre", spotX: 0.50, spotY: 0.60)
            }
            if !flags.contains("r59_door_key_in") {
                return HintResult(textEN: "Zoom into the right wrought-iron cellar gate, pick Wrought-Iron Cellar Key, and insert it into the padlock.", textZH: "点右侧锻铁地窖大门放大，选中「锻铁地窖门钥匙」插进铁挂锁。", spotView: "room", spotX: 0.89, spotY: 0.52)
            }
            return HintResult(textEN: "Tap the inserted Cellar Key to unclasp the padlock and exit Les Crayères Champagne Vault!", textZH: "再点一下锻铁地窖门钥匙转动开锁，走出兰斯香槟白垩岩地窖！", spotView: "door", spotX: 0.42, spotY: 0.58)

        case .room60:
            if !flags.contains("r60_rake_head_taken") {
                return HintResult(textEN: "Zoom into the left gilded portrait alcove to read the European roulette opposite-sector rule and collect the Brass Croupier Rake Head.", textZH: "点左侧鎏金肖像壁龛放大，阅读欧式轮盘对径规则并拾取「黄铜荷官筹码耙头」。", spotView: "room", spotX: 0.11, spotY: 0.50)
            }
            if !flags.contains("r60_shaft_taken") {
                return HintResult(textEN: "Zoom into the European roulette wheel to inspect Ivory 19 & Gold 36 and collect the Threaded Mahogany Rake Shaft.", textZH: "点欧式轮盘桌放大，观察象牙球 19 与金球 36 的位置并拾取「螺纹红木耙柄」。", spotView: "room", spotX: 0.31, spotY: 0.66)
            }
            if !flags.contains("r60_rake_built") {
                return HintResult(textEN: "Tap 🔍 on Brass Croupier Rake Head in toolbox, pick Threaded Mahogany Rake Shaft, and assemble the Full-Length Croupier Rake!", textZH: "点道具栏「黄铜荷官筹码耙头」的 🔍，再选中「螺纹红木耙柄」组合成「荷官长柄筹码耙」！", spotView: nil, spotX: 0.5, spotY: 0.5)
            }
            if !flags.contains("r60_rake_hooked") && !flags.contains("r60_poker_revealed") {
                return HintResult(textEN: "Zoom into the center Texas Hold'em table, pick Full-Length Croupier Rake, and hook the velvet shroud ring.", textZH: "点中央德州扑克桌放大，选中「荷官长柄筹码耙」勾住丝绒幕布铜环。", spotView: "room", spotX: 0.52, spotY: 0.66)
            }
            if !flags.contains("r60_poker_revealed") {
                return HintResult(textEN: "Tap the hooked Croupier Rake again to pull the weighted velvet shroud aside and expose all cards!", textZH: "再点一下筹码耙拉开丝绒幕布，露出全部公共牌与四位贵宾底牌！", spotView: "poker", spotX: 0.52, spotY: 0.50)
            }
            if !flags.contains("r60_top_unlocked") {
                return HintResult(textEN: "On the 37-pocket European wheel, opposite 19 (idx 3) is 16+33 = 49, and opposite 36 (idx 13) is 7+28 = 35 → enter 4935 on the podium top dial!", textZH: "37 格欧式轮盘中，19 对径为 16+33 = 49，36 对径为 7+28 = 35 → 荷官台顶盖锁输入 4935！", spotView: "room", spotX: 0.71, spotY: 0.58)
            }
            if !flags.contains("r60_safe_open") {
                return HintResult(textEN: "Best 5-card Hold'em hands on K-K-10-10-6: Seat 4 (KKKTT) > Seat 9 (TTTKK) > Seat 2 (KKQQT counterfeits 10s!) > Seat 6 (KKTTA) → enter 4926!", textZH: "公共牌 K-K-10-10-6 最佳五张牌排序：4座(KKKTT) > 9座(TTTKK) > 2座(KKQQT 盖过桌面10对！) > 6座(KKTTA) → 内保险箱输入 4926！", spotView: "podium", spotX: 0.50, spotY: 0.50)
            }
            if !flags.contains("r60_key_taken") {
                return HintResult(textEN: "Collect the Salon Privé Gilded Key revealed inside the unlocked inner brass safe.", textZH: "拾取打开的内嵌黄铜保险箱里的「贵宾沙龙鎏金钥匙」。", spotView: "podium", spotX: 0.50, spotY: 0.66)
            }
            if !flags.contains("r60_door_key_in") {
                return HintResult(textEN: "Zoom into the right gilded double doors, pick Salon Privé Gilded Key, and insert it into the bronze lock.", textZH: "点右侧鎏金双开门放大，选中「贵宾沙龙鎏金钥匙」插进法式青铜锁孔。", spotView: "room", spotX: 0.89, spotY: 0.52)
            }
            return HintResult(textEN: "Tap the inserted Gilded Key to unbolt the double doors and step out onto Monte Carlo's terrace!", textZH: "再点一下鎏金钥匙转动开门，步出蒙特卡洛高额沙龙！", spotView: "door", spotX: 0.44, spotY: 0.56)

        case .room61:
            if !flags.contains("r61_shaft_taken") {
                return HintResult(textEN: "Zoom into the left leather guest ledger to study the modulo routing formula & July stays, and collect the Dumbwaiter Pulley Shaft.", textZH: "点左侧真皮宾客登记簿放大，查看双模数公式与七月入住表并拾取「传菜梯滑轮方轴」。", spotView: "room", spotX: 0.11, spotY: 0.68)
            }
            if !flags.contains("r61_pigeonhole_open") {
                return HintResult(textEN: "Zoom into the 6×9 pigeonhole rack: Floor=(N mod 6)+1, Unit=(N mod 9)+1 → A(152)=309, B(205)=208, C(317)=603, D(423)=401!", textZH: "点 6×9 钥匙架放大：Floor=(N mod 6)+1、Unit=(N mod 9)+1 → A=309、B=208、C=603、D=401！", spotView: "room", spotX: 0.33, spotY: 0.48)
            }
            if !flags.contains("r61_wheel_taken") {
                return HintResult(textEN: "Zoom into the brass pneumatic dispatch tube to read the interval formula slip and collect the Spoked Brass Pulley Wheel.", textZH: "点黄铜气动传信筒放大，阅读调度纸条并拾取「黄铜辐条手轮」。", spotView: "room", spotX: 0.52, spotY: 0.52)
            }
            if !flags.contains("r61_crank_built") {
                return HintResult(textEN: "Tap 🔍 on Dumbwaiter Pulley Shaft in toolbox, pick Spoked Brass Pulley Wheel, and assemble the Dumbwaiter Hoist Crank!", textZH: "点道具栏「传菜梯滑轮方轴」的 🔍，再选中「黄铜辐条手轮」组合成「传菜梯升降摇柄」！", spotView: nil, spotX: 0.5, spotY: 0.5)
            }
            if !flags.contains("r61_dial_open") {
                return HintResult(textEN: "Sweep half-open July nights [S, E): Jul 8 peaks at 5 guests, Jul 9 & 10 hold 4 guests (3 nights ≥ 4) → enter 0853 on the oak dumbwaiter!", textZH: "扫描七月半开入住区间 [S, E)：7月08日峰值 5 人，7月9/10日各 4 人（共 3 晚 ≥ 4 人）→ 传菜梯输入 0853！", spotView: "room", spotX: 0.70, spotY: 0.54)
            }
            if !flags.contains("r61_crank_in") && !flags.contains("r61_dumbwaiter_open") {
                return HintResult(textEN: "Pick Dumbwaiter Hoist Crank in your toolbox and seat it onto the unlocked square hoist arbor.", textZH: "在工具箱选中「传菜梯升降摇柄」，套上已解锁的传菜梯方轴。", spotView: "dumbwaiter", spotX: 0.50, spotY: 0.56)
            }
            if !flags.contains("r61_dumbwaiter_open") {
                return HintResult(textEN: "Tap the seated Dumbwaiter Hoist Crank again to wind the oak shutter upward!", textZH: "再点一下升降摇柄摇升橡木传菜井闸门！", spotView: "dumbwaiter", spotX: 0.50, spotY: 0.56)
            }
            if !flags.contains("r61_key_taken") {
                return HintResult(textEN: "Collect the Grand Lobby Master Key resting in the lit brass dumbwaiter cab.", textZH: "拾取橡木传菜井黄铜轿厢里的「大堂黄铜总钥匙」。", spotView: "dumbwaiter", spotX: 0.50, spotY: 0.64)
            }
            if !flags.contains("r61_door_key_in") {
                return HintResult(textEN: "Zoom into the right brass-grilled lobby door, pick Grand Lobby Master Key, and insert it into the mortise lock.", textZH: "点右侧黄铜格栅大堂门放大，选中「大堂黄铜总钥匙」插进锁孔。", spotView: "room", spotX: 0.89, spotY: 0.52)
            }
            return HintResult(textEN: "Tap the inserted Lobby Master Key to unbolt the brass grill and exit the 1928 Grand Hotel desk!", textZH: "再点一下大堂总钥匙转动开门，走出 1928 大酒店首席礼宾台！", spotView: "door", spotX: 0.39, spotY: 0.58)

        case .room62:
            if !flags.contains("r62_pin_taken") {
                return HintResult(textEN: "Zoom into the left hinoki counter to check the Kaiseki course order card and collect the Carved Cedar Alignment Dowel.", textZH: "点左侧素木桧木吧台放大，查看怀石菜序卡并拾取「雕花桧木定位销」。", spotView: "room", spotX: 0.11, spotY: 0.68)
            }
            if !flags.contains("r62_hearth_open") {
                return HintResult(textEN: "From the Tokonoma scroll: 1st Sakizuke=Spring(Celadon #3), 2nd Wanmono=Winter(Lacquer #8), 3rd Yakimono=Summer(Bamboo #7), 4th Gohan=Autumn(Oribe #5) → enter 3875 on the hearth!", textZH: "依床之间挂轴：先付=春(青瓷#3)、椀物=冬(漆盒#8)、烧物=夏(竹篮#7)、御饭=秋(织部#5) → 灶台抽屉输入 3875！", spotView: "room", spotX: 0.51, spotY: 0.66)
            }
            if !flags.contains("r62_wedge_taken") {
                return HintResult(textEN: "Collect the Dovetail Joinery Spline inside the unlocked clay hearth drawer.", textZH: "拾取打开的土锅灶台抽屉里的「燕尾榫木契」。", spotView: "hearth", spotX: 0.50, spotY: 0.64)
            }
            if !flags.contains("r62_kumiko_key_built") {
                return HintResult(textEN: "Tap 🔍 on Dovetail Joinery Spline in toolbox, pick Carved Cedar Alignment Dowel, and interlock the Cedar Joinery Key!", textZH: "点道具栏「燕尾榫木契」的 🔍，再选中「雕花桧木定位销」榫卯组合成「榫卯组合木钥」！", spotView: nil, spotX: 0.5, spotY: 0.5)
            }
            if !flags.contains("r62_kumiko_key_in") && !flags.contains("r62_kumiko_open") {
                return HintResult(textEN: "Zoom into the kumiko puzzle box, pick Interlocked Cedar Joinery Key, and seat it into the side dovetail to free the tracks.", textZH: "点组子机关木盒放大，选中「榫卯组合木钥」卡入侧面燕尾槽解锁滑轨。", spotView: "room", spotX: 0.70, spotY: 0.64)
            }
            if !flags.contains("r62_kumiko_open") {
                return HintResult(textEN: "Inside the 5×5 Kumiko box, follow the unique 7-move path: B Left 2 → A Up 1 → E Up 1 → D Left 3 → C Down 2 → E Down 1 → Red Key K Right 3!", textZH: "在 5×5 组子盒中按唯一七步路径滑动：B 左 2 → A 上 1 → E 上 1 → D 左 3 → C 下 2 → E 下 1 → 红木主钥 K 右 3！", spotView: "kumiko", spotX: 0.50, spotY: 0.50)
            }
            if !flags.contains("r62_key_taken") {
                return HintResult(textEN: "Collect the Brass Noren Partition Key revealed inside the opened kumiko himitsu-bako.", textZH: "拾取打开的组子机关盒里的「暖帘拉门铜钥」。", spotView: "kumiko", spotX: 0.50, spotY: 0.62)
            }
            if !flags.contains("r62_noren_parted") {
                return HintResult(textEN: "Zoom into the right indigo noren curtain and tap it to part the linen aside and expose the cedar shoji latch!", textZH: "点右侧靛蓝暖帘放大，点击拨开麻布暖帘露出桧木拉门锁孔！", spotView: "room", spotX: 0.89, spotY: 0.52)
            }
            if !flags.contains("r62_door_key_in") {
                return HintResult(textEN: "Pick Brass Noren Partition Key in your toolbox and insert it into the flush cedar shoji mortise.", textZH: "在工具箱选中「暖帘拉门铜钥」，插进桧木拉门暗嵌锁孔。", spotView: "door", spotX: 0.44, spotY: 0.58)
            }
            return HintResult(textEN: "Tap the inserted Partition Key to turn & slide open the cedar shoji onto Kyoto's moss garden!", textZH: "再点一下暖帘拉门铜钥转动并推开桧木拉门，步入京都苔庭！", spotView: "door", spotX: 0.44, spotY: 0.58)

        case .room63:
            if !flags.contains("r63_crystal_taken") {
                return HintResult(textEN: "Zoom into the left watchmaker's bench to read the 500-day Gregorian plaque and collect the Smudged Sapphire Watch Crystal.", textZH: "点左侧胡桃木制表台放大，阅读 500 天万年历铭牌并拾取「留有指纹的蓝宝石表镜」。", spotView: "room", spotX: 0.11, spotY: 0.68)
            }
            if !flags.contains("r63_calendar_open") {
                return HintResult(textEN: "Zoom into the Perpetual Calendar: 2024 has 366 days (307 left after Feb 28), leaving 193 days in 2025 → July 12 (Leap Cam 1); 500 mod 7 = 3 → Wed+3 = SAT (1 - 07 - 12 - SAT)!", textZH: "点万年历座钟放大：2024 年 366 天（2/28 后余 307 天），进入 2025 年第 193 天为 7 月 12 日（闰年凸轮 1），周三 + 3 = 周六（1-07-12-SAT）！", spotView: "room", spotX: 0.31, spotY: 0.50)
            }
            if !flags.contains("r63_brush_taken") {
                return HintResult(textEN: "Collect the Graphite Powder & Lifting Tape Kit from the unlocked walnut calendar bezel drawer.", textZH: "从打开的万年历胡桃木暗屉拾取「石墨粉刷与拓印胶膜」。", spotView: "calendar", spotX: 0.76, spotY: 0.74)
            }
            if !flags.contains("r63_print_lifted") {
                return HintResult(textEN: "Tap 🔍 on Smudged Sapphire Watch Crystal in toolbox, pick Graphite Powder Kit, and peel the Master Watchmaker's Lifted Print!", textZH: "点道具栏「留有指纹的蓝宝石表镜」的 🔍，再选中「石墨粉刷与拓印胶膜」提取「制表大师指纹拓膜」！", spotView: nil, spotX: 0.5, spotY: 0.5)
            }
            if !flags.contains("r63_code_open") {
                return HintResult(textEN: "Inspect Calibre 63 under the microscope ignoring blued screws: Barrel(2×2+2=6), Train(4×2=8), Escapement(2+2=4), Balance(2+2+1=5) → enter 6845 on the glass case!", textZH: "在显微镜下清点功能红宝石（忽略蓝钢螺丝）：发条盒 6、轮系 8、擒纵 4、摆轮 5 → 玻璃展柜输入 6845！", spotView: "room", spotX: 0.70, spotY: 0.56)
            }
            if !flags.contains("r63_print_placed") && !flags.contains("r63_case_open") {
                return HintResult(textEN: "Pick Master Watchmaker's Lifted Print in your toolbox and press it onto the biometric optical scanner.", textZH: "在工具箱选中「制表大师指纹拓膜」，贴合到玻璃展柜光学指纹仪上。", spotView: "case", spotX: 0.50, spotY: 0.64)
            }
            if !flags.contains("r63_case_open") {
                return HintResult(textEN: "Tap the positioned fingerprint film again to trigger the hydraulic lift and elevate the bullet-resistant dome!", textZH: "再点一下指纹拓膜触发光学比对，液压升起防弹玻璃罩！", spotView: "case", spotX: 0.50, spotY: 0.64)
            }
            if !flags.contains("r63_key_taken") {
                return HintResult(textEN: "Collect the Platinum Vault Winding Key revealed beneath the elevated glass dome.", textZH: "拾取防弹玻璃罩下露出的「铂金金库上链钥匙」。", spotView: "case", spotX: 0.50, spotY: 0.58)
            }
            if !flags.contains("r63_door_key_in") {
                return HintResult(textEN: "Zoom into the right Geneva steel vault door, pick Platinum Vault Winding Key, and seat it onto the square arbor.", textZH: "点右侧日内瓦制表金库门放大，选中「铂金金库上链钥匙」套上方轴。", spotView: "room", spotX: 0.89, spotY: 0.52)
            }
            return HintResult(textEN: "Tap the seated Platinum Winding Key to rotate 360° and open Atelier d'Horlogerie Genève!", textZH: "再点一下铂金上链钥匙旋转 360° 撤回锁舌，走出日内瓦高级制表金库！", spotView: "door", spotX: 0.40, spotY: 0.56)

        case .room64:
            if !flags.contains("r64_pin_taken") {
                return HintResult(textEN: "Zoom into the left bespoke tuxedo jacket to read the IWTO wool & mirror optics cards and collect the Mirror Hinge Locking Pin.", textZH: "点左侧定制礼服放大，阅读 IWTO 羊毛支数与三面镜光学卡并拾取「试衣镜铰链定角销」。", spotView: "room", spotX: 0.11, spotY: 0.56)
            }
            if !flags.contains("r64_swatches_open") {
                return HintResult(textEN: "Grade wool coarsest→finest (17.75→120s #6, 16.75→140s #9, 15.75→160s #2, 14.75→180s #4) → enter 6924 on the walnut swatch cabinet!", textZH: "按羊毛微米由粗到细排序（120s #6 → 140s #9 → 160s #2 → 180s #4）→ 样本柜密码锁输入 6924！", spotView: "room", spotX: 0.31, spotY: 0.55)
            }
            if !flags.contains("r64_bow_taken") {
                return HintResult(textEN: "Collect the Engraved Brass Key Handle from the unlocked walnut wool-swatch cabinet.", textZH: "拾取打开的胡桃木羊毛样本柜里的「雕花黄铜铰链匙柄」。", spotView: "swatches", spotX: 0.74, spotY: 0.68)
            }
            if !flags.contains("r64_hinge_key_built") {
                return HintResult(textEN: "Tap 🔍 on Mirror Hinge Locking Pin in toolbox, pick Engraved Brass Key Handle, and forge the Calibrated Mirror Hinge Key!", textZH: "点道具栏「试衣镜铰链定角销」的 🔍，再选中「雕花黄铜铰链匙柄」组合成「校准试衣镜调角匙」！", spotView: nil, spotX: 0.5, spotY: 0.5)
            }
            if !flags.contains("r64_mirror_key_in") && !flags.contains("r64_mirror_aligned") {
                return HintResult(textEN: "Zoom into the center three-way tailor mirror, pick Calibrated Mirror Hinge Key, and seat it into the brass protractor hinge.", textZH: "点中央三面立镜放大，选中「校准试衣镜调角匙」插入黄铜分度铰链。", spotView: "room", spotX: 0.51, spotY: 0.52)
            }
            if !flags.contains("r64_mirror_aligned") {
                return HintResult(textEN: "Solve N = (360 / α) − 1 = 5 → lock both triptych mirror wings at exactly 60° to align the 4 bounce-tagged chalk digits!", textZH: "解方程 N = (360 / α) − 1 = 5 → 将三面立镜锁定在 60° 对齐四位视差划粉数字！", spotView: "mirror", spotX: 0.50, spotY: 0.52)
            }
            if !flags.contains("r64_pedestal_open") {
                return HintResult(textEN: "Apply reflection parity to 1×:5, 2×:9, 1×:2, 2×:6 (odd 1× flips 5↔2, even 2× unchanged) → enter 2956 on the velvet fitting pedestal!", textZH: "按奇偶反射规则破译 1×:5、2×:9、1×:2、2×:6（1× 翻转 5↔2，2× 不变）→ 试衣台输入 2956！", spotView: "room", spotX: 0.71, spotY: 0.66)
            }
            if !flags.contains("r64_key_taken") {
                return HintResult(textEN: "Collect the Savile Row Toggle Latch Key from the unlocked velvet fitting pedestal.", textZH: "拾取打开的试衣台暗格里的「萨维尔暗门衣钩钥匙」。", spotView: "pedestal", spotX: 0.50, spotY: 0.64)
            }
            if !flags.contains("r64_wardrobe_key_in") {
                return HintResult(textEN: "Zoom into the right oak suit wardrobe, pick Savile Row Toggle Latch Key, and insert it into the concealed brass coat-hook cylinder.", textZH: "点右侧无缝橡木衣柜放大，选中「萨维尔暗门衣钩钥匙」插入隐藏黄铜衣钩锁芯。", spotView: "room", spotX: 0.89, spotY: 0.52)
            }
            return HintResult(textEN: "Tap the inserted Toggle Latch Key to depress the coat-hook and pivot open the secret Savile Row passage!", textZH: "再点一下衣钩钥匙下压机关，旋开橡木衣柜暗门走出萨维尔街 14 号！", spotView: "wardrobe", spotX: 0.42, spotY: 0.54)

        case .room65:
            if !flags.contains("r65_loupe_taken") {
                return HintResult(textEN: "Zoom into the left glaciology bench to read the stratigraphy & thermodynamic drill log and collect the Polarizing Core Loupe.", textZH: "点左侧冰川实验台放大，阅读地层与热力学日志并拾取「偏光冰芯显微镜」。", spotView: "room", spotX: 0.11, spotY: 0.68)
            }
            if !flags.contains("r65_loupe_mounted") {
                return HintResult(textEN: "Zoom into the backlit acrylic ice-core trough, pick Polarizing Core Loupe, and clamp it onto the core rail.", textZH: "点背光冰芯观察槽放大，选中「偏光冰芯显微镜」卡上导轨。", spotView: "room", spotX: 0.31, spotY: 0.64)
            }
            if !flags.contains("r65_core_read") {
                return HintResult(textEN: "Tap the clamped Polarizing Core Loupe to read the 24.0 / 51.5 / 69.5 m volcanic tephra bands and the 1.5 kg / −20°C capsule gauge!", textZH: "再点一下偏光显微镜读取 24.0 / 51.5 / 69.5 米火山灰层与 1.5 kg / −20°C 冰囊参数！", spotView: "core", spotX: 0.52, spotY: 0.52)
            }
            if !flags.contains("r65_locker_open") {
                return HintResult(textEN: "Stratigraphy age: 2400/8=300 + 2750/5=550 + 1800/3=600 = 1450 yrs → 1986 − 1450 = 536 CE → enter 0536 on the Cryo-Archive Locker!", textZH: "分段沉积年数：300 + 550 + 600 = 1450 年 → 1986 − 1450 = 公元 536 年 → 低温档案柜输入 0536！", spotView: "room", spotX: 0.51, spotY: 0.54)
            }
            if !flags.contains("r65_cell_taken") {
                return HintResult(textEN: "Collect the Lithium Cryo-Cell revealed inside the unlocked Cryo-Archive Locker.", textZH: "拾取打开的低温档案柜里的「低温锂电池芯」。", spotView: "locker", spotX: 0.50, spotY: 0.62)
            }
            if !flags.contains("r65_extractor_open") {
                return HintResult(textEN: "Zoom into the Thermal Core-Extractor: Q = 1.5×2100×20 + 1.5×334000 = 564 kJ; P = 564000/300 = 1880 W → switch ON 1200W + 600W + 80W!", textZH: "点热能熔芯台放大：总热量 63 + 501 = 564 kJ，除以 300 s 得 1880 W → 开启 1200W + 600W + 80W！", spotView: "room", spotX: 0.70, spotY: 0.64)
            }
            if !flags.contains("r65_barrel_taken") {
                return HintResult(textEN: "Collect the De-Icer Lance Barrel melted free inside the thermal extractor.", textZH: "拾取热能熔芯台融冰释放出的「除冰热枪枪管」。", spotView: "extractor", spotX: 0.74, spotY: 0.68)
            }
            if !flags.contains("r65_lance_built") {
                return HintResult(textEN: "Tap 🔍 on De-Icer Lance Barrel in toolbox, pick Lithium Cryo-Cell, and assemble the Powered Thermal Lance!", textZH: "点道具栏「除冰热枪枪管」的 🔍，再选中「低温锂电池芯」组装成「通电热能除冰枪」！", spotView: nil, spotX: 0.5, spotY: 0.5)
            }
            if !flags.contains("r65_door_thawed") {
                return HintResult(textEN: "Zoom into the right frozen polar bulkhead, pick Powered Thermal Lance, and thaw the crystalline ice collar!", textZH: "点右侧厚霜封冻舱门放大，选中「通电热能除冰枪」融化门锁冰霜！", spotView: "room", spotX: 0.89, spotY: 0.52)
            }
            return HintResult(textEN: "Bulkhead frost melted! Tap the thawed dog-wheel again to spin it open and exit Dome C Ice-Core Lab!", textZH: "舱门冰霜已融化！再点一下红色门轮旋转开门，走出南极冰穹 C 实验室！", spotView: "door", spotX: 0.42, spotY: 0.58)

        case .room66:
            if !flags.contains("r66_vkey_taken") {
                return HintResult(textEN: "Zoom into the left borehole clipboard rack to read the 340°C → 216°C return spec and collect the Brass Valve Key.", textZH: "点左侧钻井图纸架放大，查看 340°C → 216°C 降温指标并拾取「黄铜阀门扳键」。", spotView: "room", spotX: 0.13, spotY: 0.56)
            }
            if !flags.contains("r66_valve_seated") && !flags.contains("r66_manifold_solved") {
                return HintResult(textEN: "Zoom into the copper heat-exchanger manifold, pick Brass Valve Key, and fit it onto Bay 1's seized square stem.", textZH: "点铜制冷却汇流阀放大，选中「黄铜阀门扳键」卡上 1 号阀杆。", spotView: "room", spotX: 0.38, spotY: 0.54)
            }
            if !flags.contains("r66_manifold_solved") {
                return HintResult(textEN: "Need exact −124°C drop (340 → 216°C): activate Bays 1 (−72°C) + 3 (−33°C) + 4 (−19°C) and commit!", textZH: "需精确降温 124°C（340 → 216°C）：开启 1 号(−72°C) + 3 号(−33°C) + 4 号(−19°C) 并提交！", spotView: "manifold", spotX: 0.50, spotY: 0.50)
            }
            if !flags.contains("r66_rim_taken") {
                return HintResult(textEN: "Collect the Cast-Iron Wheel Rim released from the vented cooling manifold niche.", textZH: "拾取排空蒸汽后冷却阀组暗格弹出的「铸铁阀轮外环」。", spotView: "manifold", spotX: 0.76, spotY: 0.68)
            }
            if !flags.contains("r66_telemetry_open") {
                return HintResult(textEN: "Zoom into the telemetry console: gradient g = (793−388)/(2.70−1.20) = 270 bar/km → at 3.60 km: 793 + 0.90×270 = 1036 bar → enter 1036!", textZH: "点遥测台放大：压力梯度 (793−388)/1.50 = 270 bar/km → 3.60 km 处 793 + 0.90×270 = 1036 bar → 输入 1036！", spotView: "room", spotX: 0.63, spotY: 0.58)
            }
            if !flags.contains("r66_hub_taken") {
                return HintResult(textEN: "Collect the Hex Drive Hub revealed inside the unlocked telemetry drawer.", textZH: "拾取打开的遥测台装甲抽屉里的「六角驱动轮毂」。", spotView: "telemetry", spotX: 0.74, spotY: 0.68)
            }
            if !flags.contains("r66_wheel_built") {
                return HintResult(textEN: "Tap 🔍 on Cast-Iron Wheel Rim in toolbox, pick Hex Drive Hub, and bolt together the Assembled Blast-Valve Wheel!", textZH: "点道具栏「铸铁阀轮外环」的 🔍，再选中「六角驱动轮毂」紧固成「组装防爆阀手轮」！", spotView: nil, spotX: 0.5, spotY: 0.5)
            }
            if !flags.contains("r66_wheel_mounted") {
                return HintResult(textEN: "Zoom into the right armored blast-valve door, pick Assembled Blast-Valve Wheel, and mount it onto the splined spindle.", textZH: "点右侧装甲防爆阀舱门放大，选中「组装防爆阀手轮」装上花键主轴。", spotView: "room", spotX: 0.87, spotY: 0.52)
            }
            return HintResult(textEN: "Tap the mounted Blast-Valve Wheel to spin counter-clockwise and unseal the −3.60 km lift door!", textZH: "再点一下防爆阀手轮逆时针旋开增压竖井电梯门！", spotView: "door", spotX: 0.50, spotY: 0.54)

        case .room67:
            if !flags.contains("r67_lamp_taken") {
                return HintResult(textEN: "Zoom into the left miner's bench to read the Davy-lamp firedamp scale and collect the Miner's Davy Safety Lamp.", textZH: "点左侧矿工长凳放大，查阅戴维甲烷刻度表并拾取「矿工戴维安全灯」。", spotView: "room", spotX: 0.13, spotY: 0.64)
            }
            if !flags.contains("r67_prism_aligned") {
                return HintResult(textEN: "Zoom into the halite prism altar (n = 1.54): 0.616/1.54=0.40(24°), 0.770/1.54=0.50(30°), 0.924/1.54=0.60(37°) → dial 24° - 30° - 37°!", textZH: "点石盐棱镜祭坛放大（n = 1.54）：0.616/1.54=0.40(24°)、0.770/1.54=0.50(30°)、0.924/1.54=0.60(37°) → 调至 24°-30°-37°！", spotView: "room", spotX: 0.38, spotY: 0.54)
            }
            if !flags.contains("r67_pawl_taken") {
                return HintResult(textEN: "Collect the Iron Ratchet Pawl from the illuminated rock-salt altar reliquary.", textZH: "拾取点亮圣堂后岩盐祭坛暗龛里的「锻铁棘轮棘爪」。", spotView: "altar", spotX: 0.76, spotY: 0.68)
            }
            if !flags.contains("r67_lamp_placed") {
                return HintResult(textEN: "Zoom into the brass gas-test chimney, pick Miner's Davy Safety Lamp, and place it inside to reveal the blue flame caps.", textZH: "点黄铜甲烷检测灯筒放大，选中「矿工戴维安全灯」置入灯筒观测蓝焰。", spotView: "room", spotX: 0.63, spotY: 0.54)
            }
            if !flags.contains("r67_vent_open") {
                return HintResult(textEN: "Davy cap steps grow +8, +12, +16, +20 mm → 48+20 = 68 mm = 3.5% CH₄! Dial West 2.0%, Crown 3.0%, Sump 3.5%!", textZH: "蓝焰阶差呈 +8/+12/+16/+20 mm 递增 → 48+20 = 68 mm 对应 3.5% 甲烷！拨准 2.0% · 3.0% · 3.5%！", spotView: "vent", spotX: 0.36, spotY: 0.52)
            }
            if !flags.contains("r67_bar_taken") {
                return HintResult(textEN: "Collect the Oak Brake Lever Bar from the unlocked gas-cage chest.", textZH: "拾取打开的气栅锁箱里的「橡木制动杠杆」。", spotView: "vent", spotX: 0.76, spotY: 0.70)
            }
            if !flags.contains("r67_hoist_built") {
                return HintResult(textEN: "Tap 🔍 on Oak Brake Lever Bar in toolbox, pick Iron Ratchet Pawl, and assemble the Engaged Hoist Brake Handle!", textZH: "点道具栏「橡木制动杠杆」的 🔍，再选中「锻铁棘轮棘爪」组装成「完整绞车制动柄」！", spotView: nil, spotX: 0.5, spotY: 0.5)
            }
            if !flags.contains("r67_handle_slotted") {
                return HintResult(textEN: "Zoom into the right timber mine-hoist cage, pick Engaged Hoist Brake Handle, and slot it into the iron brake quadrant.", textZH: "点右侧原木矿井绞车放大，选中「完整绞车制动柄」卡入制动齿盘。", spotView: "room", spotX: 0.87, spotY: 0.52)
            }
            return HintResult(textEN: "Tap the slotted Hoist Brake Handle to throw the lever and ascend out of the −130 m Salt-Mine Chapel!", textZH: "再点一下绞车制动柄拉动杠杆释放笼门，驶离地下 130 米盐矿圣堂！", spotView: "hoist", spotX: 0.44, spotY: 0.56)

        case .room68:
            if !flags.contains("r68_lens_taken") {
                return HintResult(textEN: "Zoom into the left Pelican gear case to note Wien's Displacement Law (2898 µm·K) and collect the Germanium IR Filter Lens.", textZH: "点左侧科考装备箱放大，记住维恩位移常数（2898 µm·K）并拾取「锗晶体红外滤镜」。", spotView: "room", spotX: 0.13, spotY: 0.64)
            }
            if !flags.contains("r68_lens_mounted") && !flags.contains("r68_flir_solved") {
                return HintResult(textEN: "Zoom into the FLIR spectrometer wall, pick Germanium IR Filter Lens, and thread it onto the thermal camera objective.", textZH: "点 FLIR 红外光谱墙放大，选中「锗晶体红外滤镜」旋上热成像物镜。", spotView: "room", spotX: 0.38, spotY: 0.52)
            }
            if !flags.contains("r68_flir_solved") {
                return HintResult(textEN: "Wien's Law T = 2898 / λ_max: Γ(2.3 µm = 1260 K) > Α(2.8 = 1035 K) > Ε(3.5 = 828 K) > Β(4.2 = 690 K) > Δ(4.6 = 630 K) → select Γ-Α-Ε-Β-Δ!", textZH: "依 T = 2898 / λ_max，波长越短越热：Γ(2.3) > Α(2.8) > Ε(3.5) > Β(4.2) > Δ(4.6) → 依次点选 Γ-Α-Ε-Β-Δ！", spotView: "flir", spotX: 0.36, spotY: 0.50)
            }
            if !flags.contains("r68_chip_taken") {
                return HintResult(textEN: "Collect the Seismic Override Chip ejected from the solved FLIR spectrometer console.", textZH: "拾取红外光谱墙弹出的「防震越权芯片」。", spotView: "flir", spotX: 0.76, spotY: 0.68)
            }
            if !flags.contains("r68_sulfur_cleared") {
                return HintResult(textEN: "Zoom into the sulfur scrubber bank: t ≡ 2 (mod 4) & t ≡ 3 (mod 5) → t ≡ 18 (mod 20); testing 18+20k ≡ 5 (mod 7) gives 138 → enter 138!", textZH: "点硫磺净化阀组放大：联立 t≡2(mod 4) 与 t≡3(mod 5) 得 t≡18(mod 20)，再满足 t≡5(mod 7) 得唯一解 138 → 输入 138！", spotView: "room", spotX: 0.63, spotY: 0.52)
            }
            if !flags.contains("r68_housing_taken") {
                return HintResult(textEN: "Collect the Ceramic Key Housing unlocked after scrubbing the sulfur haze clear.", textZH: "拾取排净硫磺烟雾后弹出的「耐热陶瓷钥匙壳」。", spotView: "sulfur", spotX: 0.76, spotY: 0.68)
            }
            if !flags.contains("r68_seismic_built") {
                return HintResult(textEN: "Tap 🔍 on Ceramic Key Housing in toolbox, pick Seismic Override Chip, and seat the Programmed Seismic Key!", textZH: "点道具栏「耐热陶瓷钥匙壳」的 🔍，再选中「防震越权芯片」组装成「编程防震越权钥匙」！", spotView: nil, spotX: 0.5, spotY: 0.5)
            }
            if !flags.contains("r68_key_seated") {
                return HintResult(textEN: "Zoom into the right armored seismic blast shutter, pick Programmed Seismic Key, and insert it into the hydraulic override socket.", textZH: "点右侧防震钢制卷帘闸门放大，选中「编程防震越权钥匙」插入液压越权插槽。", spotView: "room", spotX: 0.87, spotY: 0.52)
            }
            return HintResult(textEN: "Tap the seated Programmed Seismic Key to throw the hydraulic release and raise the caldera evacuation shutter!", textZH: "再点一下编程防震越权钥匙拉动液压释放杆，升起防震闸门逃出火山观测站！", spotView: "shutter", spotX: 0.42, spotY: 0.56)

        default:
            return nil
        }
    }

    // MARK: - Wave 7 Integration Checklist Convenience Aliases (Wave7_Integration.md §8)
    func activeWave7Scene() -> String? { currentPhotoNameW7 }
    func wave7Hotspots() -> [HitZone]? { currentHitZonesW7 }
    func wave7Props() -> [ScenePropOverlay] { currentScenePropsW7 }
    func wave7Hint() -> HintResult? { nextHintW7() }
}
