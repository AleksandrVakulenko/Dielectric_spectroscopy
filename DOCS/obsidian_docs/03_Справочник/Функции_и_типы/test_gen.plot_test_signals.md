# test_gen.plot_test_signals

[[03_Справочник/Карта функций|← Карта функций и типов]]

## Простыми словами

Две созданные дорожки удобнее сравнивать рядом, как два кадра одной сцены. Функция открывает окно с двумя графиками для CH1 и CH2.

## Техническое описание

Создаёт Figure фиксированного размера и два `subplot`, рисует оба сигнала на общей переданной временной сетке, включает сетку и подписывает время в секундах, сигнал в вольтах и номера каналов.

### Сигнатура

```matlab
function plot_test_signals(Synth_time, Synth_signal_1, Synth_signal_2)
```

[Исходный файл](https://github.com/AleksandrVakulenko/Time_domain_FRA/blob/3945345ebb1bb1ef0d87cac1dbd6756aa766c06d/+test_gen/plot_test_signals.m)
