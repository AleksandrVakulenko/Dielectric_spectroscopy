# TDFRA_fit_core.Ch_data_type

[[03_Справочник/Карта функций|← Карта функций и типов]]

## Простыми словами

Контейнер объединяет временной ряд канала с масками выбросов и перегрузки, предварительными оценками и настройками измерения. Благодаря этому фиттинг получает не только напряжение, но и сведения о пригодности отдельных участков записи.

## Техническое описание

Контейнер данных канала с публичными свойствами и конструктором, последовательно заполняющим все десять полей. Хранит временной ряд, напряжение, маски выбросов и перегрузки, массив [`Estimation_type`](TDFRA_fit_core.Estimation_type), временную и точностную конфигурации, `fs`, `freq` и число периодов.

### Сигнатура

```matlab
classdef Ch_data_type
```

### Свойства

- `time`;
- `voltage`;
- `outliers_range`;
- `overload`;
- `estimations`;
- `time_conf`;
- `accuracy_conf`;
- `fs`;
- `freq`;
- `period_counter`.

### Основные связи

- [[03_Справочник/Функции_и_типы/TDFRA_fit_core.Estimation_type|TDFRA_fit_core.Estimation_type]]

[Исходный файл](https://github.com/AleksandrVakulenko/Time_domain_FRA/blob/3945345ebb1bb1ef0d87cac1dbd6756aa766c06d/+TDFRA_fit_core/Ch_data_type.m)
