import SwiftUI

// MARK: - Wave 5 (Rooms 39–48 · Act 5 Ancient Sanctuaries + Act 6 Cold War & Cryptanalysis) Photorealistic Escape Engine
extension RealEscapeStore {

    func resetWave5State() {
        r39Sectors = [0, 0, 0, 0]
        r39DoorDials = [5, 5, 5, 5]
        r40SpiceSeq = []
        r40Weights = [false, false, false, false, false, false]
        r41Angles = [0, 0, 0]
        r41Charcoal = 0
        r41WaterTrays = 0
        r42Wheels = [false, true, false, false, true]
        r42BowlSeq = []
        r43Shards = [0, 90, 180, 270]
        r43Nilometer = [0, 0, 0]
        r44SunRings = [60, 60, 60]
        r44Weirs = [1, 1, 1]
        r45GridCounts = [0, 0, 0]
        r45AbjadDials = [40, 60, 80, 90]
        r46Azimuths = [90, 90, 90]
        r47GridX = 5
        r47GridY = 5
        r48PlugPair = []
        r48RotorPos = 5
        r48BakeliteLetters = [0, 0, 0, 0]
    }

    func wave5IntroNarration() {
        switch currentRoom {
        case .room39:
            say("The Zellige Courtyard Hammam — complete the eight-fold Fez Khatam star symmetry, steam the basalt brazier to fog the mirror glyphs, and reverse the reflected polygon dials.", "摩洛哥马赛克庭院浴室——补全非斯八重星形泽利吉对称花纹、以沸泉蒸汽雾化银镜显影星形密码，并镜像翻转开启雪松木格栅门。")
        case .room40:
            say("The Ottoman Spice Vault — cross-reference the four copper spice urns by color and aroma, balance the 1.15-Oka Royal Blend on the dirhem scale, and thread the Ottoman cylindrical screw-key.", "伊斯坦布尔大巴扎香料密窖——依色泽与香气顺序装填四瓮香料、以奥卡换算迪拉姆配平御用天平，再旋合奥斯曼圆柱螺旋钥匙。")
        case .room41:
            say("The Kyoto Urushi Studio — craft the gold-dusting funzutsu, align the three mulberry maki-e stencils to expose the curing prescription, and balance the hinoki muro cabinet.", "京都漆艺金莳绘工坊——装填金粉筒、对齐三层和纸莳绘型纸显影阴干温湿度，联立调平桧木荫室取出黑金漆门栓。")
        case .room42:
            say("The Himalayan Mantra Archive — align all five endless-chain prayer wheels to Open Lotus, assemble the suede singing mallet, and strike the bronze bowls in sacred harmonic ratio order.", "喜马拉雅转经筒藏经阁——解算五联闭环铜链转经筒全开莲花、组装鹿皮颂钵木槌，再依泛音比例敲响铜钵取精铁金刚杵钥匙。")
        case .room43:
            say("The Cairo Papyrus Chamber — size and register the four torn cartouche shards on the light-table, compute the mixed-radix Nile flood rise on the Nilometer, and unseal the Falcon jar.", "开罗莎草纸修复密室——涂胶拼接王名圈莎草纸并透光显影、在尼罗河水位尺推算混合进制涨水差，并以圣甲虫印章启封西向猎鹰神罐。")
        case .room44:
            say("The Nabataean Sandstone Niche — seat the bronze gnomon to align Petra's solstice altitude rings, seal the leaky terracotta sluice with desert beeswax, and balance the 72-liter cistern cascade.", "佩特拉纳巴泰砂岩密龛——立起青铜日晷表针校准佩特拉至分太阳高度角、以荒漠蜂蜡封堵陶塞，再分流 72 升泉水浮起巨石暗栓。")
        case .room45:
            say("The Nasrid Geometric Study — count distinct shared-boundary tiles on the 2×3 alicatado lattice, sum the classical Arabic Abjad chronogram, and fish the bronze key-capsule from the marble rill.", "阿尔罕布拉纳斯里德几何书斋——精确统计 2×3 共享边界瓷砖数量、破译古典阿拉伯阿布贾德数值开启引水渠，并以配重丝绳钓取宫殿钥匙。")
        case .room46:
            say("The Intihuatana Observatory — decode the positional base-10 Inca quipu to deduce the torn indigo cord, bounce the dawn beam across the Intihuatana azimuth vanes, and forge the bronze lock pin.", "安第斯太阳石天文台——破译印加十进制奇普结绳并反推缺失绳数、借黄金太阳镜折射晨光校准拴日石方位角，拼合青铜门栓销。")
        case .room47:
            say("The Tremor Listening Post — slide the vernier loupe over the smoked seismograph drum to remove baseline drift, calibrate the drafting dividers, and triangulate the P/S-wave epicenter.", "1960年代地震监听哨——以游标放大镜修正熏黑滚筒零点漂移破译图纸柜、校准分规并据纵横波到达时差三角定位震中。")
        case .room48:
            say("Hut Six Cipher Room — deduce the missing reciprocal Steckerbrett plug pair from the intercepted WAVE crib, decrypt the remaining tape on the 3-rotor machine, and assemble the Hut Six master key.", "密码破译六号木屋——据截获明文线索 WAVE 反推唯一缺失插线对、通电三转子密码机译出电木盒密词，旋合六号木屋总钥匙。")
        default:
            break
        }
    }

    // MARK: - Wave 5 Bidirectional Manual Toolbox Combines
    func selectWave5Combine(_ id: String) -> Bool {
        // R39: Hammered Copper Ewer + Hot-Water Bronze Dipper -> .inspectCopperEwer
        if ((selectedItem == "copperEwer" && id == "bronzeDipper") || (selectedItem == "bronzeDipper" && id == "copperEwer")) && overlay != .inspectCopperEwer {
            if selectedItem == "copperEwer" { selectedItem = "bronzeDipper" }
            overlay = .inspectCopperEwer
            SoundManager.shared.playBrassClick()
            say("Inspecting Hammered Copper Ewer — tap the narrow spout with Hot-Water Bronze Dipper to decant boiling spring water!", "放大锤纹紫铜细口水壶——直接点击壶口用青铜水瓢灌满滚烫热泉水！")
            return true
        }
        // R40: Hollow Ottoman Screw-Key Barrel + Threaded Brass Key Bit -> .inspectOttomanKey
        if ((selectedItem == "screwKeyBarrel" && id == "ottomanKeyBit") || (selectedItem == "ottomanKeyBit" && id == "screwKeyBarrel")) && overlay != .inspectOttomanKey {
            if selectedItem == "screwKeyBarrel" { selectedItem = "ottomanKeyBit" }
            overlay = .inspectOttomanKey
            SoundManager.shared.playBrassClick()
            say("Inspecting Hollow Ottoman Screw-Key Barrel — tap the reverse-thread sleeve with Threaded Brass Key Bit to assemble the Screw-Key!", "放大奥斯曼螺旋锁空心钥管——直接点击内螺纹套筒旋入黄铜钥匙齿端！")
            return true
        }
        // R41: Silk-Capped Bamboo Tube + Packet of Fine Gold Kinpun -> .inspectFunzutsu
        if ((selectedItem == "bambooTube" && id == "goldPowder") || (selectedItem == "goldPowder" && id == "bambooTube")) && overlay != .inspectFunzutsu {
            if selectedItem == "bambooTube" { selectedItem = "goldPowder" }
            overlay = .inspectFunzutsu
            SoundManager.shared.playBrassClick()
            say("Inspecting Silk-Capped Bamboo Tube — tap the open bamboo throat with Fine Gold Kinpun to load the Maki-e Funzutsu!", "放大丝网竹制粉筒——直接点击竹筒口倒入极细金粉制成莳绘粉筒！")
            return true
        }
        // R42: Carved Peachwood Striker Shaft + Suede-Wrapped Mallet Head -> .inspectSingingMallet
        if ((selectedItem == "strikerShaft" && id == "suedeHead") || (selectedItem == "suedeHead" && id == "strikerShaft")) && overlay != .inspectSingingMallet {
            if selectedItem == "strikerShaft" { selectedItem = "suedeHead" }
            overlay = .inspectSingingMallet
            SoundManager.shared.playBrassClick()
            say("Inspecting Peachwood Striker Shaft — tap the tapered tenon with Suede-Wrapped Mallet Head to assemble the Singing-Bowl Mallet!", "放大雕花桃木颂钵敲棒柄——直接点击锥榫装上鹿皮包头颂钵锤头！")
            return true
        }
        // R43: Torn Papyrus Cartouche Shard 4 + Gum-Arabic Archival Brush -> .inspectPapyrusShard
        if ((selectedItem == "papyrusShard4" && id == "sizingBrush") || (selectedItem == "sizingBrush" && id == "papyrusShard4")) && overlay != .inspectPapyrusShard {
            if selectedItem == "papyrusShard4" { selectedItem = "sizingBrush" }
            overlay = .inspectPapyrusShard
            SoundManager.shared.playBrassClick()
            say("Inspecting Torn Papyrus Shard 4 — tap the frayed edges with Gum-Arabic Archival Brush to size the fibers for bonding!", "放大残缺王名圈莎草纸碎片4——直接点击残边用阿拉伯树胶毛刷均匀涂胶！")
            return true
        }
        // R44: Porous Terracotta Sluice Plug + Block of Desert Beeswax -> .inspectSluicePlug
        if ((selectedItem == "sluicePlug" && id == "waxPlug") || (selectedItem == "waxPlug" && id == "sluicePlug")) && overlay != .inspectSluicePlug {
            if selectedItem == "sluicePlug" { selectedItem = "waxPlug" }
            overlay = .inspectSluicePlug
            SoundManager.shared.playBrassClick()
            say("Inspecting Porous Terracotta Sluice Plug — tap the tapered rim with Desert Beeswax to coat it watertight!", "放大素烧陶质水闸塞——直接点击锥面涂覆荒漠密封蜂蜡！")
            return true
        }
        // R45: Eyeleted Brass Channel Pin + Braided Silk Bookmark Cord -> .inspectChannelPin
        if ((selectedItem == "channelPin" && id == "silkCord") || (selectedItem == "silkCord" && id == "channelPin")) && overlay != .inspectChannelPin {
            if selectedItem == "channelPin" { selectedItem = "silkCord" }
            overlay = .inspectChannelPin
            SoundManager.shared.playBrassClick()
            say("Inspecting Eyeleted Brass Channel Pin — tap the eyelet ring with Braided Silk Cord to knot the Weighted Channel Hook!", "放大带孔黄铜水渠钩针——直接点击针孔系紧编织真丝书签绳制成水渠钓钩！")
            return true
        }
        // R46: Cast-Bronze Lock Pin Shank + Carved Puma Bronze Ring-Head -> .inspectIncaPin
        if ((selectedItem == "bronzePinShank" && id == "pumaRingHead") || (selectedItem == "pumaRingHead" && id == "bronzePinShank")) && overlay != .inspectIncaPin {
            if selectedItem == "bronzePinShank" { selectedItem = "pumaRingHead" }
            overlay = .inspectIncaPin
            SoundManager.shared.playBrassClick()
            say("Inspecting Cast-Bronze Lock Pin Shank — tap the tapered tang with Carved Puma Ring-Head to forge the Inca Bronze Lock Pin!", "放大铸铜石门销柱——直接点击楔榫锁上美洲狮雕花青铜销环！")
            return true
        }
        // R47: Brass Drafting Dividers + Vernier Scale Loupe -> .inspectDividersW5
        if ((selectedItem == "brassDividers" && id == "vernierLoupe") || (selectedItem == "vernierLoupe" && id == "brassDividers")) && overlay != .inspectDividersW5 {
            if selectedItem == "brassDividers" { selectedItem = "vernierLoupe" }
            overlay = .inspectDividersW5
            SoundManager.shared.playBrassClick()
            say("Inspecting Brass Drafting Dividers — tap the arc clamp with Vernier Scale Loupe to build the Calibrated Triangulation Dividers!", "放大黄铜绘图分规——直接点击弧形夹座扣上游标刻度放大镜校准分规！")
            return true
        }
        // R48: Milled Brass Key Shaft + Bakelite Key Grip Bow -> .inspectHutKey
        if ((selectedItem == "hutKeyShaft" && id == "hutKeyBow") || (selectedItem == "hutKeyBow" && id == "hutKeyShaft")) && overlay != .inspectHutKey {
            if selectedItem == "hutKeyShaft" { selectedItem = "hutKeyBow" }
            overlay = .inspectHutKey
            SoundManager.shared.playBrassClick()
            say("Inspecting Milled Brass Key Shaft — tap the threaded collar with Bakelite Key Grip Bow to assemble the Hut Six Master Key!", "放大精铣黄铜钥匙杆——直接点击螺纹套环旋上电木钥匙握柄！")
            return true
        }
        return false
    }

    func inspectWave5Item(_ id: String) -> Bool {
        switch id {
        case "copperEwer", "steamingEwer":
            overlay = .inspectCopperEwer; return true
        case "screwKeyBarrel", "ottomanPadlockKey":
            overlay = .inspectOttomanKey; return true
        case "bambooTube", "filledFunzutsu":
            overlay = .inspectFunzutsu; return true
        case "strikerShaft", "singingMallet":
            overlay = .inspectSingingMallet; return true
        case "papyrusShard4", "mendedShard4":
            overlay = .inspectPapyrusShard; return true
        case "sluicePlug", "sealedSluicePlug":
            overlay = .inspectSluicePlug; return true
        case "channelPin", "weightedGrapple":
            overlay = .inspectChannelPin; return true
        case "bronzePinShank", "incaBronzePin":
            overlay = .inspectIncaPin; return true
        case "brassDividers", "calibratedDividers":
            overlay = .inspectDividersW5; return true
        case "hutKeyShaft", "hutMasterKey":
            overlay = .inspectHutKey; return true
        default:
            return false
        }
    }

    // MARK: - Wave 5 View Titles (All Close-Up Views Across Rooms 39–48)
    var currentViewTitleW5: String? {
        switch (currentRoom, view) {
        case (.room39, "basin"): return L("Octagonal Marble Plunge Basin", "八角大理石热泉水池")
        case (.room39, "zellige"): return L("Eight-Fold Fez Zellige Rosette Wall", "非斯八重星形泽利吉马赛克墙")
        case (.room39, "brazier"): return L("Brass Charcoal & Basalt Steam Brazier", "黄铜玄武岩炭火蒸汽炉")
        case (.room39, "mirror"): return L("Silvered Arch Reflection Mirror", "拱形镀银水雾反射镜")
        case (.room39, "door"): return L("Carved Fez Cedar Mashrabiya Door", "非斯雕花雪松木格栅门")

        case (.room40, "shelves"): return L("Copper Spice Urns & Guild Ledger", "紫铜香料瓮架与商帮账册")
        case (.room40, "burner"): return L("Four-Cup Glazed Ottoman Spice Censer", "四盏彩釉奥斯曼香料焚炉")
        case (.room40, "scale"): return L("Ottoman Two-Pan Dirhem Brass Scale", "奥斯曼迪拉姆双盘黄铜天平")
        case (.room40, "door"): return L("Chained Grand Bazaar Cedar Vault Door", "大巴扎铜链螺旋锁雪松密门")

        case (.room41, "chest"): return L("Urushi Tool Chest & Tokonoma Scroll", "漆艺工具箱与床之间挂轴")
        case (.room41, "makie"): return L("Three-Layer Gold Maki-e Stencil Bench", "三层和纸金莳绘对位案台")
        case (.room41, "muro"): return L("Hinoki Wood Muro Curing Cabinet", "桧木荫室温湿干燥柜")
        case (.room41, "door"): return L("Crane-and-Pine Painted Fusuma Door", "松鹤彩绘隔扇推拉门")

        case (.room42, "altar"): return L("Butter-Lamp Altar & Sutra Pigeonholes", "酥油供灯经案与藏经格")
        case (.room42, "wheels"): return L("Five Endless-Chain Gilded Prayer Wheels", "五座闭环铜链鎏金转经筒")
        case (.room42, "bowls"): return L("Five Tuned Bronze Singing Bowls", "五尊定音锻打铜颂钵")
        case (.room42, "door"): return L("Crimson Lacquer Monastery Double Portal", "朱漆藏式寺院双开大门")

        case (.room43, "desk"): return L("1922 Archival Papyrus Restoration Desk", "1922 莎草纸古物修复台")
        case (.room43, "lighttable"): return L("Backlit Glass Cartouche Light-Table", "透光玻璃王名圈拼图台")
        case (.room43, "nilometer"): return L("Carved Limestone Nilometer Relief", "石灰岩尼罗河水位尺浮雕")
        case (.room43, "jars"): return L("Four Banded Alabaster Canopic Jars", "四尊雪花石膏卡诺匹斯神罐")
        case (.room43, "door"): return L("Wrought-Iron Cairo Museum Archway Grille", "开罗博物馆锻铁拱门铁栅")

        case (.room44, "amphorae"): return L("Sandstone Amphorae & Astronomical Frieze", "砂岩陶罐龛与天文浮雕带")
        case (.room44, "sundial"): return L("Petra Sun-Slit Equinox Shadow Dial", "佩特拉光缝至分日晷坛")
        case (.room44, "cistern"): return L("Nabataean 72-Liter Aqueduct Cascade", "纳巴泰 72 升岩壁引水渠")
        case (.room44, "door"): return L("Monolithic Rose-Sandstone Slide Portal", "玫瑰砂岩巨石横栓密门")

        case (.room45, "lectern"): return L("Inlaid Cedar Calligraphy Lectern", "镶嵌雪松书法经架")
        case (.room45, "dado"): return L("Alicatado 2×3 Dado & Stucco Alcove", "2×3 釉面拼花壁裙与灰泥暗龛")
        case (.room45, "fountain"): return L("Macael Marble Abjad Water Channel", "白大理石阿布贾德水渠与喷泉")
        case (.room45, "door"): return L("Bone-Inlaid Alhambra Garden Portal", "骨嵌雪松阿尔罕布拉花园门")

        case (.room46, "quipu"): return L("Hanging Alpaca-Wool Quipu & Legend Stone", "羊驼毛奇普结绳与铭文石碑")
        case (.room46, "chest"): return L("Basalt Stone Altar Tumbler Chest", "玄武岩三轮密码祭坛箱")
        case (.room46, "window"): return L("Trapezoidal East Solstice Window Sill", "梯形东向至日观测窗台")
        case (.room46, "intihuatana"): return L("Intihuatana Granite Azimuth Monolith", "印蒂瓦塔纳拴日石方位碑")
        case (.room46, "door"): return L("Polygonal Granite Trapezoidal Stone Gate", "多边形花岗岩梯形暗销石门")

        case (.room47, "console"): return L("USGS Olive-Drab Seismic Control Console", "地质局橄榄绿地震监听台")
        case (.room47, "drum"): return L("Smoked-Paper Helicon Seismograph Drum", "熏黑纸面滚筒地震记录仪")
        case (.room47, "cabinet"): return L("Locked Steel Regional Chart Cabinet", "带锁钢制区域图纸档案柜")
        case (.room47, "map"): return L("Backlit Alaska Fault Triangulation Map", "背光阿拉斯加断层三角定位图")
        case (.room47, "door"): return L("Subterranean Steel Bulkhead Exit Door", "地下地震哨钢制防爆出口门")

        case (.room48, "desk"): return L("Daily Keysheet & Intercepted Tape Desk", "每日密表与截获电传纸带桌")
        case (.room48, "plugboard"): return L("Steckerbrett Reciprocal Plugboard", "恩尼格玛互反插线板面板")
        case (.room48, "rotor"): return L("3-Rotor Cipher Machine & Lampboard", "三转子密码机与字母灯盘")
        case (.room48, "bakelite"): return L("Four-Wheel Dark Bakelite Cipher Box", "四轮深棕电木密码盒")
        case (.room48, "door"): return L("Blackout Timber Hut Six Exit Door", "灯火管制六号木屋木门")

        default: return nil
        }
    }

    // MARK: - Wave 5 Photo Assets (Exact 90 Scenes from design/wave5_shot_plan.json)
    var currentPhotoNameW5: String? {
        switch currentRoom {
        case .room39:
            switch view {
            case "room": return flags.contains("r39_steamed") ? "r39_room_steamy" : "r39_room_main"
            case "basin": return "r39_basin_idle"
            case "zellige": return flags.contains("r39_zellige_ok") ? "r39_zellige_open" : "r39_zellige_idle"
            case "brazier": return "r39_brazier_idle"
            case "mirror": return "r39_mirror_fog"
            case "door": return flags.contains("r39_door_open") ? "r39_door_open" : "r39_door_closed"
            default: return flags.contains("r39_steamed") ? "r39_room_steamy" : "r39_room_main"
            }

        case .room40:
            switch view {
            case "room": return flags.contains("r40_scale_ok") ? "r40_room_changed" : "r40_room_main"
            case "shelves": return "r40_shelves_idle"
            case "burner": return flags.contains("r40_spice_ok") ? "r40_burner_open" : "r40_burner_closed"
            case "scale": return flags.contains("r40_scale_ok") ? "r40_scale_balanced" : "r40_scale_idle"
            case "door": return flags.contains("r40_door_open") ? "r40_door_open" : "r40_door_closed"
            default: return flags.contains("r40_scale_ok") ? "r40_room_changed" : "r40_room_main"
            }

        case .room41:
            switch view {
            case "room": return (flags.contains("r41_makie_done") || flags.contains("r41_muro_open")) ? "r41_room_changed" : "r41_room_main"
            case "chest": return "r41_chest_idle"
            case "makie": return (flags.contains("r41_makie_dusted") || flags.contains("r41_makie_done")) ? "r41_makie_dusted" : "r41_makie_idle"
            case "muro": return flags.contains("r41_muro_open") ? "r41_muro_open" : "r41_muro_closed"
            case "door": return flags.contains("r41_door_open") ? "r41_door_open" : "r41_door_closed"
            default: return (flags.contains("r41_makie_done") || flags.contains("r41_muro_open")) ? "r41_room_changed" : "r41_room_main"
            }

        case .room42:
            switch view {
            case "room": return flags.contains("r42_wheels_ok") ? "r42_room_changed" : "r42_room_main"
            case "altar": return "r42_altar_idle"
            case "wheels": return flags.contains("r42_wheels_ok") ? "r42_wheels_open" : "r42_wheels_idle"
            case "bowls": return flags.contains("r42_bowls_ok") ? "r42_bowls_open" : "r42_bowls_idle"
            case "door": return flags.contains("r42_door_open") ? "r42_door_open" : "r42_door_closed"
            default: return flags.contains("r42_wheels_ok") ? "r42_room_changed" : "r42_room_main"
            }

        case .room43:
            switch view {
            case "room": return flags.contains("r43_backlit") ? "r43_room_backlit" : "r43_room_main"
            case "desk": return "r43_desk_idle"
            case "lighttable": return flags.contains("r43_backlit") ? "r43_lighttable_lit" : "r43_lighttable_idle"
            case "nilometer": return "r43_nilometer_idle"
            case "jars": return "r43_jars_idle"
            case "door": return flags.contains("r43_door_open") ? "r43_door_open" : "r43_door_closed"
            default: return flags.contains("r43_backlit") ? "r43_room_backlit" : "r43_room_main"
            }

        case .room44:
            switch view {
            case "room": return flags.contains("r44_cistern_ok") ? "r44_room_flowing" : "r44_room_main"
            case "amphorae": return "r44_amphorae_idle"
            case "sundial": return flags.contains("r44_sundial_ok") ? "r44_sundial_aligned" : "r44_sundial_idle"
            case "cistern": return flags.contains("r44_cistern_ok") ? "r44_cistern_flowing" : "r44_cistern_dry"
            case "door": return flags.contains("r44_door_open") ? "r44_door_open" : "r44_door_closed"
            default: return flags.contains("r44_cistern_ok") ? "r44_room_flowing" : "r44_room_main"
            }

        case .room45:
            switch view {
            case "room": return flags.contains("r45_abjad_ok") ? "r45_room_flowing" : "r45_room_main"
            case "lectern": return "r45_lectern_idle"
            case "dado": return flags.contains("r45_grid_ok") ? "r45_alcove_open" : "r45_dado_idle"
            case "fountain": return flags.contains("r45_abjad_ok") ? "r45_fountain_flowing" : "r45_fountain_dry"
            case "door": return flags.contains("r45_door_open") ? "r45_door_open" : "r45_door_closed"
            default: return flags.contains("r45_abjad_ok") ? "r45_room_flowing" : "r45_room_main"
            }

        case .room46:
            switch view {
            case "room": return flags.contains("r46_az_ok") ? "r46_room_illuminated" : "r46_room_main"
            case "quipu": return "r46_quipu_idle"
            case "chest": return flags.contains("r46_chest_open") ? "r46_chest_open" : "r46_chest_closed"
            case "window": return "r46_window_idle"
            case "intihuatana": return "r46_intihuatana_idle"
            case "door": return flags.contains("r46_door_open") ? "r46_door_open" : "r46_door_closed"
            default: return flags.contains("r46_az_ok") ? "r46_room_illuminated" : "r46_room_main"
            }

        case .room47:
            switch view {
            case "room": return flags.contains("r47_map_open") ? "r47_room_map_open" : "r47_room_main"
            case "console": return "r47_console_idle"
            case "drum": return "r47_drum_idle"
            case "cabinet": return flags.contains("r47_cabinet_open") ? "r47_cabinet_open" : "r47_cabinet_closed"
            case "map": return "r47_map_idle"
            case "door": return flags.contains("r47_door_open") ? "r47_door_open" : "r47_door_closed"
            default: return flags.contains("r47_map_open") ? "r47_room_map_open" : "r47_room_main"
            }

        case .room48:
            switch view {
            case "room": return flags.contains("r48_plug_ok") ? "r48_room_live" : "r48_room_main"
            case "desk": return "r48_desk_idle"
            case "plugboard": return "r48_plugboard_idle"
            case "rotor": return "r48_rotor_idle"
            case "bakelite": return flags.contains("r48_bakelite_open") ? "r48_bakelite_open" : "r48_bakelite_closed"
            case "door": return flags.contains("r48_door_open") ? "r48_door_open" : "r48_door_closed"
            default: return flags.contains("r48_plug_ok") ? "r48_room_live" : "r48_room_main"
            }

        default: return nil
        }
    }

    // MARK: - Wave 5 Transparent PNG Prop Overlays (Strictly Contract Assets)
    var currentScenePropsW5: [ScenePropOverlay] {
        var props: [ScenePropOverlay] = []
        switch (currentRoom, view) {
        // === ROOM 39: The Zellige Courtyard Hammam ===
        case (.room39, "basin"):
            if !flags.contains("r39_basin_tiles_taken") {
                props.append(ScenePropOverlay(id: "r39_btiles", assetName: "prop_zellige_tiles", x: 0.14, y: 0.79, width: 0.16, height: 0.18, rotation: -12))
            }
            if !flags.contains("r39_dipper_taken") {
                props.append(ScenePropOverlay(id: "r39_dipper", assetName: "prop_bronze_dipper", x: 0.86, y: 0.79, width: 0.17, height: 0.20, rotation: 16))
            }
        case (.room39, "zellige"):
            if flags.contains("r39_basin_tiles_in") && !flags.contains("r39_zellige_ok") {
                props.append(ScenePropOverlay(id: "r39_btiles_in", assetName: "prop_zellige_tiles", x: 0.24, y: 0.74, width: 0.13, height: 0.15, rotation: 0))
            }
            if flags.contains("r39_kite_tile_in") && !flags.contains("r39_zellige_ok") {
                props.append(ScenePropOverlay(id: "r39_kite_in", assetName: "prop_kite_tile", x: 0.76, y: 0.74, width: 0.12, height: 0.14, rotation: 0))
            }
            if flags.contains("r39_zellige_ok") && !flags.contains("r39_ewer_taken") {
                props.append(ScenePropOverlay(id: "r39_ewer", assetName: "prop_copper_ewer", x: 0.50, y: 0.56, width: 0.16, height: 0.22, rotation: 0))
            }
        case (.room39, "brazier"):
            if !flags.contains("r39_kite_taken") {
                props.append(ScenePropOverlay(id: "r39_kite", assetName: "prop_kite_tile", x: 0.78, y: 0.78, width: 0.14, height: 0.16, rotation: 14))
            }
            if flags.contains("r39_ewer_poised") && !flags.contains("r39_steamed") {
                props.append(ScenePropOverlay(id: "r39_ewer_poised", assetName: "prop_steaming_ewer", x: 0.30, y: 0.38, width: 0.19, height: 0.23, rotation: -12, isInsertedLock: true, turnDegrees: -42))
            }

        // === ROOM 40: The Ottoman Spice Vault ===
        case (.room40, "shelves"):
            if !flags.contains("r40_bit_taken") {
                props.append(ScenePropOverlay(id: "r40_keybit", assetName: "prop_key_blade", x: 0.68, y: 0.79, width: 0.14, height: 0.17, rotation: -18))
            }
        case (.room40, "burner"):
            if flags.contains("r40_spice_ok") && !flags.contains("r40_w145_taken") {
                props.append(ScenePropOverlay(id: "r40_w145", assetName: "prop_brass_weight", x: 0.35, y: 0.69, width: 0.12, height: 0.16, rotation: 0))
            }
            if flags.contains("r40_spice_ok") && !flags.contains("r40_bowl_taken") {
                props.append(ScenePropOverlay(id: "r40_bowl", assetName: "prop_spice_bowl", x: 0.65, y: 0.69, width: 0.15, height: 0.17, rotation: 0))
            }
        case (.room40, "scale"):
            if flags.contains("r40_bowl_in") {
                props.append(ScenePropOverlay(id: "r40_bowl_pan", assetName: "prop_spice_bowl", x: 0.36, y: 0.63, width: 0.14, height: 0.16, rotation: 0))
            }
            if flags.contains("r40_w145_in") {
                props.append(ScenePropOverlay(id: "r40_w145_pan", assetName: "prop_brass_weight", x: 0.64, y: 0.63, width: 0.11, height: 0.15, rotation: 0))
            }
            if flags.contains("r40_scale_ok") && !flags.contains("r40_barrel_taken") {
                props.append(ScenePropOverlay(id: "r40_barrel", assetName: "prop_screw_barrel", x: 0.50, y: 0.86, width: 0.14, height: 0.16, rotation: 64))
            }
        case (.room40, "door"):
            if flags.contains("r40_door_key_in") && !flags.contains("r40_door_open") {
                props.append(ScenePropOverlay(id: "r40_okey_in", assetName: "prop_ottoman_key", x: 0.42, y: 0.585, width: 0.11, height: 0.17, rotation: 0, isInsertedLock: true, turnDegrees: -120))
            }

        // === ROOM 41: The Kyoto Urushi Studio ===
        case (.room41, "chest"):
            if !flags.contains("r41_tube_taken") {
                props.append(ScenePropOverlay(id: "r41_tube", assetName: "prop_bamboo_tube", x: 0.25, y: 0.70, width: 0.15, height: 0.19, rotation: -18))
            }
            if !flags.contains("r41_powder_taken") {
                props.append(ScenePropOverlay(id: "r41_powder", assetName: "prop_gold_powder", x: 0.74, y: 0.69, width: 0.15, height: 0.18, rotation: 10))
            }
        case (.room41, "makie"):
            if flags.contains("r41_makie_dusted") && !flags.contains("r41_makie_done") {
                props.append(ScenePropOverlay(id: "r41_funzutsu_poised", assetName: "prop_funzutsu", x: 0.49, y: 0.46, width: 0.17, height: 0.21, rotation: -18, isInsertedLock: true, turnDegrees: 32))
            }
        case (.room41, "muro"):
            if flags.contains("r41_muro_open") && !flags.contains("r41_peg_taken") {
                props.append(ScenePropOverlay(id: "r41_peg", assetName: "prop_lacquer_peg", x: 0.50, y: 0.65, width: 0.14, height: 0.17, rotation: 18))
            }
        case (.room41, "door"):
            if flags.contains("r41_door_peg_in") && !flags.contains("r41_door_open") {
                props.append(ScenePropOverlay(id: "r41_peg_in", assetName: "prop_lacquer_peg", x: 0.509, y: 0.541, width: 0.11, height: 0.16, rotation: 0, isInsertedLock: true, turnDegrees: -30))
            }

        // === ROOM 42: The Himalayan Mantra Archive ===
        case (.room42, "altar"):
            if !flags.contains("r42_scroll_taken") {
                props.append(ScenePropOverlay(id: "r42_scroll", assetName: "prop_yak_scroll", x: 0.24, y: 0.61, width: 0.16, height: 0.18, rotation: -14))
            } else if flags.contains("r42_scroll_unrolled") {
                props.append(ScenePropOverlay(id: "r42_scroll_open", assetName: "prop_yak_scroll", x: 0.51, y: 0.68, width: 0.16, height: 0.17, rotation: 0))
            }
            if !flags.contains("r42_head_taken") {
                props.append(ScenePropOverlay(id: "r42_mhead", assetName: "prop_mallet_head", x: 0.77, y: 0.75, width: 0.14, height: 0.17, rotation: 16))
            }
        case (.room42, "wheels"):
            if flags.contains("r42_wheels_ok") && !flags.contains("r42_shaft_taken") {
                props.append(ScenePropOverlay(id: "r42_mshaft", assetName: "prop_mallet_shaft", x: 0.50, y: 0.835, width: 0.16, height: 0.16, rotation: 14))
            }
        case (.room42, "bowls"):
            if flags.contains("r42_mallet_poised") && !flags.contains("r42_bowls_ok") {
                props.append(ScenePropOverlay(id: "r42_mallet_ready", assetName: "prop_singing_mallet", x: 0.20, y: 0.38, width: 0.16, height: 0.19, rotation: -24))
            }
            if flags.contains("r42_bowls_ok") && !flags.contains("r42_dorje_taken") {
                props.append(ScenePropOverlay(id: "r42_dorje", assetName: "prop_dorje_key", x: 0.50, y: 0.805, width: 0.14, height: 0.17, rotation: 48))
            }
        case (.room42, "door"):
            if flags.contains("r42_door_key_in") && !flags.contains("r42_door_open") {
                props.append(ScenePropOverlay(id: "r42_dorje_in", assetName: "prop_dorje_key", x: 0.50, y: 0.527, width: 0.12, height: 0.18, rotation: 0, isInsertedLock: true, turnDegrees: 90))
            }

        // === ROOM 43: The Cairo Papyrus Chamber ===
        case (.room43, "desk"):
            if !flags.contains("r43_shard_taken") {
                props.append(ScenePropOverlay(id: "r43_shard4", assetName: "prop_papyrus_shard", x: 0.28, y: 0.77, width: 0.16, height: 0.18, rotation: -12))
            }
            if !flags.contains("r43_brush_taken") {
                props.append(ScenePropOverlay(id: "r43_brush", assetName: "prop_sizing_brush", x: 0.70, y: 0.64, width: 0.16, height: 0.19, rotation: 22))
            }
        case (.room43, "lighttable"):
            if flags.contains("r43_shard4_in") && !flags.contains("r43_backlit") {
                props.append(ScenePropOverlay(id: "r43_shard4_set", assetName: "prop_mended_shard", x: 0.685, y: 0.68, width: 0.18, height: 0.22, rotation: 0))
            }
        case (.room43, "nilometer"):
            if flags.contains("r43_nilo_ok") && !flags.contains("r43_scarab_taken") {
                props.append(ScenePropOverlay(id: "r43_scarab", assetName: "prop_scarab_stamp", x: 0.76, y: 0.75, width: 0.13, height: 0.16, rotation: -10))
            }
        case (.room43, "jars"):
            if flags.contains("r43_scarab_in") && !flags.contains("r43_jar_open") {
                props.append(ScenePropOverlay(id: "r43_scarab_in", assetName: "prop_scarab_stamp", x: 0.84, y: 0.405, width: 0.11, height: 0.14, rotation: 0, isInsertedLock: true, turnDegrees: 90))
            }
            if flags.contains("r43_jar_open") && !flags.contains("r43_key_taken") {
                props.append(ScenePropOverlay(id: "r43_mkey", assetName: "prop_atelier_key", x: 0.83, y: 0.86, width: 0.13, height: 0.16, rotation: 68))
            }
        case (.room43, "door"):
            if flags.contains("r43_door_key_in") && !flags.contains("r43_door_open") {
                props.append(ScenePropOverlay(id: "r43_mkey_in", assetName: "prop_atelier_key", x: 0.447, y: 0.633, width: 0.10, height: 0.16, rotation: 0, isInsertedLock: true, turnDegrees: 90))
            }

        // === ROOM 44: The Nabataean Sandstone Niche ===
        case (.room44, "amphorae"):
            if !flags.contains("r44_rod_taken") {
                props.append(ScenePropOverlay(id: "r44_rod", assetName: "prop_gnomon_rod", x: 0.34, y: 0.76, width: 0.15, height: 0.19, rotation: -22))
            }
            if !flags.contains("r44_wax_taken") {
                props.append(ScenePropOverlay(id: "r44_wax", assetName: "prop_beeswax", x: 0.665, y: 0.76, width: 0.15, height: 0.17, rotation: 12))
            }
        case (.room44, "sundial"):
            if flags.contains("r44_rod_seated") && !flags.contains("r44_rod_in") {
                props.append(ScenePropOverlay(id: "r44_rod_seated", assetName: "prop_gnomon_rod", x: 0.505, y: 0.45, width: 0.14, height: 0.20, rotation: -14, isInsertedLock: true, turnDegrees: 22))
            } else if flags.contains("r44_rod_in") {
                props.append(ScenePropOverlay(id: "r44_rod_upright", assetName: "prop_gnomon_rod", x: 0.505, y: 0.44, width: 0.13, height: 0.19, rotation: 0))
            }
            if flags.contains("r44_sundial_ok") && !flags.contains("r44_plug_taken") {
                props.append(ScenePropOverlay(id: "r44_tplug", assetName: "prop_terracotta_plug", x: 0.82, y: 0.68, width: 0.14, height: 0.17, rotation: 14))
            }
        case (.room44, "cistern"):
            if flags.contains("r44_plug_seated") && !flags.contains("r44_plug_in") {
                props.append(ScenePropOverlay(id: "r44_plug_seated", assetName: "prop_sealed_plug", x: 0.80, y: 0.72, width: 0.14, height: 0.18, rotation: -18, isInsertedLock: true, turnDegrees: 45))
            } else if flags.contains("r44_plug_in") {
                props.append(ScenePropOverlay(id: "r44_plug_set", assetName: "prop_sealed_plug", x: 0.80, y: 0.72, width: 0.13, height: 0.17, rotation: 0))
            }

        // === ROOM 45: The Nasrid Geometric Study ===
        case (.room45, "lectern"):
            if !flags.contains("r45_cord_taken") {
                props.append(ScenePropOverlay(id: "r45_cord", assetName: "prop_silk_cord", x: 0.80, y: 0.74, width: 0.16, height: 0.18, rotation: -16))
            }
        case (.room45, "dado"):
            if flags.contains("r45_grid_ok") && !flags.contains("r45_pin_taken") {
                props.append(ScenePropOverlay(id: "r45_cpin", assetName: "prop_channel_pin", x: 0.72, y: 0.60, width: 0.13, height: 0.16, rotation: 24))
            }
        case (.room45, "fountain"):
            if flags.contains("r45_grapple_in") && !flags.contains("r45_capsule_opened") {
                props.append(ScenePropOverlay(id: "r45_grapple_in", assetName: "prop_silk_grapple", x: 0.50, y: 0.58, width: 0.16, height: 0.20, rotation: 10, isInsertedLock: true, turnDegrees: -30))
            }
            if flags.contains("r45_capsule_opened") && !flags.contains("r45_key_taken") {
                props.append(ScenePropOverlay(id: "r45_nkey", assetName: "prop_faberge_key", x: 0.50, y: 0.59, width: 0.13, height: 0.17, rotation: 64))
            }
        case (.room45, "door"):
            if flags.contains("r45_door_key_in") && !flags.contains("r45_door_open") {
                props.append(ScenePropOverlay(id: "r45_nkey_in", assetName: "prop_faberge_key", x: 0.484, y: 0.564, width: 0.10, height: 0.16, rotation: 0, isInsertedLock: true, turnDegrees: 90))
            }

        // === ROOM 46: The Intihuatana Observatory ===
        case (.room46, "chest"):
            if flags.contains("r46_chest_open") && !flags.contains("r46_shank_taken") {
                props.append(ScenePropOverlay(id: "r46_shank", assetName: "prop_pin_shank", x: 0.385, y: 0.35, width: 0.14, height: 0.15, rotation: -22))
            }
            if flags.contains("r46_chest_open") && !flags.contains("r46_mirror_taken") {
                props.append(ScenePropOverlay(id: "r46_mirror", assetName: "prop_sun_mirror", x: 0.615, y: 0.35, width: 0.15, height: 0.15, rotation: 12))
            }
        case (.room46, "window"):
            if flags.contains("r46_mirror_placed") && !flags.contains("r46_mirror_in") {
                props.append(ScenePropOverlay(id: "r46_mirror_placed", assetName: "prop_sun_mirror", x: 0.50, y: 0.765, width: 0.18, height: 0.17, rotation: -16, isInsertedLock: true, turnDegrees: 28))
            } else if flags.contains("r46_mirror_in") {
                props.append(ScenePropOverlay(id: "r46_mirror_aligned", assetName: "prop_sun_mirror", x: 0.50, y: 0.765, width: 0.18, height: 0.17, rotation: 12))
            }
        case (.room46, "intihuatana"):
            if flags.contains("r46_az_ok") && !flags.contains("r46_puma_taken") {
                props.append(ScenePropOverlay(id: "r46_puma", assetName: "prop_puma_ring", x: 0.72, y: 0.75, width: 0.14, height: 0.16, rotation: 14))
            }
        case (.room46, "door"):
            if flags.contains("r46_door_pin_in") && !flags.contains("r46_door_open") {
                props.append(ScenePropOverlay(id: "r46_pin_in", assetName: "prop_inca_pin", x: 0.50, y: 0.567, width: 0.12, height: 0.18, rotation: 0, isInsertedLock: true, turnDegrees: 90))
            }

        // === ROOM 47: The Tremor Listening Post ===
        case (.room47, "console"):
            if !flags.contains("r47_loupe_taken") {
                props.append(ScenePropOverlay(id: "r47_loupe", assetName: "prop_vernier_loupe", x: 0.66, y: 0.70, width: 0.16, height: 0.19, rotation: -14))
            }
        case (.room47, "drum"):
            if flags.contains("r47_loupe_poised") && !flags.contains("r47_drum_read") {
                props.append(ScenePropOverlay(id: "r47_loupe_poised", assetName: "prop_vernier_loupe", x: 0.455, y: 0.54, width: 0.16, height: 0.18, rotation: -12, isInsertedLock: true, turnDegrees: 26))
            }
        case (.room47, "cabinet"):
            if flags.contains("r47_cabinet_open") && !flags.contains("r47_dividers_taken") {
                props.append(ScenePropOverlay(id: "r47_dividers", assetName: "prop_brass_caliper", x: 0.50, y: 0.76, width: 0.16, height: 0.19, rotation: -20))
            }
        case (.room47, "map"):
            if flags.contains("r47_dividers_in") && !flags.contains("r47_map_open") {
                props.append(ScenePropOverlay(id: "r47_dividers_set", assetName: "prop_cal_dividers", x: 0.24, y: 0.83, width: 0.15, height: 0.16, rotation: -10))
            }
            if flags.contains("r47_map_open") && !flags.contains("r47_key_taken") {
                props.append(ScenePropOverlay(id: "r47_bkey", assetName: "prop_bunker_key", x: 0.76, y: 0.83, width: 0.13, height: 0.16, rotation: 66))
            }
        case (.room47, "door"):
            if flags.contains("r47_door_key_in") && !flags.contains("r47_door_open") {
                props.append(ScenePropOverlay(id: "r47_bkey_in", assetName: "prop_bunker_key", x: 0.408, y: 0.700, width: 0.10, height: 0.16, rotation: 0, isInsertedLock: true, turnDegrees: 90))
            }

        // === ROOM 48: Hut Six Cipher Room ===
        case (.room48, "desk"):
            if !flags.contains("r48_cable_taken") {
                props.append(ScenePropOverlay(id: "r48_cable", assetName: "prop_patch_cable", x: 0.75, y: 0.70, width: 0.17, height: 0.19, rotation: -18))
            }
        case (.room48, "plugboard"):
            if flags.contains("r48_cable_ready") && !flags.contains("r48_plug_ok") {
                props.append(ScenePropOverlay(id: "r48_cable_set", assetName: "prop_patch_cable", x: 0.26, y: 0.86, width: 0.16, height: 0.16, rotation: 12))
            }
            if flags.contains("r48_plug_ok") && !flags.contains("r48_shaft_taken") {
                props.append(ScenePropOverlay(id: "r48_kshaft", assetName: "prop_key_blade", x: 0.74, y: 0.86, width: 0.14, height: 0.16, rotation: 64))
            }
        case (.room48, "bakelite"):
            if flags.contains("r48_bakelite_open") && !flags.contains("r48_bow_taken") {
                props.append(ScenePropOverlay(id: "r48_kbow", assetName: "prop_key_bow", x: 0.50, y: 0.41, width: 0.14, height: 0.15, rotation: -16))
            }
        case (.room48, "door"):
            if flags.contains("r48_door_key_in") && !flags.contains("r48_door_open") {
                props.append(ScenePropOverlay(id: "r48_hkey_in", assetName: "prop_cellar_key", x: 0.333, y: 0.721, width: 0.10, height: 0.16, rotation: 0, isInsertedLock: true, turnDegrees: 90))
            }

        default:
            break
        }
        return props
    }

    // MARK: - Wave 5 Invisible Non-Overlapping Hit Zones
    var currentHitZonesW5: [HitZone]? {
        switch currentRoom {
        // === ROOM 39: The Zellige Courtyard Hammam ===
        case .room39:
            switch view {
            case "room":
                return [
                    hz("zoom:basin", 3, 56, 20, 31),
                    hz("zoom:zellige", 26, 28, 15, 50),
                    hz("zoom:brazier", 44, 57, 12, 27),
                    hz("zoom:mirror", 59, 28, 13, 47),
                    hz("zoom:door", 78, 31, 16, 48)
                ]
            case "basin":
                var arr = [hz("r39_readBasinPlaque", 36, 8, 28, 26)]
                if !flags.contains("r39_basin_tiles_taken") { arr.append(hz("r39_takeBasinTiles", 2, 64, 25, 30)) }
                if !flags.contains("r39_dipper_taken") { arr.append(hz("r39_takeDipper", 73, 64, 25, 30)) }
                return arr
            case "zellige":
                if !flags.contains("r39_zellige_ok") {
                    return [hz("r39_tapZellige", 16, 12, 68, 76)]
                }
                if !flags.contains("r39_ewer_taken") {
                    return [hz("r39_takeCopperEwer", 36, 24, 28, 54)]
                }
                return [hz("r39_inspectCompleteZellige", 18, 16, 64, 68)]
            case "brazier":
                var arr: [HitZone] = []
                if !flags.contains("r39_ewer_poised") && !flags.contains("r39_steamed") {
                    arr.append(hz("r39_poiseEwer", 9, 24, 42, 62))
                } else if flags.contains("r39_ewer_poised") && !flags.contains("r39_steamed") {
                    arr.append(hz("r39_pourSteam", 9, 24, 42, 62))
                } else {
                    arr.append(hz("r39_inspectSteamingBrazier", 9, 24, 42, 62))
                }
                if !flags.contains("r39_kite_taken") {
                    arr.append(hz("r39_takeKiteTile", 64, 62, 28, 28))
                }
                return arr
            case "mirror":
                return [hz("r39_inspectMirror", 26, 11, 48, 86)]
            case "door":
                if flags.contains("r39_door_open") { return [hz("finishEscape", 35, 12, 30, 79)] }
                if !flags.contains("r39_door_dials_ok") { return [hz("r39_openDoorDials", 34, 14, 32, 76)] }
                if !flags.contains("r39_pin_pulled") { return [hz("r39_pullPin", 34, 14, 32, 76)] }
                return [hz("r39_openCedarDoor", 34, 14, 32, 76)]
            default: return []
            }

        // === ROOM 40: The Ottoman Spice Vault ===
        case .room40:
            switch view {
            case "room":
                return [
                    hz("zoom:shelves", 1, 21, 27, 77),
                    hz("zoom:burner", 29, 40, 21, 54),
                    hz("zoom:scale", 51, 30, 20, 56),
                    hz("zoom:door", 76, 27, 21, 55)
                ]
            case "shelves":
                var arr = [hz("r40_readLedger", 8, 18, 46, 68)]
                if !flags.contains("r40_bit_taken") {
                    arr.append(hz("r40_takeKeyBit", 56, 64, 36, 24))
                }
                return arr
            case "burner":
                if !flags.contains("r40_spice_ok") {
                    return [hz("r40_openSpiceMatrix", 28, 12, 44, 48)]
                }
                var arr: [HitZone] = []
                if !flags.contains("r40_w145_taken") { arr.append(hz("r40_takeWeight145", 20, 62, 28, 24)) }
                if !flags.contains("r40_bowl_taken") { arr.append(hz("r40_takeRoyalBowl", 52, 62, 28, 24)) }
                if arr.isEmpty { arr.append(hz("r40_openSpiceMatrix", 28, 12, 44, 48)) }
                return arr
            case "scale":
                if flags.contains("r40_scale_ok") && !flags.contains("r40_barrel_taken") {
                    return [
                        hz("r40_tapScale", 24, 10, 52, 64),
                        hz("r40_takeKeyBarrel", 36, 78, 28, 18)
                    ]
                }
                return [hz("r40_tapScale", 24, 10, 52, 74)]
            case "door":
                if flags.contains("r40_door_open") { return [hz("finishEscape", 30, 10, 40, 80)] }
                if !flags.contains("r40_door_key_in") { return [hz("r40_insertOttomanKey", 34, 44, 18, 24)] }
                return [hz("r40_turnOttomanKey", 34, 44, 18, 24)]
            default: return []
            }

        // === ROOM 41: The Kyoto Urushi Studio ===
        case .room41:
            switch view {
            case "room":
                return [
                    hz("zoom:chest", 7, 6, 18, 82),
                    hz("zoom:makie", 28, 67, 19, 23),
                    hz("zoom:muro", 53, 33, 17, 43),
                    hz("zoom:door", 78, 7, 21, 91)
                ]
            case "chest":
                var arr = [hz("r41_readScroll", 35, 2, 30, 60)]
                if !flags.contains("r41_tube_taken") { arr.append(hz("r41_takeBambooTube", 10, 60, 28, 22)) }
                if !flags.contains("r41_powder_taken") { arr.append(hz("r41_takeGoldPowder", 62, 60, 28, 22)) }
                return arr
            case "makie":
                if !flags.contains("r41_stencil_ok") { return [hz("r41_openStencil", 22, 16, 54, 62)] }
                if !flags.contains("r41_makie_dusted") { return [hz("r41_dustStencil", 22, 16, 54, 62)] }
                if !flags.contains("r41_makie_done") { return [hz("r41_liftStencil", 22, 16, 54, 62)] }
                return [hz("r41_readMakieReveal", 22, 16, 54, 62)]
            case "muro":
                if !flags.contains("r41_muro_open") { return [hz("r41_openMuro", 30, 12, 40, 80)] }
                if !flags.contains("r41_peg_taken") { return [hz("r41_takeLacquerPeg", 34, 56, 32, 20)] }
                return [hz("r41_openMuro", 30, 12, 40, 44)]
            case "door":
                if flags.contains("r41_door_open") { return [hz("finishEscape", 27, 13, 46, 79)] }
                if !flags.contains("r41_door_peg_in") { return [hz("r41_insertPeg", 43, 45, 16, 18)] }
                return [hz("r41_slideFusuma", 43, 45, 16, 18)]
            default: return []
            }

        // === ROOM 42: The Himalayan Mantra Archive ===
        case .room42:
            switch view {
            case "room":
                return [
                    hz("zoom:altar", 2, 28, 22, 51),
                    hz("zoom:wheels", 27, 40, 23, 45),
                    hz("zoom:bowls", 54, 58, 20, 27),
                    hz("zoom:door", 75, 23, 21, 53)
                ]
            case "altar":
                var arr: [HitZone] = []
                if !flags.contains("r42_scroll_taken") {
                    arr.append(hz("r42_readButterLamps", 10, 6, 80, 38))
                    arr.append(hz("r42_takeYakScroll", 10, 50, 28, 22))
                } else {
                    arr.append(hz("r42_useOrReadScroll", 12, 10, 50, 68))
                }
                if !flags.contains("r42_head_taken") {
                    arr.append(hz("r42_takeSuedeHead", 64, 62, 28, 26))
                }
                return arr
            case "wheels":
                if !flags.contains("r42_wheels_ok") { return [hz("r42_openWheels", 10, 16, 80, 50)] }
                if !flags.contains("r42_shaft_taken") { return [hz("r42_takeStrikerShaft", 22, 74, 56, 18)] }
                return [hz("r42_openWheels", 10, 16, 80, 50)]
            case "bowls":
                if flags.contains("r42_bowls_ok") && !flags.contains("r42_dorje_taken") {
                    return [hz("r42_takeDorjeKey", 28, 70, 44, 20)]
                }
                return [hz("r42_tapBowls", 4, 18, 92, 34)]
            case "door":
                if flags.contains("r42_door_open") { return [hz("finishEscape", 34, 18, 32, 68)] }
                if !flags.contains("r42_door_key_in") { return [hz("r42_insertDorje", 41, 38, 18, 28)] }
                return [hz("r42_turnDorje", 41, 38, 18, 28)]
            default: return []
            }

        // === ROOM 43: The Cairo Papyrus Chamber ===
        case .room43:
            switch view {
            case "room":
                return [
                    hz("zoom:desk", 4, 57, 19, 26),
                    hz("zoom:lighttable", 24, 60, 15, 25),
                    hz("zoom:nilometer", 44, 35, 12, 46),
                    hz("zoom:jars", 60, 54, 16, 30),
                    hz("zoom:door", 77, 26, 14, 54)
                ]
            case "desk":
                var arr = [hz("r43_readRestorationNote", 34, 14, 28, 30)]
                if !flags.contains("r43_shard_taken") { arr.append(hz("r43_takePapyrusShard", 12, 60, 32, 32)) }
                if !flags.contains("r43_brush_taken") { arr.append(hz("r43_takeSizingBrush", 54, 48, 34, 32)) }
                return arr
            case "lighttable":
                if flags.contains("r43_backlit") {
                    return [
                        hz("r43_readBacklitDecree", 14, 10, 72, 44),
                        hz("r43_tapLightTable", 14, 56, 72, 32)
                    ]
                }
                return [hz("r43_tapLightTable", 14, 14, 72, 72)]
            case "nilometer":
                var arr = [hz("r43_openNilometer", 12, 14, 50, 72)]
                if flags.contains("r43_nilo_ok") && !flags.contains("r43_scarab_taken") {
                    arr.append(hz("r43_takeScarab", 64, 42, 24, 46))
                }
                return arr
            case "jars":
                if flags.contains("r43_jar_open") && !flags.contains("r43_key_taken") {
                    return [hz("r43_takeMuseumKey", 70, 76, 24, 18)]
                }
                if flags.contains("r43_scarab_in") && !flags.contains("r43_jar_open") {
                    return [hz("r43_twistScarab", 72, 21, 19, 62)]
                }
                return [
                    hz("r43_tapWrongJar:human", 8, 19, 19, 64),
                    hz("r43_tapWrongJar:baboon", 30, 21, 18, 62),
                    hz("r43_tapWrongJar:jackal", 52, 15, 17, 68),
                    hz("r43_seatScarab", 72, 21, 19, 62)
                ]
            case "door":
                if flags.contains("r43_door_open") { return [hz("finishEscape", 36, 12, 28, 86)] }
                if !flags.contains("r43_door_key_in") { return [hz("r43_insertMuseumKey", 40, 56, 14, 18)] }
                return [hz("r43_turnMuseumKey", 40, 56, 14, 18)]
            default: return []
            }

        // === ROOM 44: The Nabataean Sandstone Niche ===
        case .room44:
            switch view {
            case "room":
                return [
                    hz("zoom:amphorae", 4, 31, 27, 57),
                    hz("zoom:sundial", 34, 60, 16, 28),
                    hz("zoom:cistern", 51, 32, 23, 54),
                    hz("zoom:door", 76, 16, 21, 76)
                ]
            case "amphorae":
                var arr = [hz("r44_readFrieze", 6, 6, 88, 45)]
                if !flags.contains("r44_rod_taken") { arr.append(hz("r44_takeGnomonRod", 20, 62, 28, 26)) }
                if !flags.contains("r44_wax_taken") { arr.append(hz("r44_takeBeeswax", 53, 62, 27, 26)) }
                return arr
            case "sundial":
                if !flags.contains("r44_rod_seated") && !flags.contains("r44_rod_in") {
                    return [hz("r44_seatGnomon", 16, 14, 68, 72)]
                }
                if flags.contains("r44_rod_seated") && !flags.contains("r44_rod_in") {
                    return [hz("r44_lockGnomon", 16, 14, 68, 72)]
                }
                var arr = [hz("r44_openEquinoxDial", 8, 14, 60, 72)]
                if flags.contains("r44_sundial_ok") && !flags.contains("r44_plug_taken") {
                    arr.append(hz("r44_takeSluicePlug", 71, 50, 23, 32))
                }
                return arr
            case "cistern":
                if !flags.contains("r44_plug_seated") && !flags.contains("r44_plug_in") {
                    return [hz("r44_seatPlug", 8, 12, 84, 80)]
                }
                if flags.contains("r44_plug_seated") && !flags.contains("r44_plug_in") {
                    return [hz("r44_wedgePlug", 8, 12, 84, 80)]
                }
                return [hz("r44_openCistern", 8, 12, 84, 80)]
            case "door":
                if flags.contains("r44_door_open") { return [hz("finishEscape", 36, 24, 28, 70)] }
                if !flags.contains("r44_cistern_ok") { return [hz("r44_tapLockedPortal", 32, 26, 36, 66)] }
                if !flags.contains("r44_portal_unpinned") { return [hz("r44_pressKeystone", 32, 26, 36, 66)] }
                return [hz("r44_slideStoneBolt", 32, 26, 36, 66)]
            default: return []
            }

        // === ROOM 45: The Nasrid Geometric Study ===
        case .room45:
            switch view {
            case "room":
                return [
                    hz("zoom:lectern", 4, 54, 20, 38),
                    hz("zoom:dado", 28, 28, 22, 54),
                    hz("zoom:fountain", 51, 72, 22, 25),
                    hz("zoom:door", 77, 25, 19, 59)
                ]
            case "lectern":
                var arr = [hz("r45_readAbjadTable", 5, 16, 58, 66)]
                if !flags.contains("r45_cord_taken") {
                    arr.append(hz("r45_takeSilkCord", 66, 58, 30, 30))
                }
                return arr
            case "dado":
                if !flags.contains("r45_grid_ok") { return [hz("r45_openAlicatado", 4, 10, 88, 84)] }
                var arr = [hz("r45_readChronogram", 4, 14, 50, 76)]
                if !flags.contains("r45_pin_taken") {
                    arr.append(hz("r45_takeChannelPin", 58, 42, 28, 38))
                }
                return arr
            case "fountain":
                if !flags.contains("r45_abjad_ok") { return [hz("r45_openAbjadFountain", 16, 18, 68, 72)] }
                if !flags.contains("r45_grapple_in") && !flags.contains("r45_capsule_opened") {
                    return [hz("r45_lowerGrapple", 26, 30, 48, 52)]
                }
                if flags.contains("r45_grapple_in") && !flags.contains("r45_capsule_opened") {
                    return [hz("r45_haulCapsule", 26, 30, 48, 52)]
                }
                if !flags.contains("r45_key_taken") {
                    return [hz("r45_takeNasridKey", 34, 44, 32, 32)]
                }
                return [hz("r45_openAbjadFountain", 16, 18, 68, 72)]
            case "door":
                if flags.contains("r45_door_open") { return [hz("finishEscape", 36, 14, 28, 78)] }
                if !flags.contains("r45_door_key_in") { return [hz("r45_insertNasridKey", 40, 46, 18, 22)] }
                return [hz("r45_turnNasridKey", 40, 46, 18, 22)]
            default: return []
            }

        // === ROOM 46: The Intihuatana Observatory ===
        case .room46:
            switch view {
            case "room":
                return [
                    hz("zoom:quipu", 3, 26, 15, 42),
                    hz("zoom:chest", 19, 60, 20, 24),
                    hz("zoom:window", 42, 23, 15, 42),
                    hz("zoom:intihuatana", 60, 38, 17, 47),
                    hz("zoom:door", 78, 25, 14, 50)
                ]
            case "quipu":
                return [hz("r46_openQuipu", 8, 16, 82, 76)]
            case "chest":
                if !flags.contains("r46_chest_open") { return [hz("r46_openChestKeypad", 24, 28, 52, 58)] }
                var arr: [HitZone] = []
                if !flags.contains("r46_shank_taken") { arr.append(hz("r46_takePinShank", 26, 26, 23, 18)) }
                if !flags.contains("r46_mirror_taken") { arr.append(hz("r46_takeSunMirror", 51, 26, 23, 18)) }
                return arr
            case "window":
                var arr = [hz("r46_readEastSill", 28, 20, 44, 46)]
                if !flags.contains("r46_mirror_placed") && !flags.contains("r46_mirror_in") {
                    arr.append(hz("r46_seatMirror", 30, 67, 40, 22))
                } else if flags.contains("r46_mirror_placed") && !flags.contains("r46_mirror_in") {
                    arr.append(hz("r46_angleMirror", 30, 67, 40, 22))
                } else {
                    arr.append(hz("r46_readBeamAligned", 30, 67, 40, 22))
                }
                return arr
            case "intihuatana":
                var arr = [hz("r46_openIntihuatana", 14, 8, 46, 66)]
                if flags.contains("r46_az_ok") && !flags.contains("r46_puma_taken") {
                    arr.append(hz("r46_takePumaRing", 61, 64, 24, 22))
                }
                return arr
            case "door":
                if flags.contains("r46_door_open") { return [hz("finishEscape", 37, 24, 26, 64)] }
                if !flags.contains("r46_door_pin_in") { return [hz("r46_insertIncaPin", 42, 48, 16, 18)] }
                return [hz("r46_tripIncaPin", 42, 48, 16, 18)]
            default: return []
            }

        // === ROOM 47: The Tremor Listening Post ===
        case .room47:
            switch view {
            case "room":
                return [
                    hz("zoom:console", 1, 44, 21, 51),
                    hz("zoom:drum", 23, 51, 20, 37),
                    hz("zoom:cabinet", 44, 33, 13, 53),
                    hz("zoom:map", 58, 31, 21, 33),
                    hz("zoom:door", 82, 29, 14, 52)
                ]
            case "console":
                var arr = [hz("r47_readCalibration", 6, 16, 48, 62)]
                if !flags.contains("r47_loupe_taken") {
                    arr.append(hz("r47_takeLoupe", 55, 54, 28, 32))
                }
                return arr
            case "drum":
                if !flags.contains("r47_loupe_poised") && !flags.contains("r47_drum_read") {
                    return [hz("r47_seatLoupe", 20, 28, 50, 54)]
                }
                if flags.contains("r47_loupe_poised") && !flags.contains("r47_drum_read") {
                    return [hz("r47_slideLoupe", 20, 28, 50, 54)]
                }
                return [hz("r47_openDrum", 20, 28, 50, 54)]
            case "cabinet":
                if !flags.contains("r47_cabinet_open") { return [hz("r47_openCabinetKeypad", 26, 8, 48, 84)] }
                if !flags.contains("r47_dividers_taken") { return [hz("r47_takeDividers", 32, 64, 36, 24)] }
                return []
            case "map":
                if flags.contains("r47_map_open") && !flags.contains("r47_key_taken") {
                    return [
                        hz("r47_tapMap", 11, 12, 78, 60),
                        hz("r47_takeBunkerKey", 64, 74, 24, 20)
                    ]
                }
                return [hz("r47_tapMap", 10, 10, 80, 78)]
            case "door":
                if flags.contains("r47_door_open") { return [hz("finishEscape", 34, 28, 28, 68)] }
                if !flags.contains("r47_door_key_in") { return [hz("r47_insertBunkerKey", 33, 58, 16, 22)] }
                return [hz("r47_turnBunkerKey", 33, 58, 16, 22)]
            default: return []
            }

        // === ROOM 48: Hut Six Cipher Room ===
        case .room48:
            switch view {
            case "room":
                return [
                    hz("zoom:desk", 1, 38, 22, 50),
                    hz("zoom:plugboard", 25, 44, 14, 42),
                    hz("zoom:rotor", 40, 39, 20, 51),
                    hz("zoom:bakelite", 61, 41, 18, 22),
                    hz("zoom:door", 80, 20, 16, 60)
                ]
            case "desk":
                var arr = [hz("r48_readKeysheet", 18, 22, 43, 46)]
                if !flags.contains("r48_cable_taken") {
                    arr.append(hz("r48_takePatchCable", 62, 56, 28, 30))
                }
                return arr
            case "plugboard":
                var arr = [hz("r48_tapPlugboard", 8, 12, 84, 60)]
                if flags.contains("r48_plug_ok") && !flags.contains("r48_shaft_taken") {
                    arr.append(hz("r48_takeKeyShaft", 60, 74, 30, 22))
                }
                return arr
            case "rotor":
                return [hz("r48_openRotor", 16, 10, 66, 86)]
            case "bakelite":
                if !flags.contains("r48_bakelite_open") { return [hz("r48_openBakelite", 22, 32, 56, 48)] }
                if !flags.contains("r48_bow_taken") { return [hz("r48_takeKeyBow", 30, 32, 40, 20)] }
                return [hz("r48_openBakelite", 36, 54, 28, 24)]
            case "door":
                if flags.contains("r48_door_open") { return [hz("finishEscape", 24, 18, 42, 80)] }
                if !flags.contains("r48_door_key_in") { return [hz("r48_insertHutKey", 24, 59, 16, 20)] }
                return [hz("r48_turnHutKey", 24, 59, 16, 20)]
            default: return []
            }

        default: return nil
        }
    }

    // MARK: - Wave 5 Action Dispatcher
    func handleActionW5(_ act: String) -> Bool {
        switch act {
        // === ROOM 39: The Zellige Courtyard Hammam ===
        case "r39_readBasinPlaque":
            SoundManager.shared.playBrassClick()
            overlay = .note(
                titleEN: "Fez Riad Hammam Khatam Symmetry Plaque", titleZH: "非斯庭院浴室八重泽利吉铭牌",
                subEN: "HAMMAM 39 · DIHEDRAL D8 ROSETTE", subZH: "39 号浴室 · D8 旋转镜面对称",
                bodyEN: "Carved into the octagonal marble plunge rim:\n\n• Eight radial sectors S0–S7 spaced every 45° alternate strictly between Even & Odd motifs:\n  – Intact Even sectors S0 (0°) & S2 (90°): Outward Cobalt-Saffron Kites\n  – Intact Odd sectors S5 (225°) & S7 (315°): Inward Turquoise Lozenges\n\nGather all four missing glazed tiles (three here on the basin rim, one by the brass brazier) to restore the rosette.",
                bodyZH: "铭刻于八角大理石热泉池沿的工艺铭文：\n\n• 墙面八瓣星形花饰 S0–S7 每隔 45° 严格交替排列奇偶图案：\n  – 完好的偶数瓣 S0(0°) 与 S2(90°)：向外钴蓝藏红花风筝砖\n  – 完好的奇数瓣 S5(225°) 与 S7(315°)：向内绿松石菱形砖\n\n收集齐池沿三枚釉砖与火炉旁第四枚风筝砖，补全 D8 对称星阵。"
            )
        case "r39_takeBasinTiles":
            flags.insert("r39_basin_tiles_taken"); hintSpot = nil; addItem("basinTiles")
        case "r39_takeDipper":
            flags.insert("r39_dipper_taken"); hintSpot = nil; addItem("bronzeDipper")
        case "r39_takeKiteTile":
            flags.insert("r39_kite_taken"); hintSpot = nil; addItem("missingTile")
        case "r39_tapZellige":
            if selectedItem == "basinTiles" && !flags.contains("r39_basin_tiles_in") {
                removeItem("basinTiles"); flags.insert("r39_basin_tiles_in"); hintSpot = nil
                SoundManager.shared.playBrassClick(); HapticsManager.shared.heavyMechanism()
                if flags.contains("r39_kite_tile_in") {
                    flags.insert("r39_tiles_placed")
                    say("All four glazed tiles now sit in the mortar tray! Arrange sectors S1, S3, S4, and S6 to restore D8 symmetry.", "四枚泽利吉马赛克砖全部备齐！现在补全 S1、S3、S4、S6 四个空缺瓣位。", ok: true)
                    overlay = .r39ZelligeWall
                } else {
                    say("Set Three Glazed Zellige Tiles on the wall ledge — still missing one Cobalt-Saffron Kite Tile from beside the brazier!", "三枚釉面马赛克砖已摆上壁沿——还差炭火炉旁那枚「钴蓝藏红花风筝砖」！", ok: true)
                }
            } else if selectedItem == "missingTile" && !flags.contains("r39_kite_tile_in") {
                removeItem("missingTile"); flags.insert("r39_kite_tile_in"); hintSpot = nil
                SoundManager.shared.playBrassClick(); HapticsManager.shared.heavyMechanism()
                if flags.contains("r39_basin_tiles_in") {
                    flags.insert("r39_tiles_placed")
                    say("All four glazed tiles now sit in the mortar tray! Arrange sectors S1, S3, S4, and S6 to restore D8 symmetry.", "四枚泽利吉马赛克砖全部备齐！现在补全 S1、S3、S4、S6 四个空缺瓣位。", ok: true)
                    overlay = .r39ZelligeWall
                } else {
                    say("Set Cobalt-Saffron Kite Tile on the wall ledge — still need the Three Glazed Zellige Tiles from the marble plunge basin!", "钴蓝藏红花风筝砖已放上壁沿——还需要水池沿的「三枚釉面泽利吉马赛克砖」！", ok: true)
                }
            } else {
                SoundManager.shared.playBrassClick(); overlay = .r39ZelligeWall
            }
        case "r39_takeCopperEwer":
            flags.insert("r39_ewer_taken"); hintSpot = nil; addItem("copperEwer")
        case "r39_inspectCompleteZellige":
            SoundManager.shared.playBrassClick()
            say("The eight-fold Fez Khatam star mosaic shines complete, its plaster counterweight dropped.", "八重非斯星形马赛克完美复原，暗龛配重已经落定。", ok: true)
        case "r39_combineEwer":
            if flags.contains("r39_ewer_filled") {
                say("Steaming Thermal Copper Ewer is already filled with boiling spring water!", "紫铜壶里已经盛满滚烫热泉水了！")
            } else if (selectedItem == "bronzeDipper" || selectedItem == "copperEwer") && inv.contains("bronzeDipper") && inv.contains("copperEwer") {
                removeItem("bronzeDipper"); removeItem("copperEwer")
                flags.insert("r39_ewer_filled")
                if !inv.contains("steamingEwer") { inv.append("steamingEwer") }
                overlay = nil; hintSpot = nil
                SoundManager.shared.playCraft(); SoundManager.shared.playSteamHiss(); HapticsManager.shared.unlockSuccess()
                say("Decanted boiling spring water from the Bronze Dipper into the Hammered Copper Ewer! Steaming Thermal Copper Ewer added to toolbox.", "滚烫热泉水顺着青铜水瓢注满紫铜细口壶！「盛满滚烫泉水的紫铜壶」已入工具箱。", ok: true)
            } else {
                SoundManager.shared.playErrorThud(); HapticsManager.shared.lockedError()
                say("Pick Hot-Water Bronze Dipper from your right toolbox first, then tap the Copper Ewer above!", "请先点右侧工具箱选中「盛满热泉水的青铜水瓢」，再点击上方紫铜壶注水！")
            }
        case "r39_poiseEwer":
            if selectedItem == "steamingEwer" {
                removeItem("steamingEwer"); flags.insert("r39_ewer_poised"); hintSpot = nil
                SoundManager.shared.playBrassClick(); HapticsManager.shared.heavyMechanism()
                say("Poised Steaming Thermal Copper Ewer directly above the glowing basalt coals! Tap again to tip and douse the stones.", "盛满滚烫泉水的紫铜壶已悬停在赤红玄武岩石上方！再点一次倾倒激起浓密蒸汽。", ok: true)
            } else if selectedItem == "copperEwer" || selectedItem == "bronzeDipper" {
                SoundManager.shared.playErrorThud(); HapticsManager.shared.lockedError()
                say("Pouring from the open dipper alone won't reach the deep hearth stones — fill the Hammered Copper Ewer in your toolbox first!", "敞口水瓢无法精准浇到深处火石——请先在工具箱用热泉水瓢把「锤纹紫铜细口水壶」灌满！")
            } else {
                SoundManager.shared.playErrorThud(); HapticsManager.shared.lockedError()
                say("Glowing basalt stones radiate dry heat. Pick Steaming Thermal Copper Ewer from your toolbox to flood the vault with vapor!", "炭火炉中的玄武岩炽热干燥。请先在工具箱选中「盛满滚烫泉水的紫铜壶」泼水生汽！")
            }
        case "r39_pourSteam":
            performPropTurn(propID: "r39_ewer_poised") {
                self.flags.insert("r39_steamed"); self.flags.insert("r39_mirror_fogged"); self.hintSpot = nil
                SoundManager.shared.playSteamHiss(); SoundManager.shared.playUnlockChime(); HapticsManager.shared.unlockSuccess()
                self.say("Hissing vapor billows through the star-vent sunbeams (wide view updated)! Wax-resist star polygons condense across the opposite mirror!", "白汽轰然腾起弥漫八角星光穹顶（全景已同步）！对面银镜的防雾蜡迹瞬间显露出四枚星形多边形！", ok: true)
            }
        case "r39_inspectSteamingBrazier":
            SoundManager.shared.playSteamHiss()
            say("Dense hammam vapor continues rolling off the wet basalt stones — check the fogged silvered mirror opposite the cedar door!", "玄武岩上仍在升腾白雾——快去看对面被蒸汽雾化的拱形银镜！", ok: true)
        case "r39_inspectMirror":
            if !flags.contains("r39_steamed") {
                SoundManager.shared.playErrorThud(); HapticsManager.shared.lockedError()
                say("The polished silvered arch mirror is bone-dry and blank — douse the glowing basalt brazier with boiling water to reveal hidden wax-resist marks!", "镀银拱镜干爽洁净，看不出丝毫端倪——请先向炭火炉泼洒滚烫泉水生汽雾化镜面！")
            } else {
                SoundManager.shared.playBrassClick(); overlay = .r39MirrorCipher
            }
        case "r39_openDoorDials":
            SoundManager.shared.playBrassClick(); overlay = .r39MirrorCipher
        case "r39_pullPin":
            flags.insert("r39_pin_pulled"); hintSpot = nil
            SoundManager.shared.playGearMesh(); HapticsManager.shared.heavyMechanism()
            say("Pulled the released iron ring pin free from the mashrabiya mortise! Tap again to slide the carved cedar lattice bar open.", "铁环暗销已顺畅抽离雪松木槽！再点一次推开雕花木格栅门闩。", ok: true)
        case "r39_openCedarDoor":
            flags.insert("r39_door_open"); hintSpot = nil
            SoundManager.shared.playGearMesh()
            say("Slid the carved cedar bar aside! Sunlit orange-blossom air pours in from the Fez riad courtyard — Room 39 escaped!", "推开雕花雪松门闩，非斯庭院柑橘花香与阳光涌入——第 39 室逃脱成功！", ok: true)
            markRoomEscaped()

        // === ROOM 40: The Ottoman Spice Vault ===
        case "r40_readLedger":
            SoundManager.shared.playBrassClick()
            overlay = .note(
                titleEN: "Ottoman Spice Guild Ledger & Metrology Plaque", titleZH: "奥斯曼香料商帮账册与度量衡铭牌",
                subEN: "VAULT 40 · GRAND BAZAAR ARCHIVE", subZH: "40 号香料密窖 · 商帮配方与奥卡换算",
                bodyEN: "FOUR UNLABELED COPPER URNS:\n• Urn I: Golden-yellow powder, earthy-peppery (Turmeric)\n• Urn II: Crimson threads, honey-floral (Saffron)\n• Urn III: Sage-green pods, camphor-citrus (Cardamom)\n• Urn IV: Dark ruby berries, sharp lemon-tart (Sumac)\n\nGLAZED CENSER TILE ORDER:\n  TART-RUBY → FLORAL-CRIMSON → CITRUS-GREEN → EARTHY-GOLD\n\nIMPERIAL METROLOGY & PALACE INVOICE:\n• 1 OKA = 400 DIRHEMS\n• Royal Blend = Sumac 0.25 + Saffron 0.10 + Cardamom 0.35 + Turmeric 0.45 Oka\n• Available Bell Weights: 400, 200, 145, 115, 90, 45 dirhems",
                bodyZH: "四尊无标紫铜香料瓮特征：\n• Ⅰ号瓮：金黄粉末，辛香土韵（姜黄）\n• Ⅱ号瓮：绯红花丝，蜜甜花香（藏红花）\n• Ⅲ号瓮：青绿豆荚，樟脑柑橘香（豆蔻）\n• Ⅳ号瓮：暗红浆果碎，酸爽柠檬韵（盐肤木）\n\n彩釉焚炉装填顺序：\n  酸爽暗红 → 蜜甜绯红 → 柑橘青绿 → 辛香金黄\n\n帝国度量衡与御贡单：\n• 1 奥卡 (Oka) = 400 迪拉姆 (Dirhems)\n• 御用配方：盐肤木 0.25 + 藏红花 0.10 + 豆蔻 0.35 + 姜黄 0.45 奥卡\n• 可用黄铜砝码：400、200、145、115、90、45 迪拉姆"
            )
        case "r40_takeKeyBit":
            flags.insert("r40_bit_taken"); hintSpot = nil; addItem("ottomanKeyBit")
        case "r40_openSpiceMatrix":
            SoundManager.shared.playBrassClick(); overlay = .r40SpiceMatrix
        case "r40_takeWeight145":
            flags.insert("r40_w145_taken"); hintSpot = nil; addItem("weight145")
        case "r40_takeRoyalBowl":
            flags.insert("r40_bowl_taken"); hintSpot = nil; addItem("royalBlendBowl")
        case "r40_tapScale":
            if selectedItem == "royalBlendBowl" && !flags.contains("r40_bowl_in") {
                removeItem("royalBlendBowl"); flags.insert("r40_bowl_in"); hintSpot = nil
                SoundManager.shared.playBrassClick(); HapticsManager.shared.heavyMechanism()
                if r40Weights == [false, true, true, true, false, false] {
                    flags.insert("r40_scale_ok"); overlay = nil
                    SoundManager.shared.playUnlockChime(); HapticsManager.shared.unlockSuccess()
                    say("1.15 Oka = 460 Dirhems balanced dead horizontal (wide view updated)! Plinth catch releases the Hollow Ottoman Screw-Key Barrel!", "1.15 奥卡 = 460 迪拉姆精准水平平衡（全景已同步）！底座暗格弹出「奥斯曼螺旋锁空心钥管」！", ok: true)
                } else {
                    say("Placed Sealed 1.15-Oka Royal Spice Bowl onto the left brass pan! Now balance it with exact dirhem weights on the right.", "封缄 1.15 奥卡御用香料碗已放上左盘！现在在右盘放上精确的迪拉姆砝码配平。", ok: true)
                    overlay = .r40OttomanScale
                }
            } else if selectedItem == "weight145" && !flags.contains("r40_w145_in") {
                removeItem("weight145"); flags.insert("r40_w145_in"); hintSpot = nil
                SoundManager.shared.playBrassClick(); HapticsManager.shared.heavyMechanism()
                say("Added the missing 145-Dirhem Brass Bell Weight to the scale rack! Open the right pan to dial the exact 460-dirhem subset.", "缺失的 145 迪拉姆黄铜砝码已归位砝码架！现在勾选右盘组合配平 460 迪拉姆。", ok: true)
                overlay = .r40OttomanScale
            } else {
                SoundManager.shared.playBrassClick(); overlay = .r40OttomanScale
            }
        case "r40_takeKeyBarrel":
            flags.insert("r40_barrel_taken"); hintSpot = nil; addItem("screwKeyBarrel")
        case "r40_combineKey":
            if flags.contains("r40_key_forged") {
                say("Ottoman Cylindrical Screw-Key is already threaded together!", "奥斯曼圆柱螺旋锁钥匙已经旋合完成了！")
            } else if (selectedItem == "ottomanKeyBit" || selectedItem == "screwKeyBarrel") && inv.contains("ottomanKeyBit") && inv.contains("screwKeyBarrel") {
                removeItem("ottomanKeyBit"); removeItem("screwKeyBarrel")
                flags.insert("r40_key_forged")
                if !inv.contains("ottomanPadlockKey") { inv.append("ottomanPadlockKey") }
                overlay = nil; hintSpot = nil
                SoundManager.shared.playCraft(); HapticsManager.shared.unlockSuccess()
                say("Twisted Threaded Brass Key Bit securely into the reverse-thread sleeve! Ottoman Cylindrical Screw-Key added to toolbox.", "螺纹黄铜钥匙齿端严密旋入空心钥管！「奥斯曼圆柱螺旋锁钥匙」已入工具箱。", ok: true)
            } else {
                SoundManager.shared.playErrorThud(); HapticsManager.shared.lockedError()
                say("Pick Threaded Brass Key Bit from your right toolbox first, then tap the Screw-Key Barrel above!", "请先点右侧工具箱选中「螺纹黄铜钥匙齿端」，再点击上方空心钥管旋合！")
            }
        case "r40_insertOttomanKey":
            if selectedItem == "ottomanPadlockKey" {
                removeItem("ottomanPadlockKey"); flags.insert("r40_door_key_in"); hintSpot = nil
                SoundManager.shared.playBrassClick(); HapticsManager.shared.heavyMechanism()
                say("Threaded Ottoman Cylindrical Screw-Key cleanly into the brass padlock bore! Tap again to unscrew shackle & unwind the chains.", "奥斯曼圆柱螺旋钥匙已拧入圆柱铜锁孔！再点一次逆时针旋开锁梁并解下重链。", ok: true)
            } else if selectedItem == "screwKeyBarrel" || selectedItem == "ottomanKeyBit" {
                SoundManager.shared.playErrorThud(); HapticsManager.shared.lockedError()
                say("Incomplete Ottoman screw-key! Combine Hollow Screw-Key Barrel + Threaded Key Bit in your toolbox first.", "螺旋锁钥匙不完整！请先在工具箱将「空心钥管」与「螺纹黄铜钥匙齿端」旋合。")
            } else {
                SoundManager.shared.playErrorThud(); HapticsManager.shared.lockedError()
                say("Heavy brass chains & cylindrical screw-padlock seal the vault doors. Pick Ottoman Cylindrical Screw-Key from your toolbox first!", "粗重铜链与圆柱螺旋锁牢牢锁住密窖雪松门。请先在工具箱选中「奥斯曼圆柱螺旋锁钥匙」！")
            }
        case "r40_turnOttomanKey":
            performPropTurn(propID: "r40_okey_in") {
                self.flags.insert("r40_door_open"); self.hintSpot = nil
                self.say("Reverse-thread shackle popped free! Heavy brass chains fall away as cedar doors open onto Istanbul's sunlit Grand Bazaar — Room 40 escaped!", "反牙锁梁啪哒弹脱！卸下重链推开雪松密门步入伊斯坦布尔大巴扎——第 40 室逃脱成功！", ok: true)
                self.markRoomEscaped()
            }

        // === ROOM 41: The Kyoto Urushi Studio ===
        case "r41_readScroll":
            SoundManager.shared.playBrassClick()
            overlay = .note(
                titleEN: "Tokonoma Hanging Scroll & Studio Hygrometer", titleZH: "床之间挂轴与工坊温湿度计铭牌",
                subEN: "STUDIO 41 · EDO KYOTO MAKI-E RULES", subZH: "41 号京都漆艺工坊 · 对位与荫室法则",
                bodyEN: "CLASSICAL KYOTO CARDINAL COMPOSITION (0° = North):\n• Layer 1 — Pine Needles: rooted SOUTH (180°)\n• Layer 2 — Waves: cresting WEST (270°)\n• Layer 3 — Cranes: ascending EAST (90°)\n\nAMBIENT WORKSHOP HYGROMETER:\n• Current Reading:  45% RH  ·  16°C\n\nHINOKI MURO CURING PLAQUE:\n• Each Binchotan Charcoal Stick:  +2°C,  −1% RH\n• Each Dampened Cypress Tray:     0°C, +11% RH",
                bodyZH: "古典京都四象构图方位（以 0° 为正北）：\n• 第一层·松针：扎根正南（180°）\n• 第二层·波涛：翻涌正西（270°）\n• 第三层·飞鹤：振翅正东（90°）\n\n工坊挂壁温湿度计实测环境：\n• 当前室温与湿度：45% RH · 16°C\n\n桧木荫室干燥柜铭文：\n• 每根备长炭：+2°C，−1% RH\n• 每盘湿桧木水盘：0°C，+11% RH"
            )
        case "r41_takeBambooTube":
            flags.insert("r41_tube_taken"); hintSpot = nil; addItem("bambooTube")
        case "r41_takeGoldPowder":
            flags.insert("r41_powder_taken"); hintSpot = nil; addItem("goldPowder")
        case "r41_combineFunzutsu":
            if flags.contains("r41_tube_loaded") {
                say("Loaded Gold-Dusting Funzutsu is already filled with fine gold kinpun!", "莳绘粉筒里已经装填好极细金粉了！")
            } else if (selectedItem == "goldPowder" || selectedItem == "bambooTube") && inv.contains("goldPowder") && inv.contains("bambooTube") {
                removeItem("goldPowder"); removeItem("bambooTube")
                flags.insert("r41_tube_loaded")
                if !inv.contains("filledFunzutsu") { inv.append("filledFunzutsu") }
                overlay = nil; hintSpot = nil
                SoundManager.shared.playCraft(); HapticsManager.shared.unlockSuccess()
                say("Poured Fine Gold Kinpun into the silk-capped bamboo tube! Loaded Gold-Dusting Funzutsu added to toolbox.", "将极细金粉装入丝网竹制粉筒！「装填金粉的莳绘粉筒」已入工具箱。", ok: true)
            } else {
                SoundManager.shared.playErrorThud(); HapticsManager.shared.lockedError()
                say("Pick Packet of Fine Gold Kinpun from your right toolbox first, then tap the Bamboo Tube above!", "请先点右侧工具箱选中「极细金粉包」，再点击上方丝网竹筒装填！")
            }
        case "r41_openStencil":
            SoundManager.shared.playBrassClick(); overlay = .r41MakieStencil
        case "r41_dustStencil":
            if selectedItem == "filledFunzutsu" {
                removeItem("filledFunzutsu"); flags.insert("r41_makie_dusted"); hintSpot = nil
                SoundManager.shared.playBrassClick(); HapticsManager.shared.heavyMechanism()
                say("Tapped shimmering gold kinpun lightly across the aligned mulberry stencils! Tap again to lift the three sheets and read the curing prescription.", "轻轻敲击粉筒，细密金粉均匀洒落在对准的型纸窗口上！再点一次揭开三层和纸查看显影数值。", ok: true)
            } else if selectedItem == "bambooTube" || selectedItem == "goldPowder" {
                SoundManager.shared.playErrorThud(); HapticsManager.shared.lockedError()
                say("Pour the Fine Gold Kinpun into the Silk-Capped Bamboo Tube in your toolbox first to build the Maki-e Funzutsu!", "请先在工具箱将「极细金粉包」装入「丝网竹制粉筒」，制成完整的莳绘粉筒再洒金！")
            } else {
                SoundManager.shared.playErrorThud(); HapticsManager.shared.lockedError()
                say("All three katazome stencils are registered cleanly — pick Loaded Gold-Dusting Funzutsu from your toolbox to dust the wet urushi!", "三层型纸已完美对位——请先在工具箱选中「装填金粉的莳绘粉筒」轻拍洒金！")
            }
        case "r41_liftStencil":
            performPropTurn(propID: "r41_funzutsu_poised") {
                self.flags.insert("r41_makie_done"); self.flags.insert("r41_makie_revealed"); self.hintSpot = nil
                SoundManager.shared.playUnlockChime(); HapticsManager.shared.unlockSuccess()
                self.say("Lifted the mulberry sheets — razor-sharp gold maki-e numerals gleam across black lacquer (wide view updated): 74% RH · 24°C!", "揭开三层和纸——漆黑生漆面上跃出耀眼的金莳绘字迹（全景已同步）：74% RH · 24°C！", ok: true)
                self.overlay = .note(
                    titleEN: "Gilded Urushi Curing Prescription", titleZH: "金莳绘显影阴干配方",
                    subEN: "STUDIO 41 · ENZYMATIC URUSHI CURING", subZH: "41 号工坊 · 生漆酶聚合温湿度目标",
                    bodyEN: "Gleaming gold dust bonded to the hidden wet urushi brushstrokes reveals the exact Muro cabinet target:\n\n• Target Humidity:     74% RH\n• Target Temperature:  24°C\n\nRemember: Binchotan charcoal (+2°C) also dries the air (−1% RH per stick), whereas dampened cypress trays add +11% RH without changing temperature.",
                    bodyZH: "金粉附着于生漆暗纹上，清晰显现桧木荫室的精确阴干参数：\n\n• 目标湿度：74% RH\n• 目标温度：24°C\n\n切记：备长炭升温（+2°C）的同时会吸湿（每根 −1% RH），而湿桧木水盘只增湿（+11% RH）不改变温度。"
                )
            }
        case "r41_readMakieReveal":
            SoundManager.shared.playBrassClick()
            overlay = .note(
                titleEN: "Gilded Urushi Curing Prescription", titleZH: "金莳绘显影阴干配方",
                subEN: "STUDIO 41 · ENZYMATIC URUSHI CURING", subZH: "41 号工坊 · 生漆酶聚合温湿度目标",
                bodyEN: "Gleaming gold dust bonded to the hidden wet urushi brushstrokes reveals the exact Muro cabinet target:\n\n• Target Humidity:     74% RH\n• Target Temperature:  24°C\n\nRemember: Binchotan charcoal (+2°C) also dries the air (−1% RH per stick), whereas dampened cypress trays add +11% RH without changing temperature.",
                bodyZH: "金粉附着于生漆暗纹上，清晰显现桧木荫室的精确阴干参数：\n\n• 目标湿度：74% RH\n• 目标温度：24°C\n\n切记：备长炭升温（+2°C）的同时会吸湿（每根 −1% RH），而湿桧木水盘只增湿（+11% RH）不改变温度。"
            )
        case "r41_openMuro":
            SoundManager.shared.playBrassClick(); overlay = .r41MuroBox
        case "r41_takeLacquerPeg":
            flags.insert("r41_peg_taken"); hintSpot = nil; addItem("lacquerPeg")
        case "r41_insertPeg":
            if selectedItem == "lacquerPeg" {
                removeItem("lacquerPeg"); flags.insert("r41_door_peg_in"); hintSpot = nil
                SoundManager.shared.playBrassClick(); HapticsManager.shared.heavyMechanism()
                say("Seated Cured Black-and-Gold Fusuma Peg into the recessed brass hikite mortise well! Tap again to lift the shime-kugi catch & glide the door.", "阴干黑金漆隔扇暗栓已精准嵌入黄铜引手凹槽！再点一次挑起暗扣滑开彩绘隔扇门。", ok: true)
            } else {
                SoundManager.shared.playErrorThud(); HapticsManager.shared.lockedError()
                say("Painted crane-and-pine fusuma is pinned by a concealed shime-kugi lock. Pick Cured Black-and-Gold Fusuma Peg from your toolbox first!", "松鹤彩绘隔扇门被隐藏式暗扣锁住了。请先在工具箱选中「阴干黑金漆隔扇暗栓」！")
            }
        case "r41_slideFusuma":
            performPropTurn(propID: "r41_peg_in") {
                self.flags.insert("r41_door_open"); self.hintSpot = nil
                self.say("Concealed shime-kugi pin lifted! Painted fusuma glides open onto a misty Kyoto moss and crimson maple garden — Room 41 escaped!", "暗扣清脆抬起！松鹤隔扇缓缓滑开，映出晨雾缭绕的京都青苔红枫庭园——第 41 室逃脱成功！", ok: true)
                self.markRoomEscaped()
            }

        // === ROOM 42: The Himalayan Mantra Archive ===
        case "r42_readButterLamps":
            SoundManager.shared.playBrassClick()
            say("Warm yak-butter lamps flicker across the sutra altar — grab the rolled Yak-Leather Harmonic Scroll on the left and Suede Mallet Head on the right!", "酥油供灯在经案上摇曳生辉——拾取左侧「牦牛皮泛音密卷」与右侧「鹿皮包头颂钵锤头」！")
        case "r42_takeYakScroll":
            flags.insert("r42_scroll_taken"); hintSpot = nil; addItem("yakScroll")
        case "r42_takeSuedeHead":
            flags.insert("r42_head_taken"); hintSpot = nil; addItem("suedeHead")
        case "r42_useOrReadScroll":
            if !flags.contains("r42_scroll_unrolled") {
                if selectedItem == "yakScroll" {
                    removeItem("yakScroll"); flags.insert("r42_scroll_unrolled"); hintSpot = nil
                    SoundManager.shared.playBrassClick(); HapticsManager.shared.unlockSuccess()
                    say("Unrolled Yak-Leather Harmonic Scroll beside the glowing butter lamps — four sacred acoustic ratios shine in vermilion ink!", "在酥油灯光下展开牦牛皮泛音密卷——朱砂绘就的四组神圣泛音比例赫然显现！", ok: true)
                    overlay = .note(
                        titleEN: "Yak-Leather Harmonic Frequency Scroll", titleZH: "牦牛皮泛音比例密卷",
                        subEN: "ARCHIVE 42 · JUST-INTONATION RATIOS", subZH: "42 号藏经阁 · 纯律泛音序列",
                        bodyEN: "Illuminated beside the butter lamps — anchor all four strikes to the central Fundamental Bowl (F₀ = 240 Hz):\n\n1. Perfect Fifth  (3 : 2)\n2. Major Third   (5 : 4)\n3. Pure Octave   (2 : 1)\n4. Perfect Fourth (4 : 3)\n\nFive hammered bronze singing bowls on crimson cushions are stamped: 240, 300, 320, 360, and 480 Hz.",
                        bodyZH: "酥油灯光照亮牦牛皮朱砂古卷——以中央基频铜钵（F₀ = 240 Hz）为基准依次敲击四音：\n\n1. 纯五度（3 : 2）\n2. 大三度（5 : 4）\n3. 纯八度（2 : 1）\n4. 纯四度（4 : 3）\n\n五尊红垫锻打铜钵内沿分别刻着：240、300、320、360 与 480 Hz。"
                    )
                } else {
                    SoundManager.shared.playErrorThud(); HapticsManager.shared.lockedError()
                    say("Select the Yak-Leather Harmonic Scroll in your toolbox and tap the sunlit butter-lamp altar to unroll and read it!", "请先点右侧工具箱选中「牦牛皮泛音密卷」，再点击酥油供灯经案展开研读！")
                }
            } else {
                SoundManager.shared.playBrassClick()
                overlay = .note(
                    titleEN: "Yak-Leather Harmonic Frequency Scroll", titleZH: "牦牛皮泛音比例密卷",
                    subEN: "ARCHIVE 42 · JUST-INTONATION RATIOS", subZH: "42 号藏经阁 · 纯律泛音序列",
                    bodyEN: "Illuminated beside the butter lamps — anchor all four strikes to the central Fundamental Bowl (F₀ = 240 Hz):\n\n1. Perfect Fifth  (3 : 2)\n2. Major Third   (5 : 4)\n3. Pure Octave   (2 : 1)\n4. Perfect Fourth (4 : 3)\n\nFive hammered bronze singing bowls on crimson cushions are stamped: 240, 300, 320, 360, and 480 Hz.",
                    bodyZH: "酥油灯光照亮牦牛皮朱砂古卷——以中央基频铜钵（F₀ = 240 Hz）为基准依次敲击四音：\n\n1. 纯五度（3 : 2）\n2. 大三度（5 : 4）\n3. 纯八度（2 : 1）\n4. 纯四度（4 : 3）\n\n五尊红垫锻打铜钵内沿分别刻着：240、300、320、360 与 480 Hz。"
                )
            }
        case "r42_openWheels":
            SoundManager.shared.playBrassClick(); overlay = .r42PrayerWheels
        case "r42_takeStrikerShaft":
            flags.insert("r42_shaft_taken"); hintSpot = nil; addItem("strikerShaft")
        case "r42_combineMallet":
            if flags.contains("r42_mallet_built") {
                say("Assembled Singing-Bowl Mallet is already pegged tight!", "组装颂钵敲击木槌已经装配牢固了！")
            } else if (selectedItem == "suedeHead" || selectedItem == "strikerShaft") && inv.contains("suedeHead") && inv.contains("strikerShaft") {
                removeItem("suedeHead"); removeItem("strikerShaft")
                flags.insert("r42_mallet_built")
                if !inv.contains("singingMallet") { inv.append("singingMallet") }
                overlay = nil; hintSpot = nil
                SoundManager.shared.playCraft(); HapticsManager.shared.unlockSuccess()
                say("Pegged Suede-Wrapped Mallet Head onto the carved peachwood shaft! Assembled Singing-Bowl Mallet added to toolbox.", "鹿皮包头锤头稳稳楔入桃木敲棒柄！「组装颂钵敲击木槌」已入工具箱。", ok: true)
            } else {
                SoundManager.shared.playErrorThud(); HapticsManager.shared.lockedError()
                say("Pick Suede-Wrapped Mallet Head from your right toolbox first, then tap the Striker Shaft above!", "请先点右侧工具箱选中「鹿皮包头颂钵锤头」，再点击上方桃木敲棒柄装配！")
            }
        case "r42_tapBowls":
            if !flags.contains("r42_mallet_poised") && selectedItem == "singingMallet" {
                removeItem("singingMallet"); flags.insert("r42_mallet_poised"); hintSpot = nil
                SoundManager.shared.playBrassClick(); HapticsManager.shared.heavyMechanism()
                say("Poised Assembled Singing-Bowl Mallet cleanly at the bronze rim! Now strike the four harmonic frequencies in scroll order.", "组装颂钵木槌已悬于铜钵沿口！现在按密卷泛音比例依次敲响四尊铜钵。", ok: true)
                overlay = .r42SingingBowls
            } else if !flags.contains("r42_mallet_poised") && (selectedItem == "strikerShaft" || selectedItem == "suedeHead") {
                SoundManager.shared.playErrorThud(); HapticsManager.shared.lockedError()
                say("Incomplete striker! Combine Carved Peachwood Striker Shaft + Suede-Wrapped Mallet Head in your toolbox first.", "敲击木槌尚未组装！请先在工具箱将「雕花桃木敲棒柄」与「鹿皮包头锤头」组合。")
            } else {
                SoundManager.shared.playBrassClick(); overlay = .r42SingingBowls
            }
        case "r42_takeDorjeKey":
            flags.insert("r42_dorje_taken"); hintSpot = nil; addItem("dorjeKey")
        case "r42_insertDorje":
            if selectedItem == "dorjeKey" {
                removeItem("dorjeKey"); flags.insert("r42_door_key_in"); hintSpot = nil
                SoundManager.shared.playBrassClick(); HapticsManager.shared.heavyMechanism()
                say("Seated Iron Dorje Latch Key into the bronze lotus escutcheon! Tap again to turn horizontal and draw the cedar temple bar.", "精铁金刚杵钥匙已卡入青铜莲花锁孔！再点一次水平旋开寺院大门横栓。", ok: true)
            } else {
                SoundManager.shared.playErrorThud(); HapticsManager.shared.lockedError()
                say("Crimson monastery portal is barred from inside. Pick Iron Dorje Latch Key from your toolbox first!", "朱漆藏式寺院大门紧闭着。请先点右侧工具箱拿起「精铁金刚杵门栓钥匙」！")
            }
        case "r42_turnDorje":
            performPropTurn(propID: "r42_dorje_in") {
                self.flags.insert("r42_door_open"); self.hintSpot = nil
                self.say("Heavy cedar temple bar slides clear! Crimson double doors open onto sunlit Himalayan prayer flags and snow peaks — Room 42 escaped!", "沉重雪松门栓轰然抽开！朱红大门敞向风马旗飘扬的喜马拉雅雪峰——第 42 室逃脱成功！", ok: true)
                self.markRoomEscaped()
            }

        // === ROOM 43: The Cairo Papyrus Chamber ===
        case "r43_readRestorationNote":
            SoundManager.shared.playBrassClick()
            overlay = .note(
                titleEN: "1922 Cairo Museum Restoration Slip", titleZH: "1922 开罗博物馆古物修复记录单",
                subEN: "CHAMBER 43 · PAPYRUS & NILOMETER", subZH: "43 号修复室 · 莎草纸与尼罗河度量",
                bodyEN: "Curator's archival restoration instructions:\n\n• Always coat frayed papyrus Shard 4 with Gum-Arabic Archival Brush BEFORE placing it on the glass light-table.\n• Authentic Middle Kingdom papyrus runs horizontal recto fibers across the front and perpendicular verso fibers on the back.\n• Nilometer Metrology (carved on limestone column):\n  1 ROYAL CUBIT = 7 PALMS  |  1 PALM = 4 FINGERS\n• Four Alabaster Canopic Guardians:\n  Human (Imsety · South) · Baboon (Hapi · North) · Jackal (Duamutef · East) · Falcon (Qebehsenuef · West)",
                bodyZH: "1922 年馆长古物修复守则：\n\n• 必须先用「阿拉伯树胶修复毛刷」为残缺碎片 4 涂胶，方可送上透光玻璃台拼接。\n• 真正古埃及莎草纸正面纤维呈水平纹理，背面呈垂直纹理，对齐王名圈与纹理即可点亮背光显影。\n• 尼罗河水位尺古制：\n  1 皇家肘 (Cubit) = 7 掌 (Palms) | 1 掌 = 4 指 (Fingers)\n• 四尊雪花石膏卡诺匹斯神罐方位：\n  人首（南）· 狒狒首（北）· 豺首（东）· 猎鹰首（西）"
            )
        case "r43_takePapyrusShard":
            flags.insert("r43_shard_taken"); hintSpot = nil; addItem("papyrusShard4")
        case "r43_takeSizingBrush":
            flags.insert("r43_brush_taken"); hintSpot = nil; addItem("sizingBrush")
        case "r43_combineShard":
            if flags.contains("r43_shard_sized") {
                say("Gum-Sized Papyrus Shard 4 is already coated and ready for the glass light-table!", "涂胶待贴的莎草纸碎片 4 已经准备就绪了！")
            } else if (selectedItem == "sizingBrush" || selectedItem == "papyrusShard4") && inv.contains("sizingBrush") && inv.contains("papyrusShard4") {
                removeItem("sizingBrush"); removeItem("papyrusShard4")
                flags.insert("r43_shard_sized")
                if !inv.contains("mendedShard4") { inv.append("mendedShard4") }
                overlay = nil; hintSpot = nil
                SoundManager.shared.playCraft(); HapticsManager.shared.unlockSuccess()
                say("Coated the frayed recto/verso fibers neatly with archival gum arabic! Gum-Sized Papyrus Shard 4 added to toolbox.", "以阿拉伯树胶细细抚平莎草纸纤维残边！「涂胶待贴的莎草纸碎片4」已入工具箱。", ok: true)
            } else {
                SoundManager.shared.playErrorThud(); HapticsManager.shared.lockedError()
                say("Pick Gum-Arabic Archival Brush from your right toolbox first, then tap Torn Papyrus Shard 4 above!", "请先点右侧工具箱选中「阿拉伯树胶修复毛刷」，再点击上方莎草纸碎片 4 涂胶！")
            }
        case "r43_tapLightTable":
            if !flags.contains("r43_shard4_in") && selectedItem == "mendedShard4" {
                removeItem("mendedShard4"); flags.insert("r43_shard4_in"); hintSpot = nil
                SoundManager.shared.playBrassClick(); HapticsManager.shared.heavyMechanism()
                say("Laid Gum-Sized Papyrus Shard 4 into the vacant fourth frame! Now rotate all four shards upright to align the fiber grain & backlight the decree.", "涂胶后的莎草纸碎片 4 已落位透光台！现在旋正全部四片对齐纤维与王名圈，点亮背光显影。", ok: true)
                overlay = .r43LightTable
            } else if !flags.contains("r43_shard4_in") && (selectedItem == "papyrusShard4" || selectedItem == "sizingBrush") {
                SoundManager.shared.playErrorThud(); HapticsManager.shared.lockedError()
                say("Dry torn papyrus fibers won't bond on glass! Coat Shard 4 with Gum-Arabic Archival Brush in your toolbox first.", "干燥残片无法贴合透光台！请先在工具箱用「阿拉伯树胶修复毛刷」为碎片 4 涂胶。")
            } else {
                SoundManager.shared.playBrassClick(); overlay = .r43LightTable
            }
        case "r43_readBacklitDecree":
            SoundManager.shared.playBrassClick()
            overlay = .note(
                titleEN: "Backlit Verso Flood Decree", titleZH: "背光显影尼罗河洪水敕令",
                subEN: "CHAMBER 43 · MIDDLE KINGDOM CARTOUCHE", subZH: "43 号密室 · 透光背面铭文",
                bodyEN: "Warm amber backlighting reveals translucent verso hieroglyphs:\n\n• Royal Plenty Flood:  16 Cubits, 3 Palms, 2 Fingers\n• Low-Water Datum:      9 Cubits, 5 Palms, 3 Fingers\n• Set Nilometer to exact Inundation Rise (Plenty − Datum)\n  (1 Cubit = 7 Palms, 1 Palm = 4 Fingers)\n\n• Guardian Dedication:\n  'SEALED IN THE WEST UNDER FALCON WINGS'",
                bodyZH: "琥珀色背光穿透莎草纸，显露出背面隐藏圣书体铭文：\n\n• 丰年泛滥水位：16 肘 3 掌 2 指\n• 枯水基准水位： 9 肘 5 掌 3 指\n• 将尼罗河水位尺拨至精确「涨水差值（丰年 − 枯水）」\n  （古制：1 肘 = 7 掌，1 掌 = 4 指）\n\n• 守护神题词：\n  「封印于西方猎鹰双翼之下」"
            )
        case "r43_openNilometer":
            SoundManager.shared.playBrassClick(); overlay = .r43Nilometer
        case "r43_takeScarab":
            flags.insert("r43_scarab_taken"); hintSpot = nil; addItem("scarabStamp")
        case "r43_tapWrongJar:human":
            SoundManager.shared.playErrorThud(); HapticsManager.shared.lockedError()
            say("Human-headed Imsety guards the SOUTH — the backlit papyrus decree points to the WEST under Falcon wings!", "人首神伊姆塞特守护南方——背光莎草纸敕令指向的是西方猎鹰双翼！")
        case "r43_tapWrongJar:baboon":
            SoundManager.shared.playErrorThud(); HapticsManager.shared.lockedError()
            say("Baboon-headed Hapi guards the NORTH — check the backlit papyrus dedication for the true Guardian of the West!", "狒狒首神哈皮守护北方——请核对透光莎草纸中守护西方的神祇！")
        case "r43_tapWrongJar:jackal":
            SoundManager.shared.playErrorThud(); HapticsManager.shared.lockedError()
            say("Jackal-headed Duamutef guards the EAST — seek the Falcon-headed Guardian of the West instead!", "豺首神杜阿姆特夫守护东方——请寻找守护西方的猎鹰首神罐！")
        case "r43_seatScarab":
            if selectedItem == "scarabStamp" {
                removeItem("scarabStamp"); flags.insert("r43_scarab_in"); hintSpot = nil
                SoundManager.shared.playBrassClick(); HapticsManager.shared.heavyMechanism()
                say("Pressed Carved Scarab Seal Stamp cleanly into Falcon-headed Qebehsenuef's bayonet collar (West)! Tap again to twist 90° clockwise.", "雕花圣甲虫印章严密压入西向猎鹰神罐的卡口！再点一次顺时针旋 90° 启封石盖。", ok: true)
            } else {
                SoundManager.shared.playErrorThud(); HapticsManager.shared.lockedError()
                say("Falcon-headed Qebehsenuef (Guardian of the West) has a recessed oval scarab seal! Pick Carved Scarab Seal Stamp from your toolbox first.", "西方守护神猎鹰首神罐盖上有一道椭圆形圣甲虫凹槽！请先在工具箱选中「雕花圣甲虫印章」。")
            }
        case "r43_twistScarab":
            performPropTurn(propID: "r43_scarab_in") {
                self.flags.insert("r43_jar_open"); self.hintSpot = nil
                SoundManager.shared.playUnlockChime(); HapticsManager.shared.unlockSuccess()
                self.say("Bayonet collar clicked open! Lifting the heavy alabaster Falcon lid exposes the Brass Museum Vault Key!", "石盖卡口咔哒松脱！揭开雪花石膏猎鹰盖，露出「博物馆密室黄铜钥匙」！", ok: true)
            }
        case "r43_takeMuseumKey":
            flags.insert("r43_key_taken"); hintSpot = nil; addItem("museumKey")
        case "r43_insertMuseumKey":
            if selectedItem == "museumKey" {
                removeItem("museumKey"); flags.insert("r43_door_key_in"); hintSpot = nil
                SoundManager.shared.playBrassClick(); HapticsManager.shared.heavyMechanism()
                say("Inserted Brass Museum Vault Key into the wrought-iron archway mortise! Tap again to throw the bolt & escape.", "博物馆密室黄铜钥匙已插进锻铁拱门锁孔！再点一次转动开门！", ok: true)
            } else {
                SoundManager.shared.playErrorThud(); HapticsManager.shared.lockedError()
                say("Wrought-iron Cairo museum archway grille is deadbolted. Pick Brass Museum Vault Key from your toolbox first!", "锻铁拱门铁栅锁死了，请先点右侧工具箱拿起「博物馆密室黄铜钥匙」！")
            }
        case "r43_turnMuseumKey":
            performPropTurn(propID: "r43_mkey_in") {
                self.flags.insert("r43_door_open"); self.hintSpot = nil
                self.say("Iron bolt retracted! Archway grille swings wide into the sunlit 1922 Cairo Antiquities sandstone gallery — Room 43 escaped!", "锻铁锁栓彻底收回！拱门铁栅敞向阳光明媚的 1922 开罗古物博物馆砂岩长廊——第 43 室逃脱成功！", ok: true)
                self.markRoomEscaped()
            }

        // === ROOM 44: The Nabataean Sandstone Niche ===
        case "r44_readFrieze":
            SoundManager.shared.playBrassClick()
            overlay = .note(
                titleEN: "Nabataean Astronomical & Aqueduct Frieze", titleZH: "纳巴泰天文与水渠砂岩浮雕",
                subEN: "NICHE 44 · PETRA SANCTUARY", subZH: "44 号佩特拉密龛 · 太阳高度角与引水律",
                bodyEN: "SOLAR NOON ELEVATION RELIEF:\n• Petra Latitude:  φ = 30° N\n• Ecliptic Tilt:   ε = 23°\n• Equinox Noon Altitude:   E = 90° − φ\n• Summer Solstice (S):     E + ε\n• Winter Solstice (W):     E − ε\n\n72-LITER AQUEDUCT CISTERN EQUILIBRIUM:\n• Spring inlet feeds 72 L → Upper Weir A (1:2, 1:1, 2:1) into Branches L & R\n• Left Weir B (1:3, 1:1, 3:1) splits L → Cistern 1 & Cistern 2\n• Right Weir C (1:2, 1:1, 2:1) splits R → Cistern 2 (merged) & Cistern 3\n• Equilibrium Marks:  C1 = 36 L  ·  C2 = 20 L  ·  C3 = 16 L",
                bodyZH: "正午太阳高度角浮雕铭文：\n• 佩特拉纬度：φ = 30° N\n• 黄赤交角：ε = 23°\n• 春秋分正午高度角（E）：90° − φ\n• 夏至高度角（S）：E + ε\n• 冬至高度角（W）：E − ε\n\n72 升纳巴泰引水渠平衡刻度：\n• 泉眼总流量 72 L → 上游分水堰 A（1:2 / 1:1 / 2:1）分入左支 L 与右支 R\n• 左分水堰 B（1:3 / 1:1 / 3:1）将 L 分入 1 号与 2 号水池\n• 右分水堰 C（1:2 / 1:1 / 2:1）将 R 分入 2 号（合流）与 3 号水池\n• 三池石浮标平衡刻度：1 号 = 36 L · 2 号 = 20 L · 3 号 = 16 L"
            )
        case "r44_takeGnomonRod":
            flags.insert("r44_rod_taken"); hintSpot = nil; addItem("gnomonRod")
        case "r44_takeBeeswax":
            flags.insert("r44_wax_taken"); hintSpot = nil; addItem("waxPlug")
        case "r44_seatGnomon":
            if selectedItem == "gnomonRod" {
                removeItem("gnomonRod"); flags.insert("r44_rod_seated"); hintSpot = nil
                SoundManager.shared.playBrassClick(); HapticsManager.shared.heavyMechanism()
                say("Inserted Bronze Sundial Gnomon Rod into the carved sandstone socket! Tap again to twist it upright and engage the altitude rings.", "青铜日晷立表针已插进砂岩坛底座！再点一次旋紧立正并解锁三环高度刻度。", ok: true)
            } else {
                SoundManager.shared.playBrassClick(); overlay = .r44EquinoxDial
            }
        case "r44_lockGnomon":
            performPropTurn(propID: "r44_rod_seated") {
                self.flags.insert("r44_rod_in"); self.hintSpot = nil
                SoundManager.shared.playUnlockChime(); HapticsManager.shared.unlockSuccess()
                self.say("Bronze gnomon locked dead vertical in the rose-gold sunbeam! Now dial Summer, Equinox, and Winter noon altitudes.", "青铜表针稳稳立正于玫瑰金光柱之中！现在依次校准夏至、二分与冬至太阳高度角。", ok: true)
                self.overlay = .r44EquinoxDial
            }
        case "r44_openEquinoxDial":
            SoundManager.shared.playBrassClick(); overlay = .r44EquinoxDial
        case "r44_takeSluicePlug":
            flags.insert("r44_plug_taken"); hintSpot = nil; addItem("sluicePlug")
        case "r44_combinePlug":
            if flags.contains("r44_plug_waxed") {
                say("Wax-Sealed Terracotta Plug is already waterproofed with beeswax!", "陶质水闸塞已经涂满荒漠蜂蜡防水密封了！")
            } else if (selectedItem == "waxPlug" || selectedItem == "sluicePlug") && inv.contains("waxPlug") && inv.contains("sluicePlug") {
                removeItem("waxPlug"); removeItem("sluicePlug")
                flags.insert("r44_plug_waxed")
                if !inv.contains("sealedSluicePlug") { inv.append("sealedSluicePlug") }
                overlay = nil; hintSpot = nil
                SoundManager.shared.playCraft(); HapticsManager.shared.unlockSuccess()
                say("Rubbed a thick waterproof coat of Desert Beeswax around the terracotta rim! Wax-Sealed Terracotta Plug added to toolbox.", "用荒漠蜂蜡将素烧陶塞锥面厚厚封严！「涂蜡防水陶质水闸塞」已入工具箱。", ok: true)
            } else {
                SoundManager.shared.playErrorThud(); HapticsManager.shared.lockedError()
                say("Pick Block of Desert Beeswax from your right toolbox first, then tap the Terracotta Sluice Plug above!", "请先点右侧工具箱选中「荒漠密封蜂蜡块」，再点击上方素烧陶质水闸塞涂蜡！")
            }
        case "r44_seatPlug":
            if selectedItem == "sealedSluicePlug" {
                removeItem("sealedSluicePlug"); flags.insert("r44_plug_seated"); hintSpot = nil
                SoundManager.shared.playBrassClick(); HapticsManager.shared.heavyMechanism()
                say("Placed Wax-Sealed Terracotta Plug into the cracked Gate C drain! Tap again to wedge it watertight and open the 72 L weir cascade.", "涂蜡防水陶塞已对准 C 闸溢流裂口！再点一次旋紧压实并调配 72 升三级分水堰。", ok: true)
            } else if selectedItem == "sluicePlug" || selectedItem == "waxPlug" {
                SoundManager.shared.playErrorThud(); HapticsManager.shared.lockedError()
                say("Raw porous terracotta will leak under 72 L spring pressure! Waterproof it with Desert Beeswax in your toolbox first.", "素烧陶塞多孔透水，挡不住 72 升泉压！请先在工具箱用「荒漠密封蜂蜡块」涂蜡防水。")
            } else {
                SoundManager.shared.playBrassClick(); overlay = .r44CisternCascade
            }
        case "r44_wedgePlug":
            performPropTurn(propID: "r44_plug_seated") {
                self.flags.insert("r44_plug_in"); self.hintSpot = nil
                SoundManager.shared.playUnlockChime(); HapticsManager.shared.unlockSuccess()
                self.say("Gate C drain sealed watertight! Now tune Weirs A, B, and C to balance Cisterns 1/2/3 at 36 L / 20 L / 16 L.", "C 闸溢流口已彻底封严！现在调节 A、B、C 三道分水堰使三池精准达到 36 / 20 / 16 升。", ok: true)
                self.overlay = .r44CisternCascade
            }
        case "r44_openCistern":
            SoundManager.shared.playBrassClick(); overlay = .r44CisternCascade
        case "r44_tapLockedPortal":
            SoundManager.shared.playErrorThud(); HapticsManager.shared.lockedError()
            say("Monolithic rose-sandstone slide bolt is pinned solid! Balance all three cistern floats (36 L / 20 L / 16 L) to lift the hydraulic counterweight.", "玫瑰砂岩巨石横栓纹丝不动！请先通过引水渠将三池石浮标精准平衡在 36 / 20 / 16 升。")
        case "r44_pressKeystone":
            flags.insert("r44_portal_unpinned"); hintSpot = nil
            SoundManager.shared.playGearMesh(); HapticsManager.shared.heavyMechanism()
            say("Pressed the balanced hydraulic counterweight keystone inward! The carved horizontal stone bolt is free — tap again to heave it aside.", "平衡后的水力配重拱心石顺畅压入！巨石横栓已解脱——再点一次推开石门。", ok: true)
        case "r44_slideStoneBolt":
            flags.insert("r44_door_open"); hintSpot = nil
            SoundManager.shared.playGearMesh()
            say("Heaved the monolithic sandstone bolt clear! Portal rolls open onto the rose-red sunlit Petra Siq canyon — Room 44 escaped!", "推开沉重巨石横栓，玫瑰红佩特拉西克峡谷阳光倾泻而入——第 44 室逃脱成功！", ok: true)
            markRoomEscaped()

        // === ROOM 45: The Nasrid Geometric Study ===
        case "r45_readAbjadTable":
            SoundManager.shared.playBrassClick()
            overlay = .note(
                titleEN: "Illuminated Classical Arabic Abjad Table", titleZH: "古典阿拉伯阿布贾德数值对照经卷",
                subEN: "STUDY 45 · UNIVERSAL ISOPSEPHY (1–50)", subZH: "45 号纳斯里德书斋 · 通用字母数值表",
                bodyEN: "Universal Classical Abjad values (identical across Andalusian & Eastern manuscripts):\n\n• ا Alif = 1   · ب Ba = 2    · ج Jim = 3   · د Dal = 4\n• ه Ha = 5    · و Waw = 6   · ز Zay = 7   · ح Hha = 8\n• ط Ta = 9    · ي Ya = 10\n• ك Kaf = 20  · ل Lam = 30  · م Mim = 40  · ن Nun = 50\n\nSum each word's letter values once the stucco frieze alcove opens.",
                bodyZH: "格拉纳达与东方通用的古典阿拉伯阿布贾德（Abjad）字母数值表：\n\n• ا (Alif)=1  · ب (Ba)=2   · ج (Jim)=3  · د (Dal)=4\n• ه (Ha)=5   · و (Waw)=6  · ز (Zay)=7  · ح (Hha)=8\n• ط (Ta)=9   · ي (Ya)=10\n• ك (Kaf)=20 · ل (Lam)=30 · م (Mim)=40 · ن (Nun)=50\n\n待灰泥暗龛开启后，按此表逐词求和即可开启大理石引水渠。"
            )
        case "r45_takeSilkCord":
            flags.insert("r45_cord_taken"); hintSpot = nil; addItem("silkCord")
        case "r45_openAlicatado":
            SoundManager.shared.playBrassClick(); overlay = .r45AlicatadoGrid
        case "r45_readChronogram":
            SoundManager.shared.playBrassClick()
            overlay = .note(
                titleEN: "Uncovered Nasrid Stucco Abjad Frieze", titleZH: "暗龛显露的四词阿布贾德铭文",
                subEN: "STUDY 45 · FOUR MARBLE SLUICE COLLARS", subZH: "45 号书斋 · 四道喷泉水闸数值",
                bodyEN: "Chiseled into the newly unsealed muqarnas stucco alcove:\n\n1. مجد  (M – J – D · Glory)\n2. حكم  (Hha – K – M · Wisdom)\n3. ملك  (M – L – K · Kingdom)\n4. نجم  (N – J – M · Star)\n\nCross-reference the lectern's classical Abjad manuscript to dial all four marble fountain sluice collars.",
                bodyZH: "开启灰泥暗龛后露出的四组纳斯里德阿布贾德密词：\n\n1. مجد（M - J - D · 荣耀）\n2. حكم（Hha - K - M · 智慧）\n3. ملك（M - L - K · 王国）\n4. نجم（N - J - M · 星辰）\n\n对照雪松经架上的古典阿布贾德数值表逐词求和，调节大理石喷泉四道黄铜环。"
            )
        case "r45_takeChannelPin":
            flags.insert("r45_pin_taken"); hintSpot = nil; addItem("channelPin")
        case "r45_combineGrapple":
            if flags.contains("r45_grapple_built") {
                say("Weighted Silk Channel Hook is already knotted cleanly!", "配重丝绳水渠钓钩已经系紧完成了！")
            } else if (selectedItem == "silkCord" || selectedItem == "channelPin") && inv.contains("silkCord") && inv.contains("channelPin") {
                removeItem("silkCord"); removeItem("channelPin")
                flags.insert("r45_grapple_built")
                if !inv.contains("weightedGrapple") { inv.append("weightedGrapple") }
                overlay = nil; hintSpot = nil
                SoundManager.shared.playCraft(); HapticsManager.shared.unlockSuccess()
                say("Knotted Braided Silk Bookmark Cord securely through the Brass Channel Pin eyelet! Weighted Silk Channel Hook added to toolbox.", "编织真丝书签绳牢牢系穿黄铜水渠钩针针孔！「配重丝绳水渠钓钩」已入工具箱。", ok: true)
            } else {
                SoundManager.shared.playErrorThud(); HapticsManager.shared.lockedError()
                say("Pick Braided Silk Bookmark Cord from your right toolbox first, then tap the Eyeleted Brass Channel Pin above!", "请先点右侧工具箱选中「编织真丝书签绳」，再点击上方带孔黄铜水渠钩针系绳！")
            }
        case "r45_openAbjadFountain":
            SoundManager.shared.playBrassClick(); overlay = .r45AbjadFountain
        case "r45_lowerGrapple":
            if selectedItem == "weightedGrapple" {
                removeItem("weightedGrapple"); flags.insert("r45_grapple_in"); hintSpot = nil
                SoundManager.shared.playBrassClick(); HapticsManager.shared.heavyMechanism()
                say("Lowered Weighted Silk Channel Hook through the white marble drain lattice, snagging the floating bronze key-capsule! Tap again to haul & unscrew it.", "将配重丝绳钓钩探入白色大理石排水格栅，稳稳勾住了浮来的青铜钥匙胶囊！再点一次提上来拧开。", ok: true)
            } else if selectedItem == "channelPin" || selectedItem == "silkCord" {
                SoundManager.shared.playErrorThud(); HapticsManager.shared.lockedError()
                say("Too deep to reach without both weight and line! Knot Braided Silk Cord onto the Eyeleted Brass Channel Pin in your toolbox first.", "排水井太深，单靠针或绳都钓不到！请先在工具箱将「真丝书签绳」与「带孔黄铜钩针」系成钓钩。")
            } else {
                SoundManager.shared.playErrorThud(); HapticsManager.shared.lockedError()
                say("A gleaming bronze key-capsule bobs beneath the marble floor grate! Pick Weighted Silk Channel Hook from your toolbox first.", "大理石排水格栅下漂浮着一枚青铜防水胶囊！请先在工具箱选中「配重丝绳水渠钓钩」。")
            }
        case "r45_haulCapsule":
            performPropTurn(propID: "r45_grapple_in") {
                self.flags.insert("r45_capsule_opened"); self.hintSpot = nil
                SoundManager.shared.playUnlockChime(); HapticsManager.shared.unlockSuccess()
                self.say("Hauled up the bronze capsule and unscrewed its waterproof cap — the Gilded Nasrid Palace Key gleams inside!", "顺利拉起青铜胶囊并拧开防水盖——里面藏着「鎏金纳斯里德宫殿钥匙」！", ok: true)
            }
        case "r45_takeNasridKey":
            flags.insert("r45_key_taken"); hintSpot = nil; addItem("nasridKey")
        case "r45_insertNasridKey":
            if selectedItem == "nasridKey" {
                removeItem("nasridKey"); flags.insert("r45_door_key_in"); hintSpot = nil
                SoundManager.shared.playBrassClick(); HapticsManager.shared.heavyMechanism()
                say("Inserted Gilded Nasrid Palace Key into the bone-inlaid geometric keyhole! Tap again to turn the bolt & open the garden portal.", "鎏金纳斯里德宫殿钥匙已插进几何骨嵌锁孔！再点一次转动开锁！", ok: true)
            } else {
                SoundManager.shared.playErrorThud(); HapticsManager.shared.lockedError()
                say("Cedar-and-bone Alhambra garden portal is deadbolted. Pick Gilded Nasrid Palace Key from your toolbox first!", "骨嵌雪松阿尔罕布拉花园门紧锁着，请先点右侧工具箱拿起「鎏金纳斯里德宫殿钥匙」！")
            }
        case "r45_turnNasridKey":
            performPropTurn(propID: "r45_nkey_in") {
                self.flags.insert("r45_door_open"); self.hintSpot = nil
                self.say("Bolt withdrawn! Inlaid cedar doors swing wide onto sunlit Granada cypress gardens and Alhambra fountains — Room 45 escaped!", "锁栓回缩！骨嵌雪松门敞向格拉纳达柏树庭园与阳光水景——第 45 室逃脱成功！", ok: true)
                self.markRoomEscaped()
            }

        // === ROOM 46: The Intihuatana Observatory ===
        case "r46_openQuipu":
            SoundManager.shared.playBrassClick(); overlay = .r46QuipuReader
        case "r46_openChestKeypad":
            keypadInput = ""; keypadError = false; SoundManager.shared.playBrassClick()
            overlay = .keypad(
                id: "r46_chest", targetCode: "181", digits: 3,
                titleEN: "Basalt Altar Stone Tumbler", titleZH: "玄武岩祭坛箱三轮密码锁",
                subEN: "Enter the 3-digit base-10 value of the torn Indigo Quipu cord (Summary Cord − sum of 3 intact cords).",
                subZH: "输入断裂靛蓝奇普绳的三位十进制数值（汇总绳数值 − 三根完好垂绳之和）。",
                labels: ["100", "10", "1"]
            )
        case "r46_takePinShank":
            flags.insert("r46_shank_taken"); hintSpot = nil; addItem("bronzePinShank")
        case "r46_takeSunMirror":
            flags.insert("r46_mirror_taken"); hintSpot = nil; addItem("sunMirror")
        case "r46_readEastSill":
            SoundManager.shared.playBrassClick()
            overlay = .note(
                titleEN: "Trapezoidal Solstice Window Sill", titleZH: "梯形至日观测窗台铭文",
                subEN: "PEAK 46 · ANDEAN HORIZON AZIMUTH", subZH: "46 号印加天文台 · 地平方位刻度",
                bodyEN: "Deeply chiseled into the mortarless granite sill:\n\n• Reference Cardinal Mark:  DUE EAST = 090°\n• Seat the Hammered Inca Gold Sun-Mirror in the bronze window cradle to project the dawn ray onto the central Intihuatana prism.\n• Align the three rotatable bronze sight-vanes (June · Equinox · December) to the three intact Cusco sunrise azimuths encoded on the alpaca-wool Quipu!",
                bodyZH: "无灰缝花岗岩窗台上深深刻画的观测基准：\n\n• 正东方位基准刻度：DUE EAST = 090°\n• 将「锤纹印加黄金太阳镜」安放在窗口青铜托座上，即可把晨光折射向中央拴日石棱镜。\n• 将拴日石三组青铜方位标（六月至日·二分点·十二月至日）拨至羊驼毛奇普三根完好垂绳记录的库斯科日出方位角！"
            )
        case "r46_seatMirror":
            if selectedItem == "sunMirror" {
                removeItem("sunMirror"); flags.insert("r46_mirror_placed"); hintSpot = nil
                SoundManager.shared.playBrassClick(); HapticsManager.shared.heavyMechanism()
                say("Seated Hammered Inca Gold Sun-Mirror inside the trapezoidal bronze sill cradle! Tap again to tilt it into the dawn ray.", "锤纹印加黄金太阳镜已放进梯形窗台青铜托座！再点一次调准仰角，将晨光折向中央拴日石。", ok: true)
            } else {
                SoundManager.shared.playErrorThud(); HapticsManager.shared.lockedError()
                say("Thin Andean sunrise hits an empty bronze sill cradle! Unlock the basalt altar chest to recover the Hammered Inca Gold Sun-Mirror.", "安第斯晨光直射在空着的青铜窗台托座上！请先破译玄武岩祭坛箱取出「锤纹印加黄金太阳镜」。")
            }
        case "r46_angleMirror":
            performPropTurn(propID: "r46_mirror_placed") {
                self.flags.insert("r46_mirror_in"); self.hintSpot = nil
                SoundManager.shared.playUnlockChime(); HapticsManager.shared.unlockSuccess()
                self.say("Gold Sun-Mirror catches the Andean dawn! A razor-bright golden shaft beams directly onto the Intihuatana azimuth prism!", "黄金太阳镜精准捕捉安第斯晨光！一道灿金光柱直射中央印蒂瓦塔纳拴日石棱镜！", ok: true)
            }
        case "r46_readBeamAligned":
            SoundManager.shared.playBrassClick()
            say("Dawn beam reflects steadily off the seated Gold Sun-Mirror onto the Intihuatana — set the three azimuth vanes now!", "晨光正经由黄金太阳镜稳稳投射在拴日石上——快去校准三组方位标！", ok: true)
        case "r46_openIntihuatana":
            SoundManager.shared.playBrassClick(); overlay = .r46Intihuatana
        case "r46_takePumaRing":
            flags.insert("r46_puma_taken"); hintSpot = nil; addItem("pumaRingHead")
        case "r46_combinePin":
            if flags.contains("r46_pin_forged") {
                say("Assembled Inca Bronze Lock Pin is already wedge-locked together!", "组装印加青铜门栓销已经契合牢固了！")
            } else if (selectedItem == "pumaRingHead" || selectedItem == "bronzePinShank") && inv.contains("pumaRingHead") && inv.contains("bronzePinShank") {
                removeItem("pumaRingHead"); removeItem("bronzePinShank")
                flags.insert("r46_pin_forged")
                if !inv.contains("incaBronzePin") { inv.append("incaBronzePin") }
                overlay = nil; hintSpot = nil
                SoundManager.shared.playCraft(); HapticsManager.shared.unlockSuccess()
                say("Wedge-locked Carved Puma Bronze Ring-Head onto the Cast-Bronze Pin Shank! Assembled Inca Bronze Lock Pin added to toolbox.", "美洲狮雕花青铜销环严密卡入铸铜石门销柱！「组装印加青铜门栓销」已入工具箱。", ok: true)
            } else {
                SoundManager.shared.playErrorThud(); HapticsManager.shared.lockedError()
                say("Pick Carved Puma Bronze Ring-Head from your right toolbox first, then tap the Bronze Pin Shank above!", "请先点右侧工具箱选中「美洲狮雕花青铜销环」，再点击上方铸铜销柱组装！")
            }
        case "r46_insertIncaPin":
            if selectedItem == "incaBronzePin" {
                removeItem("incaBronzePin"); flags.insert("r46_door_pin_in"); hintSpot = nil
                SoundManager.shared.playBrassClick(); HapticsManager.shared.heavyMechanism()
                say("Inserted Assembled Inca Bronze Lock Pin cleanly into the precision-drilled granite mortise eye! Tap again to slide downward & trip the counter-stone.", "组装印加青铜门栓销已插进花岗岩精密销孔！再点一次下压拨动内部配重石开启石门。", ok: true)
            } else if selectedItem == "bronzePinShank" || selectedItem == "pumaRingHead" {
                SoundManager.shared.playErrorThud(); HapticsManager.shared.lockedError()
                say("Incomplete bronze lock pin! Combine Cast-Bronze Pin Shank + Carved Puma Ring-Head in your toolbox first.", "青铜门栓销尚未组装！请先在工具箱将「铸铜石门销柱」与「美洲狮雕花青铜销环」组合。")
            } else {
                SoundManager.shared.playErrorThud(); HapticsManager.shared.lockedError()
                say("Polygonal granite observatory gate is counter-stone locked. Pick Assembled Inca Bronze Lock Pin from your toolbox first!", "多边形花岗岩梯形石门被内部暗销锁死了。请先点右侧工具箱拿起「组装印加青铜门栓销」！")
            }
        case "r46_tripIncaPin":
            performPropTurn(propID: "r46_pin_in") {
                self.flags.insert("r46_door_open"); self.hintSpot = nil
                self.say("Internal counter-stone dropped! Massive trapezoidal granite gate rolls aside onto snow-capped Andean cloud peaks — Act V Room 46 escaped!", "内部配重石轰然落定！巨大梯形花岗岩石门缓缓推开，映出云海之上的安第斯日出雪峰——第 46 室逃脱成功！", ok: true)
                self.markRoomEscaped()
            }

        // === ROOM 47: The Tremor Listening Post ===
        case "r47_readCalibration":
            SoundManager.shared.playBrassClick()
            overlay = .note(
                titleEN: "1964 USGS Calibration & Wave Velocity Manual", titleZH: "1964 地质局校准铭牌与地震波速手册",
                subEN: "POST 47 · ALASKA SEISMIC STATION", subZH: "47 号地震监听哨 · 振幅校准与三角定位",
                bodyEN: "SMOKED-DRUM CALIBRATION PLAQUE:\n• Stylus Zero-Line Drift:  +2 mm\n• TRUE Amplitude = Recorded Crest − 2 mm\n• Ignore uncalibrated microseism noise below 0.5 Hz\n• Chart Cabinet Code: 4 digits in ascending frequency order (1 Hz · 2 Hz · 4 Hz · 8 Hz)\n\nCRUSTAL WAVE VELOCITY FORMULA:\n• v_P = 6.0 km/s  |  v_S = 3.6 km/s\n• Epicenter Distance:  d = (t_S − t_P) / (1/3.6 − 1/6.0) = 9 × Δt km\n• Fault Map Scale:  1 grid unit = 18 km  →  radius r = Δt / 2 units",
                bodyZH: "熏黑滚筒地震仪校准铭牌：\n• 描笔零点基线漂移：+2 mm\n• 真实峰值振幅 = 读数波峰 − 2 mm\n• 忽略低于 0.5 Hz 的未校准微震噪声\n• 图纸柜四位密码：严格按频率升序排列（1 Hz · 2 Hz · 4 Hz · 8 Hz）\n\n地壳地震波速与地图比例：\n• 纵波 v_P = 6.0 km/s | 横波 v_S = 3.6 km/s\n• 震中距 d = (t_S − t_P) / (1/3.6 − 1/6.0) = 9 × Δt km\n• 断层图比例：1 格 = 18 km → 定位半径 r = Δt / 2 格"
            )
        case "r47_takeLoupe":
            flags.insert("r47_loupe_taken"); hintSpot = nil; addItem("vernierLoupe")
        case "r47_seatLoupe":
            if selectedItem == "vernierLoupe" {
                removeItem("vernierLoupe"); flags.insert("r47_loupe_poised"); hintSpot = nil
                SoundManager.shared.playBrassClick(); HapticsManager.shared.heavyMechanism()
                say("Seated Vernier Scale Loupe squarely on the smoked-drum glass hood rail! Tap again to slide the vernier hairline and record every trace.", "游标刻度放大镜已卡稳在滚筒玻璃罩滑轨上！再点一次滑动游标细丝读取波峰与纵横波时刻。", ok: true)
            } else {
                SoundManager.shared.playBrassClick(); overlay = .r47SeismoDrum
            }
        case "r47_slideLoupe":
            performPropTurn(propID: "r47_loupe_poised") {
                self.flags.insert("r47_drum_read"); self.flags.insert("r47_loupe_in"); self.hintSpot = nil
                if !self.inv.contains("vernierLoupe") && !self.flags.contains("r47_dividers_cal") {
                    self.inv.append("vernierLoupe")
                }
                SoundManager.shared.playUnlockChime(); HapticsManager.shared.unlockSuccess()
                self.say("Vernier hairline magnified all smoked-paper traces & P/S arrival timestamps! Loupe returned to your toolbox for divider calibration.", "游标细丝清晰测出熏黑滚筒各频段波峰与三台纵横波到时！放大镜已收回工具箱备用。", ok: true)
                self.overlay = .r47SeismoDrum
            }
        case "r47_openDrum":
            SoundManager.shared.playBrassClick(); overlay = .r47SeismoDrum
        case "r47_openCabinetKeypad":
            keypadInput = ""; keypadError = false; SoundManager.shared.playBrassClick()
            overlay = .keypad(
                id: "r47_cabinet", targetCode: "4379", digits: 4,
                titleEN: "Steel Regional Chart Cabinet Lock", titleZH: "钢制区域图纸柜密码锁",
                subEN: "Enter baseline-corrected true crests (recorded − 2 mm) ordered 1 Hz → 2 Hz → 4 Hz → 8 Hz (ignore < 0.5 Hz noise).",
                subZH: "输入扣除 +2 mm 漂移后的真实峰值，严格按 1 Hz → 2 Hz → 4 Hz → 8 Hz 顺序（忽略 < 0.5 Hz 噪声）。",
                labels: ["Hz1", "Hz2", "Hz3", "Hz4"]
            )
        case "r47_takeDividers":
            flags.insert("r47_dividers_taken"); hintSpot = nil; addItem("brassDividers")
        case "r47_combineDividers":
            if flags.contains("r47_dividers_cal") {
                say("Vernier Triangulation Dividers are already calibrated!", "游标三角分规已经校准组装好了！")
            } else if (selectedItem == "vernierLoupe" || selectedItem == "brassDividers") && inv.contains("vernierLoupe") && inv.contains("brassDividers") {
                removeItem("vernierLoupe"); removeItem("brassDividers")
                flags.insert("r47_dividers_cal")
                if !inv.contains("calibratedDividers") { inv.append("calibratedDividers") }
                overlay = nil; hintSpot = nil
                SoundManager.shared.playCraft(); HapticsManager.shared.unlockSuccess()
                say("Clamped Vernier Scale Loupe onto the brass arc! Vernier Triangulation Dividers added to toolbox.", "将游标放大镜稳稳锁在黄铜分规弧座上！「游标三角分规」已入工具箱。", ok: true)
            } else {
                SoundManager.shared.playErrorThud(); HapticsManager.shared.lockedError()
                say("Pick Vernier Scale Loupe from your right toolbox first, then tap Brass Drafting Dividers above!", "请先点右侧工具箱选中「游标刻度放大镜」，再点击上方黄铜绘图分规校准组装！")
            }
        case "r47_tapMap":
            if !flags.contains("r47_dividers_in") && selectedItem == "calibratedDividers" {
                removeItem("calibratedDividers"); flags.insert("r47_dividers_in"); hintSpot = nil
                SoundManager.shared.playBrassClick(); HapticsManager.shared.heavyMechanism()
                if r47GridX == 7 && r47GridY == 6 {
                    flags.insert("r47_map_open"); overlay = nil
                    SoundManager.shared.playUnlockChime(); HapticsManager.shared.unlockSuccess()
                    say("Pinned unique 3-circle epicenter (7, 6) with Calibrated Dividers! Hinged fault map swings open (wide view updated) revealing the Seismic Post Exit Key!", "游标三角分规精准刺入唯一三圆交点 (7, 6)！背光断层图铰链弹开（全景已同步），露出「监听哨钢门钥匙」！", ok: true)
                } else {
                    say("Set Vernier Triangulation Dividers onto the backlit Alaska fault grid! Now plot the exact 3-circle intersection (X, Y).", "游标三角分规已架上背光断层网格图！现在将针尖定位于三站半径唯一交点 (X, Y)。", ok: true)
                    overlay = .r47TriangulationMap
                }
            } else if !flags.contains("r47_dividers_in") && (selectedItem == "brassDividers" || selectedItem == "vernierLoupe") {
                SoundManager.shared.playErrorThud(); HapticsManager.shared.lockedError()
                say("Uncalibrated drafting dividers lack a vernier radius scale! Combine Brass Dividers + Vernier Scale Loupe in your toolbox first.", "未校准的普通分规没有精确半径游标！请先在工具箱将「黄铜绘图分规」与「游标刻度放大镜」组合。")
            } else {
                SoundManager.shared.playBrassClick(); overlay = .r47TriangulationMap
            }
        case "r47_takeBunkerKey":
            flags.insert("r47_key_taken"); hintSpot = nil; addItem("bunkerKey")
        case "r47_insertBunkerKey":
            if selectedItem == "bunkerKey" {
                removeItem("bunkerKey"); flags.insert("r47_door_key_in"); hintSpot = nil
                SoundManager.shared.playBrassClick(); HapticsManager.shared.heavyMechanism()
                say("Inserted Seismic Post Exit Key into the olive-drab steel deadbolt cylinder! Tap again to throw the bolt & escape.", "监听哨钢门钥匙已插进橄榄绿钢门死栓锁芯！再点一次转动开门！", ok: true)
            } else {
                SoundManager.shared.playErrorThud(); HapticsManager.shared.lockedError()
                say("Subterranean steel bulkhead door is deadbolted. Pick Seismic Post Exit Key from your toolbox first!", "地下地震监听哨防爆钢门紧锁着，请先点右侧工具箱拿起「监听哨钢门钥匙」！")
            }
        case "r47_turnBunkerKey":
            performPropTurn(propID: "r47_bkey_in") {
                self.flags.insert("r47_door_open"); self.hintSpot = nil
                self.say("Steel deadbolt thrown! Heavy bunker door swings open onto the crisp 1964 Alaska snowfield — Room 47 escaped!", "重型死栓回缩！防爆钢门敞向 1964 年清冽的阿拉斯加雪原——第 47 室逃脱成功！", ok: true)
                self.markRoomEscaped()
            }

        // === ROOM 48: Hut Six Cipher Room ===
        case "r48_readKeysheet":
            SoundManager.shared.playBrassClick()
            overlay = .note(
                titleEN: "1943 Hut Six Daily Keysheet & Tape", titleZH: "1943 六号木屋每日密表与截获纸带",
                subEN: "HUT 48 · BLETCHLEY PARK CRYPTANALYSIS", subZH: "48 号密码木屋 · 互反转子与插线破译",
                bodyEN: "INDEXING:  A = 0, B = 1, ..., Z = 25\n• Rotor Starts: R1 = 04, R2 = 11, R3 = 19  →  K₁ = (4+11+19) mod 26 = 8\n• Stepping +1 per letter:  K_i = 7 + i  (Pos 1..8 → K = 8..15)\n• Reciprocal Atbash Rotor Core:\n  E_K(x) = (25 − x − 2K) mod 26\n• Active Stecker Plugs:  A ↔ M   and   E ↔ T\n• Exactly ONE additional disjoint Stecker pair is missing!\n\nINTERCEPTED 8-LETTER TELEPRINTER TAPE:\n  N Q P K  —  O L H J\n• Intelligence Crib:  Positions 1–4 (N Q P K) decrypt to  W A V E",
                bodyZH: "字母编号：A = 0, B = 1, ..., Z = 25\n• 三转子初始位：R1=04, R2=11, R3=19 → K₁ = (4+11+19) mod 26 = 8\n• 每字步进 +1：K_i = 7 + i（第 1–8 位对应 K = 8..15）\n• 互反反射转子核心公式：\n  E_K(x) = (25 − x − 2K) mod 26\n• 当前已插线对：A ↔ M 与 E ↔ T\n• 另有且仅有「一对」互不相交的插线缺失！\n\n截获八字母电传纸带：\n  N Q P K  —  O L H J\n• 情报明文线索（Crib）：第 1–4 位（N Q P K）必解为  W A V E"
            )
        case "r48_takePatchCable":
            flags.insert("r48_cable_taken"); hintSpot = nil; addItem("patchCable")
        case "r48_tapPlugboard":
            if !flags.contains("r48_cable_ready") && selectedItem == "patchCable" {
                removeItem("patchCable"); flags.insert("r48_cable_ready"); hintSpot = nil
                SoundManager.shared.playBrassClick(); HapticsManager.shared.heavyMechanism()
                say("Plugged the Braided Stecker Patch Cable into the front board lead! Now select the exact missing letter pair deduced from crib WAVE.", "编织插线板跳线已接妥！现在点选据明文线索 WAVE 推算出的唯一缺失字母插孔对。", ok: true)
                overlay = .r48Plugboard
            } else {
                SoundManager.shared.playBrassClick(); overlay = .r48Plugboard
            }
        case "r48_takeKeyShaft":
            flags.insert("r48_shaft_taken"); hintSpot = nil; addItem("hutKeyShaft")
        case "r48_openRotor":
            SoundManager.shared.playBrassClick(); overlay = .r48EnigmaRotor
        case "r48_openBakelite":
            SoundManager.shared.playBrassClick(); overlay = .r48EnigmaRotor
        case "r48_takeKeyBow":
            flags.insert("r48_bow_taken"); hintSpot = nil; addItem("hutKeyBow")
        case "r48_combineHutKey":
            if flags.contains("r48_key_forged") {
                say("Hut Six Master Key is already screwed together!", "六号木屋总钥匙已经旋紧装配好了！")
            } else if (selectedItem == "hutKeyBow" || selectedItem == "hutKeyShaft") && inv.contains("hutKeyBow") && inv.contains("hutKeyShaft") {
                removeItem("hutKeyBow"); removeItem("hutKeyShaft")
                flags.insert("r48_key_forged")
                if !inv.contains("hutMasterKey") { inv.append("hutMasterKey") }
                overlay = nil; hintSpot = nil
                SoundManager.shared.playCraft(); HapticsManager.shared.unlockSuccess()
                say("Screwed Bakelite Key Grip Bow tightly onto the Milled Brass Key Shaft! Hut Six Master Key added to toolbox.", "电木钥匙握柄严密旋上精铣黄铜钥匙杆！「六号木屋总钥匙」已入工具箱。", ok: true)
            } else {
                SoundManager.shared.playErrorThud(); HapticsManager.shared.lockedError()
                say("Pick Bakelite Key Grip Bow from your right toolbox first, then tap the Milled Brass Key Shaft above!", "请先点右侧工具箱选中「电木钥匙握柄」，再点击上方精铣黄铜钥匙杆旋合！")
            }
        case "r48_insertHutKey":
            if selectedItem == "hutMasterKey" {
                removeItem("hutMasterKey"); flags.insert("r48_door_key_in"); hintSpot = nil
                SoundManager.shared.playBrassClick(); HapticsManager.shared.heavyMechanism()
                say("Inserted Hut Six Master Key into the blackout timber mortise lock! Tap again to retract the bolt & escape Bletchley Park.", "六号木屋总钥匙已插进灯火管制木门锁孔！再点一次转动撤栓逃脱！", ok: true)
            } else if selectedItem == "hutKeyShaft" || selectedItem == "hutKeyBow" {
                SoundManager.shared.playErrorThud(); HapticsManager.shared.lockedError()
                say("Key parts aren't joined yet! Combine Milled Brass Key Shaft + Bakelite Key Grip Bow in your toolbox first.", "钥匙零件尚未旋合！请先在工具箱将「精铣黄铜钥匙杆」与「电木钥匙握柄」组合。")
            } else {
                SoundManager.shared.playErrorThud(); HapticsManager.shared.lockedError()
                say("Blackout timber exit door is mortise-locked. Pick Hut Six Master Key from your toolbox first!", "灯火管制木门紧锁着，请先点右侧工具箱拿起「六号木屋总钥匙」！")
            }
        case "r48_turnHutKey":
            performPropTurn(propID: "r48_hkey_in") {
                self.flags.insert("r48_door_open"); self.hintSpot = nil
                self.say("Mortise bolt retracted! Blackout Hut Six door pulls ajar onto the misty 1943 Buckinghamshire lawn — Wave 5 Room 48 escaped!", "门锁撤栓！推开六号木屋木门步入 1943 年晨雾缭绕的布莱切利园草坪——第 48 室完美通关！", ok: true)
                self.markRoomEscaped()
            }

        default:
            return false
        }
        return true
    }

    // MARK: - Wave 5 Keypad Evaluation
    func evaluateKeypadW5(id: String) -> Bool {
        switch id {
        case "r46_chest": return evaluateKeypadW5(id: id, code: "181")
        case "r47_cabinet": return evaluateKeypadW5(id: id, code: "4379")
        default: return false
        }
    }

    func evaluateKeypadW5(id: String, code: String) -> Bool {
        switch id {
        case "r46_chest":
            guard code == "181" else { return false }
            flags.insert("r46_chest_open")
            say("181 verified (451 − 270)! Basalt altar chest unlocks revealing the Cast-Bronze Lock Pin Shank & Hammered Inca Gold Sun-Mirror!", "181 验证通过（451 − 270）！玄武岩祭坛箱开启，露出「铸铜石门销柱」与「锤纹印加黄金太阳镜」！", ok: true)
            return true
        case "r47_cabinet":
            guard code == "4379" else { return false }
            flags.insert("r47_cabinet_open")
            say("4379 accepted (true crests 1/2/4/8 Hz minus +2 mm drift)! Steel chart cabinet pops open revealing the Brass Drafting Dividers!", "4379 校准密码正确（1/2/4/8 Hz 扣除 2 mm 漂移）！钢制图纸柜弹开，露出「黄铜绘图分规」！", ok: true)
            return true
        default:
            return false
        }
    }

    // MARK: - Wave 5 Interactive Puzzle Callbacks (All 18 Contract Signatures)

    // Room 39: Eight-Fold Zellige Symmetry Sectors S1, S3, S4, S6 (requires r39_tiles_placed; solves on [1, 1, 2, 2])
    func r39CycleSector(_ idx: Int) {
        guard idx >= 0 && idx < 4 else { return }
        guard !flags.contains("r39_zellige_ok") else { return }
        guard flags.contains("r39_tiles_placed") else {
            SoundManager.shared.playErrorThud(); HapticsManager.shared.lockedError()
            say("Mortar tray is incomplete! Collect BOTH the Three Glazed Zellige Tiles (basin) AND the Cobalt-Saffron Kite Tile (brazier) and place them on the wall first.", "墙沿马赛克砖尚未备齐！请先收集水池沿的「三枚釉砖」与火炉旁的「钴蓝风筝砖」放到墙上。")
            return
        }
        r39Sectors[idx] = (r39Sectors[idx] + 1) % 3
        SoundManager.shared.playBrassClick(); HapticsManager.shared.tumblerTick()
        if r39Sectors == [1, 1, 2, 2] {
            flags.insert("r39_zellige_ok"); overlay = nil; hintSpot = nil
            SoundManager.shared.playGearMesh(); SoundManager.shared.playUnlockChime(); HapticsManager.shared.unlockSuccess()
            say("Eight-fold D8 Khatam star restored (S1/S3 Turquoise · S4/S6 Cobalt Kite)! Plaster counterweight drops exposing the Hammered Copper Ewer!", "非斯八重 D8 对称星阵完美复原（S1/S3 绿松石 · S4/S6 钴蓝风筝）！暗龛落下，露出「锤纹紫铜细口水壶」！", ok: true)
        }
    }

    // Room 39: Cedar Mashrabiya Door Star-Polygon Dials (values cycle [5, 6, 8, 10, 12]; solves on [5, 8, 6, 12])
    func r39StepDoorDial(index: Int, delta: Int) {
        let polyOpts = [5, 6, 8, 10, 12]
        guard index >= 0 && index < 4 else { return }
        guard !flags.contains("r39_door_dials_ok") else { return }
        let curIdx = polyOpts.firstIndex(of: r39DoorDials[index]) ?? 0
        let nextIdx = ((curIdx + delta) % polyOpts.count + polyOpts.count) % polyOpts.count
        r39DoorDials[index] = polyOpts[nextIdx]
        SoundManager.shared.playTumblerTick(); HapticsManager.shared.tumblerTick()
        if r39DoorDials == [5, 8, 6, 12] {
            flags.insert("r39_door_dials_ok"); overlay = nil; hintSpot = nil
            SoundManager.shared.playUnlockChime(); HapticsManager.shared.unlockSuccess()
            say("5 · 8 · 6 · 12 (lateral inverse of mirror 12 · 6 · 8 · 5) clicked home! The cedar door's iron ring pin dropped free — pull it & slide the bar!", "5 · 8 · 6 · 12（镜面 12 · 6 · 8 · 5 左右镜像反转）精准咬合！雪松木门铁环暗销弹松，快去拔销开门！", ok: true)
        }
    }

    // Room 40: Four-Spice Aroma-Color Matrix Censer (urns 1..4; solves on [4, 2, 3, 1])
    func r40SpoonUrn(_ urn: Int) {
        guard (1...4).contains(urn) else { return }
        guard !flags.contains("r40_spice_ok") else { return }
        guard !r40SpiceSeq.contains(urn) else { return }
        r40SpiceSeq.append(urn)
        SoundManager.shared.playBrassClick(); HapticsManager.shared.tumblerTick()
        if r40SpiceSeq.count == 4 {
            if r40SpiceSeq == [4, 2, 3, 1] {
                flags.insert("r40_spice_ok"); overlay = nil; hintSpot = nil
                SoundManager.shared.playUnlockChime(); HapticsManager.shared.unlockSuccess()
                say("Sumac (IV) → Saffron (II) → Cardamom (III) → Turmeric (I) verified! Censer base drawer pops open revealing the 145-Dirhem Weight & Sealed Royal Spice Bowl!", "盐肤木(Ⅳ) → 藏红花(Ⅱ) → 豆蔻(Ⅲ) → 姜黄(Ⅰ) 顺序完全正确！焚炉底座抽屉弹开，露出「145迪拉姆砝码」与「御用香料碗」！", ok: true)
            } else {
                r40SpiceSeq = []
                SoundManager.shared.playErrorThud(); HapticsManager.shared.lockedError()
                say("Aromatic censer cups reset! Match the guild tile order: Tart-Ruby (IV) → Floral-Crimson (II) → Citrus-Green (III) → Earthy-Gold (I).", "香料焚炉顺序有误，已重置！请严格对照商帮瓷砖顺序：酸爽暗红 → 蜜甜绯红 → 柑橘青绿 → 辛香金黄。")
            }
        }
    }

    // Room 40: Ottoman Two-Pan Dirhem Balance Scale ([400, 200, 145, 115, 90, 45]; idx 2 requires r40_w145_in; solves on r40_bowl_in && sum == 460)
    func r40ToggleWeight(_ idx: Int) {
        let dirhems = [400, 200, 145, 115, 90, 45]
        guard idx >= 0 && idx < 6 else { return }
        guard !flags.contains("r40_scale_ok") else { return }
        if idx == 2 && !flags.contains("r40_w145_in") {
            SoundManager.shared.playErrorThud(); HapticsManager.shared.lockedError()
            say("The 145-Dirhem bell weight slot is empty! Unlock the spice censer, collect the 145-Dirhem Weight, and place it on the scale rack first.", "145 迪拉姆砝码位还空着！请先解开香料焚炉，拾取并放上「145迪拉姆黄铜砝码」。")
            return
        }
        r40Weights[idx].toggle()
        SoundManager.shared.playBrassClick(); HapticsManager.shared.tumblerTick()
        let total = zip(r40Weights, dirhems).reduce(0) { $0 + ($1.0 ? $1.1 : 0) }
        if total == 460 && r40Weights == [false, true, true, true, false, false] {
            if flags.contains("r40_bowl_in") {
                flags.insert("r40_scale_ok"); overlay = nil; hintSpot = nil
                SoundManager.shared.playGearMesh(); SoundManager.shared.playUnlockChime(); HapticsManager.shared.unlockSuccess()
                say("200 + 145 + 115 = 460 Dirhems (1.15 Oka) locked dead horizontal (wide view updated)! Plinth catch exposes the Hollow Ottoman Screw-Key Barrel!", "200 + 145 + 115 = 460 迪拉姆（1.15 奥卡）精准平衡（全景已同步）！天平底座弹出「奥斯曼螺旋锁空心钥管」！", ok: true)
            } else {
                SoundManager.shared.playErrorThud(); HapticsManager.shared.lockedError()
                say("Right pan totals exact 460 Dirhems, but the left pan is empty! Close this overlay and seat the Sealed 1.15-Oka Royal Spice Bowl on the left pan.", "右盘砝码恰好 460 迪拉姆，但左盘还是空的！请先关闭面板把「封缄1.15奥卡御用香料碗」放上左盘。")
            }
        }
    }

    // Room 41: Three-Layer Gold Maki-e Stencil Registration (0..2, +90° mod 360; solves on [180, 270, 90])
    func r41RotateStencil(_ idx: Int) {
        guard idx >= 0 && idx < 3 else { return }
        guard !flags.contains("r41_stencil_ok") else { return }
        r41Angles[idx] = (r41Angles[idx] + 90) % 360
        SoundManager.shared.playTumblerTick(); HapticsManager.shared.tumblerTick()
        if r41Angles == [180, 270, 90] {
            flags.insert("r41_stencil_ok"); overlay = nil; hintSpot = nil
            SoundManager.shared.playUnlockChime(); HapticsManager.shared.unlockSuccess()
            say("Pine 180° (S) · Waves 270° (W) · Cranes 90° (E) registered cleanly! Now pick Loaded Gold-Dusting Funzutsu and tap the stencil rig to dust!", "松 180°(南) · 浪 270°(西) · 鹤 90°(东) 三层半月印记严丝合缝！现在选中「装填金粉的莳绘粉筒」点击型纸洒金显影！", ok: true)
        }
    }

    // Room 41: Hinoki Muro Coupled Humidity-Temperature Cabinet (0..6; solves on C=4, W=3 -> 24°C & 74% RH)
    func r41StepMuro(charcoalDelta: Int, waterDelta: Int) {
        guard !flags.contains("r41_muro_open") else { return }
        r41Charcoal = max(0, min(6, r41Charcoal + charcoalDelta))
        r41WaterTrays = max(0, min(6, r41WaterTrays + waterDelta))
        SoundManager.shared.playTumblerTick(); HapticsManager.shared.tumblerTick()
        let temp = 16 + 2 * r41Charcoal
        let rh = 45 - r41Charcoal + 11 * r41WaterTrays
        if temp == 24 && rh == 74 {
            flags.insert("r41_muro_open"); overlay = nil; hintSpot = nil
            SoundManager.shared.playSteamHiss(); SoundManager.shared.playUnlockChime(); HapticsManager.shared.unlockSuccess()
            say("4 Binchotan Charcoal Sticks & 3 Damp Cypress Trays locked 24°C · 74% RH! Hinoki muro unlatches revealing the Cured Black-and-Gold Fusuma Peg!", "4 根备长炭配 3 盘湿桧木盘精准达成 24°C · 74% RH！桧木荫室弹开，露出「阴干黑金漆隔扇暗栓」！", ok: true)
        }
    }

    // Room 42: Five-Cycle Circular GF(2) Prayer Wheels (0..4; flips i-1, i, i+1 mod 5; solves when all 5 true)
    func r42SpinWheel(_ idx: Int) {
        guard idx >= 0 && idx < 5 else { return }
        guard !flags.contains("r42_wheels_ok") else { return }
        let left = (idx + 4) % 5
        let right = (idx + 1) % 5
        r42Wheels[left].toggle()
        r42Wheels[idx].toggle()
        r42Wheels[right].toggle()
        SoundManager.shared.playGearMesh(); HapticsManager.shared.heavyMechanism()
        if r42Wheels.allSatisfy({ $0 }) {
            flags.insert("r42_wheels_ok"); overlay = nil; hintSpot = nil
            SoundManager.shared.playUnlockChime(); HapticsManager.shared.unlockSuccess()
            say("All five gilded Open Lotus medallions gleam forward in unison (wide view updated)! Hidden rail slot drops the Carved Peachwood Striker Shaft!", "五座鎏金转经筒莲花印记齐齐正面盛开（全景已同步）！护栏暗槽弹出「雕花桃木颂钵敲棒柄」！", ok: true)
        }
    }

    // Room 42: Hammered Bronze Singing Bowls (choices 240,300,320,360,480; requires r42_mallet_poised; solves on [360, 300, 480, 320])
    func r42StrikeBowl(_ hz: Int) {
        let validHz = [240, 300, 320, 360, 480]
        guard let pipeIdx = validHz.firstIndex(of: hz) else { return }
        guard !flags.contains("r42_bowls_ok") else { return }
        guard flags.contains("r42_mallet_poised") else {
            SoundManager.shared.playErrorThud(); HapticsManager.shared.lockedError()
            say("No mallet poised at the bowls! Close this overlay, assemble Peachwood Shaft + Suede Head, and tap the bowls with the Singing-Bowl Mallet first.", "铜钵旁还没有敲击木槌！请先关闭面板，将桃木敲棒柄与鹿皮锤头拼装后对准铜钵。")
            return
        }
        r42BowlSeq.append(hz)
        SoundManager.shared.playOrganPipe(index: pipeIdx); HapticsManager.shared.brassTap()
        if r42BowlSeq.count == 4 {
            if r42BowlSeq == [360, 300, 480, 320] {
                flags.insert("r42_bowls_ok"); overlay = nil; hintSpot = nil
                SoundManager.shared.playUnlockChime(); HapticsManager.shared.unlockSuccess()
                say("360 → 300 → 480 → 320 Hz resonated in pure harmonic harmony! The tuned-reed altar latch opens revealing the Iron Dorje Latch Key!", "360 → 300 → 480 → 320 Hz 纯律共振回荡藏经阁！簧片暗锁震开，露出「精铁金刚杵门栓钥匙」！", ok: true)
            } else {
                r42BowlSeq = []
                SoundManager.shared.playErrorThud(); HapticsManager.shared.lockedError()
                say("Dissonant overtones — reed latch reset! Multiply Fundamental F₀ = 240 Hz by Fifth (3:2), Major Third (5:4), Octave (2:1), and Fourth (4:3).", "泛音失谐，簧片暗锁重置！请将基频 F₀ = 240 Hz 依次乘以 3:2、5:4、2:1、4:3 算出四尊铜钵频率。")
            }
        }
    }

    // Room 43: Papyrus Cartouche Light-Table Rotation (0..3, +90° mod 360; requires r43_shard4_in; solves on [0, 0, 0, 0])
    func r43RotateShard(_ idx: Int) {
        guard idx >= 0 && idx < 4 else { return }
        guard !flags.contains("r43_backlit") else { return }
        guard flags.contains("r43_shard4_in") else {
            SoundManager.shared.playErrorThud(); HapticsManager.shared.lockedError()
            say("Fourth cartouche frame is empty! Coat Torn Papyrus Shard 4 with the Gum-Arabic Brush in your toolbox and lay it on the light-table first.", "第四片王名圈空缺着！请先在工具箱用「阿拉伯树胶修复毛刷」为碎片 4 涂胶，再放上透光玻璃台。")
            return
        }
        r43Shards[idx] = (r43Shards[idx] + 90) % 360
        SoundManager.shared.playBrassClick(); HapticsManager.shared.tumblerTick()
        if r43Shards == [0, 0, 0, 0] {
            flags.insert("r43_backlit"); overlay = nil; hintSpot = nil
            SoundManager.shared.playUnlockChime(); HapticsManager.shared.unlockSuccess()
            say("All four papyrus fibers & cartouche borders aligned! Backlight illuminates the hidden verso flood decree & Falcon-West dedication (wide view updated)!", "四片莎草纸纹理与王名圈完美无缝合拢！背光亮起（全景已同步），背面显露出洪水数据与「西方猎鹰」守护神题词！", ok: true)
            overlay = .note(
                titleEN: "Backlit Verso Flood Decree", titleZH: "背光显影尼罗河洪水敕令",
                subEN: "CHAMBER 43 · MIDDLE KINGDOM CARTOUCHE", subZH: "43 号密室 · 透光背面铭文",
                bodyEN: "Warm amber backlighting reveals translucent verso hieroglyphs:\n\n• Royal Plenty Flood:  16 Cubits, 3 Palms, 2 Fingers\n• Low-Water Datum:      9 Cubits, 5 Palms, 3 Fingers\n• Set Nilometer to exact Inundation Rise (Plenty − Datum)\n  (1 Cubit = 7 Palms, 1 Palm = 4 Fingers)\n\n• Guardian Dedication:\n  'SEALED IN THE WEST UNDER FALCON WINGS'",
                bodyZH: "琥珀色背光穿透莎草纸，显露出背面隐藏圣书体铭文：\n\n• 丰年泛滥水位：16 肘 3 掌 2 指\n• 枯水基准水位： 9 肘 5 掌 3 指\n• 将尼罗河水位尺拨至精确「涨水差值（丰年 − 枯水）」\n  （古制：1 肘 = 7 掌，1 掌 = 4 指）\n\n• 守护神题词：\n  「封印于西方猎鹰双翼之下」"
            )
        }
    }

    // Room 43: Nilometer Mixed-Radix Depth Bars (cubits 0..16, palms 0..6, fingers 0..3; solves on [6, 4, 3])
    func r43StepNilometer(index: Int, delta: Int) {
        let maxVals = [16, 6, 3]
        guard index >= 0 && index < 3 else { return }
        guard !flags.contains("r43_nilo_ok") else { return }
        r43Nilometer[index] = max(0, min(maxVals[index], r43Nilometer[index] + delta))
        SoundManager.shared.playTumblerTick(); HapticsManager.shared.tumblerTick()
        if r43Nilometer == [6, 4, 3] {
            flags.insert("r43_nilo_ok"); overlay = nil; hintSpot = nil
            SoundManager.shared.playGearMesh(); SoundManager.shared.playUnlockChime(); HapticsManager.shared.unlockSuccess()
            say("6 Cubits · 4 Palms · 3 Fingers (mixed-radix 16c3p2f − 9c5p3f) locked! Limestone column recess opens revealing the Carved Scarab Seal Stamp!", "6 肘 · 4 掌 · 3 指（七进与四进混合借位差值）精准锁定！石灰岩柱暗龛开启，露出「雕花圣甲虫印章」！", ok: true)
        }
    }

    // Room 44: Petra Sun-Slit Equinox & Solstice Altitude Rings (20..90; requires r44_rod_in; solves on [83, 60, 37])
    func r44StepSunRing(index: Int, delta: Int) {
        guard index >= 0 && index < 3 else { return }
        guard !flags.contains("r44_sundial_ok") else { return }
        guard flags.contains("r44_rod_in") else {
            SoundManager.shared.playErrorThud(); HapticsManager.shared.lockedError()
            say("The bronze altitude rings spin free without a gnomon pivot! Seat & lock the Bronze Sundial Gnomon Rod in the sandstone socket first.", "缺少中央立表针无法校准刻度环！请先收集并立好「青铜日晷立表针」。")
            return
        }
        r44SunRings[index] = max(20, min(90, r44SunRings[index] + delta))
        SoundManager.shared.playTumblerTick(); HapticsManager.shared.tumblerTick()
        if r44SunRings == [83, 60, 37] {
            flags.insert("r44_sundial_ok"); overlay = nil; hintSpot = nil
            SoundManager.shared.playUnlockChime(); HapticsManager.shared.unlockSuccess()
            say("Summer 83° · Equinox 60° · Winter 37° aligned with the Petra canyon sun-slit! Hidden spring niche opens revealing the Porous Terracotta Sluice Plug!", "夏至 83° · 二分 60° · 冬至 37° 与峡谷光缝精准贯通！岩壁泉龛开启，露出「素烧陶质水闸塞」！", ok: true)
        }
    }

    // Room 44: Nabataean 72-Liter Aqueduct Cistern Cascade (0..2; requires r44_plug_in; solves on [2, 2, 0] = 36/20/16 L)
    func r44CycleWeir(_ idx: Int) {
        guard idx >= 0 && idx < 3 else { return }
        guard !flags.contains("r44_cistern_ok") else { return }
        guard flags.contains("r44_plug_in") else {
            SoundManager.shared.playErrorThud(); HapticsManager.shared.lockedError()
            say("Spring water pours straight out of cracked Gate C! Waterproof the Terracotta Sluice Plug with Desert Beeswax and wedge it into Gate C first.", "泉水正从 C 闸裂口白白流光！请先用荒漠蜂蜡封堵陶塞并塞紧 C 闸溢流口。")
            return
        }
        r44Weirs[idx] = (r44Weirs[idx] + 1) % 3
        SoundManager.shared.playGearMesh(); HapticsManager.shared.tumblerTick()
        if r44Weirs == [2, 2, 0] {
            flags.insert("r44_cistern_ok"); overlay = nil; hintSpot = nil
            SoundManager.shared.playSteamHiss(); SoundManager.shared.playUnlockChime(); HapticsManager.shared.unlockSuccess()
            say("Weirs A=2:1, B=3:1, C=1:2 balanced 72 L into 36 L / 20 L / 16 L (wide view updated)! All three stone counterweights float flush unlocking the portal keystone!", "分水堰 A=2:1、B=3:1、C=1:2 将 72 升泉水精准分配为 36 / 20 / 16 升（全景已同步）！三枚石浮标齐平释放巨石密门拱心石！", ok: true)
        }
    }

    // Room 45: Alicatado 2x3 Shared-Boundary Tessellation Counter (0..24; solves on [6, 12, 17])
    func r45StepGridCount(index: Int, delta: Int) {
        guard index >= 0 && index < 3 else { return }
        guard !flags.contains("r45_grid_ok") else { return }
        r45GridCounts[index] = max(0, min(24, r45GridCounts[index] + delta))
        SoundManager.shared.playTumblerTick(); HapticsManager.shared.tumblerTick()
        if r45GridCounts == [6, 12, 17] {
            flags.insert("r45_grid_ok"); overlay = nil; hintSpot = nil
            SoundManager.shared.playGearMesh(); SoundManager.shared.playUnlockChime(); HapticsManager.shared.unlockSuccess()
            say("06 Stars · 12 Shared Vertices · 17 Shared Edges verified! The muqarnas stucco alcove swings open exposing the 4-word Arabic chronogram & Brass Channel Pin!", "06 星徽 · 12 共享角砖 · 17 共享边十字校验无误！钟乳石灰泥暗龛开启，露出四词阿拉伯铭文与「带孔黄铜水渠钩针」！", ok: true)
        }
    }

    // Room 45: Classical Arabic Abjad Fountain Sluice Collars (1..120; solves on [47, 68, 90, 93])
    func r45StepAbjad(index: Int, delta: Int) {
        guard index >= 0 && index < 4 else { return }
        guard !flags.contains("r45_abjad_ok") else { return }
        r45AbjadDials[index] = max(1, min(120, r45AbjadDials[index] + delta))
        SoundManager.shared.playTumblerTick(); HapticsManager.shared.tumblerTick()
        if r45AbjadDials == [47, 68, 90, 93] {
            flags.insert("r45_abjad_ok"); overlay = nil; hintSpot = nil
            SoundManager.shared.playSteamHiss(); SoundManager.shared.playUnlockChime(); HapticsManager.shared.unlockSuccess()
            say("47 · 68 · 90 · 93 unlocked the marble fountain sluices! Sunlit Sierra Nevada water rushes down the floor rill (wide view updated), floating a bronze key-capsule to the drain!", "47 · 68 · 90 · 93 解开大理石水闸！清泉奔涌流过引水渠（全景已同步），将一枚青铜钥匙胶囊冲至排水格栅下！", ok: true)
        }
    }

    // Room 46: Intihuatana Solstice Horizon Azimuth Vanes (30..150; requires r46_mirror_in; solves on [66, 90, 114])
    func r46StepAzimuth(index: Int, delta: Int) {
        guard index >= 0 && index < 3 else { return }
        guard !flags.contains("r46_az_ok") else { return }
        guard flags.contains("r46_mirror_in") else {
            SoundManager.shared.playErrorThud(); HapticsManager.shared.lockedError()
            say("The Intihuatana granite prism sits in shadow! Seat and angle the Hammered Inca Gold Sun-Mirror in the trapezoidal solstice window first.", "印蒂瓦塔纳拴日石棱镜还浸在阴影里！请先在梯形窗台安放并调准「锤纹印加黄金太阳镜」。")
            return
        }
        r46Azimuths[index] = max(30, min(150, r46Azimuths[index] + delta))
        SoundManager.shared.playTumblerTick(); HapticsManager.shared.tumblerTick()
        if r46Azimuths == [66, 90, 114] {
            flags.insert("r46_az_ok"); overlay = nil; hintSpot = nil
            SoundManager.shared.playUnlockChime(); HapticsManager.shared.unlockSuccess()
            say("066° (June) · 090° (Equinox) · 114° (December) split the dawn beam in triple gold (wide view updated)! Hidden puma granite niche opens revealing the Carved Puma Ring-Head!", "066°(六月) · 090°(二分) · 114°(十二月) 三道金光齐射洞室（全景已同步）！隐藏石龛弹开，露出「美洲狮雕花青铜销环」！", ok: true)
        }
    }

    // Room 47: Alaska Fault P/S-Wave Triangulation Map (1..10; locks when r47_dividers_in && (7, 6))
    func r47StepEpicenter(dx: Int, dy: Int) {
        guard !flags.contains("r47_map_open") else { return }
        r47GridX = max(1, min(10, r47GridX + dx))
        r47GridY = max(1, min(10, r47GridY + dy))
        SoundManager.shared.playTumblerTick(); HapticsManager.shared.tumblerTick()
        if r47GridX == 7 && r47GridY == 6 {
            if flags.contains("r47_dividers_in") {
                flags.insert("r47_map_open"); overlay = nil; hintSpot = nil
                SoundManager.shared.playGearMesh(); SoundManager.shared.playUnlockChime(); HapticsManager.shared.unlockSuccess()
                say("Epicenter (7, 6) triangulated (Alpha r=5, Bravo r=4, Charlie r=3)! Backlit wall fault map swings open (wide view updated) revealing the Seismic Post Exit Key!", "震中 (7, 6) 三圆精准交汇（Alpha 半径 5、Bravo 半径 4、Charlie 半径 3）！背光断层图弹开（全景已同步），露出「监听哨钢门钥匙」！", ok: true)
            } else {
                SoundManager.shared.playErrorThud(); HapticsManager.shared.lockedError()
                say("Grid point (7, 6) is the exact 3-station intersection, but bare fingers can't trip the pin relay! Calibrate Brass Dividers + Vernier Loupe and apply them to the map first.", "坐标 (7, 6) 正是三台站半径唯一交点，但需要校准分规针尖触发背板继电器！请先组装并架上「游标三角分规」。")
            }
        }
    }

    // Room 48: Steckerbrett Reciprocal Plugboard (picks up to 2 letters; requires r48_cable_ready; solves on Set(["Q", "V"]))
    func r48TogglePlugLetter(_ ch: String) {
        let letter = ch.uppercased()
        guard letter.count == 1 else { return }
        guard !flags.contains("r48_plug_ok") else { return }
        guard flags.contains("r48_cable_ready") else {
            SoundManager.shared.playErrorThud(); HapticsManager.shared.lockedError()
            say("No spare patch cable connected! Pick up the Braided Stecker Patch Cable from the keysheet desk and plug it into the board first.", "插线板上还没有多余跳线！请先从密表桌拾取并插上「编织插线板跳线」。")
            return
        }
        if ["A", "M", "E", "T"].contains(letter) {
            SoundManager.shared.playErrorThud(); HapticsManager.shared.lockedError()
            say("Socket \(letter) already carries a fixed daily Stecker pair (A↔M or E↔T)! The missing pair must use two disjoint unused letters.", "插孔 \(letter) 已被当日固定插线（A↔M 或 E↔T）占用！缺失的一对必须连接两个尚未使用的字母。")
            return
        }
        if let existing = r48PlugPair.firstIndex(of: letter) {
            r48PlugPair.remove(at: existing)
            SoundManager.shared.playBrassClick(); HapticsManager.shared.brassTap()
            return
        }
        if r48PlugPair.count >= 2 {
            r48PlugPair = [letter]
        } else {
            r48PlugPair.append(letter)
        }
        SoundManager.shared.playBrassClick(); HapticsManager.shared.heavyMechanism()
        if r48PlugPair.count == 2 {
            if Set(r48PlugPair) == Set(["Q", "V"]) {
                flags.insert("r48_plug_ok"); flags.insert("r48_rotor_live"); overlay = nil; hintSpot = nil
                SoundManager.shared.playUnlockChime(); HapticsManager.shared.unlockSuccess()
                say("Stecker pair Q ↔ V verified against crib WAVE → NQPK! Amber 3-rotor lampboard energizes (wide view updated) & front tray springs open with the Milled Brass Key Shaft!", "插线对 Q ↔ V 完美验证明文 WAVE → NQPK！三转子琥珀灯盘通电亮起（全景已同步），前暗槽弹出「精铣黄铜钥匙杆」！", ok: true)
            } else {
                let tried = r48PlugPair.joined(separator: "↔")
                r48PlugPair = []
                SoundManager.shared.playErrorThud(); HapticsManager.shared.lockedError()
                say("Plug pair \(tried) fails crib WAVE → NQPK — cable pulled! Trace Pos 2 (A→M→V vs cipher Q) and verify Pos 3 (V→Q→P).", "插线对 \(tried) 无法使 WAVE 加密为 NQPK，已拔出！请核对第 2 位（A→M→V 对比密文 Q）并用第 3 位验算。")
            }
        }
    }

    // Room 48: Four-Wheel Dark Bakelite Cipher Box (0..25 wrap; solves on [13, 14, 21, 0] = "NOVA")
    func r48StepBakelite(index: Int, delta: Int) {
        guard index >= 0 && index < 4 else { return }
        guard !flags.contains("r48_bakelite_open") else { return }
        r48BakeliteLetters[index] = ((r48BakeliteLetters[index] + delta) % 26 + 26) % 26
        SoundManager.shared.playTumblerTick(); HapticsManager.shared.tumblerTick()
        if r48BakeliteLetters == [13, 14, 21, 0] {
            flags.insert("r48_bakelite_open"); overlay = nil; hintSpot = nil
            SoundManager.shared.playUnlockChime(); HapticsManager.shared.unlockSuccess()
            say("N · O · V · A decrypted cleanly from O L H J! The four-wheel dark bakelite cipher box snaps open revealing the Bakelite Key Grip Bow!", "由密文 O L H J 精准译出 N · O · V · A！深棕电木密码盒啪嗒弹开，露出「电木钥匙握柄」！", ok: true)
        }
    }

    // MARK: - Wave 5 Context-Aware Progressive Hints
    var currentHintW5: HintResult? { nextHintW5() }

    func nextHintW5() -> HintResult? {
        switch currentRoom {
        case .room39:
            if !flags.contains("r39_basin_tiles_taken") || !flags.contains("r39_dipper_taken") {
                return HintResult(textEN: "Zoom into the left octagonal marble basin to collect BOTH Three Glazed Zellige Tiles and the Hot-Water Bronze Dipper.", textZH: "点左侧八角大理石水池放大，拾取「三枚釉面泽利吉马赛克砖」与「盛满热泉水的青铜水瓢」。", spotView: "room", spotX: 0.10, spotY: 0.68)
            }
            if !flags.contains("r39_kite_taken") {
                return HintResult(textEN: "Zoom into the center brass brazier and pick up the fourth Cobalt-Saffron Kite Tile resting beside its rim.", textZH: "点中央炭火蒸汽炉放大，拾取炉沿旁的第四枚「钴蓝藏红花风筝砖」。", spotView: "room", spotX: 0.49, spotY: 0.66)
            }
            if !flags.contains("r39_tiles_placed") {
                return HintResult(textEN: "Zoom into the Zellige wall and place BOTH Three Glazed Zellige Tiles and Cobalt-Saffron Kite Tile into the mortar tray.", textZH: "点泽利吉马赛克墙放大，依次把「三枚釉砖」和「钴蓝风筝砖」放到壁沿上。", spotView: "room", spotX: 0.29, spotY: 0.48)
            }
            if !flags.contains("r39_zellige_ok") {
                return HintResult(textEN: "Complete alternating 8-fold D8 symmetry: Odd sectors S1 & S3 = Turquoise Lozenge (1); Even sectors S4 & S6 = Cobalt-Saffron Kite (2) → [1, 1, 2, 2]!", textZH: "按八重 D8 奇偶交替对称补全：奇数瓣 S1、S3 选绿松石菱形(1)，偶数瓣 S4、S6 选钴蓝风筝(2) → [1, 1, 2, 2]！", spotView: "zellige", spotX: 0.50, spotY: 0.50)
            }
            if !flags.contains("r39_ewer_taken") {
                return HintResult(textEN: "Collect the Hammered Copper Ewer revealed inside the open Zellige niche.", textZH: "拾取泽利吉暗龛里露出的「锤纹紫铜细口水壶」。", spotView: "zellige", spotX: 0.50, spotY: 0.68)
            }
            if !flags.contains("r39_ewer_filled") {
                return HintResult(textEN: "Tap 🔍 on Hammered Copper Ewer in toolbox, pick Hot-Water Bronze Dipper, and decant boiling water into the ewer!", textZH: "点道具栏「锤纹紫铜细口水壶」的 🔍，再选中「盛满热泉水的青铜水瓢」往壶里注水！", spotView: nil, spotX: 0.5, spotY: 0.5)
            }
            if !flags.contains("r39_ewer_poised") && !flags.contains("r39_steamed") {
                return HintResult(textEN: "Zoom into the brass brazier, pick Steaming Thermal Copper Ewer, and poise it over the glowing basalt hearth stones.", textZH: "点炭火蒸汽炉放大，选中「盛满滚烫泉水的紫铜壶」悬停在炽热玄武岩石上。", spotView: "room", spotX: 0.49, spotY: 0.66)
            }
            if !flags.contains("r39_steamed") {
                return HintResult(textEN: "Tap the poised copper ewer again to pour boiling water over the coals and fog the opposite silvered mirror!", textZH: "再点一下紫铜壶倾倒沸泉水，让浓密蒸汽雾化对面银镜！", spotView: "brazier", spotX: 0.48, spotY: 0.46)
            }
            if !flags.contains("r39_door_dials_ok") {
                return HintResult(textEN: "Mirror shows 12 · 6 · 8 · 5 left-to-right; reverse mirror chirality for the physical cedar door dials: 5 · 8 · 6 · 12!", textZH: "雾镜从左到右映出 12 · 6 · 8 · 5；左右镜像反转后在雪松门拨准 5 · 8 · 6 · 12！", spotView: "room", spotX: 0.89, spotY: 0.52)
            }
            if !flags.contains("r39_pin_pulled") {
                return HintResult(textEN: "Zoom into the right carved cedar door and tap to pull the unlatched iron ring pin.", textZH: "点右侧雕花雪松木格栅门放大，点击拔出弹松的铁环暗销。", spotView: "room", spotX: 0.89, spotY: 0.52)
            }
            return HintResult(textEN: "Iron pin is clear! Tap the cedar mashrabiya door again to slide the lattice bar aside and step into the riad courtyard!", textZH: "铁销已拔出！再点一次推开雪松木格栅门逃离浴室！", spotView: "door", spotX: 0.50, spotY: 0.50)

        case .room40:
            if !flags.contains("r40_bit_taken") {
                return HintResult(textEN: "Zoom into the left spice shelves to read the Ottoman guild ledger & metrology plaque and collect the Threaded Brass Key Bit.", textZH: "点左侧香料架放大，阅读商帮账册与奥卡换算铭牌，并拾取「螺纹黄铜钥匙齿端」。", spotView: "room", spotX: 0.14, spotY: 0.54)
            }
            if !flags.contains("r40_spice_ok") {
                return HintResult(textEN: "Zoom into the four-cup spice censer and spoon urns in tile order Tart-Ruby → Floral-Crimson → Citrus-Green → Earthy-Gold: IV → II → III → I!", textZH: "点四盏香料焚炉放大，按酸红→蜜绯→柑绿→辛黄顺序依次舀入 Ⅳ → Ⅱ → Ⅲ → Ⅰ 号瓮！", spotView: "room", spotX: 0.38, spotY: 0.62)
            }
            if !flags.contains("r40_w145_taken") || !flags.contains("r40_bowl_taken") {
                return HintResult(textEN: "Collect BOTH the 145-Dirhem Brass Weight and Sealed 1.15-Oka Royal Spice Bowl from the opened censer drawer.", textZH: "从打开的焚炉底座抽屉里拾取「145迪拉姆黄铜砝码」与「封缄1.15奥卡御用香料碗」。", spotView: "burner", spotX: 0.50, spotY: 0.72)
            }
            if !flags.contains("r40_bowl_in") || !flags.contains("r40_w145_in") {
                return HintResult(textEN: "Zoom into the Ottoman brass scale and place BOTH the Sealed Royal Spice Bowl and 145-Dirhem Weight onto the balance.", textZH: "点奥斯曼黄铜天平放大，依次放上「御用香料碗」与「145迪拉姆黄铜砝码」。", spotView: "room", spotX: 0.62, spotY: 0.58)
            }
            if !flags.contains("r40_scale_ok") {
                return HintResult(textEN: "1.15 Oka × 400 = 460 Dirhems! Skip the 400 decoy and select unique subset 200 + 145 + 115 = 460 dirhems!", textZH: "1.15 奥卡 × 400 = 460 迪拉姆！避开 400 干扰砝码，选中唯一组合 200 + 145 + 115 = 460 迪拉姆！", spotView: "scale", spotX: 0.50, spotY: 0.50)
            }
            if !flags.contains("r40_barrel_taken") {
                return HintResult(textEN: "Collect the Hollow Ottoman Screw-Key Barrel revealed in the balanced scale plinth.", textZH: "拾取平衡天平底座弹出的「奥斯曼螺旋锁空心钥管」。", spotView: "scale", spotX: 0.50, spotY: 0.76)
            }
            if !flags.contains("r40_key_forged") {
                return HintResult(textEN: "Tap 🔍 on Hollow Screw-Key Barrel in toolbox, pick Threaded Brass Key Bit, and twist together the Ottoman Cylindrical Screw-Key!", textZH: "点道具栏「奥斯曼螺旋锁空心钥管」的 🔍，再选中「螺纹黄铜钥匙齿端」旋合成「奥斯曼圆柱螺旋锁钥匙」！", spotView: nil, spotX: 0.5, spotY: 0.5)
            }
            if !flags.contains("r40_door_key_in") {
                return HintResult(textEN: "Zoom into the right chained bazaar vault door, pick Ottoman Cylindrical Screw-Key, and thread it into the padlock.", textZH: "点右侧大巴扎铜链雪松密门放大，选中「奥斯曼圆柱螺旋锁钥匙」旋入圆柱锁孔。", spotView: "room", spotX: 0.86, spotY: 0.52)
            }
            return HintResult(textEN: "Tap the inserted Screw-Key to unscrew the padlock shackle and swing open the Grand Bazaar vault doors!", textZH: "再点一下螺旋钥匙拧开锁梁、卸下铜链推门逃脱！", spotView: "door", spotX: 0.48, spotY: 0.56)

        case .room41:
            if !flags.contains("r41_tube_taken") || !flags.contains("r41_powder_taken") {
                return HintResult(textEN: "Zoom into the left tool chest to study the Kyoto tokonoma scroll & hygrometer and collect BOTH Bamboo Tube and Fine Gold Kinpun.", textZH: "点左侧工具箱放大，研读床之间挂轴与温湿度计，并拾取「丝网竹制粉筒」与「极细金粉包」。", spotView: "room", spotX: 0.14, spotY: 0.56)
            }
            if !flags.contains("r41_tube_loaded") {
                return HintResult(textEN: "Tap 🔍 on Silk-Capped Bamboo Tube in toolbox, pick Fine Gold Kinpun, and load the Gold-Dusting Funzutsu!", textZH: "点道具栏「丝网竹制粉筒」的 🔍，再选中「极细金粉包」装填制成「装填金粉的莳绘粉筒」！", spotView: nil, spotX: 0.5, spotY: 0.5)
            }
            if !flags.contains("r41_stencil_ok") {
                return HintResult(textEN: "Zoom into the maki-e bench and rotate the three mulberry stencils to Kyoto cardinal points: Pine 180° (S), Waves 270° (W), Cranes 90° (E)!", textZH: "点金莳绘案台放大，将三层和纸型纸依次旋至正南松 180°、正西浪 270°、正东鹤 90°！", spotView: "room", spotX: 0.38, spotY: 0.62)
            }
            if !flags.contains("r41_makie_dusted") {
                return HintResult(textEN: "Pick Loaded Gold-Dusting Funzutsu from your toolbox and tap the aligned maki-e stencil rig to dust gold powder!", textZH: "选中工具箱里的「装填金粉的莳绘粉筒」，轻拍对准的型纸洒上金粉！", spotView: "makie", spotX: 0.50, spotY: 0.50)
            }
            if !flags.contains("r41_makie_done") {
                return HintResult(textEN: "Tap the dusted stencil bench again to lift the three mulberry sheets and reveal the curing target (74% RH · 24°C)!", textZH: "再点一下案台揭开三层和纸，读取金莳绘显影目标（74% RH · 24°C）！", spotView: "makie", spotX: 0.52, spotY: 0.54)
            }
            if !flags.contains("r41_muro_open") {
                return HintResult(textEN: "Zoom into the hinoki muro box: 16 + 2C = 24 → C = 4 Charcoal Sticks (−4% RH → 41% RH); 41 + 11W = 74 → W = 3 Water Trays!", textZH: "点桧木荫室放大：先算温度 16 + 2C = 24 得 4 根备长炭（湿度降至 41%），再算 41 + 11W = 74 得 3 盘湿桧木盘！", spotView: "room", spotX: 0.62, spotY: 0.56)
            }
            if !flags.contains("r41_peg_taken") {
                return HintResult(textEN: "Collect the Cured Black-and-Gold Fusuma Peg from the unlocked hinoki muro cabinet.", textZH: "拾取打开的桧木荫室里的「阴干黑金漆隔扇暗栓」。", spotView: "muro", spotX: 0.52, spotY: 0.70)
            }
            if !flags.contains("r41_door_peg_in") {
                return HintResult(textEN: "Zoom into the right crane-and-pine fusuma sliding door, pick Cured Fusuma Peg, and seat it into the recessed hikite well.", textZH: "点右侧松鹤彩绘隔扇门放大，选中「阴干黑金漆隔扇暗栓」嵌入引手凹槽。", spotView: "room", spotX: 0.86, spotY: 0.52)
            }
            return HintResult(textEN: "Tap the seated Lacquer Peg to lift the concealed shime-kugi pin and glide the fusuma open onto the Kyoto garden!", textZH: "再点一下黑金漆暗栓挑开暗扣，推开隔扇步入京都红枫庭园！", spotView: "door", spotX: 0.56, spotY: 0.58)

        case .room42:
            if !flags.contains("r42_scroll_taken") || !flags.contains("r42_head_taken") {
                return HintResult(textEN: "Zoom into the left butter-lamp altar to collect BOTH the Yak-Leather Harmonic Scroll and Suede-Wrapped Mallet Head.", textZH: "点左侧酥油供灯经案放大，拾取「牦牛皮泛音密卷」与「鹿皮包头颂钵锤头」。", spotView: "room", spotX: 0.14, spotY: 0.58)
            }
            if !flags.contains("r42_scroll_unrolled") {
                return HintResult(textEN: "Select Yak-Leather Harmonic Scroll in your toolbox and tap the butter-lamp altar to unroll the acoustic ratios (3:2, 5:4, 2:1, 4:3).", textZH: "选中工具箱里的「牦牛皮泛音密卷」，点击酥油供灯经案展开读取泛音比例（3:2、5:4、2:1、4:3）。", spotView: "altar", spotX: 0.42, spotY: 0.50)
            }
            if !flags.contains("r42_wheels_ok") {
                return HintResult(textEN: "Zoom into the five endless-chain prayer wheels (initial [0,1,0,0,1]): spin Wheels W1, W2, and W5 once each to open all five lotuses!", textZH: "点五联闭环转经筒放大（初始 [0,1,0,0,1]）：依次转动 W1、W2、W5 各一次即可让五朵莲花全开！", spotView: "room", spotX: 0.38, spotY: 0.54)
            }
            if !flags.contains("r42_shaft_taken") {
                return HintResult(textEN: "Pick up the Carved Peachwood Striker Shaft released beneath the aligned prayer wheels.", textZH: "拾取转经筒下方暗槽弹出的「雕花桃木颂钵敲棒柄」。", spotView: "wheels", spotX: 0.52, spotY: 0.74)
            }
            if !flags.contains("r42_mallet_built") {
                return HintResult(textEN: "Tap 🔍 on Carved Peachwood Striker Shaft in toolbox, pick Suede-Wrapped Mallet Head, and assemble the Singing-Bowl Mallet!", textZH: "点道具栏「雕花桃木颂钵敲棒柄」的 🔍，再选中「鹿皮包头颂钵锤头」装配成「组装颂钵敲击木槌」！", spotView: nil, spotX: 0.5, spotY: 0.5)
            }
            if !flags.contains("r42_mallet_poised") {
                return HintResult(textEN: "Zoom into the five bronze singing bowls, pick Assembled Singing-Bowl Mallet, and poise it at the rim.", textZH: "点五尊铜颂钵放大，选中「组装颂钵敲击木槌」悬停在钵沿。", spotView: "room", spotX: 0.62, spotY: 0.64)
            }
            if !flags.contains("r42_bowls_ok") {
                return HintResult(textEN: "Multiply Fundamental F₀ = 240 Hz by 3:2, 5:4, 2:1, 4:3 → strike bronze bowls in exact order 360 → 300 → 480 → 320 Hz!", textZH: "以基频 240 Hz 依次乘以 3:2、5:4、2:1、4:3 → 按 360 → 300 → 480 → 320 Hz 顺序敲击铜钵！", spotView: "bowls", spotX: 0.50, spotY: 0.50)
            }
            if !flags.contains("r42_dorje_taken") {
                return HintResult(textEN: "Collect the Iron Dorje Latch Key exposed inside the opened singing-bowl reed box.", textZH: "拾取铜钵簧片盒弹出的「精铁金刚杵门栓钥匙」。", spotView: "bowls", spotX: 0.50, spotY: 0.72)
            }
            if !flags.contains("r42_door_key_in") {
                return HintResult(textEN: "Zoom into the right crimson monastery double portal, pick Iron Dorje Latch Key, and seat it in the lotus escutcheon.", textZH: "点右侧朱漆寺院大门放大，选中「精铁金刚杵门栓钥匙」插入青铜莲花锁孔。", spotView: "room", spotX: 0.86, spotY: 0.52)
            }
            return HintResult(textEN: "Tap the inserted Dorje Key to turn horizontal and open the monastery doors onto the Himalayan peaks!", textZH: "再点一下金刚杵钥匙水平转动推开寺院大门！", spotView: "door", spotX: 0.50, spotY: 0.56)

        case .room43:
            if !flags.contains("r43_shard_taken") || !flags.contains("r43_brush_taken") {
                return HintResult(textEN: "Zoom into the left restoration desk to collect BOTH Torn Papyrus Shard 4 and the Gum-Arabic Archival Brush.", textZH: "点左侧古物修复台放大，拾取「残缺王名圈莎草纸碎片4」与「阿拉伯树胶修复毛刷」。", spotView: "room", spotX: 0.10, spotY: 0.68)
            }
            if !flags.contains("r43_shard_sized") {
                return HintResult(textEN: "Tap 🔍 on Torn Papyrus Shard 4 in toolbox, pick Gum-Arabic Archival Brush, and coat the fibers to craft Gum-Sized Shard 4!", textZH: "点道具栏「残缺王名圈莎草纸碎片4」的 🔍，再选中「阿拉伯树胶修复毛刷」涂胶！", spotView: nil, spotX: 0.5, spotY: 0.5)
            }
            if !flags.contains("r43_shard4_in") {
                return HintResult(textEN: "Zoom into the glass light-table, pick Gum-Sized Papyrus Shard 4, and place it into the fourth slot.", textZH: "点透光玻璃台放大，选中「涂胶待贴的莎草纸碎片4」放到第四格。", spotView: "room", spotX: 0.29, spotY: 0.62)
            }
            if !flags.contains("r43_backlit") {
                return HintResult(textEN: "Rotate all four papyrus fragments upright to [0°, 0°, 0°, 0°] so the horizontal recto fibers and cartouche border align cleanly!", textZH: "将透光台四片莎草纸全部旋正至 [0°, 0°, 0°, 0°]，对齐水平纤维与王名圈点亮背光！", spotView: "lighttable", spotX: 0.50, spotY: 0.50)
            }
            if !flags.contains("r43_nilo_ok") {
                return HintResult(textEN: "Mixed-radix Nile rise (1 Cubit=7 Palms, 1 Palm=4 Fingers): 16c 3p 2f − 9c 5p 3f = 6 Cubits · 4 Palms · 3 Fingers! Set Nilometer to 6 · 4 · 3!", textZH: "混合进制借位（1肘=7掌、1掌=4指）：16肘3掌2指 − 9肘5掌3指 = 6肘4掌3指！在水位尺拨至 6 · 4 · 3！", spotView: "room", spotX: 0.49, spotY: 0.50)
            }
            if !flags.contains("r43_scarab_taken") {
                return HintResult(textEN: "Collect the Carved Scarab Seal Stamp from the unsealed limestone Nilometer recess.", textZH: "拾取水位尺石灰岩暗龛露出的「雕花圣甲虫印章」。", spotView: "nilometer", spotX: 0.74, spotY: 0.72)
            }
            if !flags.contains("r43_scarab_in") && !flags.contains("r43_jar_open") {
                return HintResult(textEN: "Zoom into the four alabaster canopic jars: backlit decree says WEST under FALCON wings → press Carved Scarab Stamp onto the rightmost Falcon jar!", textZH: "点四尊雪花石膏神罐放大：背光敕令指明西方猎鹰双翼 → 选中「雕花圣甲虫印章」压向最右侧猎鹰神罐！", spotView: "room", spotX: 0.69, spotY: 0.58)
            }
            if !flags.contains("r43_jar_open") {
                return HintResult(textEN: "Tap the seated Scarab Seal Stamp again to twist 90° clockwise and lift the alabaster Falcon lid!", textZH: "再点一下圣甲虫印章顺时针旋 90° 启封猎鹰神罐！", spotView: "jars", spotX: 0.80, spotY: 0.44)
            }
            if !flags.contains("r43_key_taken") {
                return HintResult(textEN: "Grab the Brass Museum Vault Key revealed inside the opened Falcon canopic jar.", textZH: "拾取打开的猎鹰神罐里的「博物馆密室黄铜钥匙」。", spotView: "jars", spotX: 0.80, spotY: 0.68)
            }
            if !flags.contains("r43_door_key_in") {
                return HintResult(textEN: "Zoom into the right wrought-iron Cairo museum grille, pick Brass Museum Vault Key, and insert it.", textZH: "点右侧开罗博物馆锻铁拱门放大，选中「博物馆密室黄铜钥匙」插进锁孔。", spotView: "room", spotX: 0.89, spotY: 0.52)
            }
            return HintResult(textEN: "Tap the inserted Museum Vault Key to draw the iron bolt and enter the sunlit Cairo gallery!", textZH: "再点一下黄铜钥匙转动撤栓，走出开罗莎草纸密室！", spotView: "door", spotX: 0.46, spotY: 0.56)

        case .room44:
            if !flags.contains("r44_rod_taken") || !flags.contains("r44_wax_taken") {
                return HintResult(textEN: "Zoom into the left sandstone amphorae niche to read the Petra astronomical frieze and collect BOTH Bronze Gnomon Rod and Desert Beeswax.", textZH: "点左侧砂岩陶罐龛放大，阅读佩特拉天文浮雕并拾取「青铜日晷立表针」与「荒漠密封蜂蜡块」。", spotView: "room", spotX: 0.14, spotY: 0.56)
            }
            if !flags.contains("r44_rod_seated") && !flags.contains("r44_rod_in") {
                return HintResult(textEN: "Zoom into the Petra equinox sundial, pick Bronze Sundial Gnomon Rod, and insert it into the socket.", textZH: "点佩特拉光缝日晷坛放大，选中「青铜日晷立表针」插入底座。", spotView: "room", spotX: 0.38, spotY: 0.58)
            }
            if !flags.contains("r44_rod_in") {
                return HintResult(textEN: "Tap the inserted Gnomon Rod again to lock it dead vertical in the rose-gold sunbeam!", textZH: "再点一下日晷表针将其旋紧立正！", spotView: "sundial", spotX: 0.50, spotY: 0.50)
            }
            if !flags.contains("r44_sundial_ok") {
                return HintResult(textEN: "Petra φ=30°N, ε=23°: Equinox = 90°−30° = 60°, Summer = 60°+23° = 83°, Winter = 60°−23° = 37° → dial 83° · 60° · 37°!", textZH: "佩特拉纬度 30°N、倾角 23°：二分 90°−30°=60°、夏至 60°+23°=83°、冬至 60°−23°=37° → 拨准 83° · 60° · 37°！", spotView: "sundial", spotX: 0.40, spotY: 0.50)
            }
            if !flags.contains("r44_plug_taken") {
                return HintResult(textEN: "Collect the Porous Terracotta Sluice Plug revealed in the unsealed sundial spring niche.", textZH: "拾取日晷下方泉龛露出的「素烧陶质水闸塞」。", spotView: "sundial", spotX: 0.74, spotY: 0.72)
            }
            if !flags.contains("r44_plug_waxed") {
                return HintResult(textEN: "Tap 🔍 on Porous Terracotta Sluice Plug in toolbox, pick Desert Beeswax, and coat it to craft the Wax-Sealed Terracotta Plug!", textZH: "点道具栏「素烧陶质水闸塞」的 🔍，再选中「荒漠密封蜂蜡块」涂蜡制成「涂蜡防水陶质水闸塞」！", spotView: nil, spotX: 0.5, spotY: 0.5)
            }
            if !flags.contains("r44_plug_seated") && !flags.contains("r44_plug_in") {
                return HintResult(textEN: "Zoom into the sandstone aqueduct cistern cascade, pick Wax-Sealed Terracotta Plug, and seat it in cracked Gate C.", textZH: "点纳巴泰岩壁引水渠放大，选中「涂蜡防水陶质水闸塞」塞入 C 闸裂口。", spotView: "room", spotX: 0.62, spotY: 0.56)
            }
            if !flags.contains("r44_plug_in") {
                return HintResult(textEN: "Tap the seated Wax-Sealed Plug again to wedge it watertight into Gate C!", textZH: "再点一下涂蜡陶塞将其彻底楔紧封严！", spotView: "cistern", spotX: 0.72, spotY: 0.62)
            }
            if !flags.contains("r44_cistern_ok") {
                return HintResult(textEN: "72 L split to 36/20/16 L: set Weir A = 2:1 (48/24), Weir B = 3:1 (36/12), Weir C = 1:2 (8/16) → indices [2, 2, 0]!", textZH: "72 升分配至 36/20/16 升：调分水堰 A = 2:1(48/24)、B = 3:1(36/12)、C = 1:2(8/16)！", spotView: "cistern", spotX: 0.50, spotY: 0.50)
            }
            if !flags.contains("r44_portal_unpinned") {
                return HintResult(textEN: "Cistern floats aligned! Zoom into the right sandstone portal and press the hydraulic counterweight keystone inward.", textZH: "三池浮标齐平！点右侧玫瑰砂岩巨石门放大，压入水力配重拱心石。", spotView: "room", spotX: 0.86, spotY: 0.52)
            }
            return HintResult(textEN: "Keystone pressed! Tap the monolithic sandstone portal again to heave the stone slide-bolt open onto Petra's Siq canyon!", textZH: "拱心石已压入！再点一次推开巨石横栓踏入佩特拉峡谷！", spotView: "door", spotX: 0.50, spotY: 0.50)

        case .room45:
            if !flags.contains("r45_cord_taken") {
                return HintResult(textEN: "Zoom into the left calligraphy lectern to study the classical Abjad table (1–50) and collect the Braided Silk Bookmark Cord.", textZH: "点左侧雪松书法经架放大，查看古典阿布贾德数值表（1–50）并拾取「编织真丝书签绳」。", spotView: "room", spotX: 0.14, spotY: 0.60)
            }
            if !flags.contains("r45_grid_ok") {
                return HintResult(textEN: "Zoom into the 2×3 alicatado dado: distinct shared-boundary counts are 2×3 = 6 Stars, (2+1)×(3+1) = 12 Vertices, 2×4 + 3×3 = 17 Edges → dial 06 · 12 · 17!", textZH: "点 2×3 拼花瓷砖壁裙放大：共享边界去重统计得星徽 6、角砖 (2+1)×(3+1)=12、边十字 8+9=17 → 拨准 06 · 12 · 17！", spotView: "room", spotX: 0.38, spotY: 0.52)
            }
            if !flags.contains("r45_pin_taken") {
                return HintResult(textEN: "Inspect the uncovered 4-word Arabic chronogram in the open stucco alcove and pick up the Eyeleted Brass Channel Pin.", textZH: "查看灰泥暗龛露出的四词阿拉伯铭文，并拾取「带孔黄铜水渠钩针」。", spotView: "dado", spotX: 0.72, spotY: 0.70)
            }
            if !flags.contains("r45_grapple_built") {
                return HintResult(textEN: "Tap 🔍 on Eyeleted Brass Channel Pin in toolbox, pick Braided Silk Cord, and knot the Weighted Silk Channel Hook!", textZH: "点道具栏「带孔黄铜水渠钩针」的 🔍，再选中「编织真丝书签绳」系成「配重丝绳水渠钓钩」！", spotView: nil, spotX: 0.5, spotY: 0.5)
            }
            if !flags.contains("r45_abjad_ok") {
                return HintResult(textEN: "Sum Abjad letters on the marble fountain collars: مجد(40+3+4)=47, حكم(8+20+40)=68, ملك(40+30+20)=90, نجم(50+3+40)=93 → dial 47 · 68 · 90 · 93!", textZH: "按阿布贾德表逐词求和：مجد=47、حكم=68、ملك=90、نجم=93 → 在大理石喷泉拨准 47 · 68 · 90 · 93！", spotView: "room", spotX: 0.62, spotY: 0.62)
            }
            if !flags.contains("r45_grapple_in") && !flags.contains("r45_capsule_opened") {
                return HintResult(textEN: "Water floated a bronze capsule to the drain! Pick Weighted Silk Channel Hook and lower it through the marble grate.", textZH: "清泉已将青铜胶囊冲至排水格栅！选中「配重丝绳水渠钓钩」探入格栅钓起胶囊。", spotView: "fountain", spotX: 0.50, spotY: 0.58)
            }
            if !flags.contains("r45_capsule_opened") {
                return HintResult(textEN: "Tap the lowered Silk Channel Hook again to haul up and unscrew the waterproof bronze key-capsule!", textZH: "再点一下水渠钓钩把青铜胶囊拉上来并拧开！", spotView: "fountain", spotX: 0.50, spotY: 0.58)
            }
            if !flags.contains("r45_key_taken") {
                return HintResult(textEN: "Collect the Gilded Nasrid Palace Key from the opened bronze capsule.", textZH: "拾取打开的青铜胶囊里的「鎏金纳斯里德宫殿钥匙」。", spotView: "fountain", spotX: 0.50, spotY: 0.70)
            }
            if !flags.contains("r45_door_key_in") {
                return HintResult(textEN: "Zoom into the right bone-inlaid Alhambra garden portal, pick Gilded Nasrid Palace Key, and insert it.", textZH: "点右侧骨嵌阿尔罕布拉花园门放大，选中「鎏金纳斯里德宫殿钥匙」插进锁孔。", spotView: "room", spotX: 0.86, spotY: 0.52)
            }
            return HintResult(textEN: "Tap the inserted Nasrid Key to withdraw the bolt and step into the sunlit Granada cypress gardens!", textZH: "再点一下宫殿钥匙转动打开格拉纳达花园门！", spotView: "door", spotX: 0.46, spotY: 0.56)

        case .room46:
            if !flags.contains("r46_chest_open") {
                return HintResult(textEN: "Zoom into the Quipu shelf: Gold=066, White=090, Crimson=114 (sum 270); Top Summary = 451 → Torn Indigo = 451 − 270 = 181! Dial 181 on the basalt altar chest!", textZH: "点左侧奇普结绳放大：金=066、白=090、绯=114（和 270），顶部汇总绳=451 → 断裂靛蓝绳 = 451 − 270 = 181！在玄武岩祭坛箱输入 181！", spotView: "room", spotX: 0.29, spotY: 0.66)
            }
            if !flags.contains("r46_shank_taken") || !flags.contains("r46_mirror_taken") {
                return HintResult(textEN: "Collect BOTH the Cast-Bronze Lock Pin Shank and Hammered Inca Gold Sun-Mirror from the opened altar chest.", textZH: "从打开的玄武岩祭坛箱里拾取「铸铜石门销柱」与「锤纹印加黄金太阳镜」。", spotView: "chest", spotX: 0.50, spotY: 0.70)
            }
            if !flags.contains("r46_mirror_placed") && !flags.contains("r46_mirror_in") {
                return HintResult(textEN: "Zoom into the center trapezoidal solstice window, pick Hammered Inca Gold Sun-Mirror, and seat it in the bronze sill cradle.", textZH: "点中央梯形至日观测窗放大，选中「锤纹印加黄金太阳镜」安放在青铜窗台托座上。", spotView: "room", spotX: 0.49, spotY: 0.42)
            }
            if !flags.contains("r46_mirror_in") {
                return HintResult(textEN: "Tap the seated Gold Sun-Mirror again to angle the Andean dawn shaft directly onto the Intihuatana prism!", textZH: "再点一下黄金太阳镜调准仰角，将晨光折射到中央拴日石上！", spotView: "window", spotX: 0.50, spotY: 0.62)
            }
            if !flags.contains("r46_az_ok") {
                return HintResult(textEN: "Zoom into the Intihuatana monolith and set its June / Equinox / December bronze azimuth vanes to the three intact Quipu cords: 066° · 090° · 114°!", textZH: "点拴日石方位碑放大，将六月、二分、十二月三组青铜方位标拨至三根完好奇普绳读数：066° · 090° · 114°！", spotView: "room", spotX: 0.69, spotY: 0.60)
            }
            if !flags.contains("r46_puma_taken") {
                return HintResult(textEN: "Collect the Carved Puma Bronze Ring-Head revealed inside the sunlit granite wall niche.", textZH: "拾取石壁暗龛露出的「美洲狮雕花青铜销环」。", spotView: "intihuatana", spotX: 0.74, spotY: 0.70)
            }
            if !flags.contains("r46_pin_forged") {
                return HintResult(textEN: "Tap 🔍 on Cast-Bronze Lock Pin Shank in toolbox, pick Carved Puma Ring-Head, and assemble the Inca Bronze Lock Pin!", textZH: "点道具栏「铸铜石门销柱」的 🔍，再选中「美洲狮雕花青铜销环」拼合成「组装印加青铜门栓销」！", spotView: nil, spotX: 0.5, spotY: 0.5)
            }
            if !flags.contains("r46_door_pin_in") {
                return HintResult(textEN: "Zoom into the right polygonal granite stone gate, pick Assembled Inca Bronze Lock Pin, and insert it into the mortise eye.", textZH: "点右侧多边形花岗岩石门放大，选中「组装印加青铜门栓销」插入石门销孔。", spotView: "room", spotX: 0.89, spotY: 0.52)
            }
            return HintResult(textEN: "Tap the inserted Inca Bronze Pin to slide it downward, trip the counter-stone, and open the Andean sunrise gate!", textZH: "再点一下青铜门栓销下压拨动配重石，推开印加天文台石门！", spotView: "door", spotX: 0.48, spotY: 0.56)

        case .room47:
            if !flags.contains("r47_loupe_taken") {
                return HintResult(textEN: "Zoom into the left USGS seismic console to read the calibration & velocity manual and collect the Vernier Scale Loupe.", textZH: "点左侧地震监听控制台放大，阅读校准与波速手册并拾取「游标刻度放大镜」。", spotView: "room", spotX: 0.10, spotY: 0.66)
            }
            if !flags.contains("r47_loupe_poised") && !flags.contains("r47_drum_read") {
                return HintResult(textEN: "Zoom into the smoked-paper seismograph drum, pick Vernier Scale Loupe, and seat it onto the glass hood rail.", textZH: "点熏黑滚筒地震仪放大，选中「游标刻度放大镜」卡在玻璃罩滑轨上。", spotView: "room", spotX: 0.29, spotY: 0.62)
            }
            if !flags.contains("r47_drum_read") {
                return HintResult(textEN: "Tap the seated Vernier Scale Loupe again to slide the hairline and inspect the calibrated frequency crests & P/S timestamps!", textZH: "再点一下游标放大镜滑动细丝，读取各频段波峰与三台纵横波时刻！", spotView: "drum", spotX: 0.50, spotY: 0.54)
            }
            if !flags.contains("r47_cabinet_open") {
                return HintResult(textEN: "Subtract +2 mm drift & ignore 0.2 Hz noise (ordered 1/2/4/8 Hz): 6−2=4, 5−2=3, 9−2=7, 11−2=9 → dial 4379 on the steel chart cabinet!", textZH: "扣除 +2 mm 零点漂移并忽略 0.2 Hz 噪声（按 1/2/4/8 Hz 排序）：6−2=4、5−2=3、9−2=7、11−2=9 → 图纸柜输入 4379！", spotView: "room", spotX: 0.49, spotY: 0.54)
            }
            if !flags.contains("r47_dividers_taken") {
                return HintResult(textEN: "Collect the Brass Drafting Dividers from inside the opened steel chart cabinet.", textZH: "从打开的钢制图纸柜里拾取「黄铜绘图分规」。", spotView: "cabinet", spotX: 0.52, spotY: 0.68)
            }
            if !flags.contains("r47_dividers_cal") {
                return HintResult(textEN: "Tap 🔍 on Brass Drafting Dividers in toolbox, pick Vernier Scale Loupe, and clamp together the Vernier Triangulation Dividers!", textZH: "点道具栏「黄铜绘图分规」的 🔍，再选中「游标刻度放大镜」校准组装成「游标三角分规」！", spotView: nil, spotX: 0.5, spotY: 0.5)
            }
            if !flags.contains("r47_dividers_in") {
                return HintResult(textEN: "Zoom into the backlit Alaska fault map, pick Vernier Triangulation Dividers, and apply them to the grid.", textZH: "点背光断层三角定位图放大，选中「游标三角分规」架上网格图。", spotView: "room", spotX: 0.69, spotY: 0.48)
            }
            if !flags.contains("r47_map_open") {
                return HintResult(textEN: "Radius r = Δt/2: Alpha(3,3) r=5, Bravo(7,10) r=4, Charlie(10,6) r=3 → unique intersection at (7, 6)! Move dividers to X=7, Y=6!", textZH: "半径 r = Δt/2：Alpha(3,3) r=5、Bravo(7,10) r=4、Charlie(10,6) r=3 → 唯一交点 (7, 6)！将分规定位至 X=7、Y=6！", spotView: "map", spotX: 0.50, spotY: 0.50)
            }
            if !flags.contains("r47_key_taken") {
                return HintResult(textEN: "Collect the Seismic Post Exit Key hanging inside the emergency relay recess behind the open fault map.", textZH: "拾取弹开的断层图后方挂钩上的「监听哨钢门钥匙」。", spotView: "map", spotX: 0.74, spotY: 0.66)
            }
            if !flags.contains("r47_door_key_in") {
                return HintResult(textEN: "Zoom into the right steel bulkhead door, pick Seismic Post Exit Key, and insert it into the deadbolt.", textZH: "点右侧地下地震哨防爆钢门放大，选中「监听哨钢门钥匙」插进死栓锁孔。", spotView: "room", spotX: 0.89, spotY: 0.52)
            }
            return HintResult(textEN: "Tap the inserted Bunker Exit Key to throw the steel deadbolt and step out into the 1964 Alaska snowfield!", textZH: "再点一下钢门钥匙撤栓打开地下监听哨出口门！", spotView: "door", spotX: 0.44, spotY: 0.56)

        case .room48:
            if !flags.contains("r48_cable_taken") {
                return HintResult(textEN: "Zoom into the left cryptanalysis desk to study the 1943 Daily Keysheet & tape NQPK-OLHJ (crib WAVE) and collect the Braided Stecker Patch Cable.", textZH: "点左侧密表桌放大，研读 1943 每日密表与截获纸带 NQPK-OLHJ（线索 WAVE），并拾取「编织插线板跳线」。", spotView: "room", spotX: 0.10, spotY: 0.66)
            }
            if !flags.contains("r48_cable_ready") {
                return HintResult(textEN: "Zoom into the Steckerbrett plugboard, pick Braided Stecker Patch Cable, and connect it to the front board.", textZH: "点插线板面板放大，选中「编织插线板跳线」接上插线板。", spotView: "room", spotX: 0.29, spotY: 0.58)
            }
            if !flags.contains("r48_plug_ok") {
                return HintResult(textEN: "Crib Pos 2 (K=9, 25−2K=7): A→plug M(12)→(7−12) mod 26 = 21 = V, yet cipher is Q → patch Q ↔ V (verified by Pos 3 V→Q→P)!", textZH: "明文第 2 位（K=9，25−2K=7）：A→M(12)→(7−12) mod 26 = 21 = V，而密文为 Q → 连接 Q ↔ V（第 3 位 V→Q→P 完美验证）！", spotView: "plugboard", spotX: 0.50, spotY: 0.50)
            }
            if !flags.contains("r48_shaft_taken") {
                return HintResult(textEN: "Collect the Milled Brass Key Shaft sprung from the energized plugboard front tray.", textZH: "拾取通电插线板前暗槽弹出的「精铣黄铜钥匙杆」。", spotView: "plugboard", spotX: 0.74, spotY: 0.72)
            }
            if !flags.contains("r48_bakelite_open") {
                return HintResult(textEN: "Decrypt Pos 5–8 (O L H J at K=12..15 with A↔M, E↔T, Q↔V): O→N, L→O, H→Q→V, J→M→A → dial N · O · V · A on the bakelite cipher box!", textZH: "以完整插线（A↔M、E↔T、Q↔V）破译第 5–8 位 O L H J（K=12..15）：O→N、L→O、H→Q→V、J→M→A → 电木盒拨准 N · O · V · A！", spotView: "room", spotX: 0.69, spotY: 0.64)
            }
            if !flags.contains("r48_bow_taken") {
                return HintResult(textEN: "Collect the Bakelite Key Grip Bow revealed inside the unlocked dark bakelite cipher box.", textZH: "拾取打开的深棕电木密码盒里的「电木钥匙握柄」。", spotView: "bakelite", spotX: 0.50, spotY: 0.68)
            }
            if !flags.contains("r48_key_forged") {
                return HintResult(textEN: "Tap 🔍 on Milled Brass Key Shaft in toolbox, pick Bakelite Key Grip Bow, and screw together the Hut Six Master Key!", textZH: "点道具栏「精铣黄铜钥匙杆」的 🔍，再选中「电木钥匙握柄」旋合成「六号木屋总钥匙」！", spotView: nil, spotX: 0.5, spotY: 0.5)
            }
            if !flags.contains("r48_door_key_in") {
                return HintResult(textEN: "Zoom into the right blackout timber exit door, pick Hut Six Master Key, and insert it into the mortise lock.", textZH: "点右侧灯火管制六号木屋木门放大，选中「六号木屋总钥匙」插进锁孔。", spotView: "room", spotX: 0.89, spotY: 0.52)
            }
            return HintResult(textEN: "Tap the inserted Hut Six Master Key to retract the mortise bolt and exit Bletchley Park Hut Six!", textZH: "再点一下六号木屋总钥匙转动撤栓，走出密码破译六号木屋！", spotView: "door", spotX: 0.44, spotY: 0.56)

        default:
            return nil
        }
    }
}
