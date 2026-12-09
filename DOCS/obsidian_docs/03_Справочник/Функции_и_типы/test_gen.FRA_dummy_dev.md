# test_gen.FRA_dummy_dev

[[03_Справочник/Карта функций|← Карта функций и типов]]

## Простыми словами

Это театральный прибор: вместо реального сигнала он постепенно открывает заранее записанную пьесу по мере течения времени. С ним можно проверить цикл сбора без аппаратуры.

## Техническое описание

Handle-класс имитатора FRA с методами `initiate`, `terminate`, `CMD_data_stream`, `get_data_ch1` и `get_VV`. После запуска `get_VV` выдаёт только те отсчёты, время которых уже наступило относительно `tic/toc`, и удаляет их из остатка. `Scale = 1`, флаги перегрузки всегда ложны.

### Сигнатура

```matlab
classdef FRA_dummy_dev < handle
```

### Свойства

- `T_arr_stash`;
- `V1_arr_stash`;
- `V2_arr_stash`;
- `T_arr`;
- `V1_arr`;
- `V2_arr`;
- `init_time`;
- `base_time`.

[Исходный файл](https://github.com/AleksandrVakulenko/Time_domain_FRA/blob/3945345ebb1bb1ef0d87cac1dbd6756aa766c06d/+test_gen/FRA_dummy_dev.m)
