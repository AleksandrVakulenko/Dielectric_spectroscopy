# TDFRA_fit_core.noise_amp_calc

[[03_Справочник/Карта функций|← Карта функций и типов]]

## Простыми словами

Шум похож на неровный фон под городскими звуками: чтобы оценить его, нужно не принимать отдельные гудки за общий уровень. Функция строит спектральный фон вне гармоник сигнала и сети.

## Техническое описание

Обрезает сигнал до целого числа периодов, вычисляет FFT и аппроксимирует логарифм спектрального пола линейной моделью по логарифму частоты, исключая гармоники сигнала и 50 Гц. Возвращает суммарную оценку `Noise_amp` на сетевых гармониках и функцию `noise_floor(f)`.

### Сигнатура

```matlab
function [Noise_amp, noise_floor] = noise_amp_calc(freq, Time, Signal, Fs, Min_freq)
```

### Основные связи

- [[03_Справочник/Функции_и_типы/TDFRA_fit_core.signal_cut_by_n_periods|TDFRA_fit_core.signal_cut_by_n_periods]]

[Исходный файл](https://github.com/AleksandrVakulenko/Time_domain_FRA/blob/3945345ebb1bb1ef0d87cac1dbd6756aa766c06d/+TDFRA_fit_core/noise_amp_calc.m)
