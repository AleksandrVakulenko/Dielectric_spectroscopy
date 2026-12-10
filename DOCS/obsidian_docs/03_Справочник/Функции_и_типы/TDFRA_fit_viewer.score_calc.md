# TDFRA_fit_viewer.score_calc

[[03_Справочник/Карта функций|← Карта функций и типов]]

## Простыми словами

Функция объединяет эвристические оценки качества двух каналов и определяет, достигнут ли заданный уровень одновременно для CH1 и CH2. Результат применяется при решении о досрочном завершении сбора.

## Техническое описание

Вызывает [`score_calc_ch`](TDFRA_fit_viewer.score_calc_ch) для CH1 и CH2 с общими целевыми ошибками. Возвращает две оценки, `Max_score` первого канала и `Best_flag = true`, только если обе оценки не меньше `Max_score`.

### Сигнатура

```matlab
function [Score1, Score2, Best_flag, Max_score] = score_calc(Result_1, Result_2, Target)
```

### Основные связи

- [[03_Справочник/Функции_и_типы/TDFRA_fit_viewer.score_calc_ch|TDFRA_fit_viewer.score_calc_ch]]

[Исходный файл](https://github.com/AleksandrVakulenko/Time_domain_FRA/blob/3945345ebb1bb1ef0d87cac1dbd6756aa766c06d/+TDFRA_fit_viewer/score_calc.m)
