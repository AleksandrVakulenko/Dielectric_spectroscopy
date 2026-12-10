# TDFRA_fit_core.do_estimations

[[03_Справочник/Карта функций|← Карта функций и типов]]

## Простыми словами

По мере увеличения числа зарегистрированных периодов функция выбирает доступный метод оценки параметров сигнала. Сначала применяются простые начальные приближения, затем — фиттинг и одночастотный ДПФ; результаты сохраняются в общей истории.

## Техническое описание

Добавляет [`Estimation_type`](TDFRA_fit_core.Estimation_type) в зависимости от `Periods_counter`: на коротких участках использует начальную оценку и [`simple_sin_fit_f`](TDFRA_fit_core.simple_sin_fit_f), на более длинных — последний период и [`DFT_estimation`](TDFRA_fit_core.DFT_estimation). До 0,45 периода новые оценки не создаются; служебные `legacy_status` различают ранние режимы.

### Сигнатура

```matlab
function [Estimations] = do_estimations(Estimations, T_arr, V_arr, Freq, Periods_counter)
```

### Основные связи

- [[03_Справочник/Функции_и_типы/TDFRA_fit_core.DFT_estimation|TDFRA_fit_core.DFT_estimation]]
- [[03_Справочник/Функции_и_типы/TDFRA_fit_core.do_initial_estimation|TDFRA_fit_core.do_initial_estimation]]
- [[03_Справочник/Функции_и_типы/TDFRA_fit_core.get_one_period|TDFRA_fit_core.get_one_period]]
- [[03_Справочник/Функции_и_типы/TDFRA_fit_core.simple_sin_fit_f|TDFRA_fit_core.simple_sin_fit_f]]

[Исходный файл](https://github.com/AleksandrVakulenko/Time_domain_FRA/blob/3945345ebb1bb1ef0d87cac1dbd6756aa766c06d/+TDFRA_fit_core/do_estimations.m)
