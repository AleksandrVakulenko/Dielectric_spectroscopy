# Инструкция проекта: экосистема Fern

ПРОЕКТ: экосистема Fern — пакетный менеджер MATLAB R2021 (github.com/AleksandrVakulenko/Fern). Он подключает в MATLAB взаимосвязанные git-репозитории как модули через `Fern.load("Имя")`; код одной системы разнесён по разным репозиториям (зеркала на gitverse.ru).

ГЛАВНОЕ ПРАВИЛО: если в текущем репозитории нет файла, класса или функции — они могут находиться в другом модуле экосистемы. Не считай код неполным и не создавай дубликаты: сначала проверь карту ниже и при необходимости открой репозиторий на GitHub (владелец: AleksandrVakulenko).

## Карта модулей

Запись `X → Y` означает «X зависит от Y»; в скобках указано имя репозитория.

- Базовые модули без зависимостей: Debug_msg (`Debug_msg_for_matlab`), klog (`klog`; замена Debug_msg), Common (`Matlab_common_functions`), ShadedErrorBar (`shadedErrorBar`; сторонняя).
- Устройства: Connector (`Device_connector_class`; USB/GPIB/Ethernet/COM) → Debug_msg. aDevice (`Automation_device_class`; генераторы, электрометры, LCR, lock-in) → Connector, Debug_msg, klog. Dahlia (`Dahlia_FE_analizer`; слаботочный амперметр и генератор) → aDevice.
- FRA-анализ: Plotlib (`Matlab_plot_library`) → ShadedErrorBar. FRA_tools (`FRA_tools`) → Plotlib. Time_domain_FRA (`Time_domain_FRA`) → FRA_tools, Common, klog. Aster_FRA (`Aster_FRA`) → Time_domain_FRA, aDevice, klog.

Обратное влияние (меняешь X — проверь): Debug_msg → Connector → aDevice → Dahlia, Aster_FRA; klog → aDevice, Time_domain_FRA, Aster_FRA; Common → Time_domain_FRA; Plotlib → FRA_tools → Time_domain_FRA → Aster_FRA.

## Правила

1. Ссылайся на существующий код зависимостей, не дублируй его.
2. При изменении, ломающем интерфейс модуля, перечисли затронутые модули по обратной карте.
3. Ключи `dependecies` и `Tegs` в `.fern_module` сохраняй именно в историческом написании: так работает текущий парсер Fern.
4. Ответы — на русском, код и имена функций/классов — на английском.
5. Инструкции и планы конкретных модулей находятся рядом с этим файлом в разделе 5; они являются основным источником для всех агентов.
