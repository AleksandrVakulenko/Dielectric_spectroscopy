# TDFRA_fit_gui.Ranges_indicator_type

[[03_Справочник/Карта функций|← Карта функций и типов]]

## Простыми словами

Класс управляет графическим индикатором диапазонов: доступные режимы, текущий диапазон и неактивное состояние различаются цветом. Обновление индикации инкапсулировано в методах класса.

## Техническое описание

Handle-класс индикатора диапазонов. Конструктор создаёт неактивные кнопки; `reinit()` окрашивает все в серый, `set_range(num, possible)` отмечает возможные диапазоны белым, активный — зелёным и вызывает `drawnow`. Цвета, число диапазонов и графические handles хранятся в приватных свойствах.

### Сигнатура

```matlab
classdef Ranges_indicator_type < handle
```

### Свойства

- `Range_ind_color_green`;
- `Range_ind_color_white`;
- `Range_ind_color_gray`;
- `NR`;
- `Range_ind_arr`;
- `Frame`.

[Исходный файл](https://github.com/AleksandrVakulenko/Time_domain_FRA/blob/3945345ebb1bb1ef0d87cac1dbd6756aa766c06d/+TDFRA_fit_gui/Ranges_indicator_type.m)
