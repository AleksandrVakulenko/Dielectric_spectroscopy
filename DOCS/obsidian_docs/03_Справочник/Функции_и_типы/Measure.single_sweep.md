# Measure.single_sweep

[[03_Справочник/Карта функций|← Карта функций и типов]]

## Простыми словами

Функция организует полный частотный эксперимент: сначала получает доступные точки на внешнем LCR-измерителе, затем измеряет низкочастотную часть спектра на Aster. Результаты обоих приборов объединяются в одном массиве, а для точек Aster дополнительно формируются диагностические данные.

## Техническое описание

Распределяет частоты между приборами, использует LCR-результаты или предварительные измерения для прогноза импеданса и последовательно вызывает [`Aster_FRA.single_freq_measurment`](Aster_FRA.single_freq_measurment). Возвращает массивы [`Aster_FRA.LCR_result_type`](Aster_FRA.LCR_result_type) и [`Aster_FRA.LCR_extra_data_type`](Aster_FRA.LCR_extra_data_type).

### Сигнатура

```matlab
function [Result, Extra_data] = single_sweep(LCR_dev_class_name, ...
    Aster_addr, Settings, LCR_dev_GPIB_num, Fig_FRA, ...
    Always_save_extra_data, Temp_ctrl)
```

### Входы

| Аргумент | Назначение |
|---|---|
| `LCR_dev_class_name` | `"LCR_8230_dev"` для поддерживаемого LCR-измерителя; пустое значение отключает LCR |
| `Aster_addr` | Адрес Aster; также используется при переключении прибора в режим внешнего LCR |
| `Settings` | Структура с полями `gen_amp`, `dc_bias`, `freq_list`, `harm_num`, `time_profile`, `noise_env_flag` |
| `LCR_dev_GPIB_num` | GPIB-адрес внешнего LCR-измерителя |
| `Fig_FRA` | Figure из [`gui.init_FRA_figure`](gui.init_FRA_figure) для графиков спектра; по умолчанию `[]` |
| `Always_save_extra_data` | Сохранять полную диагностику каждой валидной точки Aster; по умолчанию `false` |
| `Temp_ctrl` | Контроллер температуры, реализующий `adev_traits.Temp_ctrl_traits`; по умолчанию `adev_dummy.temp_ctrl` |

Поле `Settings.dc_bias` задаёт постоянное смещение генератора в вольтах. Оно передаётся в измерение Aster вместе с переменной амплитудой `gen_amp`; в основном тестовом сценарии рекомендуется оставлять смещение нулевым.

### Выходы

- `Result` — массив [`Aster_FRA.LCR_result_type`](Aster_FRA.LCR_result_type). Сначала расположены точки LCR, затем валидные точки Aster. Глобальная сортировка по частоте не гарантируется.
- `Extra_data` — массив [`Aster_FRA.LCR_extra_data_type`](Aster_FRA.LCR_extra_data_type), соответствующий `Result` по индексам. Точкам LCR и точкам Aster без сохранённой диагностики соответствуют контейнеры по умолчанию.

Если список частот Aster пуст, выполняется ранний выход: `Result` содержит только точки LCR. Для каждой такой точки создаётся контейнер `Aster_FRA.LCR_extra_data_type` по умолчанию, поэтому соответствие индексов сохраняется. Пустой `Extra_data` возвращается только когда пуст и сам `Result`. Ранний выход выполняется до создания интерфейса Aster.

### Распределение частот

- Aster получает частоты `<= 200 Гц`;
- LCR получает частоты `>= 100 Гц`;
- диапазон 100–200 Гц измеряется обоими приборами при доступном LCR;
- при недоступном LCR частоты выше 200 Гц намеренно исключаются, а не перенаправляются на Aster.

LCR-часть выполняется первой. Пустой объект, возвращённый [`Aster_FRA.LCR_measure`](Aster_FRA.LCR_measure), пропускается без присваивания частоты и не останавливает цикл. После нормального завершения цикла и при ошибке внутри него вызывается [`Aster_FRA_helper.LCR_terminate`](Aster_FRA_helper.LCR_terminate), после чего ошибка повторно выбрасывается. Если результаты LCR пригодны как предварительные, они используются для построения `Zmodel`; иначе вызывается [`Aster_FRA.pre_measurment`](Aster_FRA.pre_measurment). Для каждой частоты Aster модель преобразуется в `Z_est`, необходимую прогнозу диапазона токового канала.

### Диагностика и ошибки точек

Невалидные результаты Aster не добавляются ни в `Result`, ни в `Extra_data`. Полная диагностика валидной точки сохраняется, если выполняется хотя бы одно условие:

- `quality < 50`;
- размер `Extra_data` меньше 200 KiB;
- `Always_save_extra_data == true`.

В остальных случаях в выходной массив добавляется контейнер по умолчанию, чтобы сохранить соответствие индексов.

После проверки непустого списка частот Aster функция создаёт отдельный интерфейс [`TDFRA_fit_gui.init_Aster_FRA_gui`](TDFRA_fit_gui.init_Aster_FRA_gui) с кнопкой остановки, индикаторами диапазона и температуры. Если подключение устройств завершается ошибкой, этот интерфейс закрывается перед повторным выбросом ошибки. При ошибке основного измерительного блока дополнительно вызывается [`Aster_FRA.disconnect_devices`](Aster_FRA.disconnect_devices); после штатного завершения устройства отключаются, а интерфейс закрывается. `Fig_FRA` служит только для итоговых графиков через [`gui.plot_fra_data`](gui.plot_fra_data). Сохранение результатов выполняется отдельно через [`data_operation.save_result_file`](data_operation.save_result_file).

### Основные связи

- [[03_Справочник/Функции_и_типы/Measure.LCR_alone|Measure.LCR_alone]]
- [[03_Справочник/Функции_и_типы/Aster_FRA.LCR_measure|Aster_FRA.LCR_measure]]
- [[03_Справочник/Функции_и_типы/Aster_FRA.LCR_res_to_Zmodel|Aster_FRA.LCR_res_to_Zmodel]]
- [[03_Справочник/Функции_и_типы/Aster_FRA.single_freq_measurment|Aster_FRA.single_freq_measurment]]
- [[03_Справочник/Функции_и_типы/gui.plot_fra_data|gui.plot_fra_data]]
- [[03_Справочник/Функции_и_типы/data_operation.save_result_file|data_operation.save_result_file]]

[Исходный файл](https://github.com/AleksandrVakulenko/Dielectric_spectroscopy/blob/e8bbef29e605868d8b1c3a8ab4fe2f0ca5e058d5/+Measure/single_sweep.m)
