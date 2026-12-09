# TDFRA_fit_core.get_fit_props

[[03_Справочник/Карта функций|← Карта функций и типов]]

## Простыми словами

Короткая запись не позволяет надёжно увидеть медленные изменения, а длинная даёт для этого больше оснований. Функция постепенно разрешает модели большей гибкости по мере накопления периодов.

## Техническое описание

По `Period_counter` возвращает структуры `Properties_1` и `Properties_2` с полями `Amp_type`, `BG_type`, `Phi_type`. Для CH1 и CH2 выбираются сочетания `const`, `linear`, `poly2`; фаза остаётся `const`, а гибкость фона и амплитуды возрастает ступенчато.

### Сигнатура

```matlab
function [Properties_1, Properties_2] = get_fit_props(Period_counter)
```

[Исходный файл](https://github.com/AleksandrVakulenko/Time_domain_FRA/blob/3945345ebb1bb1ef0d87cac1dbd6756aa766c06d/+TDFRA_fit_core/get_fit_props.m)
