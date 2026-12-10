# Aster_FRA_helper.print_error_msg

[[03_Справочник/Карта функций|← Карта функций и типов]]

## Простыми словами

Функция выводит сведения об ошибке вместе с именем функции, в которой она перехвачена. Так сохраняется диагностическая информация даже в сценариях, где сбой одной точки не прерывает весь частотный цикл.

## Техническое описание

Выводит через `klog` сообщение `MException`, необязательное имя функции и стек вызовов. Предназначена для веток `catch`, где ошибка протоколируется без остановки всего обхода.

### Сигнатура

```matlab
function print_error_msg(ERR, func_name)
```

### Основные связи

- [[03_Справочник/Функции_и_типы/Aster_FRA.single_freq_measurment|Aster_FRA.single_freq_measurment]]
- [[03_Справочник/Функции_и_типы/Aster_FRA_helper.check_LCR_avilable|Aster_FRA_helper.check_LCR_avilable]]

[Исходный файл](https://github.com/AleksandrVakulenko/Aster_FRA/blob/906cf9a0310d5939e993bda389b45acf82777c7e/+Aster_FRA_helper/print_error_msg.m)