# test_gen.gen_synth_sig

[[03_Справочник/Карта функций|← Карта функций и типов]]

## Простыми словами

Функция создаёт синтетический тестовый сигнал с управляемыми дрейфом параметров, шумом, гармониками и насыщением. Вместе с отсчётами возвращаются истинные параметры, по которым можно проверить результат фиттинга.

## Техническое описание

Генерирует изменяющийся во времени синтетический сигнал с заданной частотой и ppm-поправкой, профилем `strong`, `mid`, `weak`, `const` или `nobg` и наборами `Traits`. Добавляет управляемые шум и гармоники, насыщение и необязательный фильтр `filter30`. Возвращает время, сигнал, структуру истинных свойств `Props` и отдельный шум.

### Сигнатура

```matlab
function [Synth_time, Synth_signal, Props, Noise] = gen_synth_sig(freq, Freq_dev_ppm, Duration, Profile, Traits, Seed, Fs, saturation)
```

### Основные связи

- [[03_Справочник/Функции_и_типы/test_gen.current_noise_gen|test_gen.current_noise_gen]]
- [[03_Справочник/Функции_и_типы/test_gen.gen_string|test_gen.gen_string]]
- [[03_Справочник/Функции_и_типы/test_gen.rand_log_range|test_gen.rand_log_range]]
- [[03_Справочник/Функции_и_типы/test_gen.rand_range|test_gen.rand_range]]
- [[03_Справочник/Функции_и_типы/test_gen.set_rand|test_gen.set_rand]]
- [[03_Справочник/Функции_и_типы/test_gen.signal_saturation|test_gen.signal_saturation]]
- [[03_Справочник/Функции_и_типы/test_gen.sin_prog_gen|test_gen.sin_prog_gen]]

[Исходный файл](https://github.com/AleksandrVakulenko/Time_domain_FRA/blob/3945345ebb1bb1ef0d87cac1dbd6756aa766c06d/+test_gen/gen_synth_sig.m)
