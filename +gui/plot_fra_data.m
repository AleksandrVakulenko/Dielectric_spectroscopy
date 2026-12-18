% PLOT_FRA_DATA Plot capacitance and phase for a frequency-result array.
%   plot_fra_data(Fig_FRA, Result) updates the two axes created by
%   gui.init_FRA_figure.
%
%   INPUTS:
%       Fig_FRA - Figure handle with Fig_FRA.UserData.ax_arr. The function
%                 returns without plotting for an invalid figure or axes.
%       Result  - Array of Aster_FRA.LCR_result_type objects.
%
%   NOTES:
%       Capacitance and its uncertainty are calculated point by point with
%       data_conversion.RC_calc using the "parallel" equivalent circuit.
%       The upper axes show capacitance in pF and the lower axes show phase
%       in degrees. Aster points are red; LCR and other sources are blue.
%       Existing axes content is cleared on every call. Frequency limits are
%       set to 0.85*min(freq) and 1.15*max(freq).
%
%   See also gui.init_FRA_figure, data_conversion.RC_calc.

function plot_fra_data(Fig_FRA, Result)

if isempty(Fig_FRA) || ~isvalid(Fig_FRA)
    return
end

Ax_arr = Fig_FRA.UserData.ax_arr;
Ax1 = Ax_arr(1);
Ax2 = Ax_arr(2);

if isempty(Ax1) || ~isvalid(Ax1) || isempty(Ax2) || ~isvalid(Ax2)
    return
end



Line_spec_Aster = '.r';
Line_spec_LCR = '.b';
Line_spec_Other = '.b';


Freq_arr = [Result.freq];
Res_arr = [Result.res_abs];
Res_err_arr = [Result.res_abs_err];
Phi_arr = [Result.phi];
Phi_err_arr = [Result.phi_err];
Source_arr = [Result.source];

if isempty(Freq_arr)
    return
end

Aster_range = Source_arr == "Aster_FRA";
LCR_range = Source_arr == "LCR";
Other_range = ~(Aster_range | LCR_range);

% Calculate parallel RC capacitance point by point.
Circuit = "parallel";
N = numel(Freq_arr);
Cap_arr = NaN(1, N);
Cap_arr_err = NaN(1, N);
for i = 1:N
    [Cap_arr(i), ~, Cap_arr_err(i), ~] = ...
        data_conversion.RC_calc(Res_arr(i), Res_err_arr(i), ...
                                Phi_arr(i), Phi_err_arr(i), Freq_arr(i), Circuit);
end

cla(Ax1);
cla(Ax2);

% PLOT 1

Y_plot_v = Cap_arr*1e12; % Res_Aster
Y_plot_err = Cap_arr_err*1e12; % Res_err_Aster

errorbar(Freq_arr(Aster_range), Y_plot_v(Aster_range), ...
    Y_plot_err(Aster_range), Line_spec_Aster, 'Parent', Ax1);
errorbar(Freq_arr(LCR_range), Y_plot_v(LCR_range), ...
    Y_plot_err(LCR_range), Line_spec_LCR, 'Parent', Ax1);
errorbar(Freq_arr(Other_range), Y_plot_v(Other_range), ...
    Y_plot_err(Other_range), Line_spec_Other, 'Parent', Ax1);

ylabel('|Cap|, pF', 'Parent', Ax1)
% ylabel('|R|, Ohm', 'Parent', Ax1) % FIXME: COMMENT

set(Ax1, 'xscale', 'log')
% set(Ax1, 'yscale', 'log') % FIXME: COMMENT


% PLOT 2

Y_plot_v = Phi_arr; % abs(tan((Phi_Aster+90)/180*pi))
Y_plot_err = Phi_err_arr; % ---

errorbar(Freq_arr(Aster_range), Y_plot_v(Aster_range), ...
    Y_plot_err(Aster_range), Line_spec_Aster, 'Parent', Ax2);
errorbar(Freq_arr(LCR_range), Y_plot_v(LCR_range), ...
    Y_plot_err(LCR_range), Line_spec_LCR, 'Parent', Ax2);
errorbar(Freq_arr(Other_range), Y_plot_v(Other_range), ...
    Y_plot_err(Other_range), Line_spec_Other, 'Parent', Ax2);

ylabel('Phi, deg', 'Parent', Ax2);
% ylabel('tan(Phi)', 'Parent', Ax2) % FIXME: COMMENT

set(Ax2, 'xscale', 'log')
% set(Ax2, 'yscale', 'log') % FIXME: COMMENT


set_x_lim(Freq_arr, Ax1);
set_x_lim(Freq_arr, Ax2);
drawnow

end



function set_x_lim(Freq_arr, Ax)

f_min = min(Freq_arr);
f_max = max(Freq_arr);

f_lim_min = f_min*0.85;
f_lim_max = f_max*1.15;

xlim(Ax, [f_lim_min f_lim_max]);

end
