# TDFRA_fit_settings.write_json_file

[[03_Справочник/Карта функций|← Карта функций и типов]]

## Простыми словами

Готовый текст настроек нужно аккуратно положить на постоянное место. Функция записывает его в файл без дополнительного форматирования.

## Техническое описание

Открывает `Filename` в режиме записи, выводит `JSON_text` через `fprintf` и закрывает файл. Формирование JSON выполняет вызывающий код, например с помощью `jsonencode`.

### Сигнатура

```matlab
function write_json_file(Filename, JSON_text)
```

[Исходный файл](https://github.com/AleksandrVakulenko/Time_domain_FRA/blob/3945345ebb1bb1ef0d87cac1dbd6756aa766c06d/+TDFRA_fit_settings/write_json_file.m)
