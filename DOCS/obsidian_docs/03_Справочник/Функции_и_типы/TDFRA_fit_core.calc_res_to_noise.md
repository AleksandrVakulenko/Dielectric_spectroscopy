# TDFRA_fit_core.calc_res_to_noise

[[03_Справочник/Карта функций|← Карта функций и типов]]

## Простыми словами

Функция сопоставляет RMS остатка фиттинга с RMS шума вне полосы полезных гармоник. Отношение показывает, какая часть остаточной изменчивости ещё может быть связана с неучтённой структурой сигнала.

## Техническое описание

Удаляет отмеченные выбросы, вычисляет RMS остатков фиттинга и RMS шума выше полосы полезных гармоник, затем возвращает их отношение `Res_to_noise`. В исходнике функция отмечена как возможно неиспользуемая.

### Сигнатура

```matlab
function [Res_to_noise, Residuals_rms, Noise_rms] = calc_res_to_noise(Ch_data, Result, Harm_num)
```

### Основные связи

- [[03_Справочник/Функции_и_типы/TDFRA_fit_core.noise_rms_calc|TDFRA_fit_core.noise_rms_calc]]
- [[03_Справочник/Функции_и_типы/TDFRA_fit_viewer.calc_fitted_signal|TDFRA_fit_viewer.calc_fitted_signal]]

[Исходный файл](https://github.com/AleksandrVakulenko/Time_domain_FRA/blob/3945345ebb1bb1ef0d87cac1dbd6756aa766c06d/+TDFRA_fit_core/calc_res_to_noise.m)
