# План доработок Time_domain_FRA

Сформирован 2026-11-21 по итогам ревью и решений владельца. Нумерация (п.N) — из файла ревью. Актуализирован 2026-12-18 по `master@3945345ebb1bb1ef0d87cac1dbd6756aa766c06d`.

После исходного ревью в `ddea9d3`–`3945345` добавлены температурный контроллер в `Resources`, периодическое чтение температуры, индикатор с обновлением состояния и четвёртый выход `Side_data` у `data_gathering_loop` с `start_time`, `end_time` и `temp_data`. Эти изменения учитывать при работе с публичным интерфейсом; они не закрывают перечисленные ниже задачи. `index.m` на текущем `master` сохраняется.

## Ближайшие исправления
- [ ] (п.8) Удалить index.m (решение владельца: «будет удалён вскоре»); заодно закрыть вопрос загрузки aDevice — модуль не объявлен в .fern_module (там FRA_tools, Common, klog).
- [ ] (п.11) Единая политика ошибок. Сейчас: 36 error() без identifier и контекста ('unreachable', 'err EF2', 'err EF4', 'ER_1134', 'DFT ERROR', 'Fit CH1/CH2 fail', 'return empty', 'impossible code execution', 'No harm est is avilable', 'wrong plot style value', 'wrong number of points'); пустой catch в fit_channel.m (глотает ошибки estimate_harmonics); warning('fit error')+rethrow в data_gathering_loop (catch бесполезен); stop_check спамит klog.warning каждую итерацию без GUI; Underrange_ind_set_f_wrapper использует try/catch как проверку на []; exit codes рассинхронизированы (README 30/40/101/102/201/202, в коде комментарий «EF 3»; 201/202 дублируются для Overload и Overload_FAST). Правила согласовать с владельцем (ориентир: error с identifier + информативное сообщение, как в Connector).

## Среднесрочные задачи
- [ ] (п.12) Производительность: poly3calc — убрать fit() для 2–3 точек (прямой расчёт/интерполяция); get_value/get_error — один confint() на фит вместо ~27; data_gathering_loop — обновление линий вместо cla+полной перерисовки всех точек каждую итерацию (O(N²)); pause(0.001) busy-loop в цикле сбора.
- [ ] (п.13) Settings-подсистема: Settings.json отсутствует в репо (в .gitignore) → get_value падает на свежем клоне; пустой FIXME при отсутствии поля (заменить файл дефолтным?); TEST_settings_draft «Unused now» — довести до рабочей схемы или удалить, константы пока в коде.
- [ ] (п.15) Мёртвый/мусорный код: ploy_str (any_sin_fit), find_outliers_range v1, закомментированные блоки Overrange_ADC в data_gathering_loop, if true && ..., Overrange_request_not_possible (недоделанная ветка), NOTE «unused» у используемого Time_profile, num2str(1) в func_constructor (мёртвое деление на 1); разобрать _inbox/ (fit_refit_one_ch со ссылкой на несуществующий пакет TDFRA_TDFRA_fit_core; find_harmonics — AI-код без ревью; TEST_50_Hz_rej, TEST_refit_debug); решить, где живёт Phase_array_align (FIXME в файле: «maybe place this to some other Fern module?» — кандидат FRA_tools рядом с phase_shift_correction).
- [ ] (п.18) Документация: полноценный README (API: data_gathering_loop/fit_two_channels/классы *_type, exit codes, пример запуска на FRA_dummy_dev); требования: MATLAB R2021+, Curve Fitting TB, Signal Processing TB (medfilt1), Statistics TB (normrnd, prctile), Audio TB (pinknoise), desktop+Java (uicontrol, Adler32); синхронизировать комментарии exit codes с кодом.
- [ ] (п.4, остаток) combining_estimations: усреднение фазы с выравниванием сделано (2026-11-21, 71f2a65). Осталось: возврат Estimation_type вместо сырого struct, осмысленное объединение amp/bg (сейчас простой mean, функция помечена UNDONE).
- [ ] (п.9) estimate_phi_part_sin — переработать: NaN при пустых Phase из short_sig_phase_calc (Status="OK" с Phase=NaN), mean(median(...)) избыточен, каскад порогов 0.4/0.7/1.4/2.0.
- [ ] (п.5) Устройство-зависимость ядра: вынести инверсию CH2 (V2_part = -V2_part, data_gathering_loop) в Settings; MAX_VOLTAGE=10 в score_calc_ch.get_amp_to_range_ratio — получать из данных/настроек; перенести init_Aster_FRA_gui из этого проекта в другой (Aster_FRA).
- [ ] (п.5) check_underrange — отдельное обсуждение с владельцем (по его оценке настроена достаточно точно; нужен разговор о критериях и пороге 0.01 В).
- [ ] (п.19) Список проблем: gen_synth_sig допускает Profile="nobg", а sin_prog_gen — нет (падение); gen_string/set_rand — побочный эффект переинициализации глобального rng; Estimation_type.fitres cfit пустой у DFT-оценок (feval падает в Main_look_at_est); поле max_ch1_limit в настройках канала 2 (копипаст-нейминг).
- [ ] (magic constants) Общий пункт: границы simple_sin_fit_f (A∈[0,10], C∈[-10,10]), 0.98 в DFT_single_freq, Harm_to_find=[2:9] в Harm_refit, HNR_min_dB=10 (estimate_harmonics), Sense_level_dB=2 (estimate_harms_from_res), score_calc_ch (max_score=23//29, пороги Score_add), 0.01 В (check_underrange), Overrange_FAST_tolerance=0.05, Prefit_max_points каскад, Absolute_max_FOP=30, Filter_tau=0.2, Phi_dev=120, Error_mult=3. Часть собрана в TEST_settings_draft — синхронизировать с пунктом п.13.

## Отложено (не срочно)
- [ ] (п.2) result2estimation — более адекватный расчёт оценок с учётом типа полинома (p1/p2/p3 по узлам) вместо всегда-p3. Минимальный приоритет (владелец: p3 всегда существует, для оценки хватает).
- [ ] (п.14) Дебаг-спам при вызове data_gathering_loop без фигуры (BUG REPORT в TEST_0_simRun) — решить при следующей стадии тестирования симулятором.
- [ ] (п.16) Копипаста (any_sin_fit/any_harm_fit с дублями get_value/get_error; блоки Amp/BG/Phi; 6 ветвей get_fit_props) — пока работает, не трогать (решение владельца); вернуться позже.
- [ ] (п.17) Тесты — разобраться: TEST_1_synth_auto_fit (старая сигнатура data_gathering_loop, помечен «delete file»), TEST_Aster_LF_gen_mode (локальные .mat 'Results_cal\...', Windows-пути), остальные ручные скрипты с зависимостью от workspace.
- [ ] (п.20) Стилистика — постепенно, за множество последующих изменений: эмодзи-баннеры, опечатки (ploy_str, FIXMRE, Ealy finish, max_haromic_to_find), нейминг fit_one_channels.

## Выполнено
- [x] (2026-11-21, проверено по diff) п.1: num2str с форматом '%.6e'/'%.8e' в any_sin_fit (Freq, Freq_dev_const — 722cef3), any_harm_fit, func_constructor, simple_sin_fit_f; остаток с гармониками any_sin_fit.m:188 закрыт (6715467). Полностью выполнено.
- [x] п.3: estimate_harms_from_res — Harm_amp_arr фильтруется по range (9bb6464).
- [x] п.4 (частично): границы simple_sin_fit_f — C расширен с ±5 до ±10 (7533d58); усреднение фазы в combining_estimations через Phase_array_align (71f2a65). Остаток (struct/UNDONE) — в плане выше.
- [x] п.6: init_gather_axes — class(F_ch(i)) (2dfae03).
- [x] п.7: DFT_single_freq — комментарий о фазовой конвенции для sin-сигнала (5110573).
- [x] п.9 (частично): estimate_phi_part_sin — инициализация Phase=[]/Status="error", ветка Fraction>2.0 (80adb42); переработка — в плане выше.
- [x] п.10: Main_look_at_res — Result → Result_in (9bbab56).
- [x] п.19 (частично): get_one_period — default "first" в кавычках (9bbab56).
- [x] Phase_array_align выделен из локальной функции any_sin_fit в публичную +TDFRA_fit_core/Phase_array_align.m (71f2a65); вопрос о модуле-размещении — в п.15.

## Сознательно не делаем (решения владельца, 2026-11-21)
- п.2: p3 во всех трёх оценках допустимо (для const p1/p2 не существуют); улучшение — отложенный пункт минимального приоритета.
- п.4 (границы): диапазоны фита в simple_sin_fit_f пока остаются magic constant.
- п.16: копипасту не трогать, пока работает.
- п.17: автотесты не создавать — тесты ручные (симулятор FRA_dummy_dev и приборы).
