# TDFRA_fit_gui.stop_callback

[[03_Справочник/Карта функций|← Карта функций и типов]]

## Простыми словами

Обработчик кнопки остановки изменяет её цвет и устанавливает флаг в `UserData`. Сам цикл продолжает текущую итерацию и завершается при следующей проверке флага, без принудительного прерывания вычислений.

## Техническое описание

Callback кнопки: меняет её фон на красный и устанавливает `a.UserData.stop = true`. Непосредственное завершение выполняет код, который вызывает [`stop_check`](TDFRA_fit_gui.stop_check).

### Сигнатура

```matlab
function stop_callback(a, ~)
```

[Исходный файл](https://github.com/AleksandrVakulenko/Time_domain_FRA/blob/3945345ebb1bb1ef0d87cac1dbd6756aa766c06d/+TDFRA_fit_gui/stop_callback.m)
