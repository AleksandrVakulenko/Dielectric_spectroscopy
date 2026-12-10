# TDFRA_fit_core.estimation_processing

[[03_Справочник/Карта функций|← Карта функций и типов]]

## Простыми словами

Перед основным фиттингом функция отбирает и упорядочивает накопленные оценки, добавляет спектральные оценки на границах записи и закрепляет опорные значения. Это уменьшает зависимость нелинейной оптимизации от случайной начальной точки.

## Техническое описание

Обрабатывает `Ch_data_type.estimations` перед основным фиттингом. Если есть оценки `source = "fit_res"`, оставляет только их; иначе добавляет DFT на первом и последнем периодах, отмечает граничные оценки как `fixed` и фильтрует массив по длительности и `legacy_status`. В исходнике файл отмечен как требующий переработки.

### Сигнатура

```matlab
function Estimations_1 = estimation_processing(Ch_data_1)
```

### Основные связи

- [[03_Справочник/Функции_и_типы/TDFRA_fit_core.DFT_estimation|TDFRA_fit_core.DFT_estimation]]
- [[03_Справочник/Функции_и_типы/TDFRA_fit_core.get_one_period|TDFRA_fit_core.get_one_period]]

[Исходный файл](https://github.com/AleksandrVakulenko/Time_domain_FRA/blob/3945345ebb1bb1ef0d87cac1dbd6756aa766c06d/+TDFRA_fit_core/estimation_processing.m)
