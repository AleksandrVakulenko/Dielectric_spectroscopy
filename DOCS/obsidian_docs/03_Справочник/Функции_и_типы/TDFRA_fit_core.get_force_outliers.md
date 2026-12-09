# TDFRA_fit_core.get_force_outliers

[[03_Справочник/Карта функций|← Карта функций и типов]]

## Простыми словами

Края только что включённого фильтра похожи на смазанное начало фотографии: их лучше заранее не использовать. Функция помечает такие участки как обязательные исключения.

## Техническое описание

Строит логическую маску по времени: удаляет начало на `Cut_FOP_first` периодов и оба края на `Cut_FOP_filter` периодов. Если обе величины равны нулю, возвращает `[]`.

### Сигнатура

```matlab
function Outliers_force_range = get_force_outliers(Time, Freq, Cut_FOP_filter, Cut_FOP_first)
```

[Исходный файл](https://github.com/AleksandrVakulenko/Time_domain_FRA/blob/3945345ebb1bb1ef0d87cac1dbd6756aa766c06d/+TDFRA_fit_core/get_force_outliers.m)
