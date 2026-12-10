# Aster_FRA.LCR_harm_result_type

[[03_Справочник/Карта функций|← Карта функций и типов]]

## Простыми словами

Тип описывает вклад одной гармоники токового канала в результат измерения. Для неё сохраняются модуль и фаза импеданса вместе с соответствующими неопределённостями.

## Техническое описание

Описывает одну гармонику CH2: номер `n`, модуль и фазу импеданса и их полные неопределённости. Объекты собираются в поле `harm` результата [`LCR_result_type`](Aster_FRA.LCR_result_type).

### Сигнатура

```matlab
classdef LCR_harm_result_type
```

### Свойства

- `n`;
- `res`;
- `res_err`;
- `phi`;
- `phi_err`.

### Основные связи

- [[03_Справочник/Функции_и_типы/Aster_FRA.LCR_result_type|Aster_FRA.LCR_result_type]]
- [[03_Справочник/Функции_и_типы/Aster_FRA.do_FRA_result|Aster_FRA.do_FRA_result]]

[Исходный файл](https://github.com/AleksandrVakulenko/Aster_FRA/blob/906cf9a0310d5939e993bda389b45acf82777c7e/+Aster_FRA/LCR_harm_result_type.m)