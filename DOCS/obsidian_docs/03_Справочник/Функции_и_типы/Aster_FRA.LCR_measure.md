# Aster_FRA.LCR_measure

[[03_Справочник/Карта функций|← Карта функций и типов]]

## Простыми словами

Функция выполняет измерение на внешнем LCR-измерителе и преобразует его результат в общий формат проекта. Это позволяет использовать одинаковую последующую обработку для данных Aster и внешнего прибора.

## Техническое описание

Подключает выбранный LCR-измеритель, проверяет пределы, выполняет одну точку и заполняет общий [`LCR_result_type`](Aster_FRA.LCR_result_type). Применяется в комбинированном обходе и для предварительных оценок.

### Сигнатура

```matlab
function [Result] = LCR_measure(LCR_type, Gen_freq, Gen_Voltage_level, Time_profile)
```

### Основные связи

- [[03_Справочник/Функции_и_типы/Aster_FRA.LCR_harm_result_type|Aster_FRA.LCR_harm_result_type]]
- [[03_Справочник/Функции_и_типы/Aster_FRA.LCR_result_type|Aster_FRA.LCR_result_type]]
- [[03_Справочник/Функции_и_типы/Aster_FRA.switch_to_LCR|Aster_FRA.switch_to_LCR]]
- [[03_Справочник/Функции_и_типы/Aster_FRA_helper.LCR_device_name_type|Aster_FRA_helper.LCR_device_name_type]]
- [[03_Справочник/Функции_и_типы/Aster_FRA_helper.LCR_terminate|Aster_FRA_helper.LCR_terminate]]
- [[03_Справочник/Функции_и_типы/Aster_FRA_helper.check_LCR_avilable|Aster_FRA_helper.check_LCR_avilable]]
- [[03_Справочник/Функции_и_типы/Aster_FRA_helper.is_LCR_results_valid_as_pre|Aster_FRA_helper.is_LCR_results_valid_as_pre]]
- [[03_Справочник/Функции_и_типы/TDFRA_fit_viewer.RC_calc|TDFRA_fit_viewer.RC_calc]]

[Исходный файл](https://github.com/AleksandrVakulenko/Aster_FRA/blob/906cf9a0310d5939e993bda389b45acf82777c7e/+Aster_FRA/LCR_measure.m)