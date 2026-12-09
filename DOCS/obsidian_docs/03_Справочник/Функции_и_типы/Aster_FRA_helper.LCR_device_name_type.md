# Aster_FRA_helper.LCR_device_name_type

[[03_Справочник/Карта функций|← Карта функций и типов]]

## Простыми словами

Это адресная карточка внешнего измерителя: на ней записаны не только координаты, но и способ связаться с нужным типом устройства. По ней можно создать подключение в момент необходимости.

## Техническое описание

Хранит имя класса прибора и строку адреса как единый объект конфигурации. Используется функциями подключения, измерения и завершения LCR; фактический класс должен реализовывать соответствующий интерфейс `aDevice`.

### Сигнатура

```matlab
classdef LCR_device_name_type
```

### Свойства

- `class_name_`;
- `address_string_`.

### Основные связи

- [[03_Справочник/Функции_и_типы/Aster_FRA.LCR_measure|Aster_FRA.LCR_measure]]
- [[03_Справочник/Функции_и_типы/Aster_FRA_helper.LCR_terminate|Aster_FRA_helper.LCR_terminate]]
- [[03_Справочник/Функции_и_типы/Aster_FRA_helper.check_LCR_avilable|Aster_FRA_helper.check_LCR_avilable]]

[Исходный файл](https://github.com/AleksandrVakulenko/Aster_FRA/blob/906cf9a0310d5939e993bda389b45acf82777c7e/+Aster_FRA_helper/LCR_device_name_type.m)
