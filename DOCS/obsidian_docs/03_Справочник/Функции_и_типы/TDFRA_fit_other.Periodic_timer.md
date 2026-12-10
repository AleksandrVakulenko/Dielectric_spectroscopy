# TDFRA_fit_other.Periodic_timer

[[03_Справочник/Карта функций|← Карта функций и типов]]

## Простыми словами

Класс ограничивает частоту вспомогательных операций заданным интервалом времени. Метод `check` возвращает `true` при первом обращении и затем только после истечения периода.

## Техническое описание

Handle-класс с конструктором `Periodic_timer(Period)` и методом `check()`. Первый вызов возвращает `true` и запускает `tic`; последующие возвращают `true` только после истечения `Period` секунд и перезапускают отсчёт.

### Сигнатура

```matlab
classdef Periodic_timer < handle
```

### Свойства

- `Period`;
- `time_obj`.

[Исходный файл](https://github.com/AleksandrVakulenko/Time_domain_FRA/blob/3945345ebb1bb1ef0d87cac1dbd6756aa766c06d/+TDFRA_fit_other/Periodic_timer.m)
