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

    var id: Int { rawValue }

    var badgeEN: String { String(format: "ROOM %02d", rawValue) }
    var badgeZH: String { String(format: "第 %02d 室", rawValue) }

    var stars: String {
        switch self {
        case .room1: return "★☆☆☆☆"
        case .room2: return "★★☆☆☆"
        case .room3: return "★★★☆☆"
        case .room4: return "★★★☆☆"
        case .room5: return "★★★★☆"
        case .room6: return "★★★★☆"
        case .room7: return "★★★★☆"
        case .room8: return "★★★★★"
        case .room9: return "★★★★★"
        case .room10: return "★★★★★"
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
        )
    ]
}
