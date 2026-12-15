# data_operation.save_result_file

[[03_Справочник/Карта функций|← Карта функций и типов]]

## Простыми словами

Функция сохраняет результат частотного измерения и, при необходимости, подробные диагностические данные. Каталог и имя MAT-файла формируются автоматически, а существующий файл не перезаписывается.

## Техническое описание

Сохраняет переменные `Result` и необязательную `Extra` в каталоге `Result_LCR_01`. Если каталога нет, он создаётся в текущей рабочей папке MATLAB.

### Сигнатура

```matlab
function save_result_file(Result, Extra, File_name)
```

### Входы

| Аргумент | Назначение |
|---|---|
| `Result` | Массив [`Aster_FRA.LCR_result_type`](Aster_FRA.LCR_result_type); пустой массив не сохраняется |
| `Extra` | Массив [`Aster_FRA.LCR_extra_data_type`](Aster_FRA.LCR_extra_data_type); по умолчанию пустой |
| `File_name` | Пользовательское базовое имя без расширения; по умолчанию `[]` |

К непустому `File_name` автоматически добавляется `.mat`. Если аргумент не задан, имя генерируется по текущей дате и времени в формате `ГГГГ_ММ_ДД_чч_мм_сс.mat`.

При совпадении имени с существующим файлом пользовательское имя заменяется автоматически сгенерированным; проверка повторяется до получения свободного имени. Перезаписи существующего файла не происходит.

Пустой `Result` вызывает предупреждение и ранний выход. Если `Extra` пуст, MAT-файл содержит только переменную `Result`; иначе сохраняются обе переменные — `Result` и `Extra`.

Для загрузки используется [`data_operation.open_result_file`](data_operation.open_result_file). Выходной массив `Extra_data` из [`Measure.single_sweep`](Measure.single_sweep) передаётся сюда вторым аргументом и сохраняется уже под именем `Extra`.

### Пример

```matlab
[Result, Extra_data] = Measure.single_sweep(LCR_dev_class_name, ...
    Aster_addr, Settings, LCR_dev_GPIB_num);
data_operation.save_result_file(Result, Extra_data, "sample_01");
```

[Исходный файл](https://github.com/AleksandrVakulenko/Dielectric_spectroscopy/blob/32835301874fee47306fff3777894e6870088382/+data_operation/save_result_file.m)
