# Aster_FRA.switch_to_LCR

[[03_Справочник/Карта функций|← Карта функций и типов]]

## Простыми словами

Функция переключает схему Aster в режим работы с внешним LCR-измерителем. После этого измерение объекта выполняется внешним прибором через подготовленный аппаратный тракт.

## Техническое описание

Подключается к Aster, переключает объект измерения на внешний LCR-измеритель через режим `LCR` и освобождает соединение. При ошибке удаляет объект прибора и повторно выбрасывает исключение.

### Сигнатура

```matlab
function switch_to_LCR(Aster_addr)
```

### Основные связи

- [[03_Справочник/Функции_и_типы/Aster_FRA.LCR_measure|Aster_FRA.LCR_measure]]
- [[03_Справочник/Функции_и_типы/Aster_FRA.measure|Aster_FRA.measure]]
- [[03_Справочник/Функции_и_типы/Aster_FRA_helper.check_LCR_avilable|Aster_FRA_helper.check_LCR_avilable]]

[Исходный файл](https://github.com/AleksandrVakulenko/Aster_FRA/blob/906cf9a0310d5939e993bda389b45acf82777c7e/+Aster_FRA/switch_to_LCR.m)