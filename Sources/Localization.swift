import Foundation

enum RulerLanguage: String, CaseIterable, Identifiable {
    case zh
    case en
    case ru
    case fr
    case es

    var id: String { rawValue }
    var displayName: String {
        switch self {
        case .zh: return "中文"
        case .en: return "English"
        case .ru: return "Русский"
        case .fr: return "Français"
        case .es: return "Español"
        }
    }
}

enum RulerStringKey {
    case appName
    case settingsTitle
    case subtitle
    case language
    case appearance
    case rulerColor
    case ringColor
    case originColor
    case yellow
    case green
    case red
    case cyan
    case black
    case white
    case customColor
    case customColorPanelTitle
    case millimeterTicks
    case millimeterHelp
    case showNumbers
    case transparentCenter
    case lockRuler
    case lockHelp
    case adjustMode
    case symmetric
    case independent
    case symmetricHelp
    case independentHelp
    case lengthCM
    case horizontalTotal
    case verticalTotal
    case centerToLeft
    case centerToRight
    case centerToUp
    case centerToDown
    case currentTotal
    case horizontalShort
    case verticalShort
    case centerPosition
    case fromLeft
    case fromTop
    case positionHelp
    case moveToCursorScreen
    case centimeterConversion
    case systemSize
    case reportedPhysicalSize
    case fallbackPhysicalSize
    case noDisplay
    case about
    case author
    case license
    case showRuler
    case hideRuler
    case modeSymmetricMenu
    case modeIndependentMenu
    case lock
    case unlock
    case moveCurrentScreen
    case settings
    case quit
}

func rulerText(_ key: RulerStringKey, language: RulerLanguage) -> String {
    let text: (zh: String, en: String, ru: String, fr: String, es: String)
    switch key {
    case .appName: text = ("屏幕十字标尺", "Screen Cross Ruler", "Экранная линейка", "Règle en croix", "Regla en cruz")
    case .settingsTitle: text = ("屏幕十字标尺设置", "Screen Cross Ruler Settings", "Настройки экранной линейки", "Réglages de la règle en croix", "Ajustes de la regla en cruz")
    case .subtitle: text = ("拖中心移动，拖四个圆形端点调整长度", "Drag the center to move; drag endpoints to resize", "Перетащите центр для перемещения, а концы — для изменения длины", "Déplacez la règle par son centre et ajustez sa longueur par ses extrémités", "Arrastra el centro para mover la regla y los extremos para ajustar su longitud")
    case .language: text = ("界面语言", "Language", "Язык интерфейса", "Langue", "Idioma")
    case .appearance: text = ("外观与显示", "Appearance & Display", "Оформление", "Apparence et affichage", "Apariencia y visualización")
    case .rulerColor: text = ("标尺颜色", "Ruler color", "Цвет линейки", "Couleur de la règle", "Color de la regla")
    case .ringColor: text = ("中心圆环颜色", "Center ring color", "Цвет центрального кольца", "Couleur de l’anneau central", "Color del anillo central")
    case .originColor: text = ("原点颜色", "Origin dot color", "Цвет точки в начале координат", "Couleur du point d’origine", "Color del punto de origen")
    case .yellow: text = ("黄色（默认）", "Yellow (Default)", "Жёлтый (по умолчанию)", "Jaune (par défaut)", "Amarillo (predeterminado)")
    case .green: text = ("绿色", "Green", "Зелёный", "Vert", "Verde")
    case .red: text = ("红色", "Red", "Красный", "Rouge", "Rojo")
    case .cyan: text = ("青色", "Cyan", "Голубой", "Cyan", "Cian")
    case .black: text = ("黑色", "Black", "Чёрный", "Noir", "Negro")
    case .white: text = ("白色", "White", "Белый", "Blanc", "Blanco")
    case .customColor: text = ("自选色…", "Custom Color…", "Другой цвет…", "Autre couleur…", "Otro color…")
    case .customColorPanelTitle: text = ("选择标尺颜色", "Choose Ruler Color", "Выбор цвета линейки", "Choisir la couleur de la règle", "Elegir el color de la regla")
    case .millimeterTicks: text = ("显示毫米刻度", "Show millimeter ticks", "Миллиметровые деления", "Afficher les graduations millimétriques", "Mostrar marcas de milímetros")
    case .millimeterHelp: text = ("关闭时仅显示厘米主刻度。", "When off, only centimeter ticks are shown.", "При отключении видны только сантиметровые деления.", "Si cette option est désactivée, seuls les centimètres sont gradués.", "Al desactivar esta opción, solo se marcan los centímetros.")
    case .showNumbers: text = ("显示坐标数字", "Show coordinate numbers", "Показывать координаты", "Afficher les valeurs des coordonnées", "Mostrar los valores de las coordenadas")
    case .transparentCenter: text = ("中心圆透明", "Transparent center", "Прозрачный центр", "Centre transparent", "Centro transparente")
    case .lockRuler: text = ("锁定标尺", "Lock ruler", "Закрепить линейку", "Verrouiller la règle", "Bloquear la regla")
    case .lockHelp: text = ("锁定后中心和端点完全穿透鼠标，防止误拖。", "Locked handles pass clicks through to prevent accidental dragging.", "У закреплённой линейки щелчки проходят сквозь центр и концы.", "Une fois la règle verrouillée, les clics traversent ses poignées.", "Con la regla bloqueada, los clics atraviesan el centro y los extremos.")
    case .adjustMode: text = ("调整方式", "Resize Mode", "Изменение длины", "Mode de redimensionnement", "Modo de ajuste")
    case .symmetric: text = ("中心对称", "Symmetric", "Симметрично", "Symétrique", "Simétrico")
    case .independent: text = ("四边独立", "Independent", "Независимо", "Indépendant", "Independiente")
    case .symmetricHelp: text = ("拖动任一端点时，对侧同步变化，中心保持不动。", "Dragging one endpoint mirrors the opposite side while the center stays fixed.", "При перетаскивании конца противоположная сторона меняется симметрично, а центр остаётся на месте.", "Déplacer une extrémité ajuste aussi le côté opposé. Le centre reste fixe.", "Al arrastrar un extremo, el lado opuesto se ajusta por igual y el centro permanece fijo.")
    case .independentHelp: text = ("左、右、上、下四段分别调整，其他端点保持不动。", "Left, right, up, and down arms resize independently.", "Длину каждого из четырёх плеч можно менять отдельно.", "Chacune des quatre branches se règle séparément.", "Cada uno de los cuatro brazos se ajusta por separado.")
    case .lengthCM: text = ("长度（厘米）", "Length (centimeters)", "Длина (см)", "Longueur (cm)", "Longitud (cm)")
    case .horizontalTotal: text = ("横轴总长度", "Horizontal total", "Длина по горизонтали", "Longueur horizontale", "Longitud horizontal")
    case .verticalTotal: text = ("纵轴总长度", "Vertical total", "Длина по вертикали", "Longueur verticale", "Longitud vertical")
    case .centerToLeft: text = ("中心到左端", "Center to left", "От центра влево", "Du centre vers la gauche", "Del centro a la izquierda")
    case .centerToRight: text = ("中心到右端", "Center to right", "От центра вправо", "Du centre vers la droite", "Del centro a la derecha")
    case .centerToUp: text = ("中心到上端", "Center to top", "От центра вверх", "Du centre vers le haut", "Del centro hacia arriba")
    case .centerToDown: text = ("中心到下端", "Center to bottom", "От центра вниз", "Du centre vers le bas", "Del centro hacia abajo")
    case .currentTotal: text = ("当前总长度", "Current totals", "Общая длина осей", "Longueurs totales", "Longitudes totales")
    case .horizontalShort: text = ("横", "H", "Гор.", "H", "H")
    case .verticalShort: text = ("纵", "V", "Верт.", "V", "V")
    case .centerPosition: text = ("中心位置（厘米）", "Center Position (centimeters)", "Положение центра (см)", "Position du centre (cm)", "Posición del centro (cm)")
    case .fromLeft: text = ("距屏幕左边 X", "X from left edge", "X от левого края", "X depuis le bord gauche", "X desde el borde izquierdo")
    case .fromTop: text = ("距屏幕上边 Y", "Y from top edge", "Y от верхнего края", "Y depuis le bord supérieur", "Y desde el borde superior")
    case .positionHelp: text = ("左上角为原点；数值会限制在当前显示器范围内。", "Origin is the top-left; values are clamped to the current display.", "Отсчёт от левого верхнего угла в пределах текущего экрана.", "L’origine se trouve en haut à gauche. Les valeurs restent dans les limites de l’écran actuel.", "El origen está en la esquina superior izquierda. Los valores se limitan a la pantalla actual.")
    case .moveToCursorScreen: text = ("把标尺移到鼠标所在屏幕中央", "Move ruler to cursor screen center", "В центр экрана с указателем", "Centrer sur l’écran du pointeur", "Centrar en la pantalla del puntero")
    case .centimeterConversion: text = ("厘米换算", "Centimeter Conversion", "Пересчёт в сантиметры", "Conversion en centimètres", "Conversión a centímetros")
    case .systemSize: text = ("系统尺寸", "System size", "Размер по данным системы", "Dimensions selon macOS", "Dimensiones según macOS")
    case .reportedPhysicalSize: text = ("使用系统报告的显示器物理尺寸换算", "Using the physical display size reported by macOS", "Используются физические размеры экрана по данным macOS", "Calcul basé sur les dimensions physiques de l’écran indiquées par macOS", "Se usan las dimensiones físicas de la pantalla indicadas por macOS")
    case .fallbackPhysicalSize: text = ("显示器未报告物理尺寸，暂按 macOS 标准点换算", "No physical size reported; using standard macOS point conversion", "Физические размеры неизвестны. Используется стандартный пересчёт из точек macOS.", "Dimensions physiques inconnues. La conversion utilise les points standard de macOS.", "Sin dimensiones físicas disponibles. Se usa la conversión estándar de puntos de macOS.")
    case .noDisplay: text = ("暂时无法换算厘米", "No display available for centimeter conversion", "Нет экрана для пересчёта в сантиметры", "Aucun écran disponible pour la conversion", "No hay una pantalla disponible para la conversión")
    case .about: text = ("关于", "About", "О программе", "À propos", "Acerca de")
    case .author: text = ("作者", "Author", "Автор", "Auteur", "Autor")
    case .license: text = ("许可", "License", "Лицензия", "Licence", "Licencia")
    case .showRuler: text = ("显示标尺", "Show Ruler", "Показать линейку", "Afficher la règle", "Mostrar la regla")
    case .hideRuler: text = ("隐藏标尺", "Hide Ruler", "Скрыть линейку", "Masquer la règle", "Ocultar la regla")
    case .modeSymmetricMenu: text = ("调整方式：中心对称", "Resize Mode: Symmetric", "Режим: симметричный", "Mode : symétrique", "Modo: simétrico")
    case .modeIndependentMenu: text = ("调整方式：四边独立", "Resize Mode: Independent", "Режим: независимый", "Mode : indépendant", "Modo: independiente")
    case .lock: text = ("锁定标尺", "Lock Ruler", "Закрепить линейку", "Verrouiller la règle", "Bloquear la regla")
    case .unlock: text = ("解锁标尺", "Unlock Ruler", "Открепить линейку", "Déverrouiller la règle", "Desbloquear la regla")
    case .moveCurrentScreen: text = ("移到当前屏幕中央", "Move to Current Screen Center", "В центр текущего экрана", "Centrer sur l’écran actuel", "Centrar en la pantalla actual")
    case .settings: text = ("设置…", "Settings…", "Настройки…", "Réglages…", "Ajustes…")
    case .quit: text = ("退出屏幕十字标尺", "Quit Screen Cross Ruler", "Выйти из экранной линейки", "Quitter la règle en croix", "Salir de la regla en cruz")
    }
    switch language {
    case .zh: return text.zh
    case .en: return text.en
    case .ru: return text.ru
    case .fr: return text.fr
    case .es: return text.es
    }
}

enum RulerProduct {
    static let author = "wenshuishi0528"
    static let license = "CC BY 4.0"

    static var version: String {
        Bundle.main.object(forInfoDictionaryKey: "CFBundleShortVersionString") as? String ?? "1.2.0"
    }
}
