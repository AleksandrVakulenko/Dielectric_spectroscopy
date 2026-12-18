# План доработок Automation_device_class (aDevice)

Сформирован 2026-11-21 по итогам ревью репозитория и решений владельца. Обновлён 2026-11-25 (оценка Temp_ctrl_traits).
Каноническая, обновляемая копия живёт в памяти проекта (`areas/adevice-fix-plan`) — этот файл является снимком на дату.

## Горячее

- [ ] (2026-11-25) `Temp_ctrl_traits`: `mustbemember` → `mustBeMember` (4 места) — на Windows работает (case-insensitive FS), на Linux упадёт.
- [ ] (2026-11-25) `Cryotel_TC311.query`: `cmd_out_format` возвращает uint8-вектор, а `aDevice.query_and_log` требует `CMD (1,1) string` → любой query (`get_temperature`, `get_IDN`, …) падает с ошибкой валидации; заодно `DEBUG_CMD_LOG` получает uint8 → мусор в логе. Решение: терминатор добавлять на уровне Connector, а в query передавать string.
- [ ] (2026-11-25) `Temp_ctrl_traits`: в абстрактных геттерах не объявлены выходы → заглушки Cryotel без выходов, публичный `get_setpoint()` падает с "Too many output arguments". Задать сигнатуры (`setpoint = get_setpoint_override(obj)`), заглушки пусть возвращают NaN.

## Ближайшие исправления

- [ ] (п.13) Трейты: решить судьбу `adev_traits.Connector_board_traits` (удалить или наполнить); устранить дублирование API `set_mode`/`set_connection_mode` в `Aster_dev`.
- [ ] (2026-11-25) `Temp_ctrl_traits` — доработка интерфейса: добавить `get_temperature` (базовый сценарий ТК) и `initiate`/`terminate` для консистентности с I2V/LCR traits; уточнить семантику `set_active` (+парный `get_active`); геттеры — unit-параметр или документ «всегда K»; мелочи: typo "graeter", имена выходов геттеров (везде "setpoint"), пустой properties, NaN проходит `abs_temp_check`, unit в `set_ramp_rate` бесполезен.
- [ ] (п.18) Мёртвый/отладочный код: `FG120_dev.bad_foo`; `SR844_dev.get_time_constant_bad` (`"OFLTT?"`); неиспользуемый `set_argout` в `SR860_dev.m`; `DEBUG_MSG` в конструкторе `FG120_dev`; `klog.disp` с FIXME: delete в `Aster_dev.initiate/terminate`; пустое свойство `visa_dev` в `AFG1022_dev`.
- [ ] (01a387e) `Cryotel_TC311`: `clean_cmd` падает с index error на пустой команде (`CMD(end)` при numel=0) РАНЬШЕ, чем сработает задуманный `error("CryoTel:EmptyCommand")` — проверку пустоты перенести до обрезки. Мелочь: `SR860_dev.data_get_XY` падает, если sscanf вернул < 2 значений.

## Среднесрочные задачи

- [ ] (п.9) Дедупликация `SR860_dev`/`SR844_dev`: общий базовый класс (`find_best_sensitivity`, `find_best_time_constant`, `set_expand`, `get_expand`, `aux_*`, `get_ESR`).
- [ ] (п.10) Единая политика ошибок: определить правила (error vs warning+NaN vs clamp), привести классы к ним. Заметь: владелец сам добавил ветку warning+NaN в `SR860_dev.data_get_XY` (02d6f5f) — учесть при выборе правил.
- [ ] (п.14) Унификация логирования DEBUG_MSG/klog — отдельная задача: уровни, выключатель, запись в файл; заодно `char(uint8)` в `aDevice.DEBUG_RESP_LOG` (мусор для бинарных ответов).
- [ ] (п.16) `get_ESR` (SR860/SR844): сверить порядок битов с мануалом (`dec2bin` отдаёт MSB первым — вероятно, OPC↔PON перепутаны).
- [ ] (п.19) Заглушки в продакшене: `"XXXXX"` вместо модели в `LCR_8230_dev`; `K6517b_dev.get_current_value_override` → NaN; `set_DC_bias_override` молча возвращает 0 (E4980AL, 8230); `Sensor_res` молча подменяет значение на 1000 (TController2).
- [ ] (п.20) `adev_utils.Wait`: busy-loop в режиме `"verbose"` (`Pause_time=0`); расшифровать magic constants (50e-6, 4.096, 2^17 и др.).
- [ ] (п.21) Нейминг и документация: обновить README (2 из 11 приборов, опечатка `K6517b_den.m`); `.fern_module` `"Tegs"`→`Tags` (если позволяет парсер Fern); унифицировать суффиксы классов и CamelCase/snake_case; `Astra_pulse_waveform_init` vs Aster.

## Отложено (не срочно)

- [ ] (п.22) Linux-совместимость: `DLPCA200_dev` принимает только номер COM-порта (`"COM<n>"`); в `Aster_dev` ветка `isunix` не проверена (FIXME: debug).

## Выполнено

- [x] (2026-11-21, проверено) `Cryotel_TC311.go_to_target_temperature`: `warinig` → `warning`.
- [x] (2026-11-21, проверено) п.17 в `SR860_dev` и `SR844_dev`: `%d` → `%f`/`%.4f` для AUXV и PHAS.
- [x] (276e6ef, проверено 2026-11-24) п.17 остаток: `K6517b_dev.set_sensitivity` `":SENSe:%s:RANGe %d"` → `%f`. Пункт 17 закрыт полностью.
- [x] (01a387e, 2026-11-24) `aDevice.query_and_log`: добавлена скорость `"long"` (Delay→Delay_opt) — синхронно с `Connector.query`; TC311: arguments-блоки, `cmd_out_format`, query через `"long"`.
- [x] (2026-11-24) `Temp_ctrl_traits`: предварительная реализация (сеттеры с конвертацией K/C, проверки T≥0 и rate>0); `Cryotel_TC311` реализует все 7 абстрактных методов заглушками — класс инстанцируется. Доработки — в «Горячее»/«Ближайшие».

## Сознательно не делаем

Решения владельца по п.7, п.8, п.11, п.12, п.15, п.23 — единый источник: `convention/automation-device-class-guide` (п. 2 и 4). Здесь не дублируются.
