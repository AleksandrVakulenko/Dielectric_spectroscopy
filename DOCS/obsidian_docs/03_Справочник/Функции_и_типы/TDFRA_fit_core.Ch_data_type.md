# TDFRA_fit_core.Ch_data_type

[[03_Справочник/Карта функций|← Карта функций и типов]]

## Простыми словами

Это дорожный журнал одного канала: что было записано, когда, с каким темпом, где были помехи и какие предварительные догадки уже сделаны. Благодаря ему сырой ряд не отрывается от истории измерения.

## Техническое описание

Контейнер данных канала с публичными свойствами и конструктором, последовательно заполняющим все десять полей. Хранит временной ряд, напряжение, маски выбросов и перегрузки, массив `Estimation_type`, временную и точностную конфигурации, `fs`, `freq` и число периодов.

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
