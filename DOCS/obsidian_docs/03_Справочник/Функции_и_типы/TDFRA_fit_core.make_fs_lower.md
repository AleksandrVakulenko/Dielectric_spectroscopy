# TDFRA_fit_core.make_fs_lower

[[03_Справочник/Карта функций|← Карта функций и типов]]

## Простыми словами

Если запись содержит избыточное число отсчётов, функция строит менее плотную временную сетку и интерполирует оба канала. Перед этим может выполняться фильтрация высоких частот для уменьшения алиасинга.

## Техническое описание

Если точек больше `Max_points`, вычисляет новую частоту дискретизации по длительности, при необходимости применяет [`fft_filter_dbl_ch`](TDFRA_fit_core.fft_filter_dbl_ch) и интерполирует оба переданных ряда на новую сетку. Иначе возвращает данные без изменений. Исходник отмечен как незавершённый.

### Сигнатура

```matlab
function [T_arr_new, V1_arr_new, V2_arr_new, Fs_new] = make_fs_lower(T_arr, V1_arr, V2_arr, Fs, freq, Find_harms_num, Max_points)
```

### Основные связи

- [[03_Справочник/Функции_и_типы/TDFRA_fit_core.fft_filter_dbl_ch|TDFRA_fit_core.fft_filter_dbl_ch]]

[Исходный файл](https://github.com/AleksandrVakulenko/Time_domain_FRA/blob/3945345ebb1bb1ef0d87cac1dbd6756aa766c06d/+TDFRA_fit_core/make_fs_lower.m)
