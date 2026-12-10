# Aster_FRA.LCR_res_to_Zmodel

[[03_Справочник/Карта функций|← Карта функций и типов]]

## Простыми словами

По уже измеренным точкам строится приближённая частотная зависимость импеданса. Такая модель используется для предварительной оценки поведения объекта и планирования следующих измерений, а не заменяет полноценный результат.

## Техническое описание

Объединяет пригодные результаты основного обхода и предварительных измерений и строит модель `Zmodel`. Она используется для прогноза ожидаемого импеданса и начального выбора диапазона.

### Сигнатура

```matlab
function Zmodel = LCR_res_to_Zmodel(Result_arr_Aster, Results_arr_PRE)
```

### Основные связи

- [[03_Справочник/Функции_и_типы/Aster_FRA.FRA_results_check_valid|Aster_FRA.FRA_results_check_valid]]
- [[03_Справочник/Функции_и_типы/Aster_FRA.LCR_result_type|Aster_FRA.LCR_result_type]]
- [[03_Справочник/Функции_и_типы/Aster_FRA.pre_measurment|Aster_FRA.pre_measurment]]
- [[03_Справочник/Функции_и_типы/Aster_FRA.range_forecaster|Aster_FRA.range_forecaster]]
- [[03_Справочник/Функции_и_типы/Aster_FRA_helper.is_LCR_results_valid_as_pre|Aster_FRA_helper.is_LCR_results_valid_as_pre]]

[Исходный файл](https://github.com/AleksandrVakulenko/Aster_FRA/blob/906cf9a0310d5939e993bda389b45acf82777c7e/+Aster_FRA/LCR_res_to_Zmodel.m)