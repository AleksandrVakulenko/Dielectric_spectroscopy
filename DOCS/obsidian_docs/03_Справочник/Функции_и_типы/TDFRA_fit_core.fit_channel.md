# TDFRA_fit_core.fit_channel

[[03_Справочник/Карта функций|← Карта функций и типов]]

## Простыми словами

Функция выполняет полный цикл фиттинга одного канала: выделяет гармоники, выбирает пригодные точки, уменьшает выборку и строит модель несущей. При необходимости гармоники уточняются по остатку, после чего расчёт повторяется.

## Техническое описание

При непустых оценках выполняет поиск гармоник, расчёт шума, выбор валидного диапазона точек, прореживание и [`any_sin_fit`](TDFRA_fit_core.any_sin_fit). Анализирует остатки, при необходимости уточняет гармоники через [`Harm_refit`](TDFRA_fit_core.Harm_refit), вычитает их и повторно фиттирует несущую. Без оценок возвращает пустые выходы с предупреждением.

### Сигнатура

```matlab
function [Result, Residuals, DEBUG] = fit_channel(T_arr, V_arr, Range, Fs, freq, Estimations, Properties, Harm_num, Fit_settings)
```

### Основные связи

- [[03_Справочник/Функции_и_типы/TDFRA_fit_core.Harm_refit|TDFRA_fit_core.Harm_refit]]
- [[03_Справочник/Функции_и_типы/TDFRA_fit_core.any_sin_fit|TDFRA_fit_core.any_sin_fit]]
- [[03_Справочник/Функции_и_типы/TDFRA_fit_core.estimate_harmonics|TDFRA_fit_core.estimate_harmonics]]
- [[03_Справочник/Функции_и_типы/TDFRA_fit_core.estimate_harms_from_res|TDFRA_fit_core.estimate_harms_from_res]]
- [[03_Справочник/Функции_и_типы/TDFRA_fit_core.make_fs_lower|TDFRA_fit_core.make_fs_lower]]
- [[03_Справочник/Функции_и_типы/TDFRA_fit_core.noise_rms_calc|TDFRA_fit_core.noise_rms_calc]]
- [[03_Справочник/Функции_и_типы/TDFRA_fit_core.result2estimation|TDFRA_fit_core.result2estimation]]
- [[03_Справочник/Функции_и_типы/TDFRA_fit_viewer.Harm_calc|TDFRA_fit_viewer.Harm_calc]]

[Исходный файл](https://github.com/AleksandrVakulenko/Time_domain_FRA/blob/3945345ebb1bb1ef0d87cac1dbd6756aa766c06d/+TDFRA_fit_core/fit_channel.m)
