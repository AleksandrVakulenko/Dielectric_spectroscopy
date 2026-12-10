# TDFRA_fit_gui.init_Aster_FRA_gui

[[03_Справочник/Карта функций|← Карта функций и типов]]

## Простыми словами

Функция создаёт окно сбора данных с осями для CH1 и CH2, кнопкой остановки и индикаторами диапазона, слабого сигнала и температуры. Возвращаемый объект связывает графические элементы с измерительным циклом.

## Техническое описание

Создаёт классическое MATLAB-окно `FRA GUI`, две оси и элементы управления. Возвращает `Figure`, в `UserData` которого записаны `axes_top`, `axes_bot`, `stop_button`, `underrange_ind`, `range_ind` и `temp_indicator`. Содержит приборно-зависимое число диапазонов 6 и специальное размещение для Unix с двумя мониторами.

### Сигнатура

```matlab
function [Fig] = init_Aster_FRA_gui()
```

### Основные связи

- [[03_Справочник/Функции_и_типы/TDFRA_fit_gui.Ranges_indicator_type|TDFRA_fit_gui.Ranges_indicator_type]]
- [[03_Справочник/Функции_и_типы/TDFRA_fit_gui.stop_callback|TDFRA_fit_gui.stop_callback]]

[Исходный файл](https://github.com/AleksandrVakulenko/Time_domain_FRA/blob/3945345ebb1bb1ef0d87cac1dbd6756aa766c06d/+TDFRA_fit_gui/init_Aster_FRA_gui.m)
