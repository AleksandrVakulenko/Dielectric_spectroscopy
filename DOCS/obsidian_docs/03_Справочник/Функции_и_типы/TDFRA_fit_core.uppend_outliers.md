# TDFRA_fit_core.uppend_outliers

[[03_Справочник/Карта функций|← Карта функций и типов]]

## Простыми словами

Функция добавляет заранее заданные исключения к автоматически построенной маске выбросов. Так в фиттинге одновременно учитываются статистические отклонения и известные переходные участки.

## Техническое описание

Дополняет обычную маску выбросов значениями `false` до числа отсчётов `T_arr`, если она короче, затем вызывает [`unite_outliers`](TDFRA_fit_core.unite_outliers) с принудительной маской. Историческое имя `uppend` сохранено.

### Сигнатура

```matlab
function Outliers_range_out = uppend_outliers(T_arr, Outliers_range, Outliers_range_force)
```

### Основные связи

- [[03_Справочник/Функции_и_типы/TDFRA_fit_core.unite_outliers|TDFRA_fit_core.unite_outliers]]

[Исходный файл](https://github.com/AleksandrVakulenko/Time_domain_FRA/blob/3945345ebb1bb1ef0d87cac1dbd6756aa766c06d/+TDFRA_fit_core/uppend_outliers.m)
