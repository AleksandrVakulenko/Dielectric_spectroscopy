# Aster_FRA.FRA_results_check_valid

[[03_Справочник/Карта функций|← Карта функций и типов]]

## Простыми словами

Не каждая заполненная карточка результата годится для дальнейшей работы: иногда важнейшие строки остались пустыми. Эта проверка отделяет полноценные результаты от незавершённых.

## Техническое описание

Возвращает логические индексы элементов `LCR_result_type`, у которых модуль и фаза импеданса и их ошибки не являются `NaN`. Для пустого входного массива возвращает `false`.

### Сигнатура

```matlab
function inds = FRA_results_check_valid(Result_arr_Aster)
```

### Основные связи

- [[03_Справочник/Функции_и_типы/Aster_FRA.LCR_result_type|Aster_FRA.LCR_result_type]]

[Исходный файл](https://github.com/AleksandrVakulenko/Aster_FRA/blob/906cf9a0310d5939e993bda389b45acf82777c7e/+Aster_FRA/FRA_results_check_valid.m)
