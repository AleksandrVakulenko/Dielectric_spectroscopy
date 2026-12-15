# Aster_FRA.LCR_extra_data_type

[[03_Справочник/Карта функций|← Карта функций и типов]]

## Простыми словами

Контейнер сохраняет не только итоговый импеданс, но и данные, необходимые для проверки его происхождения: временные ряды, результаты фиттинга, остатки, оценки качества и сведения о диапазонах.

## Техническое описание

Хранит исходные [`Ch_data_type`](TDFRA_fit_core.Ch_data_type), результаты фиттинга, остатки, оценки качества, использованные диапазоны и отладочные данные одной точки. Позволяет повторно вызвать расчёт результата без нового обращения к прибору.

### Сигнатура

```matlab
classdef LCR_extra_data_type
```

### Свойства

- `freq`;
- `ch_data_1`;
- `ch_data_2`;
- `result_1`;
- `result_2`;
- `residuals_1`;
- `residuals_2`;
- `score`;
- `used_ranges`;
- `aster_range`;
- `DEBUG`.

### Основные связи

- [[03_Справочник/Функции_и_типы/Aster_FRA.LCR_harm_result_type|Aster_FRA.LCR_harm_result_type]]
- [[03_Справочник/Функции_и_типы/Aster_FRA.LCR_result_type|Aster_FRA.LCR_result_type]]
- [[03_Справочник/Функции_и_типы/Aster_FRA.do_FRA_result|Aster_FRA.do_FRA_result]]
- [[03_Справочник/Функции_и_типы/Aster_FRA.single_freq_measurment|Aster_FRA.single_freq_measurment]]
- [[03_Справочник/Функции_и_типы/Measure.single_sweep|Measure.single_sweep]]
- [[03_Справочник/Функции_и_типы/data_operation.save_result_file|data_operation.save_result_file]]
- [[03_Справочник/Функции_и_типы/data_operation.open_result_file|data_operation.open_result_file]]
- [[03_Справочник/Функции_и_типы/Aster_calibration.Cal_data_load_2|Aster_calibration.Cal_data_load_2]]
- [[03_Справочник/Функции_и_типы/TDFRA_fit_core.Ch_data_type|TDFRA_fit_core.Ch_data_type]]
- [[03_Справочник/Функции_и_типы/TDFRA_fit_core.Result_type|TDFRA_fit_core.Result_type]]
- [[03_Справочник/Функции_и_типы/TDFRA_fit_viewer.score_calc|TDFRA_fit_viewer.score_calc]]

[Исходный файл](https://github.com/AleksandrVakulenko/Aster_FRA/blob/906cf9a0310d5939e993bda389b45acf82777c7e/+Aster_FRA/LCR_extra_data_type.m)
