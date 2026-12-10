# TDFRA_fit_settings.read_json_file

[[03_Справочник/Карта функций|← Карта функций и типов]]

## Простыми словами

Функция считывает JSON-файл целиком и преобразует его в структуру MATLAB. Обработка ошибок файловой системы и синтаксиса остаётся на стороне стандартных функций.

## Техническое описание

Читает весь файл через `fileread` и передаёт текст в `jsondecode`. Не добавляет собственной обработки ошибок файла или формата.

### Сигнатура

```matlab
function Data = read_json_file(Filename)
```

[Исходный файл](https://github.com/AleksandrVakulenko/Time_domain_FRA/blob/3945345ebb1bb1ef0d87cac1dbd6756aa766c06d/+TDFRA_fit_settings/read_json_file.m)
