# Aster_FRA.FRA_results_check_valid

[[03_Справочник/Карта функций|← Карта функций и типов]]

## Простыми словами

Проверка отбирает элементы массива результатов, пригодные для последующего анализа, по заполненности обязательных полей. Это позволяет не смешивать завершённые измерения с точками, где измерение или обработка не дали результата.

## Техническое описание

Возвращает логические индексы элементов [`LCR_result_type`](Aster_FRA.LCR_result_type), у которых модуль и фаза импеданса и их ошибки не являются `NaN`. Для пустого входного массива возвращает `false`.

### Сигнатура

```matlab
function inds = FRA_results_check_valid(Result_arr_Aster)
```

### Основные связи

- [[03_Справочник/Функции_и_типы/Aster_FRA.LCR_result_type|Aster_FRA.LCR_result_type]]

[Исходный файл](https://github.com/AleksandrVakulenko/Aster_FRA/blob/906cf9a0310d5939e993bda389b45acf82777c7e/+Aster_FRA/FRA_results_check_valid.m)