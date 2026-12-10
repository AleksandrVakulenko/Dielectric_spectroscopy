# TDFRA_fit_core.find_outliers

[[03_Справочник/Карта функций|← Карта функций и типов]]

## Простыми словами

Функция моделирует центральную часть распределения остатков нормальным распределением и помечает точки за пределами четырёх стандартных отклонений. Полученная маска исключает редкие выбросы из последующего фиттинга.

## Техническое описание

Вычисляет остатки относительно [`calc_fitted_signal`](TDFRA_fit_viewer.calc_fitted_signal), аппроксимирует гистограмму центральной части нормальным распределением и отмечает значения за пределами `mu ± 4*sigma`. Затем сглаживает маску коротким окном и возвращает долю выбросов, границы и сами остатки.

### Сигнатура

```matlab
function [range, Outliers_volume, Limits, Residuals] = find_outliers(Ch_data, Result)
```

### Основные связи

- [[03_Справочник/Функции_и_типы/TDFRA_fit_viewer.calc_fitted_signal|TDFRA_fit_viewer.calc_fitted_signal]]

[Исходный файл](https://github.com/AleksandrVakulenko/Time_domain_FRA/blob/3945345ebb1bb1ef0d87cac1dbd6756aa766c06d/+TDFRA_fit_core/find_outliers.m)
