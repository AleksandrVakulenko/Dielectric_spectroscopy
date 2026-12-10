# Aster_FRA.LCR_result_type

[[03_Справочник/Карта функций|← Карта функций и типов]]

## Простыми словами

Единый контейнер результата объединяет модуль и фазу импеданса, параметры RC-модели, ток, напряжение, условия измерения и неопределённости. Одинаковый набор полей используется для результатов Aster и внешнего LCR-измерителя.

## Техническое описание

Центральный контейнер физического результата: частота, настройки генератора, импеданс, ток, напряжение, RC-параметры, гармоники, диапазон, источник и эвристическое `quality`. Неподдерживаемые источником поля могут оставаться `NaN`.

### Сигнатура

```matlab
classdef LCR_result_type
```

### Свойства

- `freq`;
- `gen_amp`;
- `gen_dc`;
- `res_abs`;
- `res_abs_err`;
- `phi`;
- `phi_err`;
- `harm`;
- `cap_par`;
- `current`;
- `current_error`;
- `voltage`;
- `voltage_error`;
- `r_scale`;
- `range_n`;
- `source`;
- `quality`.

### Основные связи

- [[03_Справочник/Функции_и_типы/Aster_FRA.FRA_results_check_valid|Aster_FRA.FRA_results_check_valid]]
- [[03_Справочник/Функции_и_типы/Aster_FRA.LCR_extra_data_type|Aster_FRA.LCR_extra_data_type]]
- [[03_Справочник/Функции_и_типы/Aster_FRA.LCR_harm_result_type|Aster_FRA.LCR_harm_result_type]]
- [[03_Справочник/Функции_и_типы/Aster_FRA.LCR_measure|Aster_FRA.LCR_measure]]
- [[03_Справочник/Функции_и_типы/Aster_FRA.do_FRA_result|Aster_FRA.do_FRA_result]]
- [[03_Справочник/Функции_и_типы/Aster_FRA.single_freq_measurment|Aster_FRA.single_freq_measurment]]
- [[03_Справочник/Функции_и_типы/Aster_FRA_helper.is_LCR_results_valid_as_pre|Aster_FRA_helper.is_LCR_results_valid_as_pre]]

[Исходный файл](https://github.com/AleksandrVakulenko/Aster_FRA/blob/906cf9a0310d5939e993bda389b45acf82777c7e/+Aster_FRA/LCR_result_type.m)