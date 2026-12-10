# TDFRA_fit_core.estimate_phi_part_sin

[[03_Справочник/Карта функций|← Карта функций и типов]]

## Простыми словами

Функция оценивает фазу по фрагменту длительностью от доли до нескольких периодов. Более длинные записи разбиваются на участки, а слишком короткие или длинные входы получают отдельный статус.

## Техническое описание

Для длительности 0,4–2 периодов вызывает [`short_sig_phase_calc`](TDFRA_fit_core.short_sig_phase_calc) на одном, двух или трёх участках и объединяет результаты. Возвращает `Phase` и `Status`; при длительности до 0,4 периода статус `"too short"`, после двух периодов — `"too long"`.

### Сигнатура

```matlab
function [Phase, Status] = estimate_phi_part_sin(Time, Signal, Period)
```

### Основные связи

- [[03_Справочник/Функции_и_типы/TDFRA_fit_core.short_sig_phase_calc|TDFRA_fit_core.short_sig_phase_calc]]

[Исходный файл](https://github.com/AleksandrVakulenko/Time_domain_FRA/blob/3945345ebb1bb1ef0d87cac1dbd6756aa766c06d/+TDFRA_fit_core/estimate_phi_part_sin.m)
