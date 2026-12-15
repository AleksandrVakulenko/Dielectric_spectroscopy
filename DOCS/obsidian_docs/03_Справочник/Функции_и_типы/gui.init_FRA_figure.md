# gui.init_FRA_figure

[[03_Справочник/Карта функций|← Карта функций и типов]]

## Простыми словами

Функция создаёт окно для отображения частотной зависимости ёмкости и фазы импеданса. Это окно результатов, а не панель управления прибором Aster.

## Техническое описание

Создаёт figure с именем `Data plot` и двумя осями. Массив handles сохраняется в `Fig_FRA.UserData.ax_arr`: первый элемент относится к верхнему графику ёмкости, второй — к нижнему графику фазы.

### Сигнатура

```matlab
function Fig_FRA = init_FRA_figure()
```

Входных аргументов нет. Возвращаемый `Fig_FRA` передаётся в [`gui.plot_fra_data`](gui.plot_fra_data), [`Measure.single_sweep`](Measure.single_sweep) или [`Measure.LCR_alone`](Measure.LCR_alone). Значение `[]` в этих функциях позволяет работать без окна результатов.

Обе оси получают подпись частоты `f, Hz`, основную и дополнительную сетки. Логарифмический масштаб частоты и содержимое графиков устанавливаются уже при построении данных.

Функция не создаёт кнопку остановки, индикаторы диапазона или температуры. Эти элементы относятся к отдельному интерфейсу [`TDFRA_fit_gui.init_Aster_FRA_gui`](TDFRA_fit_gui.init_Aster_FRA_gui), который [`Measure.single_sweep`](Measure.single_sweep) создаёт независимо от `Fig_FRA`.

### Пример

```matlab
Fig_FRA = gui.init_FRA_figure();
gui.plot_fra_data(Fig_FRA, Result);
```

[Исходный файл](https://github.com/AleksandrVakulenko/Dielectric_spectroscopy/blob/32835301874fee47306fff3777894e6870088382/+gui/init_FRA_figure.m)
