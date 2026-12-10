# TDFRA_fit_viewer.data_gather_plot

[[03_Справочник/Карта функций|← Карта функций и типов]]

## Простыми словами

Функция обновляет график одного канала во время сбора: раздельно показывает принятые точки и выбросы, а при наличии результата добавляет фиттированную кривую. Стиль зависит от объёма данных.

## Техническое описание

Очищает оси, раздельно рисует обычные точки и выбросы и при наличии `Result` добавляет восстановленный сигнал. `style_num = 1` выбирает простой стиль, `2` — стиль с размером маркеров и линий, зависящим от числа точек.

### Сигнатура

```matlab
function data_gather_plot(Ax, T_arr, V_arr, Outliers_range, Result, style_num)
```

### Основные связи

- [[03_Справочник/Функции_и_типы/TDFRA_fit_viewer.calc_fitted_signal|TDFRA_fit_viewer.calc_fitted_signal]]

[Исходный файл](https://github.com/AleksandrVakulenko/Time_domain_FRA/blob/3945345ebb1bb1ef0d87cac1dbd6756aa766c06d/+TDFRA_fit_viewer/data_gather_plot.m)
