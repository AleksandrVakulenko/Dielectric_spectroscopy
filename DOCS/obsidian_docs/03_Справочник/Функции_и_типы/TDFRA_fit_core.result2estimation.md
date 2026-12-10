# TDFRA_fit_core.result2estimation

[[03_Справочник/Карта функций|← Карта функций и типов]]

## Простыми словами

Функция преобразует результат фиттинга в три опорные оценки амплитуды, фазы и фона. При повторном проходе эти значения используются как зафиксированные узлы, сохраняя уже найденное решение.

## Техническое описание

Берёт значения `p3` амплитуды, фазы и фона из [`Result_type`](TDFRA_fit_core.Result_type) и создаёт три [`Estimation_type`](TDFRA_fit_core.Estimation_type) в узлах `amp_poly.x`, со статусом `fixed` и источником `fit_res`. Переносит `f_dev_ppm`, вычисляет число периодов и присоединяет новые элементы к `Result.estimations`.

### Сигнатура

```matlab
function Estimations = result2estimation(Result)
```

### Основные связи

- [[03_Справочник/Функции_и_типы/TDFRA_fit_core.Estimation_type|TDFRA_fit_core.Estimation_type]]
- [[03_Справочник/Функции_и_типы/TDFRA_fit_core.Result_type|TDFRA_fit_core.Result_type]]

[Исходный файл](https://github.com/AleksandrVakulenko/Time_domain_FRA/blob/3945345ebb1bb1ef0d87cac1dbd6756aa766c06d/+TDFRA_fit_core/result2estimation.m)
