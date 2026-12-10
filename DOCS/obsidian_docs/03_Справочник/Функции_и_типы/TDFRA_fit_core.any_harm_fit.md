# TDFRA_fit_core.any_harm_fit

[[03_Справочник/Карта функций|← Карта функций и типов]]

## Простыми словами

Функция уточняет амплитуды и фазы заданных гармоник при фиксированной поправке частоты. Используется отдельная модель гармонического состава, без повторного фиттинга основной компоненты.

## Техническое описание

Выполняет нелинейный фиттинг суммы заданных гармоник с фиксированной поправкой частоты `Freq_dev_const`. Начальные значения берутся из `Harm_est`, амплитуда ограничивается множителями 0,001 и 1000, фаза — диапазоном ±180° вокруг оценки. Возвращает [`Result_type`](TDFRA_fit_core.Result_type), остатки и отладочные сведения.

### Сигнатура

```matlab
function [Result, Residuals, DEBUG] = any_harm_fit(Time, Signal, Freq, Harm_est, Freq_dev_const)
```

### Основные связи

- [[03_Справочник/Функции_и_типы/TDFRA_fit_core.Estimation_type|TDFRA_fit_core.Estimation_type]]
- [[03_Справочник/Функции_и_типы/TDFRA_fit_core.Result_type|TDFRA_fit_core.Result_type]]

[Исходный файл](https://github.com/AleksandrVakulenko/Time_domain_FRA/blob/3945345ebb1bb1ef0d87cac1dbd6756aa766c06d/+TDFRA_fit_core/any_harm_fit.m)
