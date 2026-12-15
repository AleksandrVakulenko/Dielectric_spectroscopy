# TDFRA_fit_core.Estimation_type

[[03_Справочник/Карта функций|← Карта функций и типов]]

## Простыми словами

Тип задаёт единый формат для оценок амплитуды, фазы, фона и отклонения частоты на разных этапах обработки. Поля статуса и источника позволяют различать начальные, спектральные и полученные фиттингом значения.

## Техническое описание

Единый тип предварительных и промежуточных оценок. Числовые параметры по умолчанию равны `NaN`;
* `status` принимает значение — `"empty"`, `"fixed"`, `"ok"`
* `legacy_status` — `""`, `"low"`, `"extra"`
* `source` — `""`, `"initial"`, `"DFT"`, `"simplefit"`, `"fit_res"`
Поле `z` задаёт линейный член фона, `fitres` может хранить объект `cfit`.

### Сигнатура

```matlab
classdef Estimation_type
```

### Свойства

- `amp`;
- `phi`;
- `bg`;
- `f_dev`;
- `a_err`;
- `p_err`;
- `c_err`;
- `fd_err`;
- `t_min`;
- `t_max`;
- `Period_counter`;
- `z`;
- `status`;
- `legacy_status`;
- `source`;
- `fitres`.

[Исходный файл](https://github.com/AleksandrVakulenko/Time_domain_FRA/blob/3945345ebb1bb1ef0d87cac1dbd6756aa766c06d/+TDFRA_fit_core/Estimation_type.m)
