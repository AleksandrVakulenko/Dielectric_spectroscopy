# TDFRA_fit_core.do_initial_estimation

[[03_Справочник/Карта функций|← Карта функций и типов]]

## Простыми словами

Перед тщательной работой художник отмечает общую высоту, центр и наклон будущего рисунка. Здесь такие первые ориентиры получают амплитуду, фазу и фон сигнала.

## Техническое описание

После медианной фильтрации в `signal_stats` берёт среднее и размах как начальные фон и амплитуду, а фазу получает через `estimate_phi_part_sin`. Возвращает `Estimation_type` со `status = "ok"` и `source = "initial"`; при неудаче оценки фазы использует ноль.

### Сигнатура

```matlab
function Result = do_initial_estimation(T_arr, V_arr, Period)
```

### Основные связи

- [[03_Справочник/Функции_и_типы/TDFRA_fit_core.Estimation_type|TDFRA_fit_core.Estimation_type]]
- [[03_Справочник/Функции_и_типы/TDFRA_fit_core.estimate_phi_part_sin|TDFRA_fit_core.estimate_phi_part_sin]]
- [[03_Справочник/Функции_и_типы/TDFRA_fit_core.signal_stats|TDFRA_fit_core.signal_stats]]

[Исходный файл](https://github.com/AleksandrVakulenko/Time_domain_FRA/blob/3945345ebb1bb1ef0d87cac1dbd6756aa766c06d/+TDFRA_fit_core/do_initial_estimation.m)
