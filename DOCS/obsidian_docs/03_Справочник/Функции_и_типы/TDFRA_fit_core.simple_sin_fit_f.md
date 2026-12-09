# TDFRA_fit_core.simple_sin_fit_f

[[03_Справочник/Карта функций|← Карта функций и типов]]

## Простыми словами

Это быстрый карандашный набросок волны: одна амплитуда, одна фаза, фон и небольшой линейный наклон. Он нужен, чтобы следующий, более подробный фиттинг начинал не с пустого листа.

## Техническое описание

Выполняет нелинейный фиттинг `A*sin(2*pi*F*x + P/180*pi) + C + Z*x` с начальными значениями из одной или усреднённых оценок. Возвращает `Estimation_type` с ошибками по полуширине доверительного интервала, `fitres`, временными границами и `source = "simplefit"`; границы параметров заданы константами.

### Сигнатура

```matlab
function Result = simple_sin_fit_f(Time, Signal, Freq, Estimations)
```

### Основные связи

- [[03_Справочник/Функции_и_типы/TDFRA_fit_core.Estimation_type|TDFRA_fit_core.Estimation_type]]
- [[03_Справочник/Функции_и_типы/TDFRA_fit_core.Phase_array_align|TDFRA_fit_core.Phase_array_align]]

[Исходный файл](https://github.com/AleksandrVakulenko/Time_domain_FRA/blob/3945345ebb1bb1ef0d87cac1dbd6756aa766c06d/+TDFRA_fit_core/simple_sin_fit_f.m)
