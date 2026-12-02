# Настройки для Xbox Series X. Читаются после config.ps1 и переопределяют только то, что отличается от PS5.
# Запуск: .\ps5-tracker.ps1 -Product xbox

$ProductName = 'Xbox Series X'

# --- Поиск на OLX ---
# Объявлений с Series X на OLX.uz немного (10-20), поэтому запросы шире, а лишнее отсекают фильтры ниже.
$Queries = @('xbox series x', 'xbox series', 'x box series', 'series x')

# --- Telegram ---
# Отдельных живых каналов, где продают именно Xbox Series X, в Узбекистане не нашлось
# (@xboxuzb продаёт игры, @gameboxuz - аксессуары и Switch). Берём консольные магазины
# с рынка Малика: в основном у них PS5, но Xbox они тоже иногда выкладывают (@GameTech_PS).
$TgChannels = @('GameTech_PS', 'topgameuzb', 'pllayboxuz', 'ps_malika_a34', 'Gamer_zone_uz', 'ps_promarket')

# --- Фильтры по заголовку ---
# Series X в любом написании: "Xbox Series X", "X box series x", "Xbox серии X"
$RxIsProduct = '(?<![a-z])series\s?x\b|серии?\s?x\b|сериес\s?(?:x|икс)\b|series\s?икс'
# Мусор где угодно в заголовке: Series S и Xbox One, совместимые "X|S" аксессуары, другие консоли,
# аренда, "куплю", обмен, ремонт и сломанные
$RxExclude = 'series\s?s\b|series\s?x\s?[|/\\,&]?\s?s\b|\bs\s?[|/\\]\s?x\b|\bx\s?[|/\\]\s?s\b|xbox\s?one|\bone\s?[xs]\b|\b360\b|' +
             'ps\s?[1-5]\b|пс\s?[1-5]\b|playstation|плейстейшн|nintendo|switch|steam\s?deck|' +
             'optom|оптом|оптов|optov|аренд|arenda|prokat|прокат|ijara|куплю|sotib\s?olaman|обмен|obmen|almash|' +
             'ремонт|remont|запчаст|сломан'
# Если слово аксессуара, подписки или игры стоит ДО названия консоли, продают не консоль:
# "Геймпад ... Series X", "Подписка Game Pass для Series X". Если после ("Xbox Series X + 2 геймпада",
# "Xbox Series X с подпиской Game Pass"), это консоль в комплекте, такие оставляем.
$RxAccessoryLead = 'controller|контроллер|джойстик|джостик|jostik|joystik|геймпад|gamepad|руль|\brul\b|наушник|headset|' +
                   'карта|card|\bssd\b|game\s?pass|gamepass|подписк|obuna|ключ|kalit|\bkey\b|игра|o.yin\b|mixtape|' +
                   'расширени|expansion|storage\b|чехол|наклейк|подставк|зарядн|hdmi|кабел|televizor|телевизор|monitor|монитор|' +
                   '(?:^|\s)для\s|uchun|\bfor\s'
$RxMulti  = 'disk\s*/\s*no\s*disk|и\s+без\s+дисковод|va\s+disksiz'
# Xbox почти не взламывают, отмечаем только явные случаи
$RxHacked = 'прошит|прошив|proshiv|jailbreak|взлом|vzlom'

# --- Модели ---
# Обычная Series X идёт с дисководом на 1 ТБ. Если в объявлении модель не указана, считаем её обычной:
# Digital и 2 ТБ продавцы всегда называют явно.
$RxPro     = '\b2\s?(?:tb|тб|terabayt|терабайт)\b|galaxy|гэлакси|гелакси'
$RxDigital = 'digital|диджитал|цифров|all-?digital|без\s?дисковод|diskovodsiz|disksiz|disk\s?siz'
$RxDisc    = 'дисковод|diskovod|diskavod|с\s?диск|\bdisc\b|\bdisk\b|blu-?ray'
$ModelRules   = @(@{ name = '2 ТБ Galaxy Black'; rx = $RxPro }, @{ name = 'Digital'; rx = $RxDigital })
$DefaultModel = '1 ТБ с дисководом'
$Models       = @('1 ТБ с дисководом', 'Digital', '2 ТБ Galaxy Black')
$HackedNote   = ''

# --- Очистка цен ---
$MinUsd = 250     # дешевле: аксессуар, игра, аренда за день или приманка
$MaxUsd = 2000
