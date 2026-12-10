# Aster_FRA_helper.is_LCR_results_valid_as_pre

[[03_Справочник/Карта функций|← Карта функций и типов]]

## Простыми словами

Функция определяет, содержит ли имеющийся массив LCR-результатов достаточно пригодных точек для предварительной оценки объекта. При положительном ответе повторное предварительное измерение можно не выполнять.

## Техническое описание

Проверяет массив [`LCR_result_type`](Aster_FRA.LCR_result_type) и возвращает `true`, если найдено не менее двух пригодных точек для построения начальной модели импеданса.

### Сигнатура

```matlab
function flag = is_LCR_results_valid_as_pre(LCR_res_arr)
```

### Основные связи

- [[03_Справочник/Функции_и_типы/Aster_FRA.FRA_results_check_valid|Aster_FRA.FRA_results_check_valid]]
- [[03_Справочник/Функции_и_типы/Aster_FRA.LCR_measure|Aster_FRA.LCR_measure]]
- [[03_Справочник/Функции_и_типы/Aster_FRA.LCR_res_to_Zmodel|Aster_FRA.LCR_res_to_Zmodel]]
- [[03_Справочник/Функции_и_типы/Aster_FRA.LCR_result_type|Aster_FRA.LCR_result_type]]
- [[03_Справочник/Функции_и_типы/Aster_FRA.pre_measurment|Aster_FRA.pre_measurment]]

[Исходный файл](https://github.com/AleksandrVakulenko/Aster_FRA/blob/906cf9a0310d5939e993bda389b45acf82777c7e/+Aster_FRA_helper/is_LCR_results_valid_as_pre.m)