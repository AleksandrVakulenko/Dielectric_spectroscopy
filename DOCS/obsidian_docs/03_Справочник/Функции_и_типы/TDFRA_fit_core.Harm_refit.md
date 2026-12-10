# TDFRA_fit_core.Harm_refit

[[03_Справочник/Карта функций|← Карта функций и типов]]

## Простыми словами

После вычитания основной гармоники функция повторно оценивает высшие гармоники по остатку. Новый вариант принимается только при уменьшении RMS остатка, что ограничивает ухудшение модели при повторной оптимизации.

## Техническое описание

Вычитает несущую без гармоник, ищет гармоники 2–9 в остатке и фиттирует их через [`any_harm_fit`](TDFRA_fit_core.any_harm_fit). Возвращает отношение старого и нового RMS; при `RMS_Ratio > 1` заменяет `Result.harm` и `harm_err`, иначе сохраняет прежние гармоники.

### Сигнатура

```matlab
function [Result, RMS_Ratio, Residuals, Residuals_harm] = Harm_refit(Result, T_arr, V_arr, Fs)
```

### Основные связи

- [[03_Справочник/Функции_и_типы/TDFRA_fit_core.any_harm_fit|TDFRA_fit_core.any_harm_fit]]
- [[03_Справочник/Функции_и_типы/TDFRA_fit_core.estimate_harmonics|TDFRA_fit_core.estimate_harmonics]]
- [[03_Справочник/Функции_и_типы/TDFRA_fit_viewer.calc_fitted_signal|TDFRA_fit_viewer.calc_fitted_signal]]

[Исходный файл](https://github.com/AleksandrVakulenko/Time_domain_FRA/blob/3945345ebb1bb1ef0d87cac1dbd6756aa766c06d/+TDFRA_fit_core/Harm_refit.m)
