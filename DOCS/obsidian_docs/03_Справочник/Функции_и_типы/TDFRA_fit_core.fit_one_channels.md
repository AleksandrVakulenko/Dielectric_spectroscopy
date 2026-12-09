# TDFRA_fit_core.fit_one_channels

[[03_Справочник/Карта функций|← Карта функций и типов]]

## Простыми словами

Иногда достаточно внимательно рассмотреть одну дорожку, не сопоставляя её со второй. Функция готовит накопленные оценки и запускает одиночный фиттинг с зафиксированной частотой.

## Техническое описание

Вызывает `estimation_processing`, ограничивает число точек через `Max_points` и передаёт канал в `fit_channel`. Настройки отключают свободную поправку частоты; возвращаются `Result_type`, остатки и отладочная структура.

### Сигнатура

```matlab
function [Result_1, Residuals_1, DEBUG_1] = fit_one_channels(Ch_data, Properties, Harm_num, Max_points)
```

### Основные связи

- [[03_Справочник/Функции_и_типы/TDFRA_fit_core.estimation_processing|TDFRA_fit_core.estimation_processing]]
- [[03_Справочник/Функции_и_типы/TDFRA_fit_core.fit_channel|TDFRA_fit_core.fit_channel]]

[Исходный файл](https://github.com/AleksandrVakulenko/Time_domain_FRA/blob/3945345ebb1bb1ef0d87cac1dbd6756aa766c06d/+TDFRA_fit_core/fit_one_channels.m)
