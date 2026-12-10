# Aster_FRA.get_possible_ranges

[[03_Справочник/Карта функций|← Карта функций и типов]]

## Простыми словами

Диапазоны Aster имеют разные частотные ограничения. Функция отбирает те, на которых допустимо измерение заданной частоты, чтобы последующий автоматический выбор не обращался к заведомо неподходящим режимам.

## Техническое описание

Возвращает подмножество диапазонов `[1 2 3 4 5 6]`, допустимых на частоте `freq`. Верхние границы составляют 200, 200, 200, 70, 2 и 0.2 Гц соответственно.

### Сигнатура

```matlab
function Possible_ranges = get_possible_ranges(freq)
```

### Основные связи

- [[03_Справочник/Функции_и_типы/Aster_FRA.measure|Aster_FRA.measure]]
- [[03_Справочник/Функции_и_типы/Aster_FRA.range_forecaster|Aster_FRA.range_forecaster]]
- [[03_Справочник/Функции_и_типы/Aster_FRA.range_freq_limit|Aster_FRA.range_freq_limit]]

[Исходный файл](https://github.com/AleksandrVakulenko/Aster_FRA/blob/906cf9a0310d5939e993bda389b45acf82777c7e/+Aster_FRA/get_possible_ranges.m)