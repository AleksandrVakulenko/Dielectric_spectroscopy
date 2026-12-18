# Measure.LCR_alone

[[03_Справочник/Карта функций|← Карта функций и типов]]

## Простыми словами

Функция проводит частотное измерение только на внешнем LCR-измерителе. Она использует общий формат результата проекта и общий график спектра, но не подключает Aster и не выполняет обработку временных сигналов.

## Техническое описание

Фильтрует исходный частотный список, последовательно вызывает [`Aster_FRA.LCR_measure`](Aster_FRA.LCR_measure) и возвращает массив [`Aster_FRA.LCR_result_type`](Aster_FRA.LCR_result_type). Нижняя граница частоты в текущей реализации равна 10 Гц.

### Сигнатура

```matlab
function Result = LCR_alone(LCR_dev_class_name, Settings, ...
    LCR_dev_GPIB_num, Fig_FRA)
```

### Входы

| Аргумент | Назначение |
|---|---|
| `LCR_dev_class_name` | Строка `"LCR_8230_dev"`; пустая строка означает отсутствие LCR |
| `Settings` | Структура настроек эксперимента |
| `LCR_dev_GPIB_num` | GPIB-адрес LCR-измерителя |
| `Fig_FRA` | Figure из [`gui.init_FRA_figure`](gui.init_FRA_figure); по умолчанию `[]` |

Непосредственно в измерении используются `Settings.gen_amp`, `Settings.freq_list` и `Settings.time_profile`. Поля `dc_bias`, `harm_num` и `noise_env_flag` читаются для совместимости со структурой общего сценария, но на LCR-измерение не влияют.

### Выход и порядок выполнения

`Result` содержит точки в порядке отфильтрованного входного списка. Частоты ниже 10 Гц исключаются. Если подходящих частот нет или LCR недоступен, возвращается `Aster_FRA.LCR_result_type.empty`.

Для каждой частоты функция:

1. вызывает [`Aster_FRA.LCR_measure`](Aster_FRA.LCR_measure);
2. если возвращённый объект непуст, записывает фактическую частоту в `LCR_Result.freq`;
3. добавляет непустой объект к результату;
4. обновляет график через [`gui.plot_fra_data`](gui.plot_fra_data).

Пустой результат `LCR_measure` пропускается и не прерывает обработку остальных частот. После цикла вызывается [`Aster_FRA_helper.LCR_terminate`](Aster_FRA_helper.LCR_terminate). Тот же вызов выполняется в `catch` при ошибке цикла, после чего ошибка повторно выбрасывается. Отдельного выхода `Extra` нет. Сохранение выполняется вызовом [`data_operation.save_result_file`](data_operation.save_result_file), например `data_operation.save_result_file(Result)`.

### Основные связи

- [[03_Справочник/Функции_и_типы/Measure.single_sweep|Measure.single_sweep]]
- [[03_Справочник/Функции_и_типы/Aster_FRA.LCR_result_type|Aster_FRA.LCR_result_type]]
- [[03_Справочник/Функции_и_типы/Aster_FRA.LCR_measure|Aster_FRA.LCR_measure]]
- [[03_Справочник/Функции_и_типы/gui.init_FRA_figure|gui.init_FRA_figure]]
- [[03_Справочник/Функции_и_типы/data_operation.save_result_file|data_operation.save_result_file]]

[Исходный файл](https://github.com/AleksandrVakulenko/Dielectric_spectroscopy/blob/e8bbef29e605868d8b1c3a8ab4fe2f0ca5e058d5/+Measure/LCR_alone.m)
