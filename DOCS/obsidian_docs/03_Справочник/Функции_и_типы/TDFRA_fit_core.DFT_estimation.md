# TDFRA_fit_core.DFT_estimation

[[03_Справочник/Карта функций|← Карта функций и типов]]

## Простыми словами

Если запись содержит почти полный период или больше, функция получает предварительные амплитуду, фазу и постоянную составляющую одночастотным ДПФ. Результат оформляется как [`Estimation_type`](TDFRA_fit_core.Estimation_type) для последующего нелинейного фиттинга.

## Техническое описание

При длительности не менее 0,98 периода вызывает [`DFT_single_freq`](TDFRA_fit_core.DFT_single_freq) и заполняет [`Estimation_type`](TDFRA_fit_core.Estimation_type): амплитуду, фазу, среднее, временные границы, `status = "ok"` и `source = "DFT"`. Для более короткого фрагмента возвращает `[]`; ошибки параметров и отклонение частоты здесь не оцениваются.

### Сигнатура

```matlab
function Result = DFT_estimation(Time, Signal, Period)
```

### Основные связи

- [[03_Справочник/Функции_и_типы/TDFRA_fit_core.DFT_single_freq|TDFRA_fit_core.DFT_single_freq]]
- [[03_Справочник/Функции_и_типы/TDFRA_fit_core.Estimation_type|TDFRA_fit_core.Estimation_type]]

[Исходный файл](https://github.com/AleksandrVakulenko/Time_domain_FRA/blob/3945345ebb1bb1ef0d87cac1dbd6756aa766c06d/+TDFRA_fit_core/DFT_estimation.m)
