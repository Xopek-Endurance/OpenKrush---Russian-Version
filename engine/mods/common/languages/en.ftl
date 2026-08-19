## MapOptions, MissionBrowserLogic
slowest = Очень Медленно
slower = Медленно
normal = Нормально
fast = Быстро
faster = Очень Быстро
fastest = Молниеносно

## Server Orders
custom-rules = Эта карта содержит пользовательские правила. Игровой процесс может отличаться. 
map-bots-disabled = Боты запрещены в этой карте. 
two-humans-required = Этому серверу нужны как минимум два живых игрока, чтобы начать матч.
unknown-server-command = Неизвестная для этого сервера команда: { $command }
only-only-host-start-game = Только Хост может начинать игру.
no-start-until-required-slots-full = Нельзя начать игру, пока требуемые слоты не будут заняты.
no-start-without-players = Нельзя начать игру без игроков.
insufficient-enabled-spawnPoints = Невозможно запустить игру, пока не будут активированы дополнительные точки возрождения.
malformed-command = Некорректная { $command } команда
state-unchanged-ready = Невозможно изменить состояние, если статус отмечен как «готов».
invalid-faction-selected = Выбрана недопустимая фракция: { $faction }
supported-factions = Поддерживаемые значения: { $factions }
state-unchanged-game-started = Невозможно изменить состояние игры после её запуска. ({ $command })
requires-host = Только Хост может это делать.
invalid-bot-slot = Невозможно добавить ботов в слот с помощью другого клиента.
invalid-bot-type = Недопустимый тип бота.
only-host-change-map = Только Хост может менять карты. 
lobby-disconnected = { $player } покинул игру.
player-disconnected = { $player } отсоединился.
player-team-disconnected = { $player } (Команда { $team }) была отключена.
observer-disconnected = { $player } (Наблюдатель) был отключён.
unknown-map = Карта не найдена на сервере.
searching-map = Ищу карту в Ресурсном центре...
only-host-change-configuration = Изменять конфигурацию может только хост.
changed-map = { $player } изменил карту на { $map }
value-changed = { $player } изменил { $name } на { $value }.
you-were-kicked = Вы были исключены из сервера. 
kicked = { $admin } исключил { $player } из сервера.
temp-ban = { $admin } временно заблокировал { $player } на сервере.
only-host-transfer-admin = Передавать права администратора другому игроку могут только администраторы.
only-host-move-spectators = Только Хост может перемещать игроков в режим наблюдателя.
empty-slot = Никого в этом слоте.
move-spectators = { $admin } переместил { $player } в наблюдатели.
nick = { $player } известен, как { $name }.
player-dropped = Игрок был исключен из игры после истечения времени ожидания.
connection-problems = { $player } Возникли проблемы с подключением.
timeout = { $player } Действие было прервано из-за истечения времени ожидания.
timeout-in =
    { $timeout ->
        [one] { $player } будет отлючён через { $timeout } секунд.
       *[other] { $player } будет отлючён через { $timeout } секунд.
    }
error-game-started = Игра уже началась.
requires-password = Сервер запрашивает пароль.
incorrect-password = Неверный пароль.
incompatible-mod = Сервер использует несовместимый мод.
incompatible-version = Сервер использует несовместимую версию.
incompatible-protocol = Сервер использует несовместимый протокол.
banned = Вы забанены на сервере.
temp-banned = Вы временно забанены на сервере.
full = Игра заполнена.
joined = { $player } присоединился к игре.
new-admin = { $player } теперь администратор.
option-locked = { $option } нельзя изменить.
invalid-configuration-command = Неверная команда конфигурации.
admin-option = Только хост может установить этот параметр.
number-teams = Не удалось обработать количество команд: { $raw }
admin-kick = Только хост может исключать игроков.
kick-none = этом слоте никого нет.
no-kick-game-started = После начала игры можно исключить только зрителей.
admin-clear-spawn = Только администраторы могут очищать точки возрождения.
spawn-occupied = Вы не можете занимать ту же точку возрождения, что и другой игрок.
spawn-locked = Точка возрождения заблокирована для другого слота игрока.
admin-lobby-info = Только хост может устанавливать информацию о лобби.
invalid-lobby-info = Отправлена ​​неверная информация о лобби.
player-color-terrain = Цвет был изменен, чтобы быть менее похожим на ландшафт.
player-color-player = вет был изменен, чтобы быть менее похожим на цвет другого игрока.
invalid-player-color = Не удалось определить допустимый цвет игрока. Выбран случайный цвет.
invalid-error-code = Не удалось разобрать сообщение об ошибке.
master-server-connected = Установлена связь с главным сервером.
master-server-error = "Сбой связи с главным сервером."
game-offline = Автономная игра
no-port-forward = Порт сервера недоступен из интернета.
blacklisted-title = Название сервера содержит слово из черного списка.
requires-forum-account = Сервер требует от игроков наличия учетной записи на форуме OpenRA.
no-permission = У вас нет разрешения на подключение к этому серверу.
slot-closed = Ваш слот был закрыт хостом.

## Server
game-started = Игра началась 

## PlayerMessageTracker
chat-temp-disabled =
    { $remaining ->
        [one] чат отключен. Пожалуйста, попробуйте еще раз через { $remaining } секунд.
       *[other] чат отключен. Пожалуйста, попробуйте еще раз через { $remaining } секунд.
    }

## ActorEditLogic
duplicate-actor-id = Дублировать номер объекта
enter-actor-id = Ввести номер объекта
owner = Чей

## ActorSelectorLogic
type = Ввести

## CommonSelectorLogic
search-results = Результаты
multiple = Множественный

## SaveMapLogic
unpacked = распаковано

save-map-failed-title = Неудалось сохранить карту
save-map-failed-prompt = Смотреть debug.log для деталей.
save-map-failed-accept = Да

overwrite-map-failed-title = Внимание
overwrite-map-failed-prompt = Нажимая сохранить Вы перезапишите
    уже существующую карту.
overwrite-map-failed-confirm = Сохранить

overwrite-map-outside-edit-title = Внимание
overwrite-map-outside-edit-prompt = "Эта карта была сохранена где-то в другом месте
    Сохраняя, Вы можете перезаписать процесс
overwrite-map-outside-edit-confirm = Сохранить

## GameInfoLogic
objectives = Задачи
briefing = Брифинг
options = Настройки
debug = Режим разраба
chat = Чат

## GameInfoObjectivesLogic, GameInfoStatsLogic
in-progress = В процессе
accomplished = Завершена
failed = Провалена

## GameInfoStatsLogic
mute = Заглушить этого игрока
unmute = Вернуть возможность говорить игроку

## GameInfoStatsLogic
gone = Было

kick-title = Выкинуть { $player }?
kick-prompt = Они не смогут переприсоединиться к игре.
kick-accept = Выкинуть

## GameTimerLogic
paused = Пауза
max-speed = Макс скорость
speed = { $percentage }% скорость
complete = { $percentage }% процесс

## LobbyLogic, InGameChatLogic
chat-disabled = Чат запрещён 
chat-availability =
    { $seconds ->
        [one] Чат заработает через { $seconds } секунд...
        *[other] Чат заработает через { $seconds } секунд...
    }

## IngameMenuLogic
leave = Покинуть
abort-mission = Прервать Задание

leave-mission-title = Покинуть Задание
leave-mission-prompt = Покинуть эту игру и вернуться в меню?
leave-mission-accept = Покинуть
leave-mission-cancel = Остаться

restart-button = Переиграть

restart-mission-title = Переиграть
restart-mission-prompt = Вы точно хотите переиграть?
restart-mission-accept = Переиграть
restart-mission-cancel = Остаться

surrender-button = Сдаться

surrender-title = Сдаться
surrender-prompt = Вы точно хотите сдаться?
surrender-accept = Сдаться
surrender-cancel = Остаться

load-game-button = Загрузить Игру
save-game-button = Сохранить Игру

music-button = Музыка

settings-button = Настройки

return-to-map = Вернуться к карте
resume = Продолжить

save-map-button = Сохранить

error-max-player-title = Ошибка: Превышено максимальное количество игроков.
error-max-player-prompt = Слишком много игроков ({ $players }/{ $max }).
error-max-player-accept = Назад

exit-map-button = Выйти из ред.

exit-map-editor-title = Выйти из ред.
exit-map-editor-prompt-unsaved = Выйти с потерей несохранённых изменений?
exit-map-editor-prompt-deleted = Эта карта может быть удалена только вне редактора.
exit-map-editor-confirm-anyway = Всё равно выйти
exit-map-editor-confirm = Выйти

## IngamePowerBarLogic
## IngamePowerCounterLogic
power-usage = Power Usage: { $usage }/{ $capacity }
infinite-power = Infinite

## IngameSiloBarLogic
## IngameCashCounterLogic
silo-usage = Silo Usage: { $usage }/{ $capacity }

## ObserverShroudSelectorLogic
camera-option-all-players = Все игроки
camera-option-disable-shroud = Отключить туман войны
camera-option-other = Другое

## ObserverStatsLogic
information-none = Информация: Нет
basic = Главный
economy = Экономика
production = Производство
support-powers = Мощность Снабжения
combat = Битва
army = Армия
earnings-graph = Доход (график)
army-graph = Армия (график)

## WorldTooltipLogic
unrevealed-terrain = Неразведанная Теретория

## DownloadPackageLogic
downloading = Загрузка { $title }
fetching-mirror-list = Получение списка зеркал...
downloading-from = Загрузка из { $host } { $received } { $suffix }
downloading-from-progress = Загрузка из { $host } { $received } / { $total } { $suffix } ({ $progress }%)
unknown-host = неизвестный хост
verifying-archive = Проверка архива...
archive-validation-failed = Проверка архива не удалась
extracting = Распаковка...
extracting-entry = Распаковка { $entry }
archive-extraction-failed = Извлечение архива не удалось
mirror-selection-failed = Онлайн-зеркало недоступно. Пожалуйста, устанавливайте из оригинального источника.

## InstallFromSourceLogic
detecting-sources = Обнаружение дисков
checking-sources = Проверка источников
searching-source-for = Поиск { $title }
content-package-installation = Будут установлены следующие пакеты контента:
game-sources = Источники игры
digital-installs = Цифровые установки
game-content-not-found = Игровой контент не найден
alternative-content-sources = Пожалуйста, вставьте или установите один из следующих источников контента:
installing-content = Установка контента
copying-filename = Копирование { $filename }
copying-filename-progress = Копирование { $filename } ({ $progress }%)
installation-failed = Установка не удалась
check-install-log = Подробности в install.log в папке отчётов.
extracting-filename = Извлечение { $filename }
extracting-filename-progress = Извлечение { $filename } ({ $progress }%)
cancel = Отмена
retry = Повторить

## InstallFromSourceLogic, LobbyLogic
back = Назад

# InstallFromSourceLogic, ModContentPromptLogic
continue = Продолжить

## ModContentLogic
manual-install = Ручная установка

## ModContentPromptLogic
quit = Выход

## KickClientLogic
kick-client = Выгнать { $player }?

## KickSpectatorsLogic
kick-spectators =
    { $count ->
        [one] Вы уверены, что хотите исключить одного зрителя?
       *[other] Вы уверены, что хотите исключить { $count } зрителей?
    }

## LobbyLogic
add = Добавить
remove = Удалить
configure-bots = Настроить Ботов
n-teams = { $count } Команды
humans-vs-bots = Игроки против Ботов
free-for-all = Все против всех
configure-teams = Настроить команды

## LobbyLogic, CommonSelectorLogic, InGameChatLogic
all = Все

## InputSettingsLogic, CommonSelectorLogic
none = Никто

## LobbyLogic, IngameChatLogic
team = Комагда

## LobbyOptionsLogic
not-available = Недоступно

## LobbyUtils
slot = Слот
open = Открыто
closed = Закрыто
bots = Боты

# LobbyUtils, Server
bots-disabled = Боты запрещены

## MapPreviewLogic
connecting = Соединение...
downloading-map = Загрузка { $size } kB
downloading-map-progress = Загрузка { $size } kB ({ $progress }%)
retry-install = Повторить установку
retry-search = Повторить поиск
## also MapChooserLogic
created-by = Автор { $author }

## SpawnSelectorTooltipLogic
disabled-spawn = Запрещённая стартовая точка
available-spawn = Допустимая стартова точка

## DisplaySettingsLogic
close = Скудные
medium = Средние
far = Большие
furthest = Обширные

windowed = В окне
legacy-fullscreen = Полный Экран (Старый)
fullscreen = Полный Экран

display = Экран { $number }

show-on-damage = Показывать при повреждении
always-show = Всегда показывать

automatic = Автоматический
manual = Ручной

## DisplaySettingsLogic, InputSettingsLogic
disabled = Запрещено

## DisplaySettingsLogic, InputSettingsLogic, IntroductionPromptLogic
classic = Классический
modern = Новый
standard = Стандартный

## DisplaySettingsLogic, IntroductionPromptLogic
inverted = Инверсия
joystick = Джойстик

alt = Alt
ctrl = Ctrl
meta = Meta
shift = Shift

## SettingsLogic
settings-save-title = Нужна перезагрузка
settings-save-prompt = Некоторые изменения вступят в силу только после перезагрузки.
settings-save-cancel = Продолжить

restart-title = Перезагрузить сейчас?
restart-prompt = Некоторые изменения вступят в силу только после перезагрузки. Перезагрузить сейчас?
restart-accept = Перезагрузить сейчас
restart-cancel = Перезагрузить позже

reset-title = Перезагрузить { $panel }
reset-prompt = Вы точно хотите сбросить все настройки этой панели? 
reset-accept = Сбросить
reset-cancel = Отмена

## AssetBrowserLogic
all-packages = Все пакеты
length-in-seconds = { $length } сек

## ConnectionLogic
connecting-to-endpoint = Подсоединение к { $endpoint }...
could-not-connect-to-target = Невозможно подсоединиться к { $target }
unknown-error = Неизвестная ошибка
password-required = Нужен пароль
connection-failed = Не удалось соединиться
mod-switch-failed = Не удалось переключить мод.

## GameSaveBrowserLogic
rename-save-title = Переименовать сохранение
rename-save-prompt = Введите новое имя файла:
rename-save-accept = Переименовать

delete-save-title = Удалить выбранную сохранённую игру?
delete-save-prompt = Удалить '{ $save }'
delete-save-accept = Удалить

delete-all-saves-title = Удалить все сохранённые игры?
delete-all-saves-prompt =
    { $count ->
        [one] Удалить { $count } сохранение.
       *[other] Удалить { $count } сохранения.
    }
delete-all-saves-accept = Удалить все

save-deletion-failed = Не удалось удалить файл сохранения '{ $savePath }'. Смотреть журнал для подробносей.

overwrite-save-title = Перезаписать сохранённую игру?
overwrite-save-prompt = Перезаписать { $file }?
overwrite-save-accept = Перезаписать

## MainMenuLogic
loading-news = Загрузка новостей
news-retrival-failed = Не удалось получить новости: { $message }
news-parsing-failed = Не удалось разобрать новости: { $message }

## MapChooserLogic
all-maps = Все карты
no-matches = Совпадений нет
player-players =
    { $players ->
        [one] { $players } Игрок
       *[other] { $players } Игроки
    }
map-size-huge = (Огромная)
map-size-large = (Большая)
map-size-medium = (Средняя)
map-size-small = (Маленькая)

map-deletion-failed = Не удалось удалить карту '{ $map }'. нужно смотреть файл debug.log для подробноестей.

delete-map-title = Удалить
delete-map-prompt = Удалить '{ $title }'?
delete-map-accept = Удалить

delete-all-maps-title = Удалить карты
delete-all-maps-prompt = Удалить все карты на этой странице?
delete-all-maps-accept = Удалить

order-maps-players = Игроки
order-maps-date = Дата карты

## MissionBrowserLogic
no-video-title = Видео не установлено
no-video-prompt = Видеоролики из игры можно установить через меню 
    "Управление контентом" в программе выбора модов. 
no-video-cancel = Назад

cant-play-title = Нельзя воспроизвести видео
cant-play-prompt = Что-то пошло не так при воспроизведении видео.
cant-play-cancel = Назад

## MusicPlayerLogic
sound-muted = Звук отключен в настройках.
no-song-playing = Песня не воспроизводится

## MuteHotkeyLogic
audio-muted = Звук отключен.
audio-unmuted = Звук включен.

## PlayerProfileLogic
loading-player-profile = Загрузка профиля игрока...
loading-player-profile-failed = Не удалось загрузить профиль игрока. 

## ReplayBrowserLogic
duration = Продолжительность: { $time }
singleplayer = Одиночная игра
multiplayer = Сетевая игра

victory = Победа
defeat = Поражение

today = Сегодня
last-week = Последние 7 дней
last-fortnight = Последние 14 дней
last-month = Последние 30 дней

replay-duration-very-short = Меньше 5 мин
replay-duration-short = Короткий (10 мин)
replay-duration-medium = Средний (30 мин)
replay-duration-long = Длинный (60+ мин)

rename-replay-title = Переименовать запись
rename-replay-prompt = Ввести новое имя файла: 
rename-replay-accept = Переименовать

delete-replay-title = Удалить выбраный ролик?
delete-replay-prompt = Удалить ролик { $replay }?
delete-replay-accept = Удалить

delete-all-replays-title = Удалить все записи?
delete-all-replays-prompt =
    { $count ->
        [one] Удалить { $count } ролик.
       *[other] Удалить { $count } ролик.
    }
delete-all-replays-accept = Удалить все

replay-deletion-failed = Не удалось удалить файл воспроизведения '{ $file }'. Подробности см. в файле debug.log 

## ReplayUtils
incompatible-replay-title = Несовместимое воспроизведение
incompatible-replay-prompt = Не удалось прочитать метаданные воспроизведения.
incompatible-replay-accept = Да
-incompatible-replay-recorded = Запись производилась с использованием
incompatible-replay-unknown-version = { -incompatible-replay-recorded } неизвестнй версии.
incompatible-replay-unknown-mod = { -incompatible-replay-recorded } неизвестного мода.
incompatible-replay-unavailable-mod = { -incompatible-replay-recorded } недоступного мода: { $mod }.
incompatible-replay-incompatible-version = { -incompatible-replay-recorded } недоступной версии:
    { $version }.
incompatible-replay-unavailable-map = { -incompatible-replay-recorded } недотупной карты:
    { $map }.

## ServerCreationLogic
internet-server-nat-A = Интернет-сервер (UPnP/NAT-PMP
internet-server-nat-B-enabled = Доступен
internet-server-nat-B-not-supported = Не поддерживается
internet-server-nat-B-disabled = Недоступен
internet-server-nat-C = ):

local-server = Локальный сервер:

server-creation-failed-prompt = Не удалось начать прослушивание порта { $port }
server-creation-failed-port-used = Проверить, используется ли порт уже.
server-creation-failed-error = Ошибка: "{ $message }" ({ $code })
server-creation-failed-title = Не удалось создать сервер
server-creation-failed-cancel = Назад

## ServerListLogic
players-online =
    { $players ->
        [one] { $players } Игрок в сети
       *[other] { $players } Игроки в сети
    }

search-status-failed = Не удалось запросить список серверов..
search-status-no-games = Игры не найдены. Попробуйте изменить фильтры. 
no-server-selected = Сервер не выбран

map-status-searching = Поиск...
map-classification-unknown = Неизвестная карта

players-label =
    { $players ->
        [0] Нет Игроков
        [one] Один Игрок
       *[other] { $players } Игроков
    }

bots-label =
    { $bots ->
        [0] Нет Ботов
        [one] Один Бот
       *[other] { $bots } Ботов
    }

## ServerListLogic, ReplayBrowserLogic, ObserverShroudSelectorLogic
players = Игроки

## ServerListLogic, GameInfoStatsLogic
spectators = Наблюдатели
spectators-label =
    { $spectators ->
        [0] Без наблюдателей
        [one] Один наблюдатель
       *[other] { $spectators } Наблюдателей
    }

## ServerlistLogic, GameInfoStatsLogic, ObserverShroudSelectorLogic, SpawnSelectorTooltipLogic, ReplayBrowserLogic
team-number = Команда { $team }
no-team = Нет Команд

playing = Воспроизведение
waiting = Ожидание

n-other-players =
    { $players ->
        [one] Один другой игрок
       *[other] { $players } других игроков
    }

in-progress-for =
    { $minutes ->
        [0] В процессе
        [one] В процессе в течение { $minutes } минуты.
       *[other] В процессе в течение { $minutes } минут.
    }
password-protected = Защищено паролем
waiting-for-players = Ожидание игроков
server-shutting-down = Сервер завершает работу
unknown-server-state = Неизвестное состояние сервера

## Game
saved-screenshot = Снимок экрана сохранён { $filename }

## ChatCommands
invalid-command = { $name } это недопустимая команда.

## DebugVisualizationCommands
combat-geometry-description = переключает наложение геометрии боя.
render-geometry-description = переключает наложение геометрии рендеринга.
screen-map-overlay-description = переключает наложение карты экрана.
depth-buffer-description = переключает наложение буфера глубины.
actor-tags-overlay-description = переключает наложение тегов слоёв.

## DevCommands
cheats-disabled = Обман запрещён.
invalid-cash-amount = Неверная сумма денег.
toggle-visibility = включает/выключает проверку видимости и мини-карту.
give-cash = выдает сумму денег по умолчанию или указанную сумму.
give-cash-all = выдает сумму денег по умолчанию или указанную сумму всем игрокам и ИИ.
instant-building = включает мгновенное строительство.
build-anywhere = включает возможность строить где угодно.
unlimited-power = включает бесконечную энергию. В OpenKeush не используется. 
enable-tech = включает/выключает возможность строительства всего.
fast-charge = включает/выключает практически мгновенную зарядку вспомогательного питания. В OpenKeush не используется.
dev-cheat-all = включает все обман-коды и дает вам немного денег за ваши усилия.
levelup-actor = Добавляет указанное количество уровней выбранным объектам.
player-experience = обавляет указанное количество опыта игрока владельцам выбранных объектов. 
power-outage = вызывает отключение электроэнергии на 5 секунд для владельцев выбранных персонажей. 
kill-selected-actors = убивает выбранных персонажей.
dispose-selected-actors = удаляет выбранных персонажей. 

## HelpCommands
available-commands = Вот доступные команды:
no-description = описание отсутствует.
help-description = предоставляет полезную информацию о различных командах.

## PlayerCommands
pause-description = поставить игру на паузу или продолжить
surrender-description = уничтожить всё и проиграть игру

## DeveloperMode
cheat-used = Обман-код использован: { $cheat } by { $player }{ $suffix }

## CustomTerrainDebugOverlay
custom-terrain-debug-overlay-description = Переключает отображение пользовательского отладочного наложения ландшафта. overlay.

## CellTriggerOverlay
cell-trigger-overlay-description = переключает отображение триггеров скрипта.


## ExitsDebugOverlay
exits-debug-overlay-description = Отображает выходы для фабрик.

## HierarchicalPathFinderOverlay
hpf-overlay-description = переключает отображение иерархического поиска пути.

## PathFinderOverlay
path-debug-description = переключает визуализацию поиска пути.

## TerrainGeometryOverlay
terrain-geometry-overlay = переключает отображение геометрии ландшафта.
