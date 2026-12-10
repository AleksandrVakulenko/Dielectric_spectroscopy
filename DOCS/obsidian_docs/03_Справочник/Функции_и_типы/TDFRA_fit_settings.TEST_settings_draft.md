# TDFRA_fit_settings.TEST_settings_draft

[[03_Справочник/Карта функций|← Карта функций и типов]]

## Простыми словами

Сценарий демонстрирует ранний вариант структуры настроек и операции чтения и записи JSON. Он сохранён как черновик и не определяет действующую конфигурацию измерительного цикла.

## Техническое описание

MATLAB-сценарий, помеченный как неиспользуемый. Заполняет `Settings_struct`, записывает и повторно читает `Settings.json`, затем демонстрирует [`get_value`](TDFRA_fit_settings.get_value). Имена полей, включая `max_haromic_to_find`, сохранены как в исходнике.

### Сигнатура

```matlab
TEST_settings_draft
```

### Основные связи

- [[03_Справочник/Функции_и_типы/TDFRA_fit_settings.get_value|TDFRA_fit_settings.get_value]]
- [[03_Справочник/Функции_и_типы/TDFRA_fit_settings.read_json_file|TDFRA_fit_settings.read_json_file]]
- [[03_Справочник/Функции_и_типы/TDFRA_fit_settings.write_json_file|TDFRA_fit_settings.write_json_file]]

[Исходный файл](https://github.com/AleksandrVakulenko/Time_domain_FRA/blob/3945345ebb1bb1ef0d87cac1dbd6756aa766c06d/+TDFRA_fit_settings/TEST_settings_draft.m)
