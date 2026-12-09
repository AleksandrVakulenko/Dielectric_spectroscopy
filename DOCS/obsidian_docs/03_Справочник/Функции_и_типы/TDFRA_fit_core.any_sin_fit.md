# TDFRA_fit_core.any_sin_fit

[[03_Справочник/Карта функций|← Карта функций и типов]]

## Простыми словами

Сигнал похож на волну, чья высота, наклон и временной сдвиг могут медленно меняться. Функция собирает эти изменения в единую математическую картину и добавляет к ней заметные обертоны.

## Техническое описание

Строит нелинейную модель основной синусоиды с моделями `const`, `linear` или `poly2` для амплитуды, фазы и фона, необязательной поправкой частоты и гармониками. Формирует начальную точку по `Estimation_type`, выполняет `fit`, рассчитывает остатки и утроенные полуширины доверительных интервалов параметров.

### Сигнатура

```matlab
function [Result, Residuals, DEBUG] = any_sin_fit(Time, Signal, Freq, Estimations, Properties, Harm_est, Settings)
```

### Основные связи

- [[03_Справочник/Функции_и_типы/TDFRA_fit_core.Estimation_type|TDFRA_fit_core.Estimation_type]]
- [[03_Справочник/Функции_и_типы/TDFRA_fit_core.Phase_array_align|TDFRA_fit_core.Phase_array_align]]
- [[03_Справочник/Функции_и_типы/TDFRA_fit_core.Result_type|TDFRA_fit_core.Result_type]]
- [[03_Справочник/Функции_и_типы/TDFRA_fit_core.func_constructor|TDFRA_fit_core.func_constructor]]

[Исходный файл](https://github.com/AleksandrVakulenko/Time_domain_FRA/blob/3945345ebb1bb1ef0d87cac1dbd6756aa766c06d/+TDFRA_fit_core/any_sin_fit.m)
