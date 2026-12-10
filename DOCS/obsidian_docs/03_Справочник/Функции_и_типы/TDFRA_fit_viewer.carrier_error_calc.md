# TDFRA_fit_viewer.carrier_error_calc

[[03_Справочник/Карта функций|← Карта функций и типов]]

## Простыми словами

Функция приводит ошибки основной компоненты к сопоставимым величинам: относительным ошибкам амплитуды и фона в процентах и абсолютной ошибке фазы в градусах. Эти значения используются в эвристической оценке качества.

## Техническое описание

Вызывает [`calc_output`](TDFRA_fit_viewer.calc_output) с десятью точками на период и усредняет относительные ошибки амплитуды и фона и абсолютную ошибку фазы. Если фон мал относительно амплитуды, его ошибка нормируется на амплитуду; `NaN` в ошибках заменяется на `inf`.

### Сигнатура

```matlab
function [A_err_prc, P_err_deg, C_err_prc] = carrier_error_calc(Result_in)
```

### Основные связи

- [[03_Справочник/Функции_и_типы/TDFRA_fit_viewer.calc_output|TDFRA_fit_viewer.calc_output]]

[Исходный файл](https://github.com/AleksandrVakulenko/Time_domain_FRA/blob/3945345ebb1bb1ef0d87cac1dbd6756aa766c06d/+TDFRA_fit_viewer/carrier_error_calc.m)
