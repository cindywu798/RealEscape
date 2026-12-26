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
        )
    ]
}
