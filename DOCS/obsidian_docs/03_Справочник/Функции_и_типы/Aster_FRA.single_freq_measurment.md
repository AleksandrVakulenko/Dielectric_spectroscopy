# Aster_FRA.single_freq_measurment

[[03_Справочник/Карта функций|← Карта функций и типов]]

## Простыми словами

Это основной сценарий получения одной точки спектра: от настройки возбуждения и сбора временных рядов до двухканального фиттинга и расчёта импеданса. На выходе формируются физический результат и диагностические данные.

## Техническое описание

Последовательно вызывает [`measure`](Aster_FRA.measure), [`fit_two_channels`](TDFRA_fit_core.fit_two_channels), оценку качества и [`do_FRA_result`](Aster_FRA.do_FRA_result). Возвращает итоговый [`LCR_result_type`](Aster_FRA.LCR_result_type), подробные [`LCR_extra_data_type`](Aster_FRA.LCR_extra_data_type) и `Side_data`; обрабатывает ошибки точки и пользовательскую остановку.

Полный цикл измерения импеданса на одной частоте: сбор данных с автоматическим выбором диапазона, двухканальный фиттинг, оценка качества и расчёт результата.

[Исходный файл](https://github.com/AleksandrVakulenko/Aster_FRA/blob/906cf9a0310d5939e993bda389b45acf82777c7e/+Aster_FRA/single_freq_measurment.m)

## Сигнатура

```matlab
[Fit_Result, Extra_data, Side_data] = single_freq_measurment( ...
    Resources, Aster_addr, Gen_freq, Gen_Voltage_level, DC_bias, ...
    Harm_num, Zest, Time_profile, Fig_or_ax, Fixed_range, ...
    Self_cal_mode, Noisy_env, Dev_handles)
```

`Dev_handles` необязателен и по умолчанию равен `[]`.

## Входы

| Аргумент | Назначение |
|---|---|
| `Resources` | Структура GUI: `stop_button`, `range_ind`, `underrange_ind`; при сборе могут использоваться `temp_controller`, `temp_indicator` |
| `Aster_addr` | Номер COM-порта в Windows или путь устройства в Linux |
| `Gen_freq` | Основная частота, Гц |
| `Gen_Voltage_level` | Амплитуда генератора, В |
| `DC_bias` | DC-смещение генератора, В; передаётся в настройку генератора и сохраняется в результате |
| `Harm_num` | Номера дополнительных гармоник; `[]` — только основная |
| `Zest` | Оценка импеданса с полями `type` (`"res"` или `"cap"`) и `value` |
| `Time_profile` | `"ultra_fast"`, `"common"`, `"fine"`, `"most_accurate"` |
| `Fig_or_ax` | Figure или пара осей для графиков; `[]` отключает отображение |
| `Fixed_range` | Номер диапазона 1–6 или `[]` для автоматического режима |
| `Self_cal_mode` | Отладочный режим внутреннего калибровочного эталона Aster |
| `Noisy_env` | Включает фильтр сетевой помехи |
| `Dev_handles` | Готовые объекты с полями `aster` и `gen`; исключает повторное подключение |

## Выходы

- `Fit_Result` — [`Aster_FRA.LCR_result_type`](Aster_FRA.LCR_result_type); содержит импеданс, фазу, погрешности, параметры генератора и `quality`.
- `Extra_data` — [`Aster_FRA.LCR_extra_data_type`](Aster_FRA.LCR_extra_data_type); содержит канальные данные, фиты, остатки, оценки качества и диапазоны.
- `Side_data` — структура цикла сбора с временем начала/конца и температурными данными.

## Последовательность

1. Формирует `Settings` для [`measure`](Aster_FRA.measure); `harm_profile` фиксирован как `"common"`.
2. Вызывает [[03_Справочник/Функции_и_типы/Aster_FRA.measure|Aster_FRA.measure]].
3. По `period_counter` получает свойства модели через [`get_fit_props`](TDFRA_fit_core.get_fit_props).
4. Вызывает [[03_Справочник/Функции_и_типы/TDFRA_fit_core.fit_two_channels|fit_two_channels]] с `Max_points = 50e3`.
5. Вычисляет оценки каналов и общий `quality`.
6. Строит итоговые графики, если переданы две допустимые оси.
7. Вызывает [[03_Справочник/Функции_и_типы/Aster_FRA.do_FRA_result|do_FRA_result]].
8. Заполняет `Extra_data`.

## Обработка нештатных ситуаций

Ошибка внутри [`measure`](Aster_FRA.measure) перехватывается, выводится через [`print_error_msg`](Aster_FRA_helper.print_error_msg), после чего возвращаются пустые [`LCR_result_type`](Aster_FRA.LCR_result_type) и [`LCR_extra_data_type`](Aster_FRA.LCR_extra_data_type). Это осознанная политика продолжения частотного обхода.

Код `40` обрабатывается иначе: вызывается `error('The program has been terminated by the user.')`, поэтому прекращается весь обход. Ошибки последующего фиттинга не входят в `try/catch` вокруг [`measure`](Aster_FRA.measure).

## Ограничения текущей версии

- Измеренный прибором `R_Scale` возвращается из [`measure`](Aster_FRA.measure), но в [`do_FRA_result`](Aster_FRA.do_FRA_result) не передаётся; используется номинальный масштаб диапазона.
- При остановке [`measure`](Aster_FRA.measure) возвращает пустые канальные объекты, а `single_freq_measurment` затем инициирует ошибку.
- Пустой `Fit_Result` не означает, что отсутствуют все диагностические данные: при ошибке измерения `Extra_data` также пуст, но при пустом результате фита может быть создан и заполнен.

## Пример

См. [[02_Учебник/Подготовка окружения#Минимальный вызов одной частоты|минимальный вызов одной частоты]].