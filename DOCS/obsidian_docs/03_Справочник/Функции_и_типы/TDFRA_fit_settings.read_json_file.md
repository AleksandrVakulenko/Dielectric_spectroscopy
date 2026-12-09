# TDFRA_fit_settings.read_json_file

[[03_Справочник/Карта функций|← Карта функций и типов]]

## Простыми словами

Это простой переводчик с языка хранения на язык MATLAB: текст настройки входит в функцию файлом, а выходит структурой данных.

## Техническое описание

Читает весь файл через `fileread` и передаёт текст в `jsondecode`. Не добавляет собственной обработки ошибок файла или формата.

### Сигнатура

```matlab
function Data = read_json_file(Filename)
```

[Исходный файл](https://github.com/AleksandrVakulenko/Time_domain_FRA/blob/3945345ebb1bb1ef0d87cac1dbd6756aa766c06d/+TDFRA_fit_settings/read_json_file.m)
