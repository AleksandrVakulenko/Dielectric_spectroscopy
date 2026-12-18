# План доработок Automation_device_class (aDevice)

Сформирован 2026-11-21 по итогам ревью и решений владельца. Актуализирован 2026-12-18 по `master@03248c83d7c2d7bc85b98da76b4d00eeafe839b9`. Этот файл — канонический план для всех агентов раздела 5.

## Ближайшие исправления

- [ ] (п.13) Трейты: решить судьбу `adev_traits.Connector_board_traits` (удалить или наполнить); устранить дублирование API `set_mode`/`set_connection_mode` в `Aster_dev` только с согласия владельца.
- [ ] `Temp_ctrl_traits`: рассмотреть `initiate`/`terminate` для согласованности с I2V/LCR traits; уточнить семантику `set_active` и необходимость парного `get_active`. Убрать или наполнить пустой блок `properties`; аргумент `unit` в `set_ramp_rate` сейчас не используется. В `Cryotel_TC311` TODO о добавлении наследования устарел, а `get_target_temperature` содержит `obj.flush` с пометкой `FIXME: why?`.
- [ ] Расширение общего API температурных контроллеров оценить по TC311/TController2: `get_active`, `is_stable`/`is_at_setpoint`, `get_temp_unit`, `set/get_heater_current_limit`, `set/get_PID_parameters` (если операции действительно общие), `initiate`/`terminate`. Не добавлять в трейт приборно-специфические команды без общего контракта.
- [ ] (п.18) Мёртвый/отладочный код: `FG120_dev.bad_foo`; `SR844_dev.get_time_constant_bad` (`"OFLTT?"`); неиспользуемый `set_argout` в `SR860_dev.m`; `DEBUG_MSG` в конструкторе `FG120_dev`; `klog.disp` с `FIXME: delete` в `Aster_dev.initiate/terminate`; пустое свойство `visa_dev` в `AFG1022_dev`.
- [ ] `SR860_dev.data_get_XY`: проверить поведение, если `sscanf` вернул меньше двух значений.

## Среднесрочные задачи

- [ ] (п.9) Дедупликация `SR860_dev`/`SR844_dev`: общий базовый класс (`find_best_sensitivity`, `find_best_time_constant`, `set_expand`, `get_expand`, `aux_*`, `get_ESR`).
- [ ] (п.10) Единая политика ошибок: определить правила (`error` vs `warning`+`NaN` vs clamp) и привести классы к ним. Ветку `warning`+`NaN` в `SR860_dev.data_get_XY` учитывать при выборе правил.
- [ ] (п.14) Унификация логирования DEBUG_MSG/klog: уровни, выключатель, запись в файл; отдельно рассмотреть `char(uint8)` в `aDevice.DEBUG_RESP_LOG` для бинарных ответов.
- [ ] (п.16) `get_ESR` (SR860/SR844): сверить порядок битов с руководством (`dec2bin` отдаёт MSB первым — возможны перепутанные OPC↔PON).
- [ ] (п.19) Заглушки в рабочем коде: `"XXXXX"` вместо модели в `LCR_8230_dev`; `K6517b_dev.get_current_value_override` → `NaN`; `set_DC_bias_override` молча возвращает 0 (E4980AL, 8230); `Sensor_res` подменяет значение на 1000 (TController2).
- [ ] (п.20) `adev_utils.Wait`: busy-loop в режиме `"verbose"` (`Pause_time=0`); расшифровать magic constants (`50e-6`, `4.096`, `2^17` и другие).
- [ ] (п.21) Нейминг и документация: обновить README; унифицировать суффиксы классов и CamelCase/snake_case; `Astra_pulse_waveform_init` vs Aster. Исторические `dependecies`/`Tegs` не переименовывать без поддержки со стороны парсера Fern.

## Отложено

- [ ] (п.22) Linux-совместимость: `DLPCA200_dev` принимает только номер COM-порта (`"COM<n>"`); в `Aster_dev` ветка `isunix` не проверена (`FIXME: debug`).

## Выполнено

- [x] (2026-11-21) `Cryotel_TC311.go_to_target_temperature`: `warinig` → `warning`.
- [x] (2026-11-21 и `276e6ef`) Форматы `%d` для double исправлены в SR860/SR844 и `K6517b_dev.set_sensitivity`.
- [x] (`01a387e`) `aDevice.query_and_log`: добавлена скорость `"long"`; TC311 использует её в `query`.
- [x] (`a3dc74a`/`dbeba68`) `Temp_ctrl_traits`: исправлены `mustBeMember`, выходы абстрактных геттеров и проверки температур; `Cryotel_TC311` наследует трейт и реализует все восемь override-методов.
- [x] `Cryotel_TC311.cmd_out_format` возвращает `char`; `get_PID_parameters` использует `mustBeMember(["KP","KI","KD","all"])` и поддерживает значение по умолчанию `"all"`.
- [x] `clean_cmd` корректно возвращается при пустой команде до обращения к `CMD(end)`, после чего срабатывает предусмотренная ошибка `CryoTel:EmptyCommand`.
- [x] Геттеры `Temp_ctrl_traits` возвращают значения в кельвинах; прежняя ошибочная обратная конвертация K→C устранена вместе с параметром единиц у геттеров. Выход `get_ramp_rate` переименован в `ramp_rate`.
- [x] (`03248c8`) Добавлен `adev_dummy.temp_ctrl` для работы сценариев без физического термоконтроллера.

## Сознательно не делаем

RAII через деструктор Connector, отсутствие обязательного общего `initiate/terminate/get_IDN` для всех приборов, текущие `pause`-тайминги, ограниченное покрытие SCPI и ручные аппаратные тесты — решения владельца из `Инструкции_по_Automation_device_class.txt`. Не предлагать их изменять без нового запроса.
