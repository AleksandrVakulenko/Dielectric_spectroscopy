# TDFRA_fit_viewer.print_f_dev

[[03_Справочник/Карта функций|← Карта функций и типов]]

## Простыми словами

Небольшое расхождение частоты измеряется в миллионных долях, поэтому его показывают как ppm. Функция оформляет это значение вместе с неопределённостью.

## Техническое описание

Выводит через `klog.disp` строку `Δf = ... ± ... ppm` с одним десятичным знаком для обоих аргументов.

### Сигнатура

```matlab
function print_f_dev(f_dev, f_dev_err)
```

[Исходный файл](https://github.com/AleksandrVakulenko/Time_domain_FRA/blob/3945345ebb1bb1ef0d87cac1dbd6756aa766c06d/+TDFRA_fit_viewer/print_f_dev.m)
