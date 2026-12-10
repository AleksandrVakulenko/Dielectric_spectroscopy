# Aster_FRA_helper.check_LCR_avilable

[[03_Справочник/Карта функций|← Карта функций и типов]]

## Простыми словами

Функция проверяет доступность выбранного внешнего LCR-измерителя до начала основного сценария. По результатам проверки программа может заранее определить, допустима ли соответствующая ветка измерения.

## Техническое описание

Пытается создать подключение по [`LCR_device_name_type`](Aster_FRA_helper.LCR_device_name_type) и сразу освободить его. Возвращает `true` при успехе и `false` при пустой конфигурации или ошибке; историческое имя `avilable` сохранено.

### Сигнатура

```matlab
function LCR_avilable = check_LCR_avilable(LCR_type)
```

### Основные связи

- [[03_Справочник/Функции_и_типы/Aster_FRA.LCR_measure|Aster_FRA.LCR_measure]]
- [[03_Справочник/Функции_и_типы/Aster_FRA_helper.LCR_device_name_type|Aster_FRA_helper.LCR_device_name_type]]
- [[03_Справочник/Функции_и_типы/Aster_FRA_helper.LCR_terminate|Aster_FRA_helper.LCR_terminate]]
- [[03_Справочник/Функции_и_типы/Aster_FRA_helper.print_error_msg|Aster_FRA_helper.print_error_msg]]

[Исходный файл](https://github.com/AleksandrVakulenko/Aster_FRA/blob/906cf9a0310d5939e993bda389b45acf82777c7e/+Aster_FRA_helper/check_LCR_avilable.m)