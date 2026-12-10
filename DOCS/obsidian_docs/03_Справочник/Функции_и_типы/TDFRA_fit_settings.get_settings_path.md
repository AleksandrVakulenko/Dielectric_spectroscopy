# TDFRA_fit_settings.get_settings_path

[[03_Справочник/Карта функций|← Карта функций и типов]]

## Простыми словами

Функция определяет каталог установленного пакета настроек по расположению собственного M-файла. Это позволяет находить `Settings.json` независимо от текущего рабочего каталога MATLAB.

## Техническое описание

Через `which("TDFRA_fit_settings.get_settings_path")` получает полный путь к M-файлу и отсекает имя `get_settings_path.m`. Результат используется для поиска соседнего `Settings.json`.

### Сигнатура

```matlab
function Path = get_settings_path()
```

[Исходный файл](https://github.com/AleksandrVakulenko/Time_domain_FRA/blob/3945345ebb1bb1ef0d87cac1dbd6756aa766c06d/+TDFRA_fit_settings/get_settings_path.m)
