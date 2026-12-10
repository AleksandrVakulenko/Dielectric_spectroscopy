# Aster_FRA.Gen_initiate

[[03_Справочник/Карта функций|← Карта функций и типов]]

## Простыми словами

Настройка источника зависит от используемого генератора. Функция выбирает драйвер по типу устройства и передаёт ему амплитуду, частоту и постоянное смещение в едином для вызывающего кода виде.

## Техническое описание

Диспетчеризирует запуск по классу `Gen`: внутренний Aster или поддерживаемый внешний генератор. Передаёт амплитуду, частоту и DC-смещение; после успешного вызова выход генератора остаётся включённым.

### Сигнатура

```matlab
function Gen_initiate(Gen, Gen_Voltage_level, Gen_freq, DC_bias)
```

### Основные связи

- [[03_Справочник/Функции_и_типы/Aster_FRA.connect_to_devices|Aster_FRA.connect_to_devices]]
- [[03_Справочник/Функции_и_типы/Aster_FRA.gen_init|Aster_FRA.gen_init]]
- [[03_Справочник/Функции_и_типы/Aster_FRA.gen_terminate|Aster_FRA.gen_terminate]]
- [[03_Справочник/Функции_и_типы/Aster_FRA.measure|Aster_FRA.measure]]

[Исходный файл](https://github.com/AleksandrVakulenko/Aster_FRA/blob/906cf9a0310d5939e993bda389b45acf82777c7e/+Aster_FRA/Gen_initiate.m)