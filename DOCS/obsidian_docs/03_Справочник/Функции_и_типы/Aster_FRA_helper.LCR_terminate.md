# Aster_FRA_helper.LCR_terminate

[[03_Справочник/Карта функций|← Карта функций и типов]]

## Простыми словами

Функция завершает сеанс работы внешнего LCR-измерителя: переводит его в неактивное состояние и освобождает связанный объект. Это предотвращает сохранение занятого соединения после серии измерений.

## Техническое описание

Создаёт подключение по `LCR_type`, вызывает `terminate()` и удаляет объект. Для `[]` ничего не делает; при невозможности подключения завершение не выполняется.

### Сигнатура

```matlab
function LCR_terminate(LCR_type)
```

### Основные связи

- [[03_Справочник/Функции_и_типы/Aster_FRA.LCR_measure|Aster_FRA.LCR_measure]]
- [[03_Справочник/Функции_и_типы/Aster_FRA_helper.LCR_device_name_type|Aster_FRA_helper.LCR_device_name_type]]
- [[03_Справочник/Функции_и_типы/Aster_FRA_helper.check_LCR_avilable|Aster_FRA_helper.check_LCR_avilable]]

[Исходный файл](https://github.com/AleksandrVakulenko/Aster_FRA/blob/906cf9a0310d5939e993bda389b45acf82777c7e/+Aster_FRA_helper/LCR_terminate.m)