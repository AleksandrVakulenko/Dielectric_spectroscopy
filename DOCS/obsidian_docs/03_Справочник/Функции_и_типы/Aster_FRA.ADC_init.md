# Aster_FRA.ADC_init

[[03_Справочник/Карта функций|← Карта функций и типов]]

## Простыми словами

Функция согласует частоту дискретизации и полосу АЦП с частотой возбуждения и числом анализируемых гармоник. Отдельно рассчитывается время установления фильтра, которое необходимо выдержать до регистрации данных.

## Техническое описание

Вычисляет частоту дискретизации и границу фильтра по основной частоте, гармоникам и временному профилю, передаёт настройки в Aster, ожидает установления фильтра и возвращает фактические `Fs_new` и `Filter_wait`.

### Сигнатура

```matlab
function [Fs_new, Filter_wait] = ADC_init(Aster, Gen_freq, Harm_num, Times_conf)
```

### Основные связи

- [[03_Справочник/Функции_и_типы/Aster_FRA.interruptible_wait|Aster_FRA.interruptible_wait]]
- [[03_Справочник/Функции_и_типы/Aster_FRA.measure|Aster_FRA.measure]]
- [[03_Справочник/Функции_и_типы/TDFRA_fit_core.get_time_config|TDFRA_fit_core.get_time_config]]

[Исходный файл](https://github.com/AleksandrVakulenko/Aster_FRA/blob/906cf9a0310d5939e993bda389b45acf82777c7e/+Aster_FRA/ADC_init.m)