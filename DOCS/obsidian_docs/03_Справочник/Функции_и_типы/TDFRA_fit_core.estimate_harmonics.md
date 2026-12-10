# TDFRA_fit_core.estimate_harmonics

[[03_Справочник/Карта функций|← Карта функций и типов]]

## Простыми словами

Функция оценивает амплитуды и фазы заданных высших гармоник и сравнивает их с шумовым полом. В дальнейшую обработку передаются только компоненты, превышающие установленный порог обнаружения.

## Техническое описание

Убирает первую гармонику из списка, применяет окно Нутталла, оценивает шумовой пол и для каждой частоты вызывает [`DFT_single_freq`](TDFRA_fit_core.DFT_single_freq). Возвращает структуры `n`, `amp`, `phi`, `status = "est_1"` только при превышении порога отношения гармоники к шуму 10 дБ.

### Сигнатура

```matlab
function Harm_est = estimate_harmonics(T_arr, V_arr, Fs, freq, Harm_num, do_not_disp)
```

### Основные связи

- [[03_Справочник/Функции_и_типы/TDFRA_fit_core.DFT_single_freq|TDFRA_fit_core.DFT_single_freq]]
- [[03_Справочник/Функции_и_типы/TDFRA_fit_core.noise_amp_calc|TDFRA_fit_core.noise_amp_calc]]

[Исходный файл](https://github.com/AleksandrVakulenko/Time_domain_FRA/blob/3945345ebb1bb1ef0d87cac1dbd6756aa766c06d/+TDFRA_fit_core/estimate_harmonics.m)
