# Aster_calibration.Cal_data_proc

[[03_Справочник/Карта функций|← Карта функций и типов]]

## Простыми словами

Функция сопоставляет измеренные значения модуля и фазы с известным эталоном и строит модель поправок для заданного диапазона. Полученный объект затем используется при коррекции результатов.

## Техническое описание

Сценарий вызывает локальную `calibration_fit`, строит модели модуля и фазы на логарифмической шкале частоты и при `Save_flag = true` сохраняет `calibration_obj`. Сигнатура в карте относится к локальной функции `calibration_fit`, а не к самому сценарию.

### Сигнатура

```matlab
function [calibration_obj] = calibration_fit(Freq, Res, Phi, True_value, Range_N)
```

[Исходный файл](https://github.com/AleksandrVakulenko/Aster_FRA/blob/906cf9a0310d5939e993bda389b45acf82777c7e/+Aster_calibration/Cal_data_proc.m)