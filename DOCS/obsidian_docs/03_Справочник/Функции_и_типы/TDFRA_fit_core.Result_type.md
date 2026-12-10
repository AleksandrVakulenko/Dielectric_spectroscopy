# TDFRA_fit_core.Result_type

[[03_Справочник/Карта функций|← Карта функций и типов]]

## Простыми словами

Контейнер хранит полное описание фиттинга канала: полиномиальные представления амплитуды, фазы и фона, поправку частоты, гармоники, ошибки и исходные оценки. По этим полям можно восстановить модель сигнала и передать результат в расчёт импеданса.

## Техническое описание

Общий контейнер результата фиттинга. Поля `*_poly` и `*_poly_err` хранят значения в узлах и узлы `x`; отдельно записываются режим и величина поправки частоты, имя функции, частота, гармоники с ошибками и массив [`Estimation_type`](TDFRA_fit_core.Estimation_type).

### Сигнатура

```matlab
classdef Result_type
```

### Свойства

- `amp_poly`;
- `phi_poly`;
- `bg_poly`;
- `amp_poly_err`;
- `phi_poly_err`;
- `bg_poly_err`;
- `f_dev_flag`;
- `f_dev_ppm`;
- `f_dev_ppm_err`;
- `fit_function`;
- `freq`;
- `harm`;
- `harm_err`;
- `estimations`.

### Основные связи

- [[03_Справочник/Функции_и_типы/TDFRA_fit_core.Estimation_type|TDFRA_fit_core.Estimation_type]]

[Исходный файл](https://github.com/AleksandrVakulenko/Time_domain_FRA/blob/3945345ebb1bb1ef0d87cac1dbd6756aa766c06d/+TDFRA_fit_core/Result_type.m)
