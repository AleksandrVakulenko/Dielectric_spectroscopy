# Aster_FRA.apply_calibration

[[03_Справочник/Карта функций|← Карта функций и типов]]

## Простыми словами

Калибровка сопоставляет показания прибора с эталонными значениями на заданном диапазоне. Функция применяет сохранённую модель к модулю и фазе импеданса и добавляет связанную с ней неопределённость.

## Техническое описание

Применяет сохранённую калибровочную модель выбранного диапазона к массивам частот, модуля и фазы. Дополнительно возвращает неопределённости, внесённые самой калибровкой; векторные ограничения описаны в разделе ограничений.

### Сигнатура

```matlab
function [Res_out, Phi_out, Amp_cal_err, Phi_cal_err] = apply_calibration(Range_N, Freq_arr, Res_arr, Phi_arr, Calibration_set)
```

### Основные связи

- [[03_Справочник/Функции_и_типы/Aster_FRA.do_FRA_result|Aster_FRA.do_FRA_result]]
- [[03_Справочник/Функции_и_типы/Aster_FRA.get_instr_errors|Aster_FRA.get_instr_errors]]
- [[03_Справочник/Функции_и_типы/Aster_FRA.range_freq_limit|Aster_FRA.range_freq_limit]]
- [[03_Справочник/Функции_и_типы/Aster_calibration.Cal_data_proc|Aster_calibration.Cal_data_proc]]
- [[03_Справочник/Функции_и_типы/Aster_calibration.open_storage|Aster_calibration.open_storage]]

[Исходный файл](https://github.com/AleksandrVakulenko/Aster_FRA/blob/906cf9a0310d5939e993bda389b45acf82777c7e/+Aster_FRA/apply_calibration.m)