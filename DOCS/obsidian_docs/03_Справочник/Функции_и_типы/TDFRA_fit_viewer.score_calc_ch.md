# TDFRA_fit_viewer.score_calc_ch

[[03_Справочник/Карта функций|← Карта функций и типов]]

## Простыми словами

Функция переводит ошибки амплитуды, фазы, фона и степень заполнения диапазона в числовой балл. Это эвристический критерий управления измерением, а не оценка физической неопределённости.

## Техническое описание

Сравнивает ошибки с `Target.amp_err_prc` и `Target.phi_err_deg`, добавляет баллы или штрафы по ступенчатым правилам и учитывает среднюю амплитуду относительно 10 В. Пустой результат получает `-inf`; остальные оценки ограничены сверху `max_score = 23`. Пороги являются экспериментальными константами.

### Сигнатура

```matlab
function [Score, max_score] = score_calc_ch(Result, Target)
```

### Основные связи

- [[03_Справочник/Функции_и_типы/TDFRA_fit_viewer.carrier_error_calc|TDFRA_fit_viewer.carrier_error_calc]]
- [[03_Справочник/Функции_и_типы/TDFRA_fit_viewer.poly3calc|TDFRA_fit_viewer.poly3calc]]

[Исходный файл](https://github.com/AleksandrVakulenko/Time_domain_FRA/blob/3945345ebb1bb1ef0d87cac1dbd6756aa766c06d/+TDFRA_fit_viewer/score_calc_ch.m)
