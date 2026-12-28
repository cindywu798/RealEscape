import SwiftUI

enum AppLang: String {
    case en
    case zh
}

enum RoomID: Int, CaseIterable, Identifiable {
    case room1 = 1
    case room2 = 2
    case room3 = 3
    case room4 = 4
    case room5 = 5
    case room6 = 6
    case room7 = 7
    case room8 = 8
    case room9 = 9
    case room10 = 10
    case room11 = 11
    case room12 = 12
    case room13 = 13
    case room14 = 14
    case room15 = 15
    case room16 = 16
    case room17 = 17
    case room18 = 18
    case room19 = 19
    case room20 = 20
    case room21 = 21
    case room22 = 22
    case room23 = 23
    case room24 = 24
    case room25 = 25
    case room26 = 26
    case room27 = 27
    case room28 = 28
    case room29 = 29
    case room30 = 30
    case room31 = 31
    case room32 = 32
    case room33 = 33
    case room34 = 34
    case room35 = 35
    case room36 = 36
    case room37 = 37
    case room38 = 38
    case room39 = 39
    case room40 = 40
    case room41 = 41
    case room42 = 42
    case room43 = 43
    case room44 = 44
    case room45 = 45
    case room46 = 46
    case room47 = 47
    case room48 = 48
    case room49 = 49
    case room50 = 50
    case room51 = 51
    case room52 = 52
    case room53 = 53
    case room54 = 54
    case room55 = 55
    case room56 = 56
    case room57 = 57
    case room58 = 58
    case room59 = 59
    case room60 = 60
    case room61 = 61
    case room62 = 62
    case room63 = 63
    case room64 = 64
    case room65 = 65
    case room66 = 66
    case room67 = 67
    case room68 = 68

    var id: Int { rawValue }

    var badgeEN: String { String(format: "ROOM %02d", rawValue) }
    var badgeZH: String { String(format: "第 %02d 室", rawValue) }

    var stars: String {
        switch self {
        case .room1: return "★☆☆☆☆"
        case .room2: return "★★☆☆☆"
        case .room3: return "★★★☆☆"
        case .room4: return "★★★☆☆"
        case .room5, .room6, .room7: return "★★★★☆"
        default: return "★★★★★"
        }
    }

    var diffEN: String {
        switch self {
        case .room1: return "Lv.1 Easy"
        case .room2: return "Lv.2 Medium"
        case .room3: return "Lv.3 Hard"
        case .room4: return "Lv.4 Master"
        case .room5: return "Lv.5 Hard"
        case .room6: return "Lv.6 Hard+"
        case .room7: return "Lv.7 Very Hard"
        case .room8: return "Lv.8 Expert"
        case .room9: return "Lv.9 Expert+"
        case .room10: return "Lv.10 Grandmaster"
        case .room11: return "Lv.11 Hard+"
        case .room12: return "Lv.12 Hard+"
        case .room13: return "Lv.13 Hard+"
        case .room14: return "Lv.14 Very Hard"
        case .room15: return "Lv.15 Very Hard"
        case .room16: return "Lv.16 Very Hard"
        case .room17: return "Lv.17 Very Hard"
        case .room18: return "Lv.18 Expert"
        case .room19: return "Lv.19 Expert"
        case .room20: return "Lv.20 Expert+"
        case .room21: return "Lv.21 Expert+"
        case .room22: return "Lv.22 Expert+"
        case .room23: return "Lv.23 Master"
        case .room24: return "Lv.24 Master"
        case .room25: return "Lv.25 Master"
        case .room26: return "Lv.26 Master+"
        case .room27: return "Lv.27 Master+"
        case .room28: return "Lv.28 Grandmaster"
        case .room29: return "Lv.29 Very Hard"
        case .room30: return "Lv.30 Very Hard"
        case .room31: return "Lv.31 Very Hard"
        case .room32: return "Lv.32 Very Hard"
        case .room33: return "Lv.33 Very Hard"
        case .room34: return "Lv.34 Very Hard"
        case .room35: return "Lv.35 Very Hard"
        case .room36: return "Lv.36 Very Hard"
        case .room37: return "Lv.37 Very Hard"
        case .room38: return "Lv.38 Expert"
        case .room39: return "Lv.39 Expert"
        case .room40: return "Lv.40 Expert"
        case .room41: return "Lv.41 Expert"
        case .room42: return "Lv.42 Expert"
        case .room43: return "Lv.43 Expert"
        case .room44: return "Lv.44 Expert"
        case .room45: return "Lv.45 Expert"
        case .room46: return "Lv.46 Expert+"
        case .room47: return "Lv.47 Expert+"
        case .room48: return "Lv.48 Master"
        case .room49: return "Lv.49 Expert"
        case .room50: return "Lv.50 Expert"
        case .room51: return "Lv.51 Expert"
        case .room52: return "Lv.52 Expert"
        case .room53: return "Lv.53 Expert"
        case .room54: return "Lv.54 Expert+"
        case .room55: return "Lv.55 Expert+"
        case .room56: return "Lv.56 Expert+"
        case .room57: return "Lv.57 Master"
        case .room58: return "Lv.58 Master"
        case .room59: return "Lv.59 Master"
        case .room60: return "Lv.60 Master"
        case .room61: return "Lv.61 Master"
        case .room62: return "Lv.62 Master"
        case .room63: return "Lv.63 Master"
        case .room64: return "Lv.64 Master"
        case .room65: return "Lv.65 Master+"
        case .room66: return "Lv.66 Master+"
        case .room67: return "Lv.67 Master+"
        case .room68: return "Lv.68 Master+"
        }
    }

    var diffZH: String {
        switch self {
        case .room1: return "Lv.1 入门"
        case .room2: return "Lv.2 进阶"
        case .room3: return "Lv.3 困难"
        case .room4: return "Lv.4 大师"
        case .room5: return "Lv.5 硬核"
        case .room6: return "Lv.6 烧脑"
        case .room7: return "Lv.7 高难"
        case .room8: return "Lv.8 专家"
        case .room9: return "Lv.9 专家+"
        case .room10: return "Lv.10 宗师"
        case .room11: return "Lv.11 烧脑"
        case .room12: return "Lv.12 烧脑"
        case .room13: return "Lv.13 烧脑"
        case .room14: return "Lv.14 高难"
        case .room15: return "Lv.15 高难"
        case .room16: return "Lv.16 高难"
        case .room17: return "Lv.17 高难"
        case .room18: return "Lv.18 专家"
        case .room19: return "Lv.19 专家"
        case .room20: return "Lv.20 专家+"
        case .room21: return "Lv.21 专家+"
        case .room22: return "Lv.22 专家+"
        case .room23: return "Lv.23 大师"
        case .room24: return "Lv.24 大师"
        case .room25: return "Lv.25 大师"
        case .room26: return "Lv.26 大师+"
        case .room27: return "Lv.27 大师+"
        case .room28: return "Lv.28 宗师"
        case .room29: return "Lv.29 高难"
        case .room30: return "Lv.30 高难"
        case .room31: return "Lv.31 高难"
        case .room32: return "Lv.32 高难"
        case .room33: return "Lv.33 高难"
        case .room34: return "Lv.34 高难"
        case .room35: return "Lv.35 高难"
        case .room36: return "Lv.36 高难"
        case .room37: return "Lv.37 高难"
        case .room38: return "Lv.38 专家"
        case .room39: return "Lv.39 专家"
        case .room40: return "Lv.40 专家"
        case .room41: return "Lv.41 专家"
        case .room42: return "Lv.42 专家"
        case .room43: return "Lv.43 专家"
        case .room44: return "Lv.44 专家"
        case .room45: return "Lv.45 专家"
        case .room46: return "Lv.46 专家+"
        case .room47: return "Lv.47 专家+"
        case .room48: return "Lv.48 大师"
        case .room49: return "Lv.49 专家"
        case .room50: return "Lv.50 专家"
        case .room51: return "Lv.51 专家"
        case .room52: return "Lv.52 专家"
        case .room53: return "Lv.53 专家"
        case .room54: return "Lv.54 专家+"
        case .room55: return "Lv.55 专家+"
        case .room56: return "Lv.56 专家+"
        case .room57: return "Lv.57 大师"
        case .room58: return "Lv.58 大师"
        case .room59: return "Lv.59 大师"
        case .room60: return "Lv.60 大师"
        case .room61: return "Lv.61 大师"
        case .room62: return "Lv.62 大师"
        case .room63: return "Lv.63 大师"
        case .room64: return "Lv.64 大师"
        case .room65: return "Lv.65 大师+"
        case .room66: return "Lv.66 大师+"
        case .room67: return "Lv.67 大师+"
        case .room68: return "Lv.68 大师+"
        }
    }

    var titleEN: String {
        switch self {
        case .room1: return "The Sunlit Suite"
        case .room2: return "The Architect's Study"
        case .room3: return "The Apothecary Atelier"
        case .room4: return "The Midnight Observatory"
        case .room5: return "The Tuscan Wine Cellar"
        case .room6: return "The Orient Express Dining Car"
        case .room7: return "The Horologist's Workshop"
        case .room8: return "The Parisian Painter's Loft"
        case .room9: return "The Victorian Conservatory"
        case .room10: return "The Grand Bank Vault"
        case .room11: return "Kyoto Zen Tea Room"
        case .room12: return "Venice Opera Dressing Room"
        case .room13: return "1950s Cinema Projection Booth"
        case .room14: return "Alpine Cable-Car Control Room"
        case .room15: return "Victorian Letterpress Printshop"
        case .room16: return "Sahara Cartographer's Tent"
        case .room17: return "Deep-Sea Bathysphere Pod"
        case .room18: return "Gothic Cathedral Bell Tower"
        case .room19: return "Analog Photo Darkroom"
        case .room20: return "Orbital Airlock Chamber"
        case .room21: return "Florentine Violin Workshop"
        case .room22: return "Royal Poison Archive"
        case .room23: return "Vienna Grand Piano Salon"
        case .room24: return "Baroque Marble Studio"
        case .room25: return "Imperial Fabergé Studio"
        case .room26: return "Murano Glassblowing Studio"
        case .room27: return "Oxford Scriptorium"
        case .room28: return "Dutch Cartography Hall"
        case .room29: return "The Iron Horse Cab"
        case .room30: return "The Airship Control Car"
        case .room31: return "The Grand Liner Bridge"
        case .room32: return "The Art-Deco Broadcast Booth"
        case .room33: return "The Subterranean Signal Box"
        case .room34: return "The Hydro Turbine Hall"
        case .room35: return "The Fresnel Lantern Crown"
        case .room36: return "The Warbird Hangar Cockpit"
        case .room37: return "The Victorian Iron Foundry"
        case .room38: return "The Alpine Rack Switchhouse"
        case .room39: return "The Zellige Courtyard Hammam"
        case .room40: return "The Ottoman Spice Vault"
        case .room41: return "The Kyoto Urushi Studio"
        case .room42: return "The Himalayan Mantra Archive"
        case .room43: return "The Cairo Papyrus Chamber"
        case .room44: return "The Nabataean Sandstone Niche"
        case .room45: return "The Nasrid Geometric Study"
        case .room46: return "The Intihuatana Observatory"
        case .room47: return "The Tremor Listening Post"
        case .room48: return "Hut Six Cipher Room"
        case .room49: return "System/68 Tape Vault"
        case .room50: return "Subterranean Radiosonde Vault"
        case .room51: return "The Chancellery Safe Room"
        case .room52: return "NORAD Sector Four Bunker"
        case .room53: return "The Wilson Cloud Chamber"
        case .room54: return "Permafrost Seed Cryo-Vault"
        case .room55: return "The Rain-Slicked Casefile"
        case .room56: return "Studio B Control Room"
        case .room57: return "Atelier Saint-Honore"
        case .room58: return "La Brigade Copper Kitchen"
        case .room59: return "Les Crayeres Champagne Vault"
        case .room60: return "Salon Prive Monte Carlo"
        case .room61: return "The Grand Concierge Desk"
        case .room62: return "The Hinoki Kaiseki Kitchen"
        case .room63: return "Atelier d'Horlogerie Geneve"
        case .room64: return "No. 14 Savile Row"
        case .room65: return "Antarctic Glaciology Ice-Core Lab"
        case .room66: return "Deep-Earth Geothermal Shaft Control"
        case .room67: return "Underground Salt-Mine Chapel"
        case .room68: return "Volcanic Observatory Thermal Bunker"
        }
    }

    var titleZH: String {
        switch self {
        case .room1: return "阳光套房"
        case .room2: return "建筑师书房"
        case .room3: return "复古药草工坊"
        case .room4: return "午夜观星密室"
        case .room5: return "托斯卡纳酒窖"
        case .room6: return "东方快车餐车"
        case .room7: return "瑞士钟表工坊"
        case .room8: return "巴黎画室阁楼"
        case .room9: return "维多利亚温室"
        case .room10: return "大银行金库密室"
        case .room11: return "京都禅意茶室"
        case .room12: return "威尼斯歌剧院化妆间"
        case .room13: return "1950年代电影放映室"
        case .room14: return "阿尔卑斯缆车控制室"
        case .room15: return "维多利亚活字印刷坊"
        case .room16: return "撒哈拉测绘师帐篷"
        case .room17: return "深海潜水球声呐舱"
        case .room18: return "哥特教堂钟楼"
        case .room19: return "胶片冲洗暗房"
        case .room20: return "轨道空间站气闸舱"
        case .room21: return "佛罗伦萨制琴工坊"
        case .room22: return "皇家毒物档案室"
        case .room23: return "维也纳钢琴沙龙"
        case .room24: return "巴洛克大理石工坊"
        case .room25: return "帝国法贝热金匠坊"
        case .room26: return "穆拉诺玻璃工坊"
        case .room27: return "牛津古籍抄本室"
        case .room28: return "荷兰航海制图厅"
        case .room29: return "蒸汽机车驾驶室"
        case .room30: return "齐柏林飞艇吊舱控制室"
        case .room31: return "远洋邮轮舰桥驾驶台"
        case .room32: return "装饰艺术无线电广播室"
        case .room33: return "地下地铁信号控制塔"
        case .room34: return "水电站水轮机大厅"
        case .room35: return "古灯塔菲涅尔透镜室"
        case .room36: return "复古机库驾驶舱"
        case .room37: return "维多利亚铸铁工坊"
        case .room38: return "瑞士山地齿轮铁路扳道房"
        case .room39: return "摩洛哥马赛克庭院浴室"
        case .room40: return "伊斯坦布尔大巴扎香料密窖"
        case .room41: return "京都漆艺金莳绘工坊"
        case .room42: return "喜马拉雅转经筒藏经阁"
        case .room43: return "开罗莎草纸修复密室"
        case .room44: return "佩特拉纳巴泰砂岩密龛"
        case .room45: return "阿尔罕布拉纳斯里德几何书斋"
        case .room46: return "安第斯太阳石天文台"
        case .room47: return "1960年代地震监听哨"
        case .room48: return "密码破译六号木屋"
        case .room49: return "1968大型机磁带室"
        case .room50: return "地下气象气球实验室"
        case .room51: return "大使馆机密密室"
        case .room52: return "冷战雷达指挥地堡"
        case .room53: return "复古粒子云室实验室"
        case .room54: return "北极冻土种子低温库"
        case .room55: return "1940年代黑色电影侦探事务所"
        case .room56: return "1970年代模拟录音棚控制室"
        case .room57: return "巴黎高定裁缝工坊"
        case .room58: return "米其林红铜主厨厨房"
        case .room59: return "香槟白垩岩地窖"
        case .room60: return "蒙特卡洛高额沙龙"
        case .room61: return "大酒店首席礼宾台"
        case .room62: return "京都桧木怀石料理厨房"
        case .room63: return "日内瓦高级制表金库"
        case .room64: return "伦敦萨维尔街定制试衣间"
        case .room65: return "南极冰芯冰川实验室"
        case .room66: return "深地地热竖井控制室"
        case .room67: return "地下盐矿圣堂"
        case .room68: return "火山观测站热力地堡"
        }
    }

    var subtitleEN: String {
        switch self {
        case .room1: return "Suite 408 · Living Room"
        case .room2: return "Room 204 · Private Study"
        case .room3: return "Room 309 · Herbarium Atelier"
        case .room4: return "Room 412 · Rooftop Observatory"
        case .room5: return "Cellar 501 · Limestone Vault"
        case .room6: return "Carriage 1928 · Alpine Express"
        case .room7: return "Atelier 707 · Geneva Horology"
        case .room8: return "Loft 814 · Montmartre Studio"
        case .room9: return "Glasshouse 903 · Kew Conservatory"
        case .room10: return "Vault 1000 · Sovereign Reserve"
        case .room11: return "Chashitsu 11 · Kyoto Pavilion"
        case .room12: return "Loge 12 · Teatro La Fenice"
        case .room13: return "Booth 13 · Noir 35mm Cinema"
        case .room14: return "Summit 14 · 3,200m Cable Station"
        case .room15: return "Press 15 · Fleet Street Foundry"
        case .room16: return "Camp 16 · Sahara Survey Tent"
        case .room17: return "Pod 17 · Abyssal Sonar Sphere"
        case .room18: return "Belfry 18 · Cathedral Spire"
        case .room19: return "Darkroom 19 · Silver-Halide Lab"
        case .room20: return "Airlock 20 · LEO Orbital Module"
        case .room21: return "Bottega 21 · Oltrarno Luthier"
        case .room22: return "Archive 22 · Habsburg Court"
        case .room23: return "Salon 23 · Bösendorfer Hall"
        case .room24: return "Studio 24 · Carrara Conservation"
        case .room25: return "Atelier 25 · St. Petersburg Vault"
        case .room26: return "Fornace 26 · Venetian Lagoon"
        case .room27: return "Scriptorium 27 · Chained Library"
        case .room28: return "Hall 28 · VOC Amsterdam Quay"
        case .room29: return "Cab 29 · 1924 Pacific 4-6-2"
        case .room30: return "Gondola 30 · 1936 Zeppelin"
        case .room31: return "Bridge 31 · 1928 North Atlantic"
        case .room32: return "Studio 32 · 1938 AM Control"
        case .room33: return "Tower 33 · 1950s Interlocking"
        case .room34: return "Gallery 34 · 1941 Dam Plant"
        case .room35: return "Crown 35 · 1889 First-Order"
        case .room36: return "Hangar 36 · 1944 Recon Craft"
        case .room37: return "Foundry 37 · 1892 Cupola Works"
        case .room38: return "Switch 38 · 1912 Abt Cog Rail"
        case .room39: return "Hammam 39 · 16th-C Fez Riad"
        case .room40: return "Vault 40 · 17th-C Grand Bazaar"
        case .room41: return "Studio 41 · Edo Kyoto Maki-e"
        case .room42: return "Archive 42 · 15th-C Sutra Hall"
        case .room43: return "Chamber 43 · 1922 Cairo Museum"
        case .room44: return "Niche 44 · Petra Sanctuary"
        case .room45: return "Study 45 · 14th-C Alhambra"
        case .room46: return "Peak 46 · 15th-C Inca Ridge"
        case .room47: return "Post 47 · 1964 Alaska USGS"
        case .room48: return "Hut 48 · 1943 Bletchley Park"
        case .room49: return "Vault 49 · 1968 Mainframe"
        case .room50: return "Cavern 50 · 1962 Met Lab"
        case .room51: return "Room 51 · 1966 Vienna Embassy"
        case .room52: return "Bunker 52 · 1969 NORAD Sector 4"
        case .room53: return "Lab 53 · 1958 Nuclear Basement"
        case .room54: return "Cryo 54 · Svalbard Seed Vault"
        case .room55: return "Office 55 · 1947 LA Noir"
        case .room56: return "Studio 56 · 1974 Analog Desk"
        case .room57: return "Atelier 57 · Rue Saint-Honore"
        case .room58: return "Kitchen 58 · 3-Star Paris"
        case .room59: return "Vault 59 · Reims Chalk Cellar"
        case .room60: return "Salon 60 · Monte Carlo VIP"
        case .room61: return "Desk 61 · 1928 Grand Hotel"
        case .room62: return "Kitchen 62 · Kyoto Kaiseki"
        case .room63: return "Vault 63 · Rue du Rhone"
        case .room64: return "Parlor 64 · Mayfair Bespoke"
        case .room65: return "Lab 65 · Dome C Polar Vault"
        case .room66: return "Shaft 66 · -3.6 km Borehole"
        case .room67: return "Chapel 67 · -130 m Halite Nave"
        case .room68: return "Bunker 68 · Caldera Rim"
        }
    }

    var subtitleZH: String {
        switch self {
        case .room1: return "408 套房 · 客厅全景"
        case .room2: return "204 室 · 书房全景"
        case .room3: return "309 室 · 药草工坊全景"
        case .room4: return "412 室 · 午夜观星室"
        case .room5: return "501 窖 · 托斯卡纳拱石酒窖"
        case .room6: return "1928 车厢 · 东方快车夜行餐车"
        case .room7: return "707 工坊 · 瑞士精密钟表室"
        case .room8: return "814 阁楼 · 蒙马特天窗画室"
        case .room9: return "903 温室 · 维多利亚玻璃花房"
        case .room10: return "1000 金库 · 银行行长核心金库"
        case .room11: return "11 室 · 京都枯山水茶室"
        case .room12: return "12 室 · 威尼斯歌剧后台"
        case .room13: return "13 室 · 复古 35mm 放映间"
        case .room14: return "14 室 · 阿尔卑斯雪峰中控室"
        case .room15: return "15 室 · 舰队街活字印刷坊"
        case .room16: return "16 室 · 撒哈拉探险测绘帐篷"
        case .room17: return "17 室 · 深海潜水球声呐舱"
        case .room18: return "18 室 · 哥特大教堂钟楼"
        case .room19: return "19 室 · 银盐胶片暗房"
        case .room20: return "20 室 · 近地轨道气闸舱"
        case .room21: return "21 室 · 佛罗伦萨大师制琴坊"
        case .room22: return "22 室 · 哈布斯堡皇家毒物档案"
        case .room23: return "23 室 · 维也纳洛可可琴厅"
        case .room24: return "24 室 · 罗马大理石修复工坊"
        case .room25: return "25 室 · 圣彼得堡法贝热金坊"
        case .room26: return "26 室 · 穆拉诺玻璃吹制窑"
        case .room27: return "27 室 · 牛津链锁古籍室"
        case .room28: return "28 室 · 阿姆斯特丹航海大厅"
        case .room29: return "29 室 · 1924 太平洋型蒸汽机车"
        case .room30: return "30 室 · 1936 齐柏林飞艇吊舱"
        case .room31: return "31 室 · 1928 北大西洋邮轮舰桥"
        case .room32: return "32 室 · 1938 调幅无线电播控室"
        case .room33: return "33 室 · 1950年代地铁联锁塔"
        case .room34: return "34 室 · 1941 水电站水轮机厅"
        case .room35: return "35 室 · 1889 一等菲涅尔灯塔室"
        case .room36: return "36 室 · 1944 高空侦察机驾驶舱"
        case .room37: return "37 室 · 1892 维多利亚铸铁坊"
        case .room38: return "38 室 · 1912 瑞士齿轨扳道房"
        case .room39: return "39 室 · 16世纪非斯庭院浴室"
        case .room40: return "40 室 · 17世纪大巴扎香料密窖"
        case .room41: return "41 室 · 江户京都金莳绘工坊"
        case .room42: return "42 室 · 15世纪藏式转经藏经阁"
        case .room43: return "43 室 · 1922 开罗古物博物馆"
        case .room44: return "44 室 · 佩特拉玫瑰砂岩圣龛"
        case .room45: return "45 室 · 14世纪格拉纳达阿尔罕布拉"
        case .room46: return "46 室 · 15世纪印加安第斯山脊"
        case .room47: return "47 室 · 1964 阿拉斯加地震监听哨"
        case .room48: return "48 室 · 1943 布莱切利园六号木屋"
        case .room49: return "49 室 · 1968 高校大型机磁带室"
        case .room50: return "50 室 · 1962 地下探空气球实验室"
        case .room51: return "51 室 · 1966 维也纳外交使馆密室"
        case .room52: return "52 室 · 1969 NORAD 四号雷达地堡"
        case .room53: return "53 室 · 1958 大学核物理云室实验室"
        case .room54: return "54 室 · 斯瓦尔巴永冻层种子库"
        case .room55: return "55 室 · 1947 洛杉矶雨夜侦探事务所"
        case .room56: return "56 室 · 1974 模拟母带录音棚控制室"
        case .room57: return "57 室 · 巴黎圣奥诺雷高定裁缝工坊"
        case .room58: return "58 室 · 巴黎米其林三星红铜主厨厨房"
        case .room59: return "59 室 · 兰斯白垩岩香槟地窖"
        case .room60: return "60 室 · 蒙特卡洛贵宾高额沙龙"
        case .room61: return "61 室 · 1928 欧洲大酒店礼宾台"
        case .room62: return "62 室 · 京都桧木怀石料理厨房"
        case .room63: return "63 室 · 日内瓦罗纳街高级制表金库"
        case .room64: return "64 室 · 伦敦萨维尔街14号定制试衣间"
        case .room65: return "65 室 · 南极冰穹C低温冰芯实验室"
        case .room66: return "66 室 · 地下3.6公里地热竖井控制室"
        case .room67: return "67 室 · 地下130米晶盐圣堂"
        case .room68: return "68 室 · 火山口边缘热力观测地堡"
        }
    }

    var next: RoomID? {
        RoomID(rawValue: rawValue + 1)
    }

    var previewImage: String {
        switch self {
        case .room1: return "re_room_main_closed"
        case .room2: return "r2_room_main"
        case .room3: return "r3_room_main"
        case .room4: return "r4_room_dark"
        case .room5: return "r5_room_main"
        case .room6: return "r6_room_main"
        case .room7: return "r7_room_main"
        case .room8: return "r8_room_main"
        case .room9: return "r9_room_main"
        case .room10: return "r10_room_main"
        case .room11: return "r11_room_main"
        case .room12: return "r12_room_main"
        case .room13: return "r13_room_main"
        case .room14: return "r14_room_dark"
        case .room15: return "r15_room_main"
        case .room16: return "r16_room_main"
        case .room17: return "r17_room_alarm"
        case .room18: return "r18_room_main"
        case .room19: return "r19_room_white"
        case .room20: return "r20_room_alarm"
        case .room21: return "r21_room_main"
        case .room22: return "r22_room_main"
        case .room23: return "r23_room_main"
        case .room24: return "r24_room_main"
        case .room25: return "r25_room_main"
        case .room26: return "r26_room_hot"
        case .room27: return "r27_room_main"
        case .room28: return "r28_room_main"
        case .room29: return "r29_room_main"
        case .room30: return "r30_room_main"
        case .room31: return "r31_room_main"
        case .room32: return "r32_room_onair"
        case .room33: return "r33_room_main"
        case .room34: return "r34_room_dark"
        case .room35: return "r35_room_dark"
        case .room36: return "r36_room_dark"
        case .room37: return "r37_room_main"
        case .room38: return "r38_room_main"
        case .room39: return "r39_room_main"
        case .room40: return "r40_room_main"
        case .room41: return "r41_room_main"
        case .room42: return "r42_room_main"
        case .room43: return "r43_room_main"
        case .room44: return "r44_room_main"
        case .room45: return "r45_room_main"
        case .room46: return "r46_room_main"
        case .room47: return "r47_room_main"
        case .room48: return "r48_room_main"
        case .room49: return "r49_room_main"
        case .room50: return "r50_room_main"
        case .room51: return "r51_room_main"
        case .room52: return "r52_room_main"
        case .room53: return "r53_room_main"
        case .room54: return "r54_room_main"
        case .room55: return "r55_room_main"
        case .room56: return "r56_room_main"
        case .room57: return "r57_room_main"
        case .room58: return "r58_room_main"
        case .room59: return "r59_room_main"
        case .room60: return "r60_room_main"
        case .room61: return "r61_room_main"
        case .room62: return "r62_room_main"
        case .room63: return "r63_room_main"
        case .room64: return "r64_room_main"
        case .room65: return "r65_room_main"
        case .room66: return "r66_room_main"
        case .room67: return "r67_room_main"
        case .room68: return "r68_room_main"
        }
    }
}

struct ItemDef: Identifiable {
    let id: String
    let nameEN: String
    let nameZH: String
    let descEN: String
    let descZH: String
    let sfSymbol: String
    let tint: Color
    var propAsset: String? = nil

    func name(_ lang: AppLang) -> String { lang == .en ? nameEN : nameZH }
    func desc(_ lang: AppLang) -> String { lang == .en ? descEN : descZH }
}

/// Photorealistic transparent PNG prop overlaid seamlessly onto a clean empty scene
/// or physically snapped onto a lock/keyhole/spigot/socket for 2-step animation.
struct ScenePropOverlay: Identifiable, Equatable {
    let id: String
    let assetName: String
    /// Normalized center (0...1) inside the 16:9 photo frame
    let x: CGFloat
    let y: CGFloat
    /// Normalized width & height (0...1) relative to photo frame
    let width: CGFloat
    let height: CGFloat
    /// Base resting angle in degrees
    var rotation: Double = 0
    /// True when physically inserted into a lock/socket waiting for Step 2 turn/activate
    var isInsertedLock: Bool = false
    /// Degrees to rotate/animate when Step 2 is triggered
    var turnDegrees: Double = 90
    /// Optional contact shadow opacity
    var shadowOpacity: Double = 0.55
}

struct HitZone: Identifiable {
    let id: String
    let action: String
    let left: CGFloat
    let top: CGFloat
    let width: CGFloat
    let height: CGFloat
}

struct HintResult {
    let textEN: String
    let textZH: String
    let spotView: String?
    let spotX: CGFloat
    let spotY: CGFloat

    func text(_ lang: AppLang) -> String { lang == .en ? textEN : textZH }
}

enum OverlayType: Equatable {
    case note(titleEN: String, titleZH: String, subEN: String, subZH: String, bodyEN: String, bodyZH: String)
    case keypad(id: String, targetCode: String, digits: Int, titleEN: String, titleZH: String, subEN: String, subZH: String, labels: [String])
    case inspectCard
    case inspectLamp
    case inspectTicket
    case inspectKeyBlade
    case inspectItem(String)
    case herbDrawers
    case parchmentReveal
    case breakerPanel
    case starScope
    case gearRatio
    case mirrorClock
    case easelGuide
    case pipeRouter
    case polybiusMatrix
    case bullionMagnify
    case bankerScale
    // Wave 2 (Rooms 11-18) Hardcore Interactive Puzzles
    case r11Goban
    case r12Corset
    case r12VanityMirrors
    case r12AriaScore
    case inspectFilmReel
    case r13PortholeSlates
    case r14DualBus
    case r14MorseWindow
    case r15LeadType
    case r15LetterLock
    case inspectBrayer
    case r15ProofGauge
    case r16Hourglass
    case r16Hieroglyphs
    case r16AzimuthLock
    case r17Manifold
    case r17SonarGrid
    case inspectHatchWheel
    case r18Sundial
    case r18BellRopes
    // Wave 3 (Rooms 19-28) Expert & Grandmaster Interactive Puzzles
    case r19Switchboard
    case r19Enlarger
    case r19ChemicalTrays
    case r20LogicBoard
    case r20GasPanel
    case r21Clamps
    case r21CaliperRack
    case r21Strings
    case r22LitmusLab
    case r22Pharmacopoeia
    case r23Metronome
    case r23Keyboard
    case r24StatueUV
    case r24GoldenDividers
    case r24TorqueLever
    case inspectEggKey
    case r25AlloySlips
    case r25KaratWheel
    case r26AnnealingKiln
    case r26MuranoPrisms
    case r27IlluminatedFolio
    case r27CaesarDisk
    case r27ReliquaryLock
    case r28BlaeuChart
    case r28Sextant
    // Wave 4 (Rooms 29-38) Industrial & Maritime Interactive Puzzles
    case inspectTinPlate
    case r29IndicatorCard
    case r29BoilerManifold
    case r29ThrottleQuadrant
    case r30BallastRack
    case r30BarographLock
    case inspectRudderKey
    case r31SignalBook
    case r31Telegraph
    case inspectKelvinBall
    case r31BinnacleDial
    case inspectTapeSplice
    case r32SuperhetConsole
    case r33MimicBoard
    case r33LeverFrame
    case inspectDeadmanKey
    case r34PenstockValves
    case r34Synchroscope
    case inspectBreakerArm
    case inspectArgandBurner
    case r35FresnelOptics
    case r35FlashList
    case r36FuelCrossfeed
    case inspectMagnetoKey
    case r36CockpitDash
    case r37SmeltingChart
    case r37DamperRack
    case inspectCrucible
    case inspectPinion16
    case r38Gearbox
    // Wave 5 (Rooms 39-48) Ancient Sanctuaries & Cold War Cryptanalysis Interactive Puzzles
    case r39ZelligeWall
    case inspectCopperEwer
    case r39MirrorCipher
    case r40SpiceMatrix
    case r40OttomanScale
    case inspectOttomanKey
    case inspectFunzutsu
    case r41MakieStencil
    case r41MuroBox
    case r42PrayerWheels
    case inspectSingingMallet
    case r42SingingBowls
    case inspectPapyrusShard
    case r43LightTable
    case r43Nilometer
    case r44EquinoxDial
    case inspectSluicePlug
    case r44CisternCascade
    case r45AlicatadoGrid
    case inspectChannelPin
    case r45AbjadFountain
    case r46QuipuReader
    case r46Intihuatana
    case inspectIncaPin
    case r47SeismoDrum
    case inspectDividersW5
    case r47TriangulationMap
    case r48Plugboard
    case r48EnigmaRotor
    case inspectHutKey
    // Wave 6 (Rooms 49-58)
    case r49PunchCard
    case inspectTapeReel
    case r49BootSwitches
    case r50IsobarChart
    case inspectValveWheel
    case r50HeliumManifold
    case r50Barometer
    case inspectGlassCarrier
    case r51MicroficheViewer
    case r51ProtocolBook
    case r52RadarPlot
    case inspectLaunchKeyB
    case r52DualConsole
    case r53GeigerLog
    case inspectCoilFuse
    case r53CloudChamber
    case r54Thermostat
    case inspectDeicer
    case r54SeedGrid
    case inspectNotepad
    case r55BlindsControl
    case r55CaseBoard
    case r56MixingConsole
    case inspectAudioCable
    case r56PatchBay
    case r57PatternTable
    case r57MirrorSpec
    case inspectClaspHook
    case r57MannequinDials
    case r58RecipeLedger
    case r58SousVide
    case inspectFreezerLever
    // Wave 7 (Rooms 59-68)
    case r59ChalkLedger
    case r59PupitreRack
    case inspectSabreBlade
    case r60HouseRules
    case r60RouletteWheel
    case r60PokerTable
    case inspectRakeHead
    case r61GuestLedger
    case r61PigeonholeRack
    case inspectPulleyShaft
    case r62TokonomaScroll
    case r62KumikoBox
    case inspectJoinerySpline
    case r63PerpetualCal
    case r63TourbillonScope
    case inspectWatchCrystal
    case r64WoolSwatches
    case r64TriptychMirror
    case inspectHingePin
    case r65CoreTrough
    case r65ThermalExtractor
    case inspectLanceBarrel
    case r66ManifoldControl
    case r66PressureLog
    case inspectWheelRim
    case r67HalitePrism
    case r67DavyChimney
    case inspectBrakeBar
    case r68FlirSpectra
    case r68SulfurChart
    case inspectKeyHousing
    case hint
    case roomMenu
    case victory
}

enum ItemCatalog {
    static let all: [String: ItemDef] = [
        // Room 01
        "screwdriver": ItemDef(
            id: "screwdriver", nameEN: "Screwdriver", nameZH: "一字螺丝刀",
            descEN: "A compact wooden-handled flathead screwdriver found on the windowsill.",
            descZH: "窗台上找到的木柄一字螺丝刀，可以拧开带槽螺丝。",
            sfSymbol: "screwdriver.fill", tint: Color(red: 0.85, green: 0.72, blue: 0.52)
        ),
        "drawerKey": ItemDef(
            id: "drawerKey", nameEN: "Drawer Key", nameZH: "黄铜抽屉钥匙",
            descEN: "Small antique brass key tucked behind the mustard sofa pillow.",
            descZH: "藏在芥末黄沙发抱枕后面的小号黄铜钥匙，适合抽屉锁孔。",
            sfSymbol: "key.fill", tint: Color(red: 0.90, green: 0.72, blue: 0.41)
        ),
        "uvLight": ItemDef(
            id: "uvLight", nameEN: "UV Torch", nameZH: "紫外线手电",
            descEN: "Pocket blacklight UV-LED torch found in the walnut sideboard drawer. Reveals invisible ink.",
            descZH: "胡桃木矮柜抽屉里找到的袖珍紫外线手电，可照出隐藏荧光字迹。",
            sfSymbol: "flashlight.on.fill", tint: Color(red: 0.74, green: 0.46, blue: 0.98)
        ),
        "navyCard": ItemDef(
            id: "navyCard", nameEN: "Navy Card", nameZH: "深蓝密纹卡",
            descEN: "Blank glossy dark-navy security card hidden inside the floor hatch. Inspect it with UV light!",
            descZH: "地毯下暗格里藏着的深蓝磁卡，肉眼看是空白的——放大后用紫外线手电照射！",
            sfSymbol: "creditcard.fill", tint: Color(red: 0.46, green: 0.66, blue: 0.94)
        ),
        "masterKey": ItemDef(
            id: "masterKey", nameEN: "Master Key", nameZH: "公寓总钥匙",
            descEN: "Heavy brass apartment door key with leather fob retrieved from the digital safe.",
            descZH: "保险箱里取出的重型黄铜入户门钥匙，附棕色皮质挂坠。",
            sfSymbol: "key.horizontal.fill", tint: Color(red: 0.96, green: 0.79, blue: 0.44)
        ),

        // Room 02
        "letterOpener": ItemDef(
            id: "letterOpener", nameEN: "Letter Opener", nameZH: "黄铜拆信刀",
            descEN: "Stiff antique brass letter opener found inside the oak writing desk drawer. Great for releasing hidden frame clasps.",
            descZH: "橡木书桌抽屉里找到的黄铜拆信刀，适合撬开隐蔽的画框暗扣。",
            sfSymbol: "wand.and.rays", tint: Color(red: 0.90, green: 0.74, blue: 0.44)
        ),
        "windingKey": ItemDef(
            id: "windingKey", nameEN: "Winding Key", nameZH: "发条钥匙",
            descEN: "Winged T-shaped brass clock winding key hidden behind the tilted green book.",
            descZH: "藏在倾斜绿皮书后面的黄铜T形座钟发条钥匙。",
            sfSymbol: "key.viewfinder", tint: Color(red: 0.92, green: 0.76, blue: 0.42)
        ),
        "silverKey": ItemDef(
            id: "silverKey", nameEN: "Silver Key", nameZH: "银质小钥匙",
            descEN: "Delicate antique silver key hidden behind the mantel clock face. Fits a small wooden box.",
            descZH: "壁炉座钟钟面后面藏着的精致银色小钥匙，适合木盒锁孔。",
            sfSymbol: "key.fill", tint: Color(red: 0.80, green: 0.85, blue: 0.92)
        ),
        "crankHandle": ItemDef(
            id: "crankHandle", nameEN: "Safe Handle", nameZH: "保险箱转轮",
            descEN: "Heavy solid brass three-spoke safe crank handle recovered from the mahogany box.",
            descZH: "红木盒里取出的实心黄铜三辐保险箱转轮把手。",
            sfSymbol: "gearshape.fill", tint: Color(red: 0.90, green: 0.72, blue: 0.38)
        ),
        "studyKey": ItemDef(
            id: "studyKey", nameEN: "Study Key", nameZH: "书房总钥匙",
            descEN: "Heavy ornate brass study exit door key unlocked from the recessed wall vault.",
            descZH: "从墙内暗保险箱取出的重型雕花黄铜书房大门钥匙。",
            sfSymbol: "key.horizontal.fill", tint: Color(red: 0.96, green: 0.80, blue: 0.45)
        ),

        // Room 03
        "flintLighter": ItemDef(
            id: "flintLighter", nameEN: "Flint Lighter", nameZH: "黄铜打火机",
            descEN: "Vintage brass flip-top flint pocket lighter found behind the wooden shutters. Can ignite an oil lamp.",
            descZH: "百叶窗台找到的复古黄铜火石打火机，可以点燃酒精/油灯。",
            sfSymbol: "flame.fill", tint: Color(red: 0.98, green: 0.62, blue: 0.28)
        ),
        "boltCutters": ItemDef(
            id: "boltCutters", nameEN: "Bolt Cutters", nameZH: "铁制断线钳",
            descEN: "Heavy forged-iron bolt cutters unlocked from the apothecary herb chest. Easily snaps brass padlocks.",
            descZH: "药草柜机关弹出的重型锻铁断线钳，可以剪断黄铜挂锁。",
            sfSymbol: "scissors", tint: Color(red: 0.74, green: 0.78, blue: 0.84)
        ),
        "spiritLamp": ItemDef(
            id: "spiritLamp", nameEN: "Spirit Lamp", nameZH: "未点燃酒精灯",
            descEN: "Unlit vintage brass spirit oil lamp from the specimen cabinet. Tap 🔍 to inspect and ignite with your lighter!",
            descZH: "标本玻璃柜里取出的未点燃黄铜酒精灯。点 🔍 放大后，拿起打火机即可点燃！",
            sfSymbol: "lamp.desk.fill", tint: Color(red: 0.85, green: 0.72, blue: 0.44)
        ),
        "litLamp": ItemDef(
            id: "litLamp", nameEN: "Lit Lamp", nameZH: "燃亮酒精灯",
            descEN: "Warm glowing brass spirit lamp burning steadily. Place beneath lemon-ink parchment to reveal hidden writing.",
            descZH: "已点燃的黄铜酒精灯，火苗温暖稳定。放在空白羊皮纸下方烘烤可显影隐形字迹。",
            sfSymbol: "flame.circle.fill", tint: Color(red: 1.0, green: 0.72, blue: 0.25)
        ),
        "skeletonKey": ItemDef(
            id: "skeletonKey", nameEN: "Skeleton Key", nameZH: "复古镂空钥匙",
            descEN: "Large ornate brass skeleton key unlocked from the cylindrical botanical canister.",
            descZH: "从圆筒黄铜密码罐里取出的大型雕花黄铜镂空大门钥匙。",
            sfSymbol: "key.horizontal.fill", tint: Color(red: 0.94, green: 0.78, blue: 0.42)
        ),

        // Room 04
        "ceramicFuse": ItemDef(
            id: "ceramicFuse", nameEN: "Power Fuse", nameZH: "陶瓷保险丝",
            descEN: "High-voltage ceramic-and-brass power fuse found inside the leather steamer trunk.",
            descZH: "复古皮箱里找到的陶瓷黄铜主电源保险丝，用于恢复电箱供电。",
            sfSymbol: "bolt.fill", tint: Color(red: 0.95, green: 0.84, blue: 0.35)
        ),
        "eyepieceLens": ItemDef(
            id: "eyepieceLens", nameEN: "Eyepiece", nameZH: "黄铜目镜",
            descEN: "Precision brass telescope eyepiece lens hidden inside the hinged terrestrial globe.",
            descZH: "藏在地球仪内部的精密黄铜望远镜目镜组件。",
            sfSymbol: "scope", tint: Color(red: 0.88, green: 0.73, blue: 0.46)
        ),
        "rfidCard": ItemDef(
            id: "rfidCard", nameEN: "RFID Keycard", nameZH: "金黑门禁卡",
            descEN: "Sleek gold-and-black Observatory RFID security keycard unlocked from the powered safe.",
            descZH: "通电电子保险箱里取出的观星室金黑电子门禁卡。",
            sfSymbol: "wave.3.right.circle.fill", tint: Color(red: 0.42, green: 0.92, blue: 0.65)
        ),

        // Room 05 — Wine Cellar
        "corkscrew": ItemDef(
            id: "corkscrew", nameEN: "Corkscrew", nameZH: "黄铜开瓶器",
            descEN: "Vintage brass T-handle sommelier corkscrew found buried in the vineyard crate straw.",
            descZH: "葡萄园木箱稻草里找到的复古黄铜T柄开瓶器，可拔开藏有线索的酒瓶软木塞。",
            sfSymbol: "tornado", tint: Color(red: 0.90, green: 0.73, blue: 0.40), propAsset: "prop_corkscrew"
        ),
        "spigotWrench": ItemDef(
            id: "spigotWrench", nameEN: "Iron Wrench", nameZH: "桶阀铁扳手",
            descEN: "Heavy forged-iron spigot wrench unlocked from the cellar strongbox. Fits the oak barrel tap.",
            descZH: "从酒窖铁箱取出的重型锻铁扳手，专用于扭开橡木酒桶黄铜阀门。",
            sfSymbol: "wrench.and.screwdriver.fill", tint: Color(red: 0.72, green: 0.75, blue: 0.80), propAsset: "prop_wrench"
        ),
        "cellarKey": ItemDef(
            id: "cellarKey", nameEN: "Cellar Key", nameZH: "酒窖铁钥匙",
            descEN: "Heavy antique forged-iron cellar exit key recovered from the secret hollow oak barrel.",
            descZH: "从橡木桶暗格里取出的重型锻铁酒窖大门钥匙。",
            sfSymbol: "key.horizontal.fill", tint: Color(red: 0.84, green: 0.78, blue: 0.68), propAsset: "prop_cellar_key"
        ),

        // Room 06 — Orient Express
        "ticketPunch": ItemDef(
            id: "ticketPunch", nameEN: "Ticket Punch", nameZH: "列车检票钳",
            descEN: "Chrome-and-brass conductor's ticket punch found on the snowy Alpine window ledge.",
            descZH: "雪山窗台上找到的列车长镀铬检票钳，用来给头等车票打孔显影密码规则。",
            sfSymbol: "scissors.circle.fill", tint: Color(red: 0.86, green: 0.88, blue: 0.94), propAsset: "prop_ticket_punch"
        ),
        "trainTicket": ItemDef(
            id: "trainTicket", nameEN: "1st Ticket", nameZH: "头等车票",
            descEN: "Embossed ivory-and-gold Orient Express First-Class Ticket. Tap 🔍 and punch it with the Ticket Punch!",
            descZH: "复古皮箱里找到的东方快车头等车票。点 🔍 放大后拿起检票钳打孔显影密码规则！",
            sfSymbol: "ticket.fill", tint: Color(red: 0.95, green: 0.82, blue: 0.50), propAsset: "prop_train_ticket"
        ),
        "barKey": ItemDef(
            id: "barKey", nameEN: "Bar Key", nameZH: "吧台小钥匙",
            descEN: "Small antique brass key hidden beneath the silver dining cloche. Fits the Art-Deco bar cabinet.",
            descZH: "银质餐盖下藏着的精致黄铜钥匙，用来打开装饰艺术红木吧台柜。",
            sfSymbol: "key.fill", tint: Color(red: 0.92, green: 0.75, blue: 0.40), propAsset: "prop_bar_key"
        ),
        "carriageKey": ItemDef(
            id: "carriageKey", nameEN: "Carriage Key", nameZH: "车厢通行钥匙",
            descEN: "Heavy brass Orient Express master carriage pass key retrieved from the conductor's lockbox.",
            descZH: "从列车长密码盒取出的重型黄铜车厢走廊总钥匙。",
            sfSymbol: "key.horizontal.fill", tint: Color(red: 0.97, green: 0.81, blue: 0.44), propAsset: "prop_carriage_key"
        ),

        // Room 07 — Watchmaker
        "tweezers": ItemDef(
            id: "tweezers", nameEN: "Tweezers", nameZH: "精密钢镊子",
            descEN: "Precision stainless-steel Swiss watchmaker's tweezers from the workbench drawer. Essential for tiny gears.",
            descZH: "瑞士钟表匠工作台抽屉里的精密钢镊子，用于夹取钟表微零件。",
            sfSymbol: "eyedropper.halffull", tint: Color(red: 0.82, green: 0.87, blue: 0.94), propAsset: "prop_tweezers"
        ),
        "brassGear": ItemDef(
            id: "brassGear", nameEN: "Brass Gear", nameZH: "黄铜擒纵齿轮",
            descEN: "Intricate Swiss brass escapement gear wheel delicately lifted from the watch-parts tray.",
            descZH: "用钢镊子从零件盘里夹出的精密黄铜擒纵齿轮，可装回墙上座钟。",
            sfSymbol: "gearshape.2.fill", tint: Color(red: 0.94, green: 0.77, blue: 0.36), propAsset: "prop_brass_gear"
        ),
        "chestKey": ItemDef(
            id: "chestKey", nameEN: "Chest Key", nameZH: "工具箱钥匙",
            descEN: "Small antique brass key dropped from the wall pendulum clock's secret lower compartment.",
            descZH: "墙上座钟重新走时后底部暗格弹出的黄铜工具箱钥匙。",
            sfSymbol: "key.fill", tint: Color(red: 0.92, green: 0.74, blue: 0.42), propAsset: "prop_chest_key"
        ),
        "atelierKey": ItemDef(
            id: "atelierKey", nameEN: "Atelier Key", nameZH: "工坊大门钥匙",
            descEN: "Heavy ornate brass Swiss workshop exit key unlocked from the circular chronometer box.",
            descZH: "从圆形黄铜天文台密码盒取出的工坊大门总钥匙。",
            sfSymbol: "key.horizontal.fill", tint: Color(red: 0.96, green: 0.80, blue: 0.44), propAsset: "prop_atelier_key"
        ),

        // Room 08 — Parisian Painter's Loft
        "paletteKnife": ItemDef(
            id: "paletteKnife", nameEN: "Palette Knife", nameZH: "调色刮刀",
            descEN: "Flexible steel-bladed painter's palette knife from the wooden taboret cart. Can pry wax crate seals.",
            descZH: "画家推车抽屉里的钢刃木柄调色刮刀，可撬开蜡封木箱。",
            sfSymbol: "paintbrush.pointed.fill", tint: Color(red: 0.85, green: 0.78, blue: 0.70), propAsset: "prop_palette_knife"
        ),
        "turpentine": ItemDef(
            id: "turpentine", nameEN: "Turpentine", nameZH: "松节油溶剂",
            descEN: "Amber glass bottle of pure studio turpentine solvent. Dissolves dried white oil paint effortlessly.",
            descZH: "木箱里的琥珀瓶松节油溶剂，可以溶解墙上密码箱表面干涸的白色油画颜料。",
            sfSymbol: "flask.fill", tint: Color(red: 0.94, green: 0.68, blue: 0.32), propAsset: "prop_turpentine"
        ),
        "loftKey": ItemDef(
            id: "loftKey", nameEN: "Loft Key", nameZH: "阁楼铁钥匙",
            descEN: "Heavy forged-iron industrial loft exit door key recovered from the cleaned paint-splattered safe.",
            descZH: "清洗干净的墙上画室保险箱里取出的重型锻铁阁楼大门钥匙。",
            sfSymbol: "key.horizontal.fill", tint: Color(red: 0.78, green: 0.82, blue: 0.86), propAsset: "prop_loft_key"
        ),

        // Room 09 — Victorian Conservatory
        "trowel": ItemDef(
            id: "trowel", nameEN: "Trowel", nameZH: "黄铜花铲",
            descEN: "Brass-and-wood botanical hand trowel from the potting bench. Ideal for digging in planter soil.",
            descZH: "园艺台上的黄铜木柄小花铲，适合翻挖大兰花盆的泥土。",
            sfSymbol: "leaf.arrow.triangle.circlepath", tint: Color(red: 0.88, green: 0.72, blue: 0.42), propAsset: "prop_trowel"
        ),
        "ventCrank": ItemDef(
            id: "ventCrank", nameEN: "Vent Crank", nameZH: "天窗摇柄",
            descEN: "Heavy curved wrought-iron crank handle unearthed from the glazed ceramic orchid planter.",
            descZH: "从兰花盆泥土里挖出的重型锻铁齿轮摇柄，用来摇开温室玻璃天窗。",
            sfSymbol: "dial.high.fill", tint: Color(red: 0.74, green: 0.76, blue: 0.80), propAsset: "prop_vent_crank"
        ),
        "copperValve": ItemDef(
            id: "copperValve", nameEN: "Copper Valve", nameZH: "红铜水阀轮",
            descEN: "Antique round copper spigot valve wheel revealed when the conservatory vents opened.",
            descZH: "温室天窗摇开后齿轮箱下方暗格弹出的复古红铜水阀转轮。",
            sfSymbol: "circle.hexagongrid.fill", tint: Color(red: 0.88, green: 0.54, blue: 0.36), propAsset: "prop_copper_valve"
        ),
        "gateKey": ItemDef(
            id: "gateKey", nameEN: "Gate Key", nameZH: "温室铁门钥匙",
            descEN: "Ornate wrought-iron Victorian conservatory exit gate key recovered from the floating brass capsule.",
            descZH: "从大理石喷泉浮起的防水黄铜胶囊中取出的维多利亚锻铁花门钥匙。",
            sfSymbol: "key.horizontal.fill", tint: Color(red: 0.76, green: 0.84, blue: 0.78), propAsset: "prop_gate_key"
        ),

        // Room 10 — Grand Bank Vault
        "monocle": ItemDef(
            id: "monocle", nameEN: "Gold Loupe", nameZH: "金框放大镜",
            descEN: "Brass-rimmed jeweler's magnifying monocle loupe from the Bank Director's marble desk. Reads micro-coordinates.",
            descZH: "行长办公桌抽屉里的金框珠宝放大单镜，可读取金条上的微雕矩阵坐标。",
            sfSymbol: "magnifyingglass.circle.fill", tint: Color(red: 0.96, green: 0.80, blue: 0.38), propAsset: "prop_monocle"
        ),
        "keyBlade": ItemDef(
            id: "keyBlade", nameEN: "Key Blade", nameZH: "钛钢钥匙齿杆",
            descEN: "Precision-milled titanium vault key blade (missing its grip bow). Tap 🔍 to assemble once you find the Brass Key Bow!",
            descZH: "天平暗格弹出的精密钛钢金库钥匙齿杆（缺少握柄）。找到黄铜握柄后点 🔍 拼装！",
            sfSymbol: "hammer.fill", tint: Color(red: 0.78, green: 0.84, blue: 0.92), propAsset: "prop_key_blade"
        ),
        "directorCard": ItemDef(
            id: "directorCard", nameEN: "Director Card", nameZH: "行长门禁卡",
            descEN: "Sleek brushed-silver Bank Director RFID keycard from the shuttered security alcove. Disengages the vault's upper electronic bolt.",
            descZH: "安全卷帘门内取出的银色行长门禁卡，用于解除大金库顶部电子锁。",
            sfSymbol: "creditcard.and.123", tint: Color(red: 0.84, green: 0.90, blue: 0.96), propAsset: "prop_director_card"
        ),
        "keyBow": ItemDef(
            id: "keyBow", nameEN: "Key Grip Bow", nameZH: "雕花钥匙握柄",
            descEN: "Ornate solid brass vault key grip bow. Inspect the Titanium Key Blade and attach this bow to forge the Vault Master Key!",
            descZH: "雕花实心黄铜钥匙握柄！放大「钛钢钥匙齿杆」后拿起本握柄即可拼装成完整金库总钥匙！",
            sfSymbol: "crown.fill", tint: Color(red: 0.95, green: 0.78, blue: 0.38), propAsset: "prop_key_bow"
        ),
        "vaultMasterKey": ItemDef(
            id: "vaultMasterKey", nameEN: "Vault Key", nameZH: "金库总钥匙",
            descEN: "Assembled Titanium-and-Brass Grand Vault Master Key! Fits the heavy lower steel keyhole of the circular bank vault door.",
            descZH: "完整组装的钛钢黄铜金库总钥匙！可插入圆形大金库门底部的重型锁孔。",
            sfSymbol: "key.horizontal.fill", tint: Color(red: 0.98, green: 0.82, blue: 0.36), propAsset: "prop_vault_master_key"
        ),

        // Room 11 — Kyoto Zen Tea Room
        "hibashiTongs": ItemDef(
            id: "hibashiTongs", nameEN: "Hibashi Tongs", nameZH: "铁制火箸",
            descEN: "Traditional Japanese forged-iron charcoal tongs from the tokonoma alcove. Use to rake glowing binchotan coals beneath the iron kettle.",
            descZH: "壁龛木架上的传统日式锻铁火箸，用来拨起炭火烧沸铁壶产生水蒸气。",
            sfSymbol: "flame.fill", tint: Color(red: 0.68, green: 0.72, blue: 0.76), propAsset: "prop_hibashi_tongs"
        ),
        "fusumaKey": ItemDef(
            id: "fusumaKey", nameEN: "Fusuma Key", nameZH: "桧木暗锁匙",
            descEN: "Traditional iron-and-hinoki sliding door mortise key unlocked from the kaya Go table.",
            descZH: "从榧木围棋桌密码抽屉弹出的传统铁木推拉门暗锁钥匙。",
            sfSymbol: "key.horizontal.fill", tint: Color(red: 0.84, green: 0.68, blue: 0.44), propAsset: "prop_fusuma_key"
        ),

        // Room 12 — Venice Opera Dressing Room
        "mirrorWrench": ItemDef(
            id: "mirrorWrench", nameEN: "Mirror Wrench", nameZH: "黄铜镜铰扳手",
            descEN: "Ornate Venetian antique brass spanner freed from the untangled silk corset. Loosens the seized vanity mirror hinges.",
            descZH: "解开丝带束腰后取出的威尼斯复古黄铜扳手，用于松开三折化妆镜卡死的铜铰链。",
            sfSymbol: "wrench.fill", tint: Color(red: 0.92, green: 0.76, blue: 0.40), propAsset: "prop_mirror_wrench"
        ),
        "stageKey": ItemDef(
            id: "stageKey", nameEN: "Stage Key", nameZH: "歌剧舞台金钥匙",
            descEN: "Baroque gilded gold Venetian opera backstage key recovered from inside the carnival wall mask.",
            descZH: "从威尼斯面具密码盒里取出的巴洛克镀金后台大门钥匙。",
            sfSymbol: "key.horizontal.fill", tint: Color(red: 0.98, green: 0.82, blue: 0.36), propAsset: "prop_stage_key"
        ),

        // Room 13 — 1950s Cinema Projection Booth
        "tornReel": ItemDef(
            id: "tornReel", nameEN: "Snapped Reel", nameZH: "断裂 35mm 胶片盘",
            descEN: "Vintage aluminum 35mm reel with 4 snapped film strips. Tap 🔍 and splice with Acetone Splice Kit!",
            descZH: "四段断裂的 35mm 胶片盘！点 🔍 放大后，拿起「胶水剪接器」对齐声轨并按边码粘接！",
            sfSymbol: "film.fill", tint: Color(red: 0.82, green: 0.86, blue: 0.92), propAsset: "prop_torn_reel"
        ),
        "spliceKit": ItemDef(
            id: "spliceKit", nameEN: "Splice Kit", nameZH: "胶水剪接器",
            descEN: "Amber bottle of acetone film cement and steel splicer block. Inspect Snapped Reel to cement the 4 strips!",
            descZH: "琥珀瓶丙酮胶片胶水与钢制剪接台。放大「断裂胶片盘」后拿起本工具即可粘接修补！",
            sfSymbol: "scissors", tint: Color(red: 0.90, green: 0.62, blue: 0.30), propAsset: "prop_splice_kit"
        ),
        "repairedReel": ItemDef(
            id: "repairedReel", nameEN: "Spliced Reel", nameZH: "修复放映胶片盘",
            descEN: "Cleanly spliced 35mm feature reel (K+0048→0096, 16 frames/ft). Mount onto the Simplex projector upper spindle!",
            descZH: "已按序粘接修复的 35mm 正片胶片盘（每英尺 16 帧），可装上放映机主轴放映！",
            sfSymbol: "film.circle.fill", tint: Color(red: 0.56, green: 0.92, blue: 0.72), propAsset: "prop_repaired_reel"
        ),
        "boothKey": ItemDef(
            id: "boothKey", nameEN: "Booth Key", nameZH: "放映室防火门钥匙",
            descEN: "Heavy steel fire-door deadbolt key dropped into the projector take-up tray once the reel rolled.",
            descZH: "放映机转动后落入收片槽的重型钢制防火门钥匙。",
            sfSymbol: "key.horizontal.fill", tint: Color(red: 0.84, green: 0.88, blue: 0.94), propAsset: "prop_silver_key"
        ),

        // Room 14 — Alpine Cable-Car Control Room
        "heatGun": ItemDef(
            id: "heatGun", nameEN: "220V Heat Gun", nameZH: "220V 工业热风枪",
            descEN: "Vintage red industrial electric heat gun. Plug into a powered 220V outlet to melt thick Alpine ice off locks.",
            descZH: "复古红色工业电热风枪。接通 220V 供电后即可吹化大门挂锁上的坚冰！",
            sfSymbol: "wind.snow", tint: Color(red: 0.92, green: 0.34, blue: 0.30), propAsset: "prop_heat_gun"
        ),
        "stationKey": ItemDef(
            id: "stationKey", nameEN: "Hatch Key", nameZH: "缆车站舱门钥匙",
            descEN: "Heavy brass storm-padlock key unlocked from the Alpine steel utility locker via Morse code 4927.",
            descZH: "通过摩斯密码 4927 从钢制工具柜取出的雪峰舱门挂锁钥匙。",
            sfSymbol: "key.fill", tint: Color(red: 0.94, green: 0.78, blue: 0.40), propAsset: "prop_padlock_key"
        ),

        // Room 15 — Victorian Letterpress Printshop
        "dryBrayer": ItemDef(
            id: "dryBrayer", nameEN: "Dry Brayer", nameZH: "干橡胶油墨滚筒",
            descEN: "Clean pale-rubber letterpress brayer roller unlocked from the KERN typecase. Tap 🔍 and ink with Ink Tin!",
            descZH: "打开 KERN 活字柜取出的干橡胶滚筒。点 🔍 放大后拿起「印刷黑墨盒」蘸墨！",
            sfSymbol: "paintbrush.fill", tint: Color(red: 0.88, green: 0.78, blue: 0.62), propAsset: "prop_dry_brayer"
        ),
        "inkTin": ItemDef(
            id: "inkTin", nameEN: "Black Ink Tin", nameZH: "印刷黑墨盒",
            descEN: "Open tin of glossy black Fleet Street letterpress ink. Inspect Dry Brayer and roll it in ink!",
            descZH: "一罐乌黑发亮的舰队街活字印刷油墨。放大干橡胶滚筒后拿起墨盒即可蘸墨！",
            sfSymbol: "drop.fill", tint: Color(red: 0.56, green: 0.60, blue: 0.66), propAsset: "prop_ink_tin"
        ),
        "inkedBrayer": ItemDef(
            id: "inkedBrayer", nameEN: "Inked Brayer", nameZH: "蘸墨滚筒",
            descEN: "Rubber printmaking brayer freshly coated in glossy black ink. Roll across the Albion proof press copper plate!",
            descZH: "已均匀裹满黑油墨的印刷滚筒，可滚涂在阿尔比恩手扳印刷机铜版上印制清样！",
            sfSymbol: "paintbrush.pointed.fill", tint: Color(red: 0.45, green: 0.85, blue: 0.68), propAsset: "prop_inked_brayer"
        ),
        "shopKey": ItemDef(
            id: "shopKey", nameEN: "Shop Key", nameZH: "印刷坊铁门钥匙",
            descEN: "Heavy Victorian forged-iron carriage door key released by the Albion press counterweight catch.",
            descZH: "拉动印刷机手柄后从配重卡扣弹出的维多利亚锻铁大门钥匙。",
            sfSymbol: "key.horizontal.fill", tint: Color(red: 0.78, green: 0.80, blue: 0.84), propAsset: "prop_loft_key"
        ),

        // Room 16 — Sahara Cartographer's Tent
        "compassNeedle": ItemDef(
            id: "compassNeedle", nameEN: "Compass Needle", nameZH: "磁化罗盘指针",
            descEN: "Precision blued-steel and brass diamond compass needle from the expedition trunk. Seat onto the azimuth pedestal pivot.",
            descZH: "从探险皮箱里取出的蓝钢黄铜磁化指针，可装上方位罗盘中心宝石轴。",
            sfSymbol: "safari.fill", tint: Color(red: 0.42, green: 0.68, blue: 0.96), propAsset: "prop_compass_needle"
        ),
        "campKey": ItemDef(
            id: "campKey", nameEN: "Oasis Key", nameZH: "绿洲营门钥匙",
            descEN: "Antique brass oasis pavilion exit key popped from the compass pedestal drawer after magnetic alignment.",
            descZH: "校对三组磁方位角后从罗盘底座抽屉弹出的绿洲营门黄铜钥匙。",
            sfSymbol: "key.fill", tint: Color(red: 0.95, green: 0.79, blue: 0.42), propAsset: "prop_chest_key"
        ),

        // Room 17 — Deep-Sea Bathysphere Pod
        "shearPin": ItemDef(
            id: "shearPin", nameEN: "Shear Pin", nameZH: "高强钢剪切销",
            descEN: "Machined stainless-steel shear pin bolt from the hydrographer desk. Locks a cast-iron hatch wheel onto its hub!",
            descZH: "测绘台上的不锈钢剪切销，找到铸铁手轮后放大手轮并插入锁死！",
            sfSymbol: "bolt.horizontal.fill", tint: Color(red: 0.82, green: 0.86, blue: 0.90), propAsset: "prop_shear_pin"
        ),
        "hatchWheel": ItemDef(
            id: "hatchWheel", nameEN: "Hatch Wheel", nameZH: "铸铁舱门手轮",
            descEN: "Heavy cast-iron 4-spoke submarine wheel (missing its center shear pin). Tap 🔍 and insert Shear Pin!",
            descZH: "重型四辐铸铁水密门手轮（缺少中心锁销）。点 🔍 放大后拿起「剪切销」组装！",
            sfSymbol: "circle.dotted.circle", tint: Color(red: 0.68, green: 0.72, blue: 0.76), propAsset: "prop_hatch_wheel"
        ),
        "assembledWheel": ItemDef(
            id: "assembledWheel", nameEN: "Pinned Wheel", nameZH: "装销水密手轮",
            descEN: "Complete Pinned Hydraulic Hatch Wheel ready to mount onto the bathysphere's splined bulkhead spindle!",
            descZH: "已锁紧剪切销的完整铸铁水密手轮，可装上潜水球圆形舱门花键轴旋开逃生！",
            sfSymbol: "gearshape.circle.fill", tint: Color(red: 0.40, green: 0.92, blue: 0.70), propAsset: "prop_assembled_wheel"
        ),

        // Room 18 — Gothic Cathedral Bell Tower
        "louvreCrank": ItemDef(
            id: "louvreCrank", nameEN: "Louvre Crank", nameZH: "锻铁百叶摇柄",
            descEN: "Heavy wrought-iron square-drive crank from the bell-tower winch ledge. Opens the stained-glass storm louvre.",
            descZH: "钟楼绞盘台上的重型锻铁摇柄，用来摇开玫瑰花窗防风铁百叶。",
            sfSymbol: "dial.high.fill", tint: Color(red: 0.76, green: 0.78, blue: 0.82), propAsset: "prop_vent_crank"
        ),
        "counterweight": ItemDef(
            id: "counterweight", nameEN: "Lead Weight", nameZH: "八角铅配重块",
            descEN: "Heavy antique cast-lead octagonal bell-tower counterweight dropped after ringing 4-1-5-3-2. Hook to the trapdoor pulley!",
            descZH: "按序敲响五口古钟后落下的八角铅配重块，挂到地窖活板门滑轮钩上即可拉起逃生！",
            sfSymbol: "scalemass.fill", tint: Color(red: 0.66, green: 0.70, blue: 0.76), propAsset: "prop_counterweight"
        ),

        // Room 19 — Silver-Halide Darkroom
        "blankPaper": ItemDef(
            id: "blankPaper", nameEN: "Photo Paper", nameZH: "未曝光相纸",
            descEN: "Unexposed 8×10 silver-halide photographic paper from the light-tight box. Expose under the Durst enlarger at exact lens height & time!",
            descZH: "暗箱里取出的未曝光 8×10 银盐相纸，需在放大机下以精确像距与时间曝光！",
            sfSymbol: "doc.fill", tint: Color(red: 0.94, green: 0.92, blue: 0.86), propAsset: "prop_blank_paper"
        ),
        "exposedPaper": ItemDef(
            id: "exposedPaper", nameEN: "Exposed Sheet", nameZH: "潜影相纸",
            descEN: "Latent silver-halide sheet exposed under the enlarger. Immerse strictly in Developer → Stop Bath → Fixer!",
            descZH: "已曝光的潜影相纸，必须严格按「显影液 → 停显液 → 定影液」顺序浸洗才能显影！",
            sfSymbol: "photo.fill", tint: Color(red: 0.88, green: 0.56, blue: 0.42), propAsset: "prop_exposed_paper"
        ),

        // Room 20 — Orbital Space Station Airlock
        "blueKey": ItemDef(
            id: "blueKey", nameEN: "Blue Flight Key", nameZH: "蓝色指令钥匙",
            descEN: "Anodized cobalt-blue orbital launch-authorization key released by the IEEE Boolean logic circuit.",
            descZH: "通过 IEEE 布尔逻辑电路解锁弹出的钴蓝色轨道指令钥匙，用于气闸双钥匙左侧锁孔。",
            sfSymbol: "key.fill", tint: Color(red: 0.34, green: 0.64, blue: 0.98), propAsset: "prop_blue_key"
        ),
        "goldKey": ItemDef(
            id: "goldKey", nameEN: "Gold Flight Key", nameZH: "金色气压钥匙",
            descEN: "Machined gold-anodized orbital equalization key released once the 3-gas Dalton manifold hit 21/75/4.",
            descZH: "道尔顿三轴混气校准至 21/75/4 后弹出的阳极金气压钥匙，用于气闸双钥匙右侧锁孔。",
            sfSymbol: "key.fill", tint: Color(red: 0.96, green: 0.80, blue: 0.34), propAsset: "prop_gold_key"
        ),

        // Room 21 — Florentine Master Luthier's Workshop
        "brassCaliper": ItemDef(
            id: "brassCaliper", nameEN: "Brass Caliper", nameZH: "黄铜游标卡尺",
            descEN: "Antique Florentine brass vernier caliper freed from the hide-glue clamps. Measures F-hole height-to-width ratios.",
            descZH: "按序松开木胶夹后取出的佛罗伦萨黄铜游标卡尺，用于精确测量四把提琴的 F 孔高宽比。",
            sfSymbol: "ruler.fill", tint: Color(red: 0.92, green: 0.76, blue: 0.40), propAsset: "prop_brass_caliper"
        ),
        "luthierKey": ItemDef(
            id: "luthierKey", nameEN: "Atelier Key", nameZH: "琴坊大门钥匙",
            descEN: "Hand-forged Florentine brass mortise key recovered from the Stradivarius case lockbox.",
            descZH: "从制琴大师密码盒里取出的佛罗伦萨黄铜大门钥匙。",
            sfSymbol: "key.horizontal.fill", tint: Color(red: 0.95, green: 0.78, blue: 0.42), propAsset: "prop_atelier_key"
        ),

        // Room 22 — Imperial Toxicology Archive
        "litmusKit": ItemDef(
            id: "litmusKit", nameEN: "Litmus Vial", nameZH: "石蕊试剂管",
            descEN: "Glass dropper vial of universal pH litmus reagent from the Habsburg ledger drawer. Reveals hidden pH hues of the 4 poisons.",
            descZH: "帝国药典抽屉里找到的通用石蕊酸碱指示剂，滴入四瓶毒液可显色区分 pH 强弱顺序。",
            sfSymbol: "testtube.2", tint: Color(red: 0.64, green: 0.44, blue: 0.92), propAsset: "prop_litmus_vial"
        ),
        "archiveKey": ItemDef(
            id: "archiveKey", nameEN: "Archive Key", nameZH: "档案室铁钥匙",
            descEN: "Heavy wrought-iron Habsburg imperial archive exit key unlocked from the apothecary chest.",
            descZH: "破解皇室药衡换算密码后从铁木药柜弹出的档案室重型铁钥匙。",
            sfSymbol: "key.horizontal.fill", tint: Color(red: 0.80, green: 0.76, blue: 0.70), propAsset: "prop_cellar_key"
        ),

        // Room 23 — Vienna Concert Pianist's Salon
        "tuningHook": ItemDef(
            id: "tuningHook", nameEN: "Tuning Hook", nameZH: "调音扳钩",
            descEN: "Ebony-and-steel Bösendorfer piano tuning hammer & damper hook from the metronome cabinet. Unlatches the locked fallboard.",
            descZH: "节拍器底座弹出的乌木钢制钢琴调音扳钩，用来挑开锁住的博兰斯勒三角钢琴琴盖。",
            sfSymbol: "music.note", tint: Color(red: 0.84, green: 0.78, blue: 0.66), propAsset: "prop_tuning_hook"
        ),
        "salonKey": ItemDef(
            id: "salonKey", nameEN: "Salon Key", nameZH: "琴厅镀金钥匙",
            descEN: "Rococo gilded bronze salon exit key released from the grand piano's hidden resonance drawer.",
            descZH: "在三角钢琴弹奏正确五音旋律后从共鸣箱暗格弹出的洛可可镀金大门钥匙。",
            sfSymbol: "key.horizontal.fill", tint: Color(red: 0.98, green: 0.82, blue: 0.38), propAsset: "prop_stage_key"
        ),

        // Room 24 — Roman Sculptor's Marble Studio
        "counterBar": ItemDef(
            id: "counterBar", nameEN: "Iron Weight", nameZH: "6kg 铸铁配重",
            descEN: "Stamped 6 kg cast-iron sculptor's counterweight unlocked via the Golden Ratio dividers. Hang at the exact lever notch to lift 18 kg!",
            descZH: "黄金分割密码箱里取出的 6 kg 铸铁配重块，挂在杠杆正确刻度处可撬起 18 kg 石门栓！",
            sfSymbol: "scalemass.fill", tint: Color(red: 0.68, green: 0.72, blue: 0.78), propAsset: "prop_counter_bar"
        ),
        "studioKey": ItemDef(
            id: "studioKey", nameEN: "Courtyard Key", nameZH: "雕塑庭院钥匙",
            descEN: "Heavy Roman forged-iron courtyard gate key freed once the marble lintel bolt lifted.",
            descZH: "杠杆撬起 18 kg 大理石门栓后露出的罗马锻铁庭院钥匙。",
            sfSymbol: "key.horizontal.fill", tint: Color(red: 0.78, green: 0.84, blue: 0.80), propAsset: "prop_gate_key"
        ),

        // Room 25 — Fabergé Imperial Jeweler's Vault
        "eggPinion": ItemDef(
            id: "eggPinion", nameEN: "Gold Pinion", nameZH: "法贝热金齿轮",
            descEN: "Micro-milled 24K gold winding pinion recovered from the Guilloché enamel bench. Attach to the Imperial Egg Key Stem!",
            descZH: "珐琅工作台找到的 24K 金微雕驱动齿轮，放大「蛋钥匙主轴」后拿起本齿轮拼装！",
            sfSymbol: "gearshape.fill", tint: Color(red: 0.98, green: 0.82, blue: 0.34), propAsset: "prop_egg_pinion"
        ),
        "eggStem": ItemDef(
            id: "eggStem", nameEN: "Egg Key Stem", nameZH: "蛋钥匙主轴",
            descEN: "Jeweled platinum Fabergé winding stem (missing its gold pinion gear). Tap 🔍 and attach the Gold Pinion!",
            descZH: "缺少末端齿轮的铂金法贝热上链主轴。点 🔍 放大后拿起「法贝热金齿轮」拼装！",
            sfSymbol: "key.viewfinder", tint: Color(red: 0.86, green: 0.90, blue: 0.96), propAsset: "prop_egg_stem"
        ),
        "eggGearKey": ItemDef(
            id: "eggGearKey", nameEN: "Egg Wind Key", nameZH: "完整蛋形上链匙",
            descEN: "Assembled Imperial Fabergé Gear Key! Wind the jeweled egg on the display pedestal to pop its secret assay lid.",
            descZH: "完整组装的皇家法贝热齿轮上链匙！插进展示台彩蛋底座即可旋开暗盖。",
            sfSymbol: "crown.fill", tint: Color(red: 0.98, green: 0.84, blue: 0.40), propAsset: "prop_egg_gear_key"
        ),
        "fabergeKey": ItemDef(
            id: "fabergeKey", nameEN: "Vault Key", nameZH: "皇家金库钥匙",
            descEN: "Heavy Romanov gilt-steel vault exit key unlocked via the 24K weighted-alloy karat wheel.",
            descZH: "破解四组加权 K 金纯度轮盘后取出的圣彼得堡皇家金库大门钥匙。",
            sfSymbol: "key.horizontal.fill", tint: Color(red: 0.98, green: 0.80, blue: 0.32), propAsset: "prop_faberge_key"
        ),

        // Room 26 — Murano Glassblower's Furnace
        "blowpipe": ItemDef(
            id: "blowpipe", nameEN: "Iron Blowpipe", nameZH: "穆拉诺吹玻璃铁管",
            descEN: "Long hollow Venetian steel punty & blowpipe cooled beside the annealing kiln. Reach into the prism niche safely.",
            descZH: "退火窑旁冷却的威尼斯长钢吹管，用来钩取高温窑架上的棱镜插销或拨动护栅。",
            sfSymbol: "wand.and.stars", tint: Color(red: 0.78, green: 0.82, blue: 0.88), propAsset: "prop_blowpipe"
        ),
        "canalKey": ItemDef(
            id: "canalKey", nameEN: "Canal Gate Key", nameZH: "运河铁门钥匙",
            descEN: "Salt-weathered Venetian forged-iron canal dock key released by the Murano RGB prism lockbox.",
            descZH: "破解穆拉诺 RGB 三色棱镜加色密码后弹出的威尼斯运河码头铁门钥匙。",
            sfSymbol: "key.horizontal.fill", tint: Color(red: 0.76, green: 0.82, blue: 0.86), propAsset: "prop_loft_key"
        ),

        // Room 27 — Oxford Medieval Chained Scriptorium
        "claspPin": ItemDef(
            id: "claspPin", nameEN: "Brass Clasp Pin", nameZH: "黄铜书扣插销",
            descEN: "Tapered medieval brass codex clasp pin hidden inside the oak reading lectin. Releases the chained illuminated folio.",
            descZH: "橡木讲台暗格里藏着的锥形黄铜书扣插销，可解开铁链锁住的泥金手抄本。",
            sfSymbol: "pin.fill", tint: Color(red: 0.90, green: 0.74, blue: 0.40), propAsset: "prop_clasp_pin"
        ),
        "scriptoriumKey": ItemDef(
            id: "scriptoriumKey", nameEN: "Cloister Key", nameZH: "修道院大门钥匙",
            descEN: "Heavy Gothic oak-and-iron cloister door key recovered from the VEIL reliquary casket.",
            descZH: "拼出圣物匣密文 VEIL 后取出的牛津哥特修道院铁木大门钥匙。",
            sfSymbol: "key.horizontal.fill", tint: Color(red: 0.84, green: 0.68, blue: 0.44), propAsset: "prop_fusuma_key"
        ),

        // Room 28 — Dutch East India Cartography Hall
        "sextantArm": ItemDef(
            id: "sextantArm", nameEN: "Sextant Arm", nameZH: "黄铜六分仪游标臂",
            descEN: "Engraved brass Vernier index arm with index mirror from the VOC teak chest. Mount onto the brass sextant to sight the equinox sun!",
            descZH: "东印度公司柚木箱里找到的黄铜六分仪游标臂，装上六分仪即可观测春分太阳高度角！",
            sfSymbol: "angle", tint: Color(red: 0.94, green: 0.78, blue: 0.40), propAsset: "prop_sextant_arm"
        ),
        "harborKey": ItemDef(
            id: "harborKey", nameEN: "Harbor Key", nameZH: "港口大厅总钥匙",
            descEN: "Massive VOC brass-and-iron Amsterdam harbor gate key unlocked by dead-reckoning coordinates 6031.",
            descZH: "推算春分天文定位与航迹坐标 6031 后从航海仪宝箱取出的阿姆斯特丹港口大门钥匙。",
            sfSymbol: "key.horizontal.fill", tint: Color(red: 0.96, green: 0.80, blue: 0.42), propAsset: "prop_harbor_key"
        ),

        // Room 29 — The Iron Horse Cab
        "brassTongs": ItemDef(
            id: "brassTongs", nameEN: "Forged Coal Tongs", nameZH: "锻铁火钳",
            descEN: "Heavy forged locomotive fireman tongs from the coal bunker. Inspect the Cobalt-Glazed Tin Plate to grip it safely for firebox heating.",
            descZH: "煤斗旁的锻铁司炉火钳。点「钴釉铁片」🔍 夹紧后方可安全伸入火箱烘烤显字。",
            sfSymbol: "flame.fill", tint: Color(red: 0.70, green: 0.73, blue: 0.78), propAsset: "prop_hibashi_tongs"
        ),
        "tinPlate": ItemDef(
            id: "tinPlate", nameEN: "Cobalt-Glazed Tin Plate", nameZH: "钴釉铁片",
            descEN: "Baldwin workshop plate stamped \"COBALT-GLAZE TALLY — LEGIBLE AT 400°F\". Tap 🔍 and grip it with Forged Coal Tongs before holding over coals!",
            descZH: "刻有「钴釉铭片——400°F 显影」的铁片。先点 🔍 用锻铁火钳夹持再入炉烘烤！",
            sfSymbol: "rectangle.inset.filled", tint: Color(red: 0.42, green: 0.62, blue: 0.90), propAsset: "prop_tin_plate"
        ),
        "tongsWithPlate": ItemDef(
            id: "tongsWithPlate", nameEN: "Tongs Gripping Plate", nameZH: "火钳夹持的铁片",
            descEN: "Cobalt-Glazed Tin Plate gripped securely in Forged Coal Tongs. Open the cast-iron firebox damper and heat it over the anthracite coals!",
            descZH: "已用锻铁火钳稳稳夹紧的钴釉铁片，打开火箱炉门伸入炽炭上方烘烤显影！",
            sfSymbol: "flame.circle.fill", tint: Color(red: 0.98, green: 0.56, blue: 0.24), propAsset: "prop_tongs_plate"
        ),
        "detentKey": ItemDef(
            id: "detentKey", nameEN: "Quadrant Detent Key", nameZH: "黄铜节气阀棘齿键",
            descEN: "Machined brass throttle pawl detent key ejected from the pressurized steam locker. Seat it in the 8-notch brass throttle quadrant.",
            descZH: "锅炉达标后从蒸汽暗盒弹出的黄铜棘齿键，插入 8 档节气阀扇形盘解锁档位拉杆。",
            sfSymbol: "key.fill", tint: Color(red: 0.94, green: 0.78, blue: 0.38), propAsset: "prop_detent_key"
        ),

        // Room 30 — The Airship Control Car
        "valveHandle": ItemDef(
            id: "valveHandle", nameEN: "Ballast Valve Lever", nameZH: "硬铝压载水阀柄",
            descEN: "Riveted duralumin ballast dump lever from the chart table. Fit onto missing Station B3 spindle to level the Zeppelin.",
            descZH: "海图桌上的硬铝压载水阀柄，装上 B3 号压载站阀轴即可操作全艇配平。",
            sfSymbol: "wrench.fill", tint: Color(red: 0.80, green: 0.85, blue: 0.92), propAsset: "prop_vent_crank"
        ),
        "spokePin": ItemDef(
            id: "spokePin", nameEN: "Rudder Spoke Pin", nameZH: "黄铜舵轮插销",
            descEN: "Machined brass rudder wheel spoke pin recovered from the leveled barometer housing. Combine with Rudder Clutch Gear Collar!",
            descZH: "飞艇配平后从气压计盒取出的黄铜舵轮插销，与方向舵离合齿圈拼装成离合钥匙！",
            sfSymbol: "pin.fill", tint: Color(red: 0.92, green: 0.76, blue: 0.40), propAsset: "prop_spoke_pin"
        ),
        "gearCollar": ItemDef(
            id: "gearCollar", nameEN: "Rudder Gear Collar", nameZH: "方向舵离合齿圈",
            descEN: "Bronze transverse-bore rudder clutch collar unlocked from the 3-leg barometric drum box. Tap 🔍 and thread Brass Rudder Spoke Pin!",
            descZH: "解开三段气压密码筒取出的方向舵离合齿圈。点 🔍 穿入黄铜舵轮插销即可成型！",
            sfSymbol: "gearshape.fill", tint: Color(red: 0.86, green: 0.68, blue: 0.36), propAsset: "prop_brass_gear"
        ),
        "rudderLockKey": ItemDef(
            id: "rudderLockKey", nameEN: "Rudder Clutch Key", nameZH: "方向舵离合钥匙",
            descEN: "Assembled Zeppelin rudder clutch key. Insert into the mahogany rudder wheel central hub and spin hard starboard!",
            descZH: "拼装完成的齐柏林方向舵离合钥匙，插入中央舵轮轴心并打满右舵解锁龙骨走廊舱门！",
            sfSymbol: "key.horizontal.fill", tint: Color(red: 0.96, green: 0.80, blue: 0.42), propAsset: "prop_rudder_key"
        ),

        // Room 31 — The Grand Liner Bridge
        "brassWingnut": ItemDef(
            id: "brassWingnut", nameEN: "Binnacle Wingnut", nameZH: "黄铜罗经蝶形螺母",
            descEN: "Solid brass marine binnacle retaining wingnut from the signal flag locker. Combine with the Kelvin Soft-Iron Sphere!",
            descZH: "信号旗柜旁的黄铜罗经蝶形螺母，与开尔文软铁校正球旋紧组装成磁差校正器！",
            sfSymbol: "bolt.circle.fill", tint: Color(red: 0.94, green: 0.78, blue: 0.38), propAsset: "prop_brass_wingnut"
        ),
        "softIronBall": ItemDef(
            id: "softIronBall", nameEN: "Kelvin Iron Sphere", nameZH: "开尔文软铁校正球",
            descEN: "Painted cast soft-iron quadrantal compensator sphere unlocked from the Chadburn telegraph. Tap 🔍 and fasten the Brass Wingnut!",
            descZH: "敲响车钟顺序后从底座取出的开尔文软铁校正球。点 🔍 旋上黄铜蝶形螺母！",
            sfSymbol: "circle.fill", tint: Color(red: 0.42, green: 0.48, blue: 0.56), propAsset: "prop_kelvin_ball"
        ),
        "assembledKelvinBall": ItemDef(
            id: "assembledKelvinBall", nameEN: "Kelvin Compensator", nameZH: "磁差校正球组件",
            descEN: "Assembled Kelvin soft-iron sphere with brass retaining wingnut. Bolt onto the empty starboard binnacle bracket!",
            descZH: "装配螺母完毕的开尔文磁差校正球，装上黄铜罗经箱右舷空支架掀开罗经罩！",
            sfSymbol: "safari.fill", tint: Color(red: 0.54, green: 0.88, blue: 0.70), propAsset: "prop_kelvin_mounted"
        ),
        "wingDoorKey": ItemDef(
            id: "wingDoorKey", nameEN: "Bridge Wing Key", nameZH: "翼桥水密门钥匙",
            descEN: "Heavy brass North Atlantic watertight bridge-wing door key released by aligning the binnacle pelorus ring.",
            descZH: "校准罗经方位环后弹出的远洋邮轮翼桥水密门黄铜钥匙。",
            sfSymbol: "key.horizontal.fill", tint: Color(red: 0.96, green: 0.80, blue: 0.42), propAsset: "prop_harbor_key"
        ),

        // Room 32 — The Art-Deco Broadcast Booth
        "splicingFoil": ItemDef(
            id: "splicingFoil", nameEN: "Splicing Foil", nameZH: "铝箔磁带接驳条",
            descEN: "Conductive 45° diagonal aluminum broadcast splicing foil from the editing desk. Flip the torn tape head-in before bonding!",
            descZH: "剪辑台上的 45° 斜切铝箔磁带接驳条。先将倒卷断带首尾翻转再粘接！",
            sfSymbol: "scissors", tint: Color(red: 0.82, green: 0.86, blue: 0.92), propAsset: "prop_splicing_foil"
        ),
        "tornTape": ItemDef(
            id: "tornTape", nameEN: "Tail-Out Tape Strip", nameZH: "倒卷断裂醋酸磁带",
            descEN: "Snapped oxide master tape stamped \"◄ TAIL-OUT REEL\" with backward cue pulses \"5 · 8 · 9\". Tap 🔍 to flip head-in & splice with Aluminum Foil!",
            descZH: "印有「◄ TAIL-OUT」倒卷标记与反向脉冲「5 · 8 · 9」的断带。点 🔍 翻转首尾后用铝箔条接驳！",
            sfSymbol: "recordingtape", tint: Color(red: 0.72, green: 0.56, blue: 0.44), propAsset: "prop_torn_tape"
        ),
        "splicedTape": ItemDef(
            id: "splicedTape", nameEN: "Spliced Master Tape", nameZH: "翻转接驳后的母带",
            descEN: "Head-in restored master acetate tape bonded cleanly at 45°. Thread across the chrome dual-reel recorder heads and press PLAY!",
            descZH: "翻转并 45° 接驳完毕的正向母带，装上双盘录音机磁头按播放读取示波器载频！",
            sfSymbol: "recordingtape.circle.fill", tint: Color(red: 0.48, green: 0.88, blue: 0.68), propAsset: "prop_spliced_tape"
        ),
        "interlockPlug": ItemDef(
            id: "interlockPlug", nameEN: "ON-AIR Interlock Plug", nameZH: "胶木联锁安全插头",
            descEN: "Bakelite broadcast studio electromagnetic interlock plug released once ON-AIR extinguished. Insert & twist 90° on the acoustic door!",
            descZH: "ON-AIR 熄灭后从控制台弹出的胶木联锁安全插头，插入隔音门插座右旋 90° 断磁开门！",
            sfSymbol: "powerplug.fill", tint: Color(red: 0.92, green: 0.42, blue: 0.34), propAsset: "prop_interlock_plug"
        ),

        // Room 33 — The Subterranean Signal Box
        "deadmanGrip": ItemDef(
            id: "deadmanGrip", nameEN: "Deadman T-Grip", nameZH: "胶木司机制动握柄",
            descEN: "Heavy bakelite motorman deadman T-handle from the timetable inspection tray. Twist-lock onto the Steel Deadman Key Shank!",
            descZH: "时刻表巡检盘里的胶木司机制动 T 形握柄，与精钢制动钥匙杆旋锁拼装！",
            sfSymbol: "hammer.fill", tint: Color(red: 0.58, green: 0.46, blue: 0.40), propAsset: "prop_deadman_grip"
        ),
        "deadmanShank": ItemDef(
            id: "deadmanShank", nameEN: "Deadman Key Shank", nameZH: "精钢制动钥匙杆",
            descEN: "Machined steel subway deadman lock shank ejected from the Armstrong interlocking frame. Tap 🔍 and lock on the Bakelite T-Grip!",
            descZH: "扳道联锁机框弹出的精钢制动钥匙杆。点 🔍 套上胶木 T 形握柄旋紧组装！",
            sfSymbol: "key.viewfinder", tint: Color(red: 0.78, green: 0.84, blue: 0.90), propAsset: "prop_key_blade"
        ),
        "deadmanBrakeKey": ItemDef(
            id: "deadmanBrakeKey", nameEN: "Deadman Master Key", nameZH: "司机制动总钥匙",
            descEN: "Spring-collared motorman deadman brake master key. Insert into the riveted steel signal-tower exit door and depress to turn!",
            descZH: "组装完成的司机制动总钥匙，插入铆接钢门锁芯按压顺时针旋转！",
            sfSymbol: "key.horizontal.fill", tint: Color(red: 0.94, green: 0.76, blue: 0.38), propAsset: "prop_deadman_key"
        ),

        // Room 34 — The Hydro Turbine Hall
        "busFuse": ItemDef(
            id: "busFuse", nameEN: "Copper Bus Fuse", nameZH: "重型紫铜母线熔丝",
            descEN: "High-amperage ceramic-and-copper generator bus cartridge fuse unlocked by balancing the 3 turbine penstocks. Snap into the Breaker Lever!",
            descZH: "水轮机三闸配平后从油柜取出的重型紫铜熔断器，卡入绝缘断路器操作柄！",
            sfSymbol: "bolt.fill", tint: Color(red: 0.94, green: 0.62, blue: 0.36), propAsset: "prop_bus_fuse"
        ),
        "breakerHandle": ItemDef(
            id: "breakerHandle", nameEN: "Insulated Breaker Lever", nameZH: "绝缘断路器操作柄",
            descEN: "Phenolic high-voltage oil-breaker knife lever released by the Westinghouse synchroscope. Tap 🔍 and snap in the Copper Bus Fuse!",
            descZH: "同期表提前角校准后弹出的绝缘断路器操作柄。点 🔍 装入重型紫铜母线熔丝！",
            sfSymbol: "switch.2", tint: Color(red: 0.82, green: 0.44, blue: 0.32), propAsset: "prop_breaker_handle"
        ),
        "fusedBreakerArm": ItemDef(
            id: "fusedBreakerArm", nameEN: "Fused Breaker Arm", nameZH: "装熔丝断路器拉杆",
            descEN: "Fully fused high-voltage grid-tie breaker arm. Seat downward in the slate knife-switch jaws and throw UP to SYNCH-CLOSED!",
            descZH: "装妥熔丝的高压断路器拉杆，卡入石板刀闸并向上合闸并网解锁大门！",
            sfSymbol: "bolt.shield.fill", tint: Color(red: 0.44, green: 0.90, blue: 0.68), propAsset: "prop_fused_breaker"
        ),

        // Room 35 — The Fresnel Lantern Crown
        "wickCartridge": ItemDef(
            id: "wickCartridge", nameEN: "Cotton Wick Cartridge", nameZH: "煤油棉芯灯筒",
            descEN: "Multi-ring woven cotton kerosene wick cartridge from the lighthouse oil bench. Bayonet-lock into the Fluted Brass Lamp Chimney!",
            descZH: "灯塔油台上的多层棉芯煤油灯筒，卡入棱纹黄铜灯罩筒组成阿甘德灯头！",
            sfSymbol: "flame", tint: Color(red: 0.92, green: 0.86, blue: 0.72), propAsset: "prop_wick_cartridge"
        ),
        "brassChimney": ItemDef(
            id: "brassChimney", nameEN: "Brass Lamp Chimney", nameZH: "棱纹黄铜灯罩筒",
            descEN: "Fluted brass Argand draft chimney from the almanac desk. Tap 🔍 and lock the Kerosene Cotton Wick Cartridge inside!",
            descZH: "航海历书桌上的棱纹黄铜灯罩筒。点 🔍 旋入煤油棉芯灯筒拼装完整灯头！",
            sfSymbol: "lamp.table.fill", tint: Color(red: 0.94, green: 0.78, blue: 0.42), propAsset: "prop_brass_chimney"
        ),
        "argandBurner": ItemDef(
            id: "argandBurner", nameEN: "Assembled Argand Burner", nameZH: "组装阿甘德灯头",
            descEN: "Complete first-order Argand lighthouse burner ready to ignite inside the crystal Fresnel lens focal carriage!",
            descZH: "组装完毕的一等灯塔阿甘德灯头，放入中央菲涅尔水晶透镜焦座并准直光束！",
            sfSymbol: "sun.max.fill", tint: Color(red: 1.0, green: 0.82, blue: 0.34), propAsset: "prop_argand_burner"
        ),
        "doggingSpoke": ItemDef(
            id: "doggingSpoke", nameEN: "Storm-Hatch Spoke", nameZH: "铸铁风暴舱盖扳杆",
            descEN: "Forged cast-iron dogging spoke retrieved from the weight-box. Insert into the bronze floor storm-hatch wheel boss and spin open!",
            descZH: "发条重锤箱取出的铸铁风暴舱盖扳手杆，插入地板青铜舱盖轮毂逆时针旋开！",
            sfSymbol: "wrench.and.screwdriver.fill", tint: Color(red: 0.70, green: 0.74, blue: 0.80), propAsset: "prop_counter_bar"
        ),

        // Room 36 — The Warbird Hangar Cockpit
        "magnetoBlade": ItemDef(
            id: "magnetoBlade", nameEN: "Magneto Key Blade", nameZH: "黄铜磁电机钥匙杆",
            descEN: "Slotted brass twin-engine magneto ignition blade from the mechanic cart. Tap 🔍 and rivet onto the Stamped Steel Ignition Bow!",
            descZH: "机务工具车上的黄铜磁电机钥匙齿杆。点 🔍 与冲压钢点火钥匙柄铆合！",
            sfSymbol: "key.viewfinder", tint: Color(red: 0.92, green: 0.78, blue: 0.42), propAsset: "prop_key_blade"
        ),
        "magnetoBow": ItemDef(
            id: "magnetoBow", nameEN: "Steel Ignition Bow", nameZH: "冲压钢点火钥匙柄",
            descEN: "Stamped steel warbird ignition bow unlocked from the balanced fuel crossfeed map flap. Combine with Brass Magneto Key Blade!",
            descZH: "四油箱配平后从副翼图袋弹出的冲压钢钥匙柄，与黄铜磁电机齿杆铆装成点火钥匙！",
            sfSymbol: "tag.fill", tint: Color(red: 0.76, green: 0.82, blue: 0.88), propAsset: "prop_key_bow"
        ),
        "magnetoKey": ItemDef(
            id: "magnetoKey", nameEN: "Aircraft Magneto Key", nameZH: "航空磁电机点火钥匙",
            descEN: "Assembled 1944 twin-engine reconnaissance magneto key. Unlock the gyro shield at target heading, seat key & run magneto check!",
            descZH: "拼装完成的 1944 双发侦察机磁电机点火钥匙，校准陀螺仪掀开护盖后插钥试车！",
            sfSymbol: "airplane", tint: Color(red: 0.98, green: 0.82, blue: 0.36), propAsset: "prop_gold_key"
        ),

        // Room 37 — The Victorian Iron Foundry
        "copperIngot": ItemDef(
            id: "copperIngot", nameEN: "Ingot C (Copper Bar)", nameZH: "C号金属锭（红铜）",
            descEN: "Ingot C (445 g / 50 cm³ = 8.90 g/cm³ Copper, melts 1085°C — hard enough >900°C yet melts below 1150°C). Seat inside Graphite Crucible!",
            descZH: "C 号红铜锭（445g / 50cm³ = 8.90 g/cm³，熔点 1085°C，既高于 900°C 硬度线又能于 1150°C 熔化）。装入石墨坩埚！",
            sfSymbol: "cube.fill", tint: Color(red: 0.88, green: 0.50, blue: 0.32), propAsset: "prop_copper_ingot"
        ),
        "emptyCrucible": ItemDef(
            id: "emptyCrucible", nameEN: "Graphite Crucible", nameZH: "火钳夹持的石墨坩埚",
            descEN: "High-temperature plumbago crucible held in iron pouring tongs. Tap 🔍 and load the deduced metal ingot inside!",
            descZH: "铁钳夹持的耐高温石墨坩埚。点 🔍 放入推算出的合适金属锭即可入炉熔炼！",
            sfSymbol: "cup.and.saucer.fill", tint: Color(red: 0.62, green: 0.66, blue: 0.72), propAsset: "prop_empty_crucible"
        ),
        "loadedCrucible": ItemDef(
            id: "loadedCrucible", nameEN: "Loaded Crucible (C)", nameZH: "装入C号锭的坩埚",
            descEN: "Graphite crucible loaded with Ingot C (Copper). Lower into the roaring 1150°C cupola hearth to liquefy!",
            descZH: "装入 C 号红铜锭的石墨坩埚，送入 1150°C 鼓风熔炉炭火中熔化为铜液！",
            sfSymbol: "flame.fill", tint: Color(red: 0.94, green: 0.58, blue: 0.28), propAsset: "prop_loaded_crucible"
        ),
        "moltenCrucible": ItemDef(
            id: "moltenCrucible", nameEN: "Molten Copper Crucible", nameZH: "满盛熔融铜液的坩埚",
            descEN: "White-orange liquid copper (1085°C) glowing inside the crucible! Pour swiftly into the green-sand key casting flask sprue!",
            descZH: "满盛炽热 1085°C 熔融铜液的坩埚，迅速浇注入型砂钥匙铸箱的浇口！",
            sfSymbol: "flame.circle.fill", tint: Color(red: 1.0, green: 0.66, blue: 0.20), propAsset: "prop_molten_crucible"
        ),
        "castCopperKey": ItemDef(
            id: "castCopperKey", nameEN: "Cast Copper Key", nameZH: "新铸紫铜工坊钥匙",
            descEN: "Hard freshly quenched solid copper warded key cast from the green-sand flask. Insert into the riveted ironworks blast door!",
            descZH: "由型砂铸箱急冷脱模的新铸高硬紫铜工坊钥匙，插入铆接防爆铁门锁芯开门！",
            sfSymbol: "key.horizontal.fill", tint: Color(red: 0.90, green: 0.54, blue: 0.34), propAsset: "prop_copper_key"
        ),

        // Room 38 — The Alpine Rack Switchhouse
        "pinion16": ItemDef(
            id: "pinion16", nameEN: "16-Tooth Brass Pinion", nameZH: "16齿黄铜正齿轮",
            descEN: "Precision 16-tooth Swiss Abt-rack brass spur pinion unlocked from the snow-report box. Tap 🔍 and seat the Bronze Cotter Pin in its hub!",
            descZH: "雪深报告箱解锁取出的 16 齿黄铜正齿轮。点 🔍 装入青铜轴键开口销！",
            sfSymbol: "gearshape.fill", tint: Color(red: 0.94, green: 0.78, blue: 0.38), propAsset: "prop_egg_pinion"
        ),
        "cotterPin": ItemDef(
            id: "cotterPin", nameEN: "Bronze Cotter Pin", nameZH: "青铜轴键开口销",
            descEN: "Tapered bronze shaft keyway cotter pin from the snow-report box. Combine with the 16-Tooth Brass Pinion to transmit torque!",
            descZH: "雪深报告箱取出的青铜轴键开口销，装入 16 齿正齿轮轴孔后方可传递扭矩！",
            sfSymbol: "pin.fill", tint: Color(red: 0.86, green: 0.66, blue: 0.36), propAsset: "prop_shear_pin"
        ),
        "keyedPinion16": ItemDef(
            id: "keyedPinion16", nameEN: "Keyed 16T Pinion", nameZH: "装键销的16齿齿轮",
            descEN: "Keyed 16-tooth brass spur pinion ready to mount inside the cast-iron two-stage compound semaphore reduction gearbox!",
            descZH: "已装配青铜键销的 16 齿黄铜齿轮，装入两级复合减速齿轮箱驱动臂板信号机！",
            sfSymbol: "gearshape.2.fill", tint: Color(red: 0.48, green: 0.90, blue: 0.68), propAsset: "prop_brass_gear"
        ),

        // Room 39 — The Zellige Courtyard Hammam
        "basinTiles": ItemDef(
            id: "basinTiles", nameEN: "Three Zellige Tiles", nameZH: "三枚釉面泽利吉砖",
            descEN: "Two inward Turquoise Lozenges and one outward Cobalt-Saffron Kite from the marble plunge basin rim. Seat them into the 8-fold Khatam wall rosette.",
            descZH: "大理石水池边拾得的三枚手工泽利吉瓷砖（两枚绿松石菱形、一枚钴蓝藏红花风筝砖），嵌入墙面八重星形花盘。",
            sfSymbol: "square.grid.2x2.fill", tint: Color(red: 0.25, green: 0.80, blue: 0.78), propAsset: "prop_zellige_tiles"
        ),
        "bronzeDipper": ItemDef(
            id: "bronzeDipper", nameEN: "Hot-Water Dipper", nameZH: "热泉水青铜水瓢",
            descEN: "Brimming bronze hammam dipper filled with scalding thermal spring water. Inspect Hammered Copper Ewer to decant it inside!",
            descZH: "盛满滚烫温泉水的青铜水瓢。点道具栏「锤纹紫铜细口水壶」🔍 将热水倾注其中！",
            sfSymbol: "drop.fill", tint: Color(red: 0.88, green: 0.64, blue: 0.34), propAsset: "prop_bronze_dipper"
        ),
        "missingTile": ItemDef(
            id: "missingTile", nameEN: "Cobalt-Saffron Kite", nameZH: "钴蓝藏红花风筝砖",
            descEN: "Fourth hand-cut Cobalt-Saffron Kite tile found resting beside the brass charcoal brazier. Seat it alongside the basin tiles on the zellige wall!",
            descZH: "炭火盆旁发现的第四枚钴蓝藏红花风筝砖，与池边三砖一并嵌入马赛克星盘完成 D8 对称！",
            sfSymbol: "diamond.fill", tint: Color(red: 0.26, green: 0.56, blue: 0.96), propAsset: "prop_kite_tile"
        ),
        "copperEwer": ItemDef(
            id: "copperEwer", nameEN: "Hammered Copper Ewer", nameZH: "锤纹紫铜细口水壶",
            descEN: "Empty Moroccan Fez hammered copper ewer retrieved from the zellige counterweight niche. Tap 🔍 and decant the Hot-Water Bronze Dipper inside!",
            descZH: "完成八重星盘后从暗龛取出的空紫铜细口水壶。点 🔍 倒入「热泉水青铜水瓢」！",
            sfSymbol: "drop.circle.fill", tint: Color(red: 0.90, green: 0.54, blue: 0.34), propAsset: "prop_copper_ewer"
        ),
        "steamingEwer": ItemDef(
            id: "steamingEwer", nameEN: "Steaming Copper Ewer", nameZH: "滚烫泉水紫铜壶",
            descEN: "Narrow-spouted copper ewer filled with boiling spring water. Pour over the glowing basalt hearth stones to fill the vault with dense steam!",
            descZH: "盛满滚烫温泉水的紫铜水壶，倾倒在炽热玄武岩火盆上腾起浓雾，令对面银镜显影！",
            sfSymbol: "humidity.fill", tint: Color(red: 0.98, green: 0.72, blue: 0.36), propAsset: "prop_steaming_ewer"
        ),

        // Room 40 — The Ottoman Spice Vault
        "ottomanKeyBit": ItemDef(
            id: "ottomanKeyBit", nameEN: "Threaded Key Bit", nameZH: "螺纹黄铜钥匙齿端",
            descEN: "Reverse-threaded brass key bit tucked behind the copper spice urns. Combine with the Hollow Ottoman Screw-Key Barrel!",
            descZH: "铜香料瓮后藏着的反螺纹黄铜钥匙齿端，与「奥斯曼螺旋锁空心钥管」旋合拼装！",
            sfSymbol: "wrench.adjustable.fill", tint: Color(red: 0.90, green: 0.72, blue: 0.36), propAsset: "prop_key_blade"
        ),
        "weight145": ItemDef(
            id: "weight145", nameEN: "145-Dirhem Weight", nameZH: "145迪拉姆黄铜砝码",
            descEN: "Precision Ottoman bell weight stamped '145 DIRHEMS' unlocked from the bronze incense censer. Place it on the right scale pan!",
            descZH: "按香料矩秩序开启熏香炉暗屉取出的 145 迪拉姆黄铜钟形砝码，放上奥斯曼天平右盘！",
            sfSymbol: "scalemass.fill", tint: Color(red: 0.92, green: 0.74, blue: 0.34), propAsset: "prop_brass_weight"
        ),
        "royalBlendBowl": ItemDef(
            id: "royalBlendBowl", nameEN: "1.15-Oka Spice Bowl", nameZH: "1.15奥卡御用香料碗",
            descEN: "Wax-sealed palace tribute bowl weighing exactly 1.15 Oka (0.25+0.10+0.35+0.45 Oka). Seat it on the left pan of the Ottoman scale!",
            descZH: "封缄完好的 1.15 奥卡御用香料碗（1 奥卡 = 400 迪拉姆），放上天平左盘配平称量！",
            sfSymbol: "cup.and.saucer.fill", tint: Color(red: 0.94, green: 0.62, blue: 0.28), propAsset: "prop_spice_bowl"
        ),
        "screwKeyBarrel": ItemDef(
            id: "screwKeyBarrel", nameEN: "Screw-Key Barrel", nameZH: "奥斯曼空心钥管",
            descEN: "Hollow cylindrical Ottoman screw-padlock barrel released by balancing 460 dirhems. Tap 🔍 and thread the Brass Key Bit inside!",
            descZH: "配平 460 迪拉姆后从天平基座取出的空心螺旋锁钥管。点 🔍 旋入「螺纹黄铜钥匙齿端」！",
            sfSymbol: "cylinder.fill", tint: Color(red: 0.86, green: 0.68, blue: 0.36), propAsset: "prop_screw_barrel"
        ),
        "ottomanPadlockKey": ItemDef(
            id: "ottomanPadlockKey", nameEN: "Ottoman Screw-Key", nameZH: "奥斯曼螺旋锁钥匙",
            descEN: "Assembled cylindrical Ottoman reverse-thread screw-key. Insert into the chained bazaar vault padlock and twist counterclockwise!",
            descZH: "组装完毕的奥斯曼圆柱螺旋锁钥匙，插入大巴扎雪松门铜锁逆时针旋开脱链！",
            sfSymbol: "key.horizontal.fill", tint: Color(red: 0.98, green: 0.80, blue: 0.38), propAsset: "prop_ottoman_key"
        ),

        // Room 41 — The Kyoto Urushi Studio
        "bambooTube": ItemDef(
            id: "bambooTube", nameEN: "Silk Bamboo Tube", nameZH: "丝网竹制粉筒",
            descEN: "Fine-mesh silk-capped Kyoto maki-e bamboo cylinder from the tool chest. Tap 🔍 and load Fine Gold Kinpun powder inside!",
            descZH: "工具箱里的丝网封口竹制莳绘粉筒。点 🔍 倒入「极细金粉包」组装粉筒！",
            sfSymbol: "cylinder.split.1x2.fill", tint: Color(red: 0.78, green: 0.68, blue: 0.42), propAsset: "prop_bamboo_tube"
        ),
        "goldPowder": ItemDef(
            id: "goldPowder", nameEN: "Fine Gold Kinpun", nameZH: "极细金粉包（金粉）",
            descEN: "Folded washi packet of ultra-fine 24K Kyoto kinpun gold dust. Combine with Silk-Capped Bamboo Tube to craft a Maki-e Funzutsu!",
            descZH: "和纸折包的京都极细 24K 金粉，装入「丝网竹制粉筒」方可筛撒金莳绘！",
            sfSymbol: "sparkles", tint: Color(red: 0.98, green: 0.82, blue: 0.32), propAsset: "prop_gold_powder"
        ),
        "filledFunzutsu": ItemDef(
            id: "filledFunzutsu", nameEN: "Loaded Funzutsu", nameZH: "装金粉的莳绘粉筒",
            descEN: "Traditional gold-loaded Kyoto maki-e funzutsu duster. Register the 3 katazome stencils (180°/270°/90°) and dust the lacquered board!",
            descZH: "填装金粉的京都莳绘粉筒，校准松/浪/鹤三层型纸后轻弹撒金显出荫室温湿度配方！",
            sfSymbol: "paintbrush.fill", tint: Color(red: 0.96, green: 0.78, blue: 0.34), propAsset: "prop_funzutsu"
        ),
        "lacquerPeg": ItemDef(
            id: "lacquerPeg", nameEN: "Cured Lacquer Peg", nameZH: "阴干黑金漆隔扇栓",
            descEN: "Mirror-cured black-and-gold urushi fusuma release peg retrieved from the hinoki muro cabinet. Seat inside the brass hikite recess!",
            descZH: "在 24°C / 74% RH 荫室彻底阴干的黑金漆暗栓，插入隔扇门铜拉手槽起开暗销！",
            sfSymbol: "pin.fill", tint: Color(red: 0.92, green: 0.74, blue: 0.36), propAsset: "prop_lacquer_peg"
        ),

        // Room 42 — The Himalayan Mantra Archive
        "yakScroll": ItemDef(
            id: "yakScroll", nameEN: "Yak-Leather Scroll", nameZH: "牦牛皮泛音密卷",
            descEN: "Rolled Tibetan yak-leather acoustic manuscript. Unroll beside the butter lamps on the altar table to read the 4 harmonic singing-bowl ratios!",
            descZH: "卷起的藏地牦牛皮泛音密卷，在酥油灯供桌上摊开查阅四步颂钵纯律音程！",
            sfSymbol: "scroll.fill", tint: Color(red: 0.86, green: 0.68, blue: 0.44), propAsset: "prop_yak_scroll"
        ),
        "suedeHead": ItemDef(
            id: "suedeHead", nameEN: "Suede Mallet Head", nameZH: "鹿皮颂钵锤头",
            descEN: "Soft Himalayan yak-suede wrapped singing-bowl striker head from the altar table. Peg onto the Carved Peachwood Striker Shaft!",
            descZH: "供桌上的鹿皮包头颂钵锤头，与「雕花桃木颂钵敲棒柄」榫接组装成敲击木槌！",
            sfSymbol: "circle.inset.filled", tint: Color(red: 0.88, green: 0.70, blue: 0.46), propAsset: "prop_mallet_head"
        ),
        "strikerShaft": ItemDef(
            id: "strikerShaft", nameEN: "Peachwood Shaft", nameZH: "雕花桃木敲棒柄",
            descEN: "Tapered carved peachwood shaft unlatched when all 5 prayer wheels showed Open Lotuses. Tap 🔍 and peg on the Suede Mallet Head!",
            descZH: "五座转经筒全开莲花后弹出的雕花桃木棒柄。点 🔍 套上「鹿皮颂钵锤头」拼装！",
            sfSymbol: "wand.and.rays", tint: Color(red: 0.80, green: 0.56, blue: 0.36), propAsset: "prop_mallet_shaft"
        ),
        "singingMallet": ItemDef(
            id: "singingMallet", nameEN: "Singing-Bowl Mallet", nameZH: "组装颂钵敲击木槌",
            descEN: "Balanced suede-headed Tibetan singing-bowl mallet. Poise over the 5 bronze bowls and strike the exact harmonic ratio sequence!",
            descZH: "组装完成的颂钵木槌，悬于五尊铜颂钵上方按纯律泛音序列敲响共振门栓！",
            sfSymbol: "hammer.fill", tint: Color(red: 0.94, green: 0.74, blue: 0.40), propAsset: "prop_singing_mallet"
        ),
        "dorjeKey": ItemDef(
            id: "dorjeKey", nameEN: "Iron Dorje Key", nameZH: "精铁金刚杵钥匙",
            descEN: "Forged Tibetan iron dorje temple bar key released by the singing bowls. Insert into the crimson monastery portal escutcheon!",
            descZH: "颂钵共振解开簧片锁后取出的精铁金刚杵门栓钥匙，插入朱漆寺门青铜莲花锁孔！",
            sfSymbol: "key.horizontal.fill", tint: Color(red: 0.86, green: 0.78, blue: 0.64), propAsset: "prop_dorje_key"
        ),

        // Room 43 — The Cairo Papyrus Chamber
        "papyrusShard4": ItemDef(
            id: "papyrusShard4", nameEN: "Papyrus Shard 4", nameZH: "残缺莎草纸碎片4",
            descEN: "Frayed Middle Kingdom cartouche papyrus fragment from the restoration desk. Tap 🔍 and coat its fibers with Gum-Arabic Archival Brush!",
            descZH: "修复台上的中王国王名圈莎草纸残片 4。点 🔍 用「阿拉伯树胶修复毛刷」涂胶！",
            sfSymbol: "doc.plaintext.fill", tint: Color(red: 0.90, green: 0.78, blue: 0.54), propAsset: "prop_papyrus_shard"
        ),
        "sizingBrush": ItemDef(
            id: "sizingBrush", nameEN: "Gum-Arabic Brush", nameZH: "阿拉伯树胶毛刷",
            descEN: "Fine archival conservation brush dipped in translucent acacia gum-arabic sizing. Coat Papyrus Shard 4 before bonding on the light-table!",
            descZH: "蘸有天然阿拉伯树胶的文物修复毛刷，涂抹「残缺莎草纸碎片4」边缘使其贴合玻璃透光台！",
            sfSymbol: "paintbrush.pointed.fill", tint: Color(red: 0.88, green: 0.70, blue: 0.42), propAsset: "prop_sizing_brush"
        ),
        "mendedShard4": ItemDef(
            id: "mendedShard4", nameEN: "Gum-Sized Shard 4", nameZH: "涂胶莎草纸碎片4",
            descEN: "Archivally sized fourth papyrus fragment ready to seat on the glass light-table and align recto/verso fibers!",
            descZH: "已涂胶待贴的莎草纸碎片 4，放上透光玻璃台校准纤维与王名圈轮廓开启背光！",
            sfSymbol: "doc.richtext.fill", tint: Color(red: 0.95, green: 0.82, blue: 0.50), propAsset: "prop_mended_shard"
        ),
        "scarabStamp": ItemDef(
            id: "scarabStamp", nameEN: "Scarab Seal Stamp", nameZH: "雕花圣甲虫印章",
            descEN: "Carved steatite scarab bayonet stamp unlocked from the Nilometer (6c 4p 3f). Seat into the dedicated Guardian canopic jar lid!",
            descZH: "解开尼罗河水位尺（6肘4掌3指）取出的雕花圣甲虫印章，按王名圈铭文压入对应守护神罐盖！",
            sfSymbol: "seal.fill", tint: Color(red: 0.36, green: 0.78, blue: 0.70), propAsset: "prop_scarab_stamp"
        ),
        "museumKey": ItemDef(
            id: "museumKey", nameEN: "Museum Vault Key", nameZH: "博物馆密室钥匙",
            descEN: "Heavy 1922 Cairo Antiquities Museum brass key retrieved from the Falcon-headed Qebehsenuef canopic jar. Unlock the wrought-iron grille!",
            descZH: "从西方隼首卡诺匹斯罐取出的 1922 开罗博物馆黄铜密室钥匙，开启锻铁拱门！",
            sfSymbol: "key.horizontal.fill", tint: Color(red: 0.96, green: 0.80, blue: 0.40), propAsset: "prop_atelier_key"
        ),

        // Room 44 — The Nabataean Sandstone Niche
        "gnomonRod": ItemDef(
            id: "gnomonRod", nameEN: "Bronze Gnomon Rod", nameZH: "青铜日晷立表针",
            descEN: "Tapered Nabataean bronze sundial gnomon rod found among the desert amphorae. Seat upright inside the sandstone equinox dial socket!",
            descZH: "陶罐龛中拾得的纳巴泰青铜日晷立表针，竖直插入砂岩日晷底座校准太阳高度环！",
            sfSymbol: "sun.max.fill", tint: Color(red: 0.90, green: 0.68, blue: 0.36), propAsset: "prop_gnomon_rod"
        ),
        "waxPlug": ItemDef(
            id: "waxPlug", nameEN: "Desert Beeswax", nameZH: "荒漠密封蜂蜡块",
            descEN: "Dense aromatic amber Nabataean beeswax cake from the amphorae niche. Waterproof the Porous Terracotta Sluice Plug before sealing Gate C!",
            descZH: "陶罐旁的荒漠蜂蜡块，涂抹在素烧陶质水闸塞外缘形成防水密封层！",
            sfSymbol: "cube.fill", tint: Color(red: 0.96, green: 0.76, blue: 0.28), propAsset: "prop_beeswax"
        ),
        "sluicePlug": ItemDef(
            id: "sluicePlug", nameEN: "Terracotta Plug", nameZH: "素烧陶质水闸塞",
            descEN: "Porous unglazed terracotta drain plug retrieved from the aligned equinox dial niche. Tap 🔍 and rub with Desert Beeswax to waterproof!",
            descZH: "校准 83°/60°/37° 日晷后取出的素烧陶塞。点 🔍 涂抹「荒漠密封蜂蜡块」防渗漏！",
            sfSymbol: "cone.fill", tint: Color(red: 0.84, green: 0.48, blue: 0.34), propAsset: "prop_terracotta_plug"
        ),
        "sealedSluicePlug": ItemDef(
            id: "sealedSluicePlug", nameEN: "Wax-Sealed Plug", nameZH: "涂蜡防水陶闸塞",
            descEN: "Watertight beeswax-coated terracotta sluice plug. Wedge into the cracked Gate C overflow drain before balancing the 72 L aqueduct cascade!",
            descZH: "裹满蜂蜡的防水陶质水闸塞，塞紧 C 闸裂口后配平 72 升三级水渠蓄水池！",
            sfSymbol: "drop.triangle.fill", tint: Color(red: 0.94, green: 0.66, blue: 0.30), propAsset: "prop_sealed_plug"
        ),

        // Room 45 — The Nasrid Geometric Study
        "silkCord": ItemDef(
            id: "silkCord", nameEN: "Braided Silk Cord", nameZH: "编织真丝书签绳",
            descEN: "Crimson-and-gold Granadan braided silk bookmark cord from the Nasrid lectern. Knot onto the Eyeleted Brass Channel Pin!",
            descZH: "纳斯里德经架上的红金真丝书签绳，系牢在「带孔黄铜水渠钩针」尾孔制成配重钓钩！",
            sfSymbol: "lasso", tint: Color(red: 0.92, green: 0.36, blue: 0.42), propAsset: "prop_silk_cord"
        ),
        "channelPin": ItemDef(
            id: "channelPin", nameEN: "Brass Channel Pin", nameZH: "带孔黄铜水渠钩针",
            descEN: "Heavy eyeleted brass hydraulic pin unlatched inside the stucco alcove (06·12·17). Tap 🔍 and knot the Braided Silk Bookmark Cord!",
            descZH: "解开 2×3 瓷砖晶格计数（06·12·17）从灰泥暗龛取出的黄铜钩针。点 🔍 系上真丝书签绳！",
            sfSymbol: "paperclip", tint: Color(red: 0.92, green: 0.74, blue: 0.38), propAsset: "prop_channel_pin"
        ),
        "weightedGrapple": ItemDef(
            id: "weightedGrapple", nameEN: "Weighted Silk Hook", nameZH: "配重丝绳水渠钓钩",
            descEN: "Weighted brass grapple knotted to Granadan silk cord. Lower through the marble fountain drain lattice to snag the floating key-capsule!",
            descZH: "丝绳系牢的配重水渠钓钩，放水冲下铜囊后探入大理石排水格栅钩起钥匙囊！",
            sfSymbol: "link", tint: Color(red: 0.94, green: 0.56, blue: 0.38), propAsset: "prop_silk_grapple"
        ),
        "nasridKey": ItemDef(
            id: "nasridKey", nameEN: "Gilded Nasrid Key", nameZH: "鎏金纳斯里德钥匙",
            descEN: "Ornate gilded Alhambra palace key unscrewed from the retrieved bronze water-capsule. Unlock the inlaid cedar garden portal!",
            descZH: "从大理石水渠钓起并拧开防水铜囊取得的鎏金宫殿钥匙，开启雪松镶骨花园门！",
            sfSymbol: "key.horizontal.fill", tint: Color(red: 0.98, green: 0.82, blue: 0.38), propAsset: "prop_faberge_key"
        ),

        // Room 46 — The Intihuatana Observatory
        "bronzePinShank": ItemDef(
            id: "bronzePinShank", nameEN: "Bronze Pin Shank", nameZH: "铸铜石门销柱",
            descEN: "Tapered Inca cast-bronze lock pin shank from the 181 basalt altar chest. Tap 🔍 and wedge-lock the Carved Puma Ring-Head onto its tang!",
            descZH: "解开 181 玄武岩石匣取出的铸铜石门销柱。点 🔍 套锁「美洲狮雕花青铜销环」！",
            sfSymbol: "bolt.horizontal.fill", tint: Color(red: 0.86, green: 0.64, blue: 0.36), propAsset: "prop_pin_shank"
        ),
        "sunMirror": ItemDef(
            id: "sunMirror", nameEN: "Inca Gold Mirror", nameZH: "印加黄金太阳镜",
            descEN: "Hammered specular Inca gold sun-mirror from the basalt chest. Seat inside the trapezoidal solstice window sill cradle!",
            descZH: "玄武岩石匣里的锤纹印加黄金太阳镜，放入梯形至日观测窗青铜镜座折射朝阳！",
            sfSymbol: "sun.haze.fill", tint: Color(red: 0.98, green: 0.82, blue: 0.34), propAsset: "prop_sun_mirror"
        ),
        "pumaRingHead": ItemDef(
            id: "pumaRingHead", nameEN: "Puma Ring-Head", nameZH: "美洲狮青铜销环",
            descEN: "Carved Andean puma bronze grip ring released by converging triple solstice beams (066°/090°/114°). Combine with Cast-Bronze Pin Shank!",
            descZH: "校准 066°/090°/114° 太阳方位角后从岩龛取出的美洲狮销环，与铸铜销柱组装成门栓销！",
            sfSymbol: "circle.circle.fill", tint: Color(red: 0.94, green: 0.72, blue: 0.34), propAsset: "prop_puma_ring"
        ),
        "incaBronzePin": ItemDef(
            id: "incaBronzePin", nameEN: "Inca Bronze Pin", nameZH: "印加青铜门栓销",
            descEN: "Assembled puma-ringed Inca cast-bronze release pin. Insert into the trapezoidal granite gate mortise eye and slide downward!",
            descZH: "拼装完成的印加青铜门栓销，插入多边形花岗岩石门暗眼向下拨脱配重石开门！",
            sfSymbol: "key.fill", tint: Color(red: 0.96, green: 0.78, blue: 0.36), propAsset: "prop_inca_pin"
        ),

        // Room 47 — The Tremor Listening Post
        "vernierLoupe": ItemDef(
            id: "vernierLoupe", nameEN: "Vernier Scale Loupe", nameZH: "游标刻度放大镜",
            descEN: "Precision USGS optical vernier hairline loupe from the console. Use on the smoked seismograph drum first, then clamp onto Brass Drafting Dividers!",
            descZH: "控制台上的 USGS 精密游标放大镜：先置于滚筒地震仪读数，再与黄铜分规组合测距！",
            sfSymbol: "magnifyingglass.circle.fill", tint: Color(red: 0.86, green: 0.82, blue: 0.54), propAsset: "prop_vernier_loupe"
        ),
        "brassDividers": ItemDef(
            id: "brassDividers", nameEN: "Brass Dividers", nameZH: "黄铜绘图分规",
            descEN: "Twin-leg USGS brass drafting dividers unlocked from the 4379 steel chart cabinet. Tap 🔍 and clamp on the Vernier Scale Loupe!",
            descZH: "解开 4379 钢制图纸柜取出的黄铜绘图分规。点 🔍 装夹「游标刻度放大镜」校准距离刻度！",
            sfSymbol: "compass.drawing", tint: Color(red: 0.92, green: 0.76, blue: 0.38), propAsset: "prop_brass_caliper"
        ),
        "calibratedDividers": ItemDef(
            id: "calibratedDividers", nameEN: "Calibrated Dividers", nameZH: "游标三角分规",
            descEN: "Vernier-calibrated triangulation dividers ready to strike 3 station range arcs on the backlit Alaska fault map and pin epicenter (7,6)!",
            descZH: "校准完成的游标三角分规，在背光断层图上以三台站半径交会定位唯一震中 (7,6)！",
            sfSymbol: "scope", tint: Color(red: 0.42, green: 0.90, blue: 0.72), propAsset: "prop_cal_dividers"
        ),
        "bunkerKey": ItemDef(
            id: "bunkerKey", nameEN: "Seismic Post Key", nameZH: "监听哨钢门钥匙",
            descEN: "Heavy olive-drab steel bulkhead deadbolt key retrieved from the relay recess behind the swung-open fault map.",
            descZH: "定位震中弹开断层图后从应急继电器暗格取出的监听哨重型钢门钥匙。",
            sfSymbol: "key.horizontal.fill", tint: Color(red: 0.74, green: 0.82, blue: 0.68), propAsset: "prop_bunker_key"
        ),

        // Room 48 — Hut Six Cipher Room
        "patchCable": ItemDef(
            id: "patchCable", nameEN: "Stecker Patch Cable", nameZH: "编织插线板跳线",
            descEN: "Twin-plug braided Bletchley Park steckerbrett patch cord from the cipher desk. Link the deduced missing Enigma plugboard letter pair!",
            descZH: "破译桌上的布莱切利园编织插线板跳线，接入由明文线索 WAVE 推算出的唯一缺失字母对！",
            sfSymbol: "cable.connector", tint: Color(red: 0.72, green: 0.78, blue: 0.56), propAsset: "prop_patch_cable"
        ),
        "hutKeyShaft": ItemDef(
            id: "hutKeyShaft", nameEN: "Milled Key Shaft", nameZH: "精铣黄铜钥匙杆",
            descEN: "Precision milled brass mortise shaft ejected from the energized plugboard tray. Tap 🔍 and screw on the Bakelite Key Grip Bow!",
            descZH: "插通 Q↔V 后从插线板铜屉弹出的精铣黄铜钥匙杆。点 🔍 旋合「电木钥匙握柄」！",
            sfSymbol: "hammer.fill", tint: Color(red: 0.90, green: 0.76, blue: 0.42), propAsset: "prop_key_blade"
        ),
        "hutKeyBow": ItemDef(
            id: "hutKeyBow", nameEN: "Bakelite Key Bow", nameZH: "电木钥匙握柄",
            descEN: "Dark-brown threaded bakelite mortise key grip unlocked from the NOVA 4-wheel cipher box. Combine with Milled Brass Key Shaft!",
            descZH: "拨出 NOVA 开启深棕电木密码盒取出的电木钥匙握柄，与精铣黄铜钥匙杆旋合成总钥匙！",
            sfSymbol: "crown.fill", tint: Color(red: 0.68, green: 0.46, blue: 0.34), propAsset: "prop_key_bow"
        ),
        "hutMasterKey": ItemDef(
            id: "hutMasterKey", nameEN: "Hut Six Master Key", nameZH: "六号木屋总钥匙",
            descEN: "Assembled 1943 Bletchley Park Hut Six blackout exit master key. Insert into the timber door mortise lock and turn to escape!",
            descZH: "组装完成的 1943 布莱切利园六号木屋总钥匙，插入灯火管制木门锁芯旋开通关！",
            sfSymbol: "key.horizontal.fill", tint: Color(red: 0.98, green: 0.82, blue: 0.40), propAsset: "prop_cellar_key"
        ),
        "writeRing": ItemDef(
            id: "writeRing", nameEN: "Write-Enable Ring", nameZH: "塑料写允许环",
            descEN: "Molded red IBM 9-track write-enable plastic ring found beside the punch-card hopper. Snap into the rear hub groove of the 10.5-Inch Magnetic Tape Reel (\"NO RING, NO WRITE\")!",
            descZH: "霍勒里斯卡片槽旁找到的红色九轨磁带写允许环，需扣入 10.5 英寸磁带盘背面环槽解除「无环禁写」互锁！",
            sfSymbol: "circle.circle.fill", tint: Color(red: 0.90, green: 0.28, blue: 0.26), propAsset: "prop_write_ring"
        ),
        "magTapeReel": ItemDef(
            id: "magTapeReel", nameEN: "10.5-Inch Tape Reel", nameZH: "10.5英寸磁带盘",
            descEN: "Half-inch 9-track magnetic boot tape unlocked from the 7294 under-desk vault. Tap 🔍 and seat the Write-Enable Ring into its rear hub!",
            descZH: "输入 7294 开启桌下磁带柜取出的九轨系统启动磁带盘。点 🔍 扣入「塑料写允许环」！",
            sfSymbol: "recordingtape", tint: Color(red: 0.30, green: 0.56, blue: 0.82), propAsset: "prop_mag_tape"
        ),
        "writableTapeReel": ItemDef(
            id: "writableTapeReel", nameEN: "Armed Tape Reel", nameZH: "装环磁带盘",
            descEN: "Write-enabled 10.5-inch System/68 magnetic boot reel. Mount onto the left vertical 9-track drive spindle and latch the vacuum columns!",
            descZH: "已装好写允许环的 10.5 英寸启动磁带盘，安装到左侧立式九轨磁带机上轴并加载引导！",
            sfSymbol: "recordingtape", tint: Color(red: 0.92, green: 0.36, blue: 0.34), propAsset: "prop_armed_tape"
        ),
        "operatorCard": ItemDef(
            id: "operatorCard", nameEN: "Operator Punch Badge", nameZH: "系统操作员穿孔磁卡",
            descEN: "Authorized System/68 magnetic operator badge ejected after setting Octal 536 on the front console. Insert into the cleanroom door reader!",
            descZH: "主控台拨出八进制 536 后弹出的操作员穿孔磁卡，插入防尘门读卡槽解除电磁门锁！",
            sfSymbol: "creditcard.fill", tint: Color(red: 0.86, green: 0.82, blue: 0.66), propAsset: "prop_punch_badge"
        ),
        "valveWheel": ItemDef(
            id: "valveWheel", nameEN: "Valve Handwheel", nameZH: "铸铁气阀手轮",
            descEN: "Heavy cast-iron regulator handwheel found below the North Atlantic isobar chart. Tap 🔍 and seat the Copper Seal Gasket onto its collar!",
            descZH: "北大西洋等压线天气图下方拾得的铸铁调压手轮。点 🔍 装入「紫铜密封垫圈」防漏气！",
            sfSymbol: "gearshape.fill", tint: Color(red: 0.82, green: 0.24, blue: 0.22), propAsset: "prop_valve_wheel"
        ),
        "teflonRing": ItemDef(
            id: "teflonRing", nameEN: "Copper Seal Gasket", nameZH: "紫铜密封垫圈",
            descEN: "Machined soft-copper high-pressure helium seal ring from the balloon gantry bench. Combine with Cast-Iron Valve Handwheel!",
            descZH: "气象气球配重架台拾得的紫铜高压密封垫圈，与「铸铁气阀手轮」组装成密封调压阀轮！",
            sfSymbol: "circle.dashed", tint: Color(red: 0.88, green: 0.56, blue: 0.36), propAsset: "prop_copper_gasket"
        ),
        "sealedValve": ItemDef(
            id: "sealedValve", nameEN: "Sealed Regulator Valve", nameZH: "密封调压阀轮",
            descEN: "Leak-proof high-pressure helium regulator valve. Seat onto the compressed helium manifold stem and dial the exact PV=nRT lift pressure!",
            descZH: "密封完好的氦气调压阀轮，装上高压汇流阀杆并调节至精确的浮力气压！",
            sfSymbol: "gearshape.fill", tint: Color(red: 0.88, green: 0.44, blue: 0.28), propAsset: "prop_sealed_valve"
        ),
        "bulkheadKey": ItemDef(
            id: "bulkheadKey", nameEN: "Cavern Bulkhead Key", nameZH: "洞库防爆门钥匙",
            descEN: "Heavy brass meteorological cavern bulkhead key released from the Fortin mercury barometer cistern. Unlock the subterranean blast door!",
            descZH: "校准福廷水银气压计（2-3-4-1 与 1015 hPa）后取出的洞库防爆门钥匙！",
            sfSymbol: "key.fill", tint: Color(red: 0.78, green: 0.76, blue: 0.70), propAsset: "prop_bunker_key"
        ),
        "microficheCard": ItemDef(
            id: "microficheCard", nameEN: "Microfiche Film", nameZH: "外交缩微平片",
            descEN: "1966 Vienna diplomatic cable microfiche sheet from the ambassador's desk. Sandwich inside the Microfiche Glass Carrier before viewing!",
            descZH: "大使真皮书桌拾得的 1966 维也纳外交密电缩微平片，须夹入「缩微玻璃载片夹」再放入阅读器！",
            sfSymbol: "film.fill", tint: Color(red: 0.26, green: 0.38, blue: 0.78), propAsset: "prop_microfiche_film"
        ),
        "glassCarrier": ItemDef(
            id: "glassCarrier", nameEN: "Glass Carrier", nameZH: "缩微玻璃载片夹",
            descEN: "Hinged anti-Newton optical glass carrier from the marble hearth mantel. Tap 🔍 and load the Diplomatic Microfiche Film inside!",
            descZH: "大理石壁炉台上找到的防牛顿环光学玻璃载片夹。点 🔍 夹入「外交缩微平片」！",
            sfSymbol: "rectangle.on.rectangle", tint: Color(red: 0.86, green: 0.72, blue: 0.42), propAsset: "prop_glass_carrier"
        ),
        "loadedMicrofiche": ItemDef(
            id: "loadedMicrofiche", nameEN: "Framed Microfiche", nameZH: "装帧缩微载片",
            descEN: "Flat-sandwiched diplomatic microfiche carrier ready for the Kodak optical reader platen. Slide in and power the amber halogen lamp!",
            descZH: "装帧平整的外交缩微载片，滑入桌面缩微胶片阅读器并点亮卤素灯投影全部六份密电！",
            sfSymbol: "rectangle.on.rectangle", tint: Color(red: 0.42, green: 0.56, blue: 0.88), propAsset: "prop_framed_fiche"
        ),
        "chuteCrank": ItemDef(
            id: "chuteCrank", nameEN: "Flue Ratchet Crank", nameZH: "烟道棘轮摇柄",
            descEN: "Forged-iron fireplace flue gear crank unlocked from the 7492 marble mantel cubby. Seat onto the square arbor inside the hearth chute!",
            descZH: "在壁炉拨盘输入 7492 取出的烟道棘轮摇柄，插入雕花壁炉暗道方轴旋开铸铁背板！",
            sfSymbol: "wrench.and.screwdriver.fill", tint: Color(red: 0.64, green: 0.66, blue: 0.70), propAsset: "prop_vent_crank"
        ),
        "launchKeyA": ItemDef(
            id: "launchKeyA", nameEN: "Commander Key A", nameZH: "指挥官A号启动钥匙",
            descEN: "Red-fobbed NORAD Commander station key found beside the green-phosphor PPI radar scope. Insert into Station A of the dual-operator console!",
            descZH: "绿磷光 PPI 雷达屏幕旁拾得的 NORAD 指挥官 A 号启动钥匙，插入双人控制台 A 席锁芯！",
            sfSymbol: "key.fill", tint: Color(red: 0.92, green: 0.26, blue: 0.26), propAsset: "prop_launch_key_a"
        ),
        "extensionRod": ItemDef(
            id: "extensionRod", nameEN: "Linkage Rod", nameZH: "伸缩机械同步连杆",
            descEN: "Telescoping steel mechanical sync linkage rod from the polar plotting table. Attach to Deputy Officer Key B to bridge the 2-meter span!",
            descZH: "极坐标标绘台拾得的伸缩机械同步连杆，连接至「副官B号启动钥匙」跨越两米双人间距！",
            sfSymbol: "line.diagonal", tint: Color(red: 0.76, green: 0.80, blue: 0.84), propAsset: "prop_linkage_rod"
        ),
        "launchKeyB": ItemDef(
            id: "launchKeyB", nameEN: "Deputy Key B", nameZH: "副官B号启动钥匙",
            descEN: "Deputy Officer launch key unlocked from the 120080 steel security locker. Tap 🔍 and lock on the Telescoping Linkage Rod!",
            descZH: "输入 120080 开启地堡装备柜取出的副官 B 号钥匙。点 🔍 接上「伸缩机械同步连杆」！",
            sfSymbol: "key.fill", tint: Color(red: 0.56, green: 0.64, blue: 0.74), propAsset: "prop_launch_key_b"
        ),
        "linkedLaunchKey": ItemDef(
            id: "linkedLaunchKey", nameEN: "Linkage-Armed Key B", nameZH: "连杆联动B号钥匙",
            descEN: "Deputy Key B fitted with a 2-meter telescoping sync linkage arm. Insert into Station B so both launch keys turn within 2.0 seconds!",
            descZH: "装好同步连杆的副官 B 号启动钥匙，插入控制台 B 席即可单人同步双转解除防爆锁！",
            sfSymbol: "link", tint: Color(red: 0.74, green: 0.84, blue: 0.90), propAsset: "prop_linked_key_b"
        ),
        "coilFuse": ItemDef(
            id: "coilFuse", nameEN: "Ceramic Coil Fuse", nameZH: "陶瓷高压线圈保险丝",
            descEN: "High-current ceramic Helmholtz coil fuse from the progressive shielding plate rack. Tap 🔍 and clip onto the Copper Terminal Busbar!",
            descZH: "辐射屏蔽板架拾得的陶瓷高压线圈保险丝。点 🔍 与「紫铜励磁汇流排」组合！",
            sfSymbol: "bolt.horizontal.fill", tint: Color(red: 0.90, green: 0.88, blue: 0.82), propAsset: "prop_bus_fuse"
        ),
        "copperBusbar": ItemDef(
            id: "copperBusbar", nameEN: "Copper Busbar", nameZH: "紫铜励磁汇流排",
            descEN: "Heavy flat copper bridge bar found beside the yellow Geiger-Muller counter. Clip together with Ceramic Coil Fuse to energize the coils!",
            descZH: "黄色盖革计数器旁拾得的紫铜励磁汇流排，与「陶瓷高压线圈保险丝」卡合组建励磁桥！",
            sfSymbol: "bolt.horizontal.fill", tint: Color(red: 0.86, green: 0.54, blue: 0.34), propAsset: "prop_copper_busbar"
        ),
        "magnetBridge": ItemDef(
            id: "magnetBridge", nameEN: "Helmholtz Bridge", nameZH: "亥姆霍兹励磁桥",
            descEN: "Fused high-current copper bridge for the Wilson cloud chamber Helmholtz magnet coils. Clamp onto the binding posts and throw the knife switch!",
            descZH: "组装完毕的亥姆霍兹励磁桥，卡上云室线圈接线柱并合闸通电点亮粒子雾迹！",
            sfSymbol: "bolt.horizontal.fill", tint: Color(red: 0.94, green: 0.66, blue: 0.36), propAsset: "prop_magnet_bridge"
        ),
        "leadExitKey": ItemDef(
            id: "leadExitKey", nameEN: "Shielded Lab Key", nameZH: "核物理实验室总钥匙",
            descEN: "Heavy brass key unlocked from the 9472 lead-lined isotope safe. Insert into the radiation-shielded basement exit door!",
            descZH: "输入 9472 开启铅衬同位素保险柜取出的核物理实验室总钥匙，开启辐射屏蔽钢门！",
            sfSymbol: "key.horizontal.fill", tint: Color(red: 0.88, green: 0.76, blue: 0.42), propAsset: "prop_vault_master_key"
        ),
        "batteryPack": ItemDef(
            id: "batteryPack", nameEN: "24V Cryo Battery", nameZH: "24V耐寒锂电池组",
            descEN: "Arctic-rated 24V lithium battery pack from the permafrost cryo-bench. Combine with the Thermal De-Icer Cartridge to melt door frost!",
            descZH: "低温工作台拾得的北极耐寒 24V 锂电池组，与「电热除霜芯」对接驱动除霜器！",
            sfSymbol: "battery.100", tint: Color(red: 0.96, green: 0.76, blue: 0.18), propAsset: "prop_cryo_battery"
        ),
        "heatCartridge": ItemDef(
            id: "heatCartridge", nameEN: "De-Icer Cartridge", nameZH: "电热除霜芯",
            descEN: "Ceramic thermal-probe heating cartridge unlocked from the 255/270/312 K cryo-thermostat. Tap 🔍 and snap in the 24V Cryo Battery!",
            descZH: "校准 255/270/312 K 温控仪后取出的电热除霜芯。点 🔍 装入「24V耐寒锂电池组」！",
            sfSymbol: "flame.fill", tint: Color(red: 0.76, green: 0.82, blue: 0.88), propAsset: "prop_heat_cartridge"
        ),
        "poweredDeicer": ItemDef(
            id: "poweredDeicer", nameEN: "Powered De-Icer", nameZH: "通电除霜装置",
            descEN: "24V-powered permafrost thermal de-icer unit. Clamp into the wall door-seal heater junction and flip the amber toggle to thaw the reader!",
            descZH: "通电就绪的热能除霜装置，接入墙面除霜接线盒并合闸融化防爆门读卡器厚霜！",
            sfSymbol: "flame.fill", tint: Color(red: 0.98, green: 0.62, blue: 0.22), propAsset: "prop_powered_deicer"
        ),
        "vaultKeycard": ItemDef(
            id: "vaultKeycard", nameEN: "Cryo Keycard", nameZH: "低温库门禁卡",
            descEN: "Svalbard cryo-vault override badge released by solving the 4×4 heritage grain Latin square. Insert into the thawed blast-door reader!",
            descZH: "解开 4×4 谷物拉丁方标本阵后弹出的低温库门禁卡，插入已解冻的防爆门读卡槽！",
            sfSymbol: "creditcard.fill", tint: Color(red: 0.56, green: 0.84, blue: 0.96), propAsset: "prop_cryo_keycard"
        ),
        "indentedPad": ItemDef(
            id: "indentedPad", nameEN: "Indented Notepad", nameZH: "压痕黄色便签纸",
            descEN: "1947 detective legal pad whose torn-off top page left crisp stylus indentations. Tap 🔍 and shade gently sideways with the 4B Charcoal Pencil!",
            descZH: "红木书桌上的压痕黄色便签纸，撕走的首页留下清晰笔迹压痕。点 🔍 用「4B软炭绘图铅笔」涂抹显影！",
            sfSymbol: "doc.text.fill", tint: Color(red: 0.94, green: 0.86, blue: 0.46), propAsset: "prop_indented_pad"
        ),
        "charcoalPencil": ItemDef(
            id: "charcoalPencil", nameEN: "4B Charcoal Pencil", nameZH: "4B软炭绘图铅笔",
            descEN: "Soft 4B drafting charcoal pencil tucked along the cork caseboard rail. Rub across the Indented Legal Notepad to lift hidden instructions!",
            descZH: "软木案情板边框拾得的 4B 软炭铅笔，轻擦「压痕黄色便签纸」显出百叶窗倾斜角度指令！",
            sfSymbol: "pencil.tip", tint: Color(red: 0.42, green: 0.42, blue: 0.46), propAsset: "prop_charcoal_pencil"
        ),
        "revealedMemo": ItemDef(
            id: "revealedMemo", nameEN: "Shaded Noir Memo", nameZH: "显影炭笔压痕便条",
            descEN: "Charcoal-rubbed detective note: \"SLAT ANGLE = 45° — READ ONLY AMBER LIT BANDS TOP TO BOTTOM — SKIP RED-PINNED DECOYS.\"",
            descZH: "炭笔显影出的侦探便条：「百叶窗角度 = 45° — 仅自上而下读取琥珀光带内的数字 — 忽略红图钉诱饵。」",
            sfSymbol: "doc.text.fill", tint: Color(red: 0.92, green: 0.80, blue: 0.36), propAsset: "prop_revealed_memo"
        ),
        "officeExitKey": ItemDef(
            id: "officeExitKey", nameEN: "Corridor Office Key", nameZH: "事务所走廊钥匙",
            descEN: "Vintage brass night-latch key unlocked from the 7539 inner filing strongbox after exposing Hugo's triple alibi contradiction.",
            descZH: "揭穿雨果三重证词矛盾、输入 7539 开启铁盒取出的侦探事务所走廊钥匙！",
            sfSymbol: "key.fill", tint: Color(red: 0.80, green: 0.82, blue: 0.86), propAsset: "prop_silver_key"
        ),
        "bareCable": ItemDef(
            id: "bareCable", nameEN: "Shielded Audio Cable", nameZH: "屏蔽音频线",
            descEN: "Quarter-inch braided studio audio lead with one stripped end found on the Studer 2-inch tape deck. Tap 🔍 and crimp on the Brass TRS Plug!",
            descZH: "两英寸母带盘式机旁拾得的屏蔽音频线，一端铜芯外露。点 🔍 压接「黄铜6.35mm音频插头」！",
            sfSymbol: "cable.connector", tint: Color(red: 0.48, green: 0.48, blue: 0.52), propAsset: "prop_bare_cable"
        ),
        "trsPlug": ItemDef(
            id: "trsPlug", nameEN: "Brass TRS Plug", nameZH: "黄铜6.35mm音频插头",
            descEN: "Machined brass 1/4-inch TRS jack unlocked from the 2467 outboard rack. Combine with Shielded Audio Cable to complete the patch chain!",
            descZH: "输入 2467 开启机架柜取出的 6.35mm 黄铜音频插头，与「屏蔽音频线」压接成修复跳线！",
            sfSymbol: "powerplug.fill", tint: Color(red: 0.90, green: 0.74, blue: 0.38), propAsset: "prop_trs_plug"
        ),
        "repairedPatchCable": ItemDef(
            id: "repairedPatchCable", nameEN: "Soldered TRS Cable", nameZH: "修复6.35mm跳线",
            descEN: "Repaired balanced TRS patch lead. Plug into the Studio B patch-bay matrix, route TAPE→PREAMP→EQ→COMP→LOCK, and set threshold to +18 dB!",
            descZH: "修复完成的 6.35mm 平衡跳线，接入跳线板按 TAPE→PREAMP→EQ→COMP→LOCK 路由并调至 +18 dB！",
            sfSymbol: "cable.connector", tint: Color(red: 0.92, green: 0.76, blue: 0.40), propAsset: "prop_trs_cable"
        ),
        "airlockStudioKey": ItemDef(
            id: "airlockStudioKey", nameEN: "Acoustic Airlock Key", nameZH: "隔音气密门钥匙",
            descEN: "Heavy studio deadbolt key dropped after tripping the +18 dB compressor relay and extinguishing ON AIR lockdown.",
            descZH: "触发 +18 dB 压限继电器熄灭 ON AIR 锁闭灯后弹出的隔音气密门钥匙！",
            sfSymbol: "key.fill", tint: Color(red: 0.76, green: 0.78, blue: 0.82), propAsset: "prop_padlock_key"
        ),
        "ivoryHookTip": ItemDef(
            id: "ivoryHookTip", nameEN: "Ivory Hook Blade", nameZH: "象牙暗扣钩头",
            descEN: "Carved French ivory corset-clasp hook blade from the oak cutting table. Tap 🔍 and fit into the Turned Ebony Ferrule Handle!",
            descZH: "橡木裁剪台拾得的巴黎象牙胸衣暗扣钩头。点 🔍 与「黑檀木旋纹握柄」榫接组装！",
            sfSymbol: "scissors", tint: Color(red: 0.95, green: 0.90, blue: 0.76), propAsset: "prop_ivory_hook"
        ),
        "ebonyHandle": ItemDef(
            id: "ebonyHandle", nameEN: "Ebony Ferrule Handle", nameZH: "黑檀木旋纹握柄",
            descEN: "Turned ebony and brass ferrule handle unlocked from the 3726 gilded sewing cabinet. Combine with Ivory Clasp Hook Blade!",
            descZH: "输入 3726 开启鎏金缝纫柜取出的黑檀木旋纹握柄，与「象牙暗扣钩头」拼装成胸衣暗扣起子！",
            sfSymbol: "hammer.fill", tint: Color(red: 0.34, green: 0.28, blue: 0.26), propAsset: "prop_ebony_handle"
        ),
        "corsetClaspKey": ItemDef(
            id: "corsetClaspKey", nameEN: "Bust Clasp Tool", nameZH: "高定胸衣暗扣起子",
            descEN: "Bespoke ivory-and-ebony haute couture clasp lever. After setting the mannequin metric dials (94-66-61-38 cm), slip beneath the corset bone!",
            descZH: "组装完毕的高定胸衣暗扣起子。将人台公制旋钮调至 94-66-61-38 cm 后插入胸骨缝撬开暗扣！",
            sfSymbol: "wrench.and.screwdriver.fill", tint: Color(red: 0.88, green: 0.72, blue: 0.42), propAsset: "prop_clasp_tool"
        ),
        "coutureSalonKey": ItemDef(
            id: "coutureSalonKey", nameEN: "Gilded Salon Key", nameZH: "鎏金工坊沙龙钥匙",
            descEN: "Ornate Parisian bronze-gilt salon key nestled inside the split mahogany couture mannequin. Unlock the Rue Saint-Honore exit doors!",
            descZH: "撬开红木高定人台后从绯红丝绒暗格取出的鎏金工坊沙龙钥匙，开启法式沙龙大门！",
            sfSymbol: "key.horizontal.fill", tint: Color(red: 0.96, green: 0.80, blue: 0.38), propAsset: "prop_atelier_key"
        ),
        "brassHandle": ItemDef(
            id: "brassHandle", nameEN: "Freezer Lever", nameZH: "铸铜冷库门把手杆",
            descEN: "Heavy cast-brass walk-in cold-room lever arm missing its pivot clevis pin, found on the butcher-block prep island. Tap 🔍 to lock the pin!",
            descZH: "实木料理岛拾得的铸铜冷库门把手杆，缺少轴孔固定销。找到「黄铜门闩固定销」后点 🔍 拼装！",
            sfSymbol: "lock.open.fill", tint: Color(red: 0.86, green: 0.68, blue: 0.34), propAsset: "prop_freezer_lever"
        ),
        "powerCord": ItemDef(
            id: "powerCord", nameEN: "Heater Power Cord", nameZH: "防水恒温棒电源线",
            descEN: "Heavy insulated French immersion-circulator power cord unlocked from the 2075 dry-store pantry safe. Plug into the sous-vide bath head!",
            descZH: "输入 2075 开启干货密码柜取出的防水恒温棒电源线，接入低温慢煮水浴槽顶部插座！",
            sfSymbol: "powerplug.fill", tint: Color(red: 0.38, green: 0.40, blue: 0.44), propAsset: "prop_power_cord"
        ),
        "latchClevisPin": ItemDef(
            id: "latchClevisPin", nameEN: "Latch Clevis Pin", nameZH: "黄铜门闩固定销",
            descEN: "Machined brass pivot clevis pin freed after melting the beeswax seal at 55→65→85°C. Combine with Cast-Brass Freezer Lever!",
            descZH: "以 55→65→85°C 慢煮融化蜂蜡筒取出的黄铜门闩固定销，与「铸铜冷库门把手杆」锁定组装！",
            sfSymbol: "pin.fill", tint: Color(red: 0.90, green: 0.74, blue: 0.38), propAsset: "prop_clasp_pin"
        ),
        "assembledFreezerLatch": ItemDef(
            id: "assembledFreezerLatch", nameEN: "Complete Freezer Handle", nameZH: "完整黄铜冷库门把手",
            descEN: "Fully pinned cast-brass walk-in freezer cam handle. Bolt onto the cold-room cam spindle and pull down to crack the rubber gasket!",
            descZH: "安装完固定销的完整黄铜冷库门把手，装上冷库门凸轮轴向下压开气密胶条逃脱！",
            sfSymbol: "lock.open.fill", tint: Color(red: 0.94, green: 0.76, blue: 0.36), propAsset: "prop_freezer_latch"
        ),

        // Wave 7 (Rooms 59–68)
        "sabreBlade": ItemDef(
            id: "sabreBlade", nameEN: "Champagne Sabre Blade", nameZH: "雕花精钢香槟军刀刃",
            descEN: "Curved engraved steel champagne sabre blade found on the Reims tasting barrel. Tap 🔍 to inspect and lock on the Napoleon brass hilt!",
            descZH: "在兰斯品酒桶上找到的雕花精钢香槟军刀刃。找到黄铜刀柄后点 🔍 组合！",
            sfSymbol: "scissors", tint: Color(red: 0.82, green: 0.85, blue: 0.90), propAsset: "prop_sabre_blade"
        ),
        "brassHilt": ItemDef(
            id: "brassHilt", nameEN: "Napoleon Brass Hilt", nameZH: "拿破仑黄铜刀柄护手",
            descEN: "Ornate solid-brass Napoleon-era D-guard sabre hilt retrieved from the 0409 vintage oak casket. Combine with the Champagne Sabre Blade!",
            descZH: "开启 0409 橡木珍藏匣获得的拿破仑时期黄铜护手刀柄，与香槟军刀刃锁合！",
            sfSymbol: "shield.fill", tint: Color(red: 0.90, green: 0.74, blue: 0.36), propAsset: "prop_sabre_hilt"
        ),
        "champagneSabre": ItemDef(
            id: "champagneSabre", nameEN: "Ceremonial Sabre", nameZH: "仪式香槟军刀",
            descEN: "Assembled ceremonial Champagne sabre. Once the pupitre riddling rack releases the chilled Magnum, align its blunt spine along the glass seam!",
            descZH: "组装完成的仪式香槟军刀。转瓶架暗格打开后，用刀背对准冰镇大瓶香槟接缝削开瓶口！",
            sfSymbol: "wand.and.stars", tint: Color(red: 0.94, green: 0.80, blue: 0.42), propAsset: "prop_champagne_sabre"
        ),
        "cellarGateKey": ItemDef(
            id: "cellarGateKey", nameEN: "Wrought-Iron Cellar Key", nameZH: "锻铁地窖门钥匙",
            descEN: "Antique forged iron cellar key freed from the hollow neck cavity of the sabred Magnum. Fits the Reims vineyard exit gate padlock!",
            descZH: "削开香槟瓶口后从暗腔弹出的锻铁地窖钥匙，开启白垩岩酒窖锻铁大门！",
            sfSymbol: "key.fill", tint: Color(red: 0.72, green: 0.74, blue: 0.78), propAsset: "prop_cellar_key"
        ),
        "brassCroupierRake": ItemDef(
            id: "brassCroupierRake", nameEN: "Brass Rake Head", nameZH: "黄铜荷官筹码耙头",
            descEN: "Solid brushed-brass Monte Carlo croupier rake head from the gilded portrait console. Tap 🔍 to thread on the mahogany shaft!",
            descZH: "在鎏金肖像大理石台面找到的黄铜筹码耙头。找到红木耙柄后点 🔍 旋合！",
            sfSymbol: "hammer.fill", tint: Color(red: 0.90, green: 0.75, blue: 0.38), propAsset: "prop_rake_head"
        ),
        "mahoganyShaft": ItemDef(
            id: "mahoganyShaft", nameEN: "Mahogany Rake Shaft", nameZH: "螺纹红木耙柄",
            descEN: "Polished threaded mahogany croupier pole resting along the European roulette rail. Screw into the Brass Croupier Rake Head!",
            descZH: "欧式轮盘桌木边栏上的螺纹红木耙柄，旋入黄铜筹码耙头组成长柄耙！",
            sfSymbol: "line.diagonal", tint: Color(red: 0.62, green: 0.30, blue: 0.22), propAsset: "prop_mahogany_shaft"
        ),
        "croupierRake": ItemDef(
            id: "croupierRake", nameEN: "Croupier Chip Rake", nameZH: "荷官长柄筹码耙",
            descEN: "Full-length Monte Carlo mahogany-and-brass croupier rake. Reach across the Texas Hold'em table to hook and pull aside the crimson velvet shroud!",
            descZH: "组装完成的荷官长柄筹码耙，可伸过德州扑克桌勾住天鹅绒盖布拉环！",
            sfSymbol: "wrench.and.screwdriver.fill", tint: Color(red: 0.86, green: 0.68, blue: 0.34), propAsset: "prop_croupier_rake"
        ),
        "monteCarloKey": ItemDef(
            id: "monteCarloKey", nameEN: "Salon Prive Gilded Key", nameZH: "贵宾沙龙鎏金钥匙",
            descEN: "Heavy Belle Epoque gold-plated salon key recovered from the double-locked croupier podium safe. Unbolts the Monte Carlo terrace doors!",
            descZH: "双密码开启荷官台保险箱后取出的鎏金钥匙，开启蒙特卡洛露台双开门！",
            sfSymbol: "key.fill", tint: Color(red: 0.96, green: 0.82, blue: 0.40), propAsset: "prop_gold_key"
        ),
        "brassCrankShaft": ItemDef(
            id: "brassCrankShaft", nameEN: "Dumbwaiter Pulley Shaft", nameZH: "传菜梯滑轮方轴",
            descEN: "Heavy machined brass square-arbor shaft found beside the 1928 concierge guest ledger. Tap 🔍 to fit the spoked pulley wheel!",
            descZH: "大酒店礼宾登记簿旁拾得的黄铜传菜梯方轴。找到辐条手轮后点 🔍 拼装！",
            sfSymbol: "line.diagonal", tint: Color(red: 0.88, green: 0.72, blue: 0.38), propAsset: "prop_crank_shaft"
        ),
        "brassCrankWheel": ItemDef(
            id: "brassCrankWheel", nameEN: "Brass Pulley Wheel", nameZH: "黄铜辐条手轮",
            descEN: "Spoked solid-brass pulley handwheel delivered via pneumatic dispatch canister after routing all 4 VIP keys. Fit onto the Pulley Shaft!",
            descZH: "归位四把贵宾钥匙后由气动传信筒送达的黄铜辐条手轮，装在方轴上合成升降摇柄！",
            sfSymbol: "gearshape.fill", tint: Color(red: 0.92, green: 0.76, blue: 0.40), propAsset: "prop_pulley_wheel"
        ),
        "dumbwaiterCrank": ItemDef(
            id: "dumbwaiterCrank", nameEN: "Dumbwaiter Hoist Crank", nameZH: "传菜梯升降摇柄",
            descEN: "Assembled spoked brass hoist crank. Once the 0853 combination lock releases, seat into the dumbwaiter arbor and wind the oak shutter open!",
            descZH: "组装完成的黄铜升降摇柄。拨开 0853 密码锁后插入传菜井方轴摇起橡木闸门！",
            sfSymbol: "circle.circle.fill", tint: Color(red: 0.94, green: 0.78, blue: 0.38), propAsset: "prop_dumbwaiter_crank"
        ),
        "lobbyMasterKey": ItemDef(
            id: "lobbyMasterKey", nameEN: "Grand Lobby Master Key", nameZH: "大堂黄铜总钥匙",
            descEN: "Ornate golden grand-hotel master key riding inside the lit brass dumbwaiter cab. Unlocks the Art-Deco brass-grilled lobby exit door!",
            descZH: "摇开传菜井后在黄铜轿厢绒盘中取出的大堂总钥匙，开启装饰艺术黄铜大门！",
            sfSymbol: "key.fill", tint: Color(red: 0.96, green: 0.80, blue: 0.36), propAsset: "prop_faberge_key"
        ),
        "kumikoPin": ItemDef(
            id: "kumikoPin", nameEN: "Cedar Alignment Dowel", nameZH: "雕花桧木定位销",
            descEN: "Finely turned pale Japanese hinoki cedar dowel pin found on the kaiseki counter. Interlocks with the Dovetail Joinery Spline!",
            descZH: "京都桧木料理台上找到的雕花定位木销，可插入燕尾榫木契销孔！",
            sfSymbol: "cube.fill", tint: Color(red: 0.90, green: 0.78, blue: 0.58), propAsset: "prop_kumiko_pin"
        ),
        "hinokiWedge": ItemDef(
            id: "hinokiWedge", nameEN: "Dovetail Joinery Spline", nameZH: "燕尾榫木契",
            descEN: "Hand-planed hinoki dovetail spline unlocked from the 3875 charcoal hearth drawer. Tap 🔍 and pin with the Cedar Alignment Dowel!",
            descZH: "输入 3875 开启土锅炉灶抽屉取出的燕尾榫木契，点 🔍 插入桧木定位销组合！",
            sfSymbol: "puzzlepiece.fill", tint: Color(red: 0.86, green: 0.70, blue: 0.48), propAsset: "prop_hinoki_wedge"
        ),
        "kumikoSlideKey": ItemDef(
            id: "kumikoSlideKey", nameEN: "Cedar Joinery Key", nameZH: "榫卯组合木钥",
            descEN: "Interlocked Japanese hinoki cedar joinery slide key. Seat into the side dovetail slot of the Kumiko Himitsu-Bako box to free its tracks!",
            descZH: "榫卯咬合完成的桧木组合木钥，插入寄木细工秘密箱侧面燕尾槽解锁滑轨！",
            sfSymbol: "key.fill", tint: Color(red: 0.92, green: 0.76, blue: 0.50), propAsset: "prop_kumiko_key"
        ),
        "shojiLatchKey": ItemDef(
            id: "shojiLatchKey", nameEN: "Brass Noren Key", nameZH: "暖帘拉门铜钥",
            descEN: "Traditional Kyoto brass shoji mortise key popped from the solved 5×5 Kumiko box. Part the indigo noren and slide the cedar screen open!",
            descZH: "解开 5×5 寄木细工秘密箱弹出的黄铜拉门钥匙，拨开靛蓝暖帘滑开障子门！",
            sfSymbol: "key.fill", tint: Color(red: 0.88, green: 0.72, blue: 0.36), propAsset: "prop_fusuma_key"
        ),
        "smudgedCrystal": ItemDef(
            id: "smudgedCrystal", nameEN: "Smudged Watch Crystal", nameZH: "留有指纹的蓝宝石表镜",
            descEN: "Domed sapphire watch crystal bearing the master watchmaker's latent thumbprint. Tap 🔍 and dust with the Graphite Powder & Tape Kit!",
            descZH: "留有制表大师潜指纹的蓝宝石表镜。取得石墨粉刷套装后点 🔍 拓印提取！",
            sfSymbol: "circle.dashed", tint: Color(red: 0.74, green: 0.84, blue: 0.94), propAsset: "prop_watch_crystal"
        ),
        "graphiteBrush": ItemDef(
            id: "graphiteBrush", nameEN: "Graphite Lifting Kit", nameZH: "石墨粉刷与拓印胶膜",
            descEN: "Precision watchmaker's camel-hair graphite brush and clear print-lifting film unlocked from the 1-07-12-SAT perpetual calendar!",
            descZH: "校准 1-07-12-SAT 万年历后弹出的石墨粉刷与拓印胶膜，用于提取蓝宝石表镜上的指纹！",
            sfSymbol: "paintbrush.fill", tint: Color(red: 0.62, green: 0.66, blue: 0.72), propAsset: "prop_graphite_kit"
        ),
        "liftedPrintFilm": ItemDef(
            id: "liftedPrintFilm", nameEN: "Master's Lifted Print", nameZH: "制表大师指纹拓膜",
            descEN: "Clear forensic silicone film bearing a sharp graphite impression of the master watchmaker's thumbprint. Press onto the biometric glass dome scanner!",
            descZH: "成功拓印制表大师指纹的透明硅胶膜，输入 6845 后贴在防弹玻璃展柜光学指纹仪上！",
            sfSymbol: "hand.raised.fill", tint: Color(red: 0.78, green: 0.86, blue: 0.96), propAsset: "prop_lifted_print"
        ),
        "vaultChronometerKey": ItemDef(
            id: "vaultChronometerKey", nameEN: "Platinum Winding Key", nameZH: "铂金金库上链钥匙",
            descEN: "Heavy machined platinum Swiss vault arbor key retrieved beneath the elevated glass dome. Turns the square vault lock 360 degrees!",
            descZH: "升起生物识别防弹玻璃罩取出的铂金金库上链钥匙，插入日内瓦金库门方孔旋转开启！",
            sfSymbol: "key.fill", tint: Color(red: 0.84, green: 0.88, blue: 0.94), propAsset: "prop_silver_key"
        ),
        "brassProtractorPin": ItemDef(
            id: "brassProtractorPin", nameEN: "Mirror Hinge Pin", nameZH: "试衣镜铰链定角销",
            descEN: "Precision cylindrical brass protractor locking pin resting beside the Savile Row navy jacket. Tap 🔍 to assemble with the Engraved Key Bow!",
            descZH: "萨维尔街西装旁拾得的黄铜量角铰链定角销，拿到雕花匙柄后点 🔍 组装！",
            sfSymbol: "ruler.fill", tint: Color(red: 0.90, green: 0.74, blue: 0.38), propAsset: "prop_protractor_pin"
        ),
        "hingeTorqueBow": ItemDef(
            id: "hingeTorqueBow", nameEN: "Engraved Brass Key Bow", nameZH: "雕花黄铜铰链匙柄",
            descEN: "Clover-cut Savile Row brass torque handle unlocked from the 6924 wool swatch cabinet. Cross-pin onto the Mirror Hinge Locking Pin!",
            descZH: "输入 6924 开启羊毛色卡柜取出的三叶雕花黄铜匙柄，与铰链定角销拼装！",
            sfSymbol: "shield.fill", tint: Color(red: 0.88, green: 0.70, blue: 0.34), propAsset: "prop_hinge_bow"
        ),
        "mirrorHingeKey": ItemDef(
            id: "mirrorHingeKey", nameEN: "Mirror Hinge Key", nameZH: "校准试衣镜调角匙",
            descEN: "Calibrated Savile Row brass protractor hinge key. Seat into the three-way tailor mirror knuckle to swing and lock the wings at 60 degrees!",
            descZH: "组装完成的试衣镜调角匙，插入三面穿衣镜顶部量角铰链锁孔，精确锁定 60°！",
            sfSymbol: "key.fill", tint: Color(red: 0.94, green: 0.78, blue: 0.38), propAsset: "prop_mirror_hinge_key"
        ),
        "wardrobeToggleKey": ItemDef(
            id: "wardrobeToggleKey", nameEN: "Savile Toggle Latch Key", nameZH: "萨维尔暗门衣钩钥匙",
            descEN: "Bespoke Mayfair wardrobe latch key unlocked from the 2956 octagonal pedestal dial. Fits the concealed coat-hook lock inside the oak wardrobe!",
            descZH: "输入 2956 开启八角试衣台取出的定制衣柜暗门钥匙，插入衣钩暗锁推开橡木密门！",
            sfSymbol: "key.fill", tint: Color(red: 0.90, green: 0.74, blue: 0.40), propAsset: "prop_loft_key"
        ),
        "coreLoupe": ItemDef(
            id: "coreLoupe", nameEN: "Polarizing Core Loupe", nameZH: "偏光冰芯显微镜",
            descEN: "Precision polar glaciology loupe from the stainless Dome C workbench. Clamp onto the backlit ice-core rail to inspect dark tephra bands!",
            descZH: "南极工作台拾得的偏光冰芯显微镜，夹装到背光冰芯槽导轨上辨识火山灰层！",
            sfSymbol: "magnifyingglass", tint: Color(red: 0.68, green: 0.84, blue: 0.96), propAsset: "prop_vernier_loupe"
        ),
        "cryoCell": ItemDef(
            id: "cryoCell", nameEN: "Lithium Cryo-Cell", nameZH: "低温锂电池芯",
            descEN: "High-discharge arctic-grade lithium cryo-cell unlocked from the 0536 cryo-archive locker. Locks into the breech of the De-Icer Lance Barrel!",
            descZH: "输入 0536 开启低温样本柜取出的极地低温锂电池芯，装入除冰热枪尾槽通电！",
            sfSymbol: "battery.100", tint: Color(red: 0.32, green: 0.74, blue: 0.96), propAsset: "prop_cryo_cell"
        ),
        "lanceBarrel": ItemDef(
            id: "lanceBarrel", nameEN: "De-Icer Lance Barrel", nameZH: "除冰热枪枪管",
            descEN: "Copper-coiled stainless thermal de-icer barrel melted free at exactly 1880W. Tap 🔍 to lock in the Lithium Cryo-Cell!",
            descZH: "以精确 1880W 融出冰芯胶囊获得的铜线圈热枪枪管，点 🔍 装入低温锂电池芯！",
            sfSymbol: "flame.fill", tint: Color(red: 0.86, green: 0.56, blue: 0.36), propAsset: "prop_lance_barrel"
        ),
        "thermalLance": ItemDef(
            id: "thermalLance", nameEN: "Powered Thermal Lance", nameZH: "通电热能除冰枪",
            descEN: "Energized polar thermal de-icer lance glowing hot. Melt the solid ice sealing the polar bulkhead locking collar before turning the red dog-wheel!",
            descZH: "已通电加热的极地热能除冰枪，融化水密门锁环坚冰后即可转动红色手轮逃离！",
            sfSymbol: "flame.fill", tint: Color(red: 0.98, green: 0.58, blue: 0.24), propAsset: "prop_thermal_lance"
        ),
        "valveKey": ItemDef(
            id: "valveKey", nameEN: "Brass Valve Key", nameZH: "黄铜阀门扳键",
            descEN: "Heavy forged T-handle brass geothermal valve key from the basalt tool pegboard. Seat onto the seized Bay 1 manifold square stem!",
            descZH: "玄武岩工具板拾得的锻造 T 形黄铜阀门扳键，套入 1 号换热管方轴解锁回路！",
            sfSymbol: "wrench.fill", tint: Color(red: 0.90, green: 0.72, blue: 0.34), propAsset: "prop_valve_key"
        ),
        "wheelRim": ItemDef(
            id: "wheelRim", nameEN: "Cast-Iron Wheel Rim", nameZH: "铸铁阀轮外环",
            descEN: "Heavy dark cast-iron blast-door handwheel rim released after routing Bays 1+3+4 to 216°C. Tap 🔍 to bolt in the Hex Drive Hub!",
            descZH: "开启 1+3+4 号冷却回路降至 216°C 弹出的铸铁阀轮外环，点 🔍 装入六角轮毂！",
            sfSymbol: "circle.circle.fill", tint: Color(red: 0.46, green: 0.48, blue: 0.52), propAsset: "prop_wheel_rim"
        ),
        "driveHub": ItemDef(
            id: "driveHub", nameEN: "Hex Drive Hub", nameZH: "六角驱动轮毂",
            descEN: "Machined steel splined hexagonal drive hub unlocked from the 1036 bar borehole telemetry drawer. Bolts cleanly inside the Cast-Iron Wheel Rim!",
            descZH: "输入 1036 bar 开启压力遥测抽屉取出的六角花键驱动轮毂，与铸铁阀轮外环组装！",
            sfSymbol: "hexagon.fill", tint: Color(red: 0.74, green: 0.78, blue: 0.84), propAsset: "prop_drive_hub"
        ),
        "blastWheel": ItemDef(
            id: "blastWheel", nameEN: "Blast-Valve Handwheel", nameZH: "组装防爆阀手轮",
            descEN: "Complete bolted cast-iron geothermal blast-valve handwheel. Mount onto the bare splined blast-door spindle and spin counter-clockwise!",
            descZH: "拼装完成的重型防爆阀手轮，套上圆形防爆门中央花键轴逆时针旋开竖井电梯！",
            sfSymbol: "gearshape.fill", tint: Color(red: 0.68, green: 0.72, blue: 0.76), propAsset: "prop_assembled_wheel"
        ),
        "davyLamp": ItemDef(
            id: "davyLamp", nameEN: "Davy Safety Lamp", nameZH: "矿工戴维安全灯",
            descEN: "Lit vintage brass-and-copper miner's Davy wire-gauze safety lamp from the salt chapel bench. Place inside the glass firedamp chimney to measure methane flame caps!",
            descZH: "盐矿木凳上拾得的点亮戴维金属网安全灯，放入玻璃瓦斯检测烟囱观测蓝色甲烷焰帽！",
            sfSymbol: "lightbulb.fill", tint: Color(red: 0.96, green: 0.76, blue: 0.34), propAsset: "prop_davy_lamp"
        ),
        "ratchetPawl": ItemDef(
            id: "ratchetPawl", nameEN: "Iron Ratchet Pawl", nameZH: "锻铁棘轮棘爪",
            descEN: "Forged iron hoist ratchet pawl revealed in the salt altar reliquary after aligning the halite prisms to 24°-30°-37°. Pins into the Oak Brake Lever Bar!",
            descZH: "将岩盐折射棱镜调至 24°-30°-37° 开启圣坛暗龛取出的锻铁棘爪，可钉入橡木制动杠杆！",
            sfSymbol: "wrench.and.screwdriver.fill", tint: Color(red: 0.56, green: 0.58, blue: 0.62), propAsset: "prop_ratchet_pawl"
        ),
        "brakeBar": ItemDef(
            id: "brakeBar", nameEN: "Oak Brake Lever Bar", nameZH: "橡木制动杠杆",
            descEN: "Sturdy iron-ferruled oak mine-hoist brake lever unlocked by calibrating methane scales to 2.0-3.0-3.5%. Tap 🔍 to pin the Iron Ratchet Pawl!",
            descZH: "将甲烷刻度调至 2.0-3.0-3.5% 开启瓦斯柜取出的橡木制动杠杆，点 🔍 装上锻铁棘爪！",
            sfSymbol: "hammer.fill", tint: Color(red: 0.66, green: 0.48, blue: 0.30), propAsset: "prop_brake_bar"
        ),
        "hoistHandle": ItemDef(
            id: "hoistHandle", nameEN: "Hoist Brake Handle", nameZH: "完整绞车制动柄",
            descEN: "Engaged oak-and-iron mine-shaft brake lever with ratchet pawl pinned tight. Slot into the timber hoist quadrant and pull to lift the cage!",
            descZH: "装配棘爪的完整绞车制动柄，插入木制矿井绞车扇形齿盘向后拉动抬起升井笼门！",
            sfSymbol: "switch.2", tint: Color(red: 0.74, green: 0.56, blue: 0.36), propAsset: "prop_hoist_handle"
        ),
        "irLens": ItemDef(
            id: "irLens", nameEN: "Germanium IR Lens", nameZH: "锗晶体红外滤镜",
            descEN: "Precision anodized germanium infrared bandpass filter lens from the caldera gear case. Thread onto the bare FLIR thermal camera objective!",
            descZH: "地堡仪器箱中拾得的锗晶体红外滤镜，旋上红外光谱墙热成像镜头解析喷气孔波长！",
            sfSymbol: "camera.filters", tint: Color(red: 0.54, green: 0.62, blue: 0.72), propAsset: "prop_ir_lens"
        ),
        "overrideChip": ItemDef(
            id: "overrideChip", nameEN: "Seismic Override Chip", nameZH: "防震越权芯片",
            descEN: "Gold-pinned volcanic seismic override microcontroller ejected after ranking fumaroles hottest→coolest (Γ-Α-Ε-Β-Δ). Seats inside the Ceramic Key Housing!",
            descZH: "按维恩定律由热至冷排序 Γ-Α-Ε-Β-Δ 弹出的防震越权芯片，嵌入耐热陶瓷钥匙壳！",
            sfSymbol: "cpu.fill", tint: Color(red: 0.34, green: 0.78, blue: 0.46), propAsset: "prop_override_chip"
        ),
        "keyHousing": ItemDef(
            id: "keyHousing", nameEN: "Ceramic Key Housing", nameZH: "耐热陶瓷钥匙壳",
            descEN: "Heat-resistant terracotta-ceramic seismic key shell freed by purging sulfur vents at 138 s. Tap 🔍 to seat the Seismic Override Chip!",
            descZH: "设定 138 秒同步排硫净气后取出的耐热陶瓷钥匙壳，点 🔍 装入防震越权芯片！",
            sfSymbol: "lock.shield.fill", tint: Color(red: 0.74, green: 0.46, blue: 0.40), propAsset: "prop_key_housing"
        ),
        "seismicKey": ItemDef(
            id: "seismicKey", nameEN: "Programmed Seismic Key", nameZH: "编程防震越权钥匙",
            descEN: "Assembled ceramic-and-silicon volcanic seismic override key. Insert into the armored shutter hydraulic bezel and throw the red pull-handle!",
            descZH: "组装完成的编程防震越权钥匙，插入钢制防震闸门右侧液压插槽拉动红色拉手升闸逃离！",
            sfSymbol: "lock.open.fill", tint: Color(red: 0.92, green: 0.54, blue: 0.32), propAsset: "prop_seismic_key"
        )
    ]
}
