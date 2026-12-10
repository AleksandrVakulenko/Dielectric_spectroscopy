# Aster_FRA.connect_to_devices

[[03_Справочник/Карта функций|← Карта функций и типов]]

## Простыми словами

Функция создаёт и инициализирует объекты Aster и генератора, необходимые для измерения. В качестве источника может использоваться как внутренний генератор Aster, так и поддерживаемый внешний прибор.

## Техническое описание

Создаёт и инициализирует `Aster_dev` и объект генератора. Поддерживает внутренний генератор Aster и внешние типы, предусмотренные кодом; при внутреннем генераторе оба возвращаемых объекта могут ссылаться на один прибор.

### Сигнатура

```matlab
function [Aster, Gen] = connect_to_devices(Aster_addr, Gen_type, Gen_addr)
```

### Основные связи

- [[03_Справочник/Функции_и_типы/Aster_FRA.Gen_initiate|Aster_FRA.Gen_initiate]]
- [[03_Справочник/Функции_и_типы/Aster_FRA.disconnect_devices|Aster_FRA.disconnect_devices]]
- [[03_Справочник/Функции_и_типы/Aster_FRA.measure|Aster_FRA.measure]]

[Исходный файл](https://github.com/AleksandrVakulenko/Aster_FRA/blob/906cf9a0310d5939e993bda389b45acf82777c7e/+Aster_FRA/connect_to_devices.m)