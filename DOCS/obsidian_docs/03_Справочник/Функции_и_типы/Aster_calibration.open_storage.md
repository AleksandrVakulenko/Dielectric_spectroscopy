# Aster_calibration.open_storage

[[03_Справочник/Карта функций|← Карта функций и типов]]

## Простыми словами

Функция загружает сохранённые калибровочные модели из выбранного каталога и объединяет их в единый набор. Обращение к диску при этом отделяется от расчёта поправок для конкретного результата.

## Техническое описание

Загружает `calibration_obj` из MAT-файлов каталога калибровки и возвращает массив `Calibration_set`. Без аргумента использует `+Aster_calibration/Calibration_matfiles` внутри модуля Fern.

### Сигнатура

```matlab
function Calibration_set = open_storage(Folder)
```

[Исходный файл](https://github.com/AleksandrVakulenko/Aster_FRA/blob/906cf9a0310d5939e993bda389b45acf82777c7e/+Aster_calibration/open_storage.m)