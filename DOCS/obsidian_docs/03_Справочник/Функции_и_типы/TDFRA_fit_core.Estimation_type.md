# TDFRA_fit_core.Estimation_type

[[03_Справочник/Карта функций|← Карта функций и типов]]

## Простыми словами

Это небольшая карточка наблюдения за волной: насколько она высока, где начинается, какой у неё фон и насколько этим впечатлениям можно доверять. Разные этапы анализа заполняют один и тот же бланк.

## Техническое описание

Единый тип предварительных и промежуточных оценок. Числовые параметры по умолчанию равны `NaN`; `status` принимает `"empty"`, `"fixed"`, `"ok"`, `legacy_status` — `""`, `"low"`, `"extra"`, а `source` — `""`, `"initial"`, `"DFT"`, `"simplefit"`, `"fit_res"`. Поле `z` задаёт линейный член фона, `fitres` может хранить объект `cfit`.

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
