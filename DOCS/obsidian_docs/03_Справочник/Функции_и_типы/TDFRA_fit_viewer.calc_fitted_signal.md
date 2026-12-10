# TDFRA_fit_viewer.calc_fitted_signal

[[03_Справочник/Карта функций|← Карта функций и типов]]

## Простыми словами

Функция восстанавливает модельное напряжение на произвольной временной сетке по результату фиттинга. Можно получить полный сигнал с гармониками или только основную компоненту, а также временные зависимости параметров и их ошибок.

## Техническое описание

Вычисляет амплитуду, фазу, фон и их ошибки через [`poly3calc`](TDFRA_fit_viewer.poly3calc), учитывает `f_dev_ppm` и строит основную синусоиду. По умолчанию добавляет сумму гармоник [`Harm_calc`](TDFRA_fit_viewer.Harm_calc); `no_harm = true` оставляет только несущую.

### Сигнатура

```matlab
function [Signal, Amp_full, Phi_full, BG_full, Amp_err, Phi_err, BG_err] = calc_fitted_signal(Result, Time, no_harm)
```

### Основные связи

- [[03_Справочник/Функции_и_типы/TDFRA_fit_viewer.Harm_calc|TDFRA_fit_viewer.Harm_calc]]
- [[03_Справочник/Функции_и_типы/TDFRA_fit_viewer.poly3calc|TDFRA_fit_viewer.poly3calc]]

[Исходный файл](https://github.com/AleksandrVakulenko/Time_domain_FRA/blob/3945345ebb1bb1ef0d87cac1dbd6756aa766c06d/+TDFRA_fit_viewer/calc_fitted_signal.m)
