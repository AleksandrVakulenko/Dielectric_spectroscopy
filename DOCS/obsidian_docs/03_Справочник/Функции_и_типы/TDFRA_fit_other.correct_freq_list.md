# TDFRA_fit_other.correct_freq_list

[[03_Справочник/Карта функций|← Карта функций и типов]]

## Простыми словами

Функция корректирует частотную сетку, уменьшая близость гармоник сигнала к гармоникам сетевой помехи. Сначала проблемные частоты сдвигаются, а оставшиеся конфликтные точки удаляются.

## Техническое описание

Трижды вызывает [`move_bad_freq`](TDFRA_fit_other.move_bad_freq) с действием `move`, затем один раз с `delete` и одинаковым `level`. Так последовательно очищает список частот от конфликтов первых семи гармоник сигнала с первыми пятью гармониками сети.

### Сигнатура

```matlab
function Freq_arr = correct_freq_list(Freq_arr, level)
```

### Основные связи

- [[03_Справочник/Функции_и_типы/TDFRA_fit_other.move_bad_freq|TDFRA_fit_other.move_bad_freq]]

[Исходный файл](https://github.com/AleksandrVakulenko/Time_domain_FRA/blob/3945345ebb1bb1ef0d87cac1dbd6756aa766c06d/+TDFRA_fit_other/correct_freq_list.m)
