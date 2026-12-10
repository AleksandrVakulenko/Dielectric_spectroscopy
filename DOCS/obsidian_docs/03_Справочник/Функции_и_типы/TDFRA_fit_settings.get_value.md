# TDFRA_fit_settings.get_value

[[03_Справочник/Карта функций|← Карта функций и типов]]

## Простыми словами

Функция возвращает значение поля из общего JSON-файла настроек. Доступ по имени избавляет вызывающий код от повторного определения пути и разбора файла.

## Техническое описание

Читает `Settings.json` на уровень выше каталога `+TDFRA_fit_settings` и возвращает `Data.(Filed_name)`. Проверка отсутствующего поля в текущей версии не завершена, поэтому ошибка возможна при обращении к несуществующему имени; историческое имя аргумента `Filed_name` сохранено.

### Сигнатура

```matlab
function Value = get_value(Filed_name)
```

### Основные связи

- [[03_Справочник/Функции_и_типы/TDFRA_fit_settings.get_settings_path|TDFRA_fit_settings.get_settings_path]]
- [[03_Справочник/Функции_и_типы/TDFRA_fit_settings.read_json_file|TDFRA_fit_settings.read_json_file]]

[Исходный файл](https://github.com/AleksandrVakulenko/Time_domain_FRA/blob/3945345ebb1bb1ef0d87cac1dbd6756aa766c06d/+TDFRA_fit_settings/get_value.m)
