# Ревью Time_domain_FRA (2026-11-21)

Репозиторий: «DEBUG VERSION 1.1.0», ~96 .m файлов, 175 FIXME. Пакеты: +TDFRA_fit_core, +TDFRA_fit_gui, +TDFRA_fit_other, +TDFRA_fit_settings, +TDFRA_fit_viewer, +test_gen; скрипты Main_*, TEST/ (28), _inbox/. Внешние функции: apply_nuttall/fft_band_rejection/fft_calc/fft_plot → FRA_tools, err_str → Common, klog → klog.

Статусы: ✅ исправлено и проверено по diff (d9fb81c→71f2a65) · 🔶 решение владельца / частично · 📋 в план (см. файл плана)

1. ✅ num2str-округление частот в строках фиттинга — исправлено полностью ('%.6e'/'%.8e' в any_sin_fit, any_harm_fit, func_constructor, simple_sin_fit_f; остаток any_sin_fit.m:188 num2str(Hn*Freq) закрыт в 6715467).
2. 🔶 result2estimation: p3 для всех оценок — решение владельца (p3 всегда существует, для оценки хватает); улучшенный расчёт — в план минимальным приоритетом.
3. ✅ estimate_harms_from_res: Harm_amp_arr теперь фильтруется по range (9bb6464).
4. 🔶 simple_sin_fit_f: границы C расширены до ±10, помечены magic constant (7533d58) → в общий пункт плана; combining_estimations: усреднение фазы теперь через Phase_array_align ✅ (71f2a65), остаток (возврат Estimation_type, объединение amp/bg) → в план. Phase_array_align вынесена в +TDFRA_fit_core/Phase_array_align.m (71f2a65); аналог — phase_shift_correction (FRA_tools/+FRA_utils).
5. 📋 Устройство-зависимость ядра: инверсия CH2 и MAX_VOLTAGE — в план; check_underrange — отдельное обсуждение с владельцем (в план); init_Aster_FRA_gui — перенести в другой проект (в план).
6. ✅ init_gather_axes: class(F_ch(i)) (2dfae03).
7. ✅ DFT_single_freq: добавлена документация фазовой конвенции (5110573); магическая 0.98 → в план (magic constants).
8. 🔶 index.m — владелец удалит вскоре (в план как напоминание; заодно aDevice не объявлен в .fern_module).
9. 🔶 estimate_phi_part_sin: частично изменена (80adb42: инициализация Phase=[]/Status="error", ветка >2.0); функция плохая — переработка в план.
10. ✅ Main_look_at_res: Result → Result_in (9bbab56).
11. 📋 Обработка ошибок неединообразна — отдельный пункт плана (детали даны владельцу в чате 2026-11-21).
12. 📋 Производительность — отдельный пункт плана (poly3calc/fit, confint ×27, O(N²) перерисовка, pause(0.001), спам stop_check).
13. 📋 Settings-подсистема — отдельный пункт плана (нет Settings.json в репо, get_value падает, TEST_settings_draft unused).
14. 📋 Дебаг-спам без фигуры — решится при следующей стадии тестирования симулятором (отложено, в план).
15. 📋 Мёртвый/мусорный код — отдельный пункт плана (ploy_str, find_outliers_range v1, Overrange_ADC блоки, if true&&, Overrange_request_not_possible, _inbox).
16. 🔶 Копипаста — отложено: «пока работает, трогать не надо» (в план как отложенное).
17. 📋 Тесты устарели — разобраться потом (в план); автотесты не создавать.
18. 📋 Документация — отдельный пункт плана (README, API, exit codes, тулбоксы).
19. 📋 Латентные баги — «в список проблем» (в план); get_one_period default "first" — ✅ исправлено (9bbab56).
20. 📋 Стилистика — постепенно, за множество последующих изменений (в план).
