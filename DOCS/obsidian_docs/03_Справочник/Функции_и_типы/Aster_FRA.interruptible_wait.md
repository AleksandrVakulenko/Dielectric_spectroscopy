# Aster_FRA.interruptible_wait

[[03_Справочник/Карта функций|← Карта функций и типов]]

## Простыми словами

Иногда прибору нужно дать время унять переходные колебания, но пользователь должен иметь возможность прервать ожидание. Функция ждёт, показывает прогресс и прислушивается к кнопке остановки.

## Техническое описание

Выполняет ожидание `time_s` секунд с сообщением `msg`, периодически проверяя `Resources.stop_button`. Код возврата не формируется: последующее решение об остановке принимает вызывающий код.

### Сигнатура

```matlab
function interruptible_wait(time_s, msg, Resources)
```

### Основные связи

- [[03_Справочник/Функции_и_типы/Aster_FRA.ADC_init|Aster_FRA.ADC_init]]
- [[03_Справочник/Функции_и_типы/Aster_FRA.measure|Aster_FRA.measure]]
- [[03_Справочник/Функции_и_типы/TDFRA_fit_gui.stop_check|TDFRA_fit_gui.stop_check]]

[Исходный файл](https://github.com/AleksandrVakulenko/Aster_FRA/blob/906cf9a0310d5939e993bda389b45acf82777c7e/+Aster_FRA/interruptible_wait.m)
