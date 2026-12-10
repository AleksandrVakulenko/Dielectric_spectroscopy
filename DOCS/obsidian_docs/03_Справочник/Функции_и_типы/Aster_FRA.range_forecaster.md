# Aster_FRA.range_forecaster

[[03_Справочник/Карта функций|← Карта функций и типов]]

## Простыми словами

По приблизительному импедансу, амплитуде возбуждения и частоте функция оценивает ожидаемый ток и выбирает подходящий диапазон измерителя. Это начальная оценка, которую затем может уточнить автоматический контроль перегрузки.

## Техническое описание

Оценивает ток по `Zest`, амплитуде и частоте и выбирает наиболее чувствительный диапазон с учётом предела выходного напряжения канала тока. Также возвращает прогнозируемое `Current_value`.

### Сигнатура

```matlab
function [Range_num, Current_value] = range_forecaster(Ammeter, Zest, Amp, Freq)
```

### Основные связи

- [[03_Справочник/Функции_и_типы/Aster_FRA.LCR_res_to_Zmodel|Aster_FRA.LCR_res_to_Zmodel]]
- [[03_Справочник/Функции_и_типы/Aster_FRA.get_possible_ranges|Aster_FRA.get_possible_ranges]]
- [[03_Справочник/Функции_и_типы/Aster_FRA.measure|Aster_FRA.measure]]
- [[03_Справочник/Функции_и_типы/Aster_FRA.set_range|Aster_FRA.set_range]]

[Исходный файл](https://github.com/AleksandrVakulenko/Aster_FRA/blob/906cf9a0310d5939e993bda389b45acf82777c7e/+Aster_FRA/range_forecaster.m)