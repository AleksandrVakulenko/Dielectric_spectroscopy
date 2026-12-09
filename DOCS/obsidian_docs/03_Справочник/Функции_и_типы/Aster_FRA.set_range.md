# Aster_FRA.set_range

[[03_Справочник/Карта функций|← Карта функций и типов]]

## Простыми словами

Переключение чувствительности похоже на замену объектива: после выбора нужно дождаться устойчивой картины и узнать её фактический масштаб. Функция выполняет это переключение.

## Техническое описание

Задаёт диапазон 1–6, ожидает его установления и возвращает признак допустимости, фактический коэффициент `R_sense` и активный диапазон. Для недопустимого номера числовые выходы остаются пустыми.

### Сигнатура

```matlab
function [flag, R_sense, Range] = set_range(Aster, Range)
```

### Основные связи

- [[03_Справочник/Функции_и_типы/Aster_FRA.get_possible_ranges|Aster_FRA.get_possible_ranges]]
- [[03_Справочник/Функции_и_типы/Aster_FRA.max_time_profile|Aster_FRA.max_time_profile]]
- [[03_Справочник/Функции_и_типы/Aster_FRA.measure|Aster_FRA.measure]]
- [[03_Справочник/Функции_и_типы/Aster_FRA.range_forecaster|Aster_FRA.range_forecaster]]

[Исходный файл](https://github.com/AleksandrVakulenko/Aster_FRA/blob/906cf9a0310d5939e993bda389b45acf82777c7e/+Aster_FRA/set_range.m)
