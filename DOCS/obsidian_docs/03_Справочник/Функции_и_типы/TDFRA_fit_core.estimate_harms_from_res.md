# TDFRA_fit_core.estimate_harms_from_res

[[03_Справочник/Карта функций|← Карта функций и типов]]

## Простыми словами

Поиск гармоник выполняется в остатке после основного фиттинга. Функция отбирает компоненты, амплитуда которых достаточно превышает RMS шума, и подготавливает их для повторного уточнения.

## Техническое описание

Вычисляет DFT остатков на заданных гармониках, кроме первой, сравнивает амплитуду с `Noise_rms` и оставляет компоненты с отношением выше 2 дБ. Отобранные оценки получают `status = "fixed"` для последующего уточнения.

### Сигнатура

```matlab
function Harm_est = estimate_harms_from_res(T_arr, Residuals, freq, Noise_rms, Harm_num)
```

### Основные связи

- [[03_Справочник/Функции_и_типы/TDFRA_fit_core.DFT_single_freq|TDFRA_fit_core.DFT_single_freq]]

[Исходный файл](https://github.com/AleksandrVakulenko/Time_domain_FRA/blob/3945345ebb1bb1ef0d87cac1dbd6756aa766c06d/+TDFRA_fit_core/estimate_harms_from_res.m)
