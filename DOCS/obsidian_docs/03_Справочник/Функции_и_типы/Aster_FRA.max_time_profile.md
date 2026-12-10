# Aster_FRA.max_time_profile

[[03_Справочник/Карта функций|← Карта функций и типов]]

## Простыми словами

Некоторые диапазоны ограничивают допустимую длительность измерения. Функция при необходимости заменяет запрошенный временной профиль более быстрым и сообщает, была ли выполнена такая замена.

## Техническое описание

Для диапазонов 5 и 6 заменяет профиль `most_accurate` на `fine` и устанавливает `is_changed = true`. Остальные сочетания возвращаются без изменения.

### Сигнатура

```matlab
function [Time_profile, is_changed] = max_time_profile(Time_profile, Range)
```

[Исходный файл](https://github.com/AleksandrVakulenko/Aster_FRA/blob/906cf9a0310d5939e993bda389b45acf82777c7e/+Aster_FRA/max_time_profile.m)