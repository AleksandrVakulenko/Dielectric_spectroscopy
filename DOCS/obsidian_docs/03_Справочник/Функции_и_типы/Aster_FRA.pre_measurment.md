# Aster_FRA.pre_measurment

[[03_Справочник/Карта функций|← Карта функций и типов]]

## Простыми словами

Два предварительных измерения на 1 и 70 Гц дают начальную оценку импеданса объекта. По ним основной частотный цикл может выбрать исходный диапазон без полного предварительного сканирования.

## Техническое описание

Выполняет две быстрые точки на 1 и 70 Гц и возвращает массив [`LCR_result_type`](Aster_FRA.LCR_result_type). Пропускается, если существующие LCR-результаты уже пригодны как предварительная оценка.

### Сигнатура

```matlab
function Results_arr_PRE = pre_measurment(Resources, Aster_addr, Gen_Voltage_level, Ax_arr, Dev_handles)
```

### Основные связи

- [[03_Справочник/Функции_и_типы/Aster_FRA.LCR_res_to_Zmodel|Aster_FRA.LCR_res_to_Zmodel]]
- [[03_Справочник/Функции_и_типы/Aster_FRA.LCR_result_type|Aster_FRA.LCR_result_type]]
- [[03_Справочник/Функции_и_типы/Aster_FRA.measure|Aster_FRA.measure]]
- [[03_Справочник/Функции_и_типы/Aster_FRA.single_freq_measurment|Aster_FRA.single_freq_measurment]]
- [[03_Справочник/Функции_и_типы/Aster_FRA_helper.is_LCR_results_valid_as_pre|Aster_FRA_helper.is_LCR_results_valid_as_pre]]

[Исходный файл](https://github.com/AleksandrVakulenko/Aster_FRA/blob/906cf9a0310d5939e993bda389b45acf82777c7e/+Aster_FRA/pre_measurment.m)