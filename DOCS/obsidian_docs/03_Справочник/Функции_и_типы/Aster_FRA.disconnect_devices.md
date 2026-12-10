# Aster_FRA.disconnect_devices

[[03_Справочник/Карта функций|← Карта функций и типов]]

## Простыми словами

Функция завершает генерацию и измерительную активность подключённых устройств, после чего освобождает связанные объекты. Порядок операций позволяет оставить установку в безопасном неактивном состоянии.

## Техническое описание

Останавливает генератор и измерительную активность, удаляет объекты устройств и учитывает случай, когда `Aster` и `Gen` представляют один и тот же внутренний генератор.

### Сигнатура

```matlab
function disconnect_devices(Aster, Gen)
```

### Основные связи

- [[03_Справочник/Функции_и_типы/Aster_FRA.connect_to_devices|Aster_FRA.connect_to_devices]]
- [[03_Справочник/Функции_и_типы/Aster_FRA.gen_terminate|Aster_FRA.gen_terminate]]
- [[03_Справочник/Функции_и_типы/Aster_FRA.measure|Aster_FRA.measure]]

[Исходный файл](https://github.com/AleksandrVakulenko/Aster_FRA/blob/906cf9a0310d5939e993bda389b45acf82777c7e/+Aster_FRA/disconnect_devices.m)