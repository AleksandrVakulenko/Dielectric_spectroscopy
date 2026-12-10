# Aster_calibration.Cal_data_load_2

[[03_Справочник/Карта функций|← Карта функций и типов]]

## Простыми словами

Сценарий собирает и группирует данные прежних калибровочных измерений по диапазонам. Он предназначен для просмотра и подготовки исходного материала перед построением калибровочной модели.

## Техническое описание

Интерактивный MATLAB-сценарий, а не функция с устойчивым API. Загружает MAT-файлы из `Results_cal`, повторно рассчитывает результаты из `Extra_data_arr`, фильтрует данные по диапазонам и строит графики; зависит от локального workspace и данных.

### Сигнатура

```matlab
Cal_data_load_2
```

### Основные связи

- [[03_Справочник/Функции_и_типы/Aster_FRA.do_FRA_result|Aster_FRA.do_FRA_result]]
- [[03_Справочник/Функции_и_типы/Aster_calibration.open_storage|Aster_calibration.open_storage]]

[Исходный файл](https://github.com/AleksandrVakulenko/Aster_FRA/blob/906cf9a0310d5939e993bda389b45acf82777c7e/+Aster_calibration/Cal_data_load_2.m)