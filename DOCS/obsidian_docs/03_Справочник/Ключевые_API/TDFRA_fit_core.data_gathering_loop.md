# TDFRA_fit_core.data_gathering_loop

Цикл реального времени для накопления и предварительной обработки двухканального сигнала.

[Исходный файл](https://github.com/AleksandrVakulenko/Time_domain_FRA/blob/3945345ebb1bb1ef0d87cac1dbd6756aa766c06d/+TDFRA_fit_core/data_gathering_loop.m)

## Сигнатура

```matlab
[Exit_flag, Ch_data_1, Ch_data_2, Side_data] = data_gathering_loop( ...
    Resources, FRA_dev, Freq, Harm_num, Profile, Settings, Fig_or_ax)
```

`Fig_or_ax` необязателен и по умолчанию равен `[]`.

## Контракт устройства

В обычной ветке устройство должно поддерживать:

```matlab
[T_part, V1_part, V2_part, Scale, Overrange] = FRA_dev.get_VV();
```

- `T_part` — новые отсчёты времени;
- `V1_part`, `V2_part` — соответствующие напряжения;
- `Scale` в цикле не используется;
- `Overrange.adc_1`, `Overrange.adc_2` — маски или флаги аппаратной перегрузки.

Перед циклом вызывающий код включает поток, например `FRA_dev.CMD_data_stream(1)`, а после возврата выключает его. `FRA_dummy_dev` реализует этот контракт для синтетических данных.

## Settings

```matlab
Settings.use_power_line_filter
Settings.channel_settings_1
Settings.channel_settings_2
```

Каждая структура канала содержит:

- `underrange_force`;
- `max_ch1_limit` — предел напряжения; историческое имя используется и для CH2;
- `time_to_underrange`;
- `time_to_overrange`;
- `overrange_tolerance`;
- `fs` — задаётся в настройках CH1 и считается общей для двух каналов.

## Profile

Обычно это четвёртый выход `get_time_config`:

- `Profile.times_conf` — период, профиль и пределы FOP;
- `Profile.accuracy_conf` — целевые ошибки для оценки качества.

## Resources

Для текущей версии безопаснее передавать непустую структуру. Поддерживаются:

- `stop_button`;
- `underrange_ind`, чей `UserData` содержит функцию обновления;
- `temp_controller` с методом `get_actual_temp()`;
- `temp_indicator`, чей `UserData` содержит функцию отображения температуры.

Если термоконтроллер является `adev_dummy.temp_ctrl`, он игнорируется. Температурный опрос выполняется с периодом 0,5 с.

## Выходы

При любом завершении, кроме внешней остановки, формируются `Ch_data_1` и `Ch_data_2` с накопленными данными и оценками. При коде `40` возвращаются пустые объекты.

`Side_data` содержит:

- `start_time`, `end_time` — метки `datetime`;
- `temp_data.time`, `temp_data.value` — температурный ряд.

## Внутренние этапы

- нормировка времени к первому отсчёту;
- инверсия CH2;
- фильтр сетевой помехи и принудительное отсечение начала;
- контроль слабого сигнала и двух видов перегрузки;
- оценки через `do_estimations`;
- одноканальные и двухканальные предфиты;
- поиск выбросов и уточнение оценок;
- условие готовности и досрочного завершения;
- обновление графиков.

Учебное объяснение приведено в главе [[02_Учебник/Сбор временного сигнала|Сбор временного сигнала]].
