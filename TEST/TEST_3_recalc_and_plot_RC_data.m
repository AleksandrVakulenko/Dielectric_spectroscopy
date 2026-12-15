
% LOAD

Folder = 'TEST_data';

% NOTE: uncomment any filename
% Filename = 'test_data_CAP_100n.mat';
Filename = 'test_data_CAP_10n.mat';
% Filename = 'test_data_CAP_1n.mat';
% Filename = 'test_data_CAP_10p.mat';
% Filename = 'test_data_RES_100M.mat';
% Filename = 'test_data_RC.mat';
% Filename = 'First_real_smaple.mat';

% Folder = 'Result_LCR_01';
% Filename = '2026_09_29_00_26_49.mat';

% NOTE: change limit value and look on result
Limit = 10; % [%]

Result = data_operation.open_result_file(Filename, Folder);

Circuit = "parallel";

% CALC
Freq_arr = [Result.freq];
Res_arr = [Result.res_abs];
Res_err_arr = [Result.res_abs_err];
Phi_arr = [Result.phi];
Phi_err_arr = [Result.phi_err];
Source_arr = [Result.source];

Cap_out_arr = [];
Cap_out_err_arr = [];
Res_out_arr = [];
Res_out_err_arr = [];
for i = 1:numel(Freq_arr)

    [Cap_out, Res_out, Cap_out_err, Res_out_err] = ...
        data_conversion.RC_calc(Res_arr(i), Res_err_arr(i), ...
                                Phi_arr(i), Phi_err_arr(i), Freq_arr(i), Circuit);

    Cap_out_arr = [Cap_out_arr Cap_out];
    Cap_out_err_arr = [Cap_out_err_arr Cap_out_err];
    Res_out_arr = [Res_out_arr Res_out];
    Res_out_err_arr = [Res_out_err_arr Res_out_err];

end


Cap_err_rel = abs(Cap_out_err_arr./Cap_out_arr)*100; % [%]
Res_err_rel = abs(Res_out_err_arr./Res_out_arr)*100; % [%]

Cap_out_err_arr(Cap_err_rel > Limit) = NaN;
Res_out_err_arr(Res_err_rel > Limit) = NaN;

if Circuit == "parallel"
    Cap_label = 'C_p_a_r';
    Res_label = 'R_p_a_r';
elseif Circuit == "series"
    Cap_label = 'C_s_e_r';
    Res_label = 'R_s_e_r';
else
    error(['Wrong circuit: <' char(Circuit) '>'])
end

% PLOT

Fig = gui.init_FRA_figure;
Ax_arr = Fig.UserData.ax_arr;
Ax1 = Ax_arr(1);
Ax2 = Ax_arr(2);

errorbar(Freq_arr, Cap_out_arr*1e9, Cap_out_err_arr*1e9, '-r', 'Parent', Ax1);
ylabel([Cap_label ', nF'], 'Parent', Ax1)
set(Ax1, 'xscale', 'log')

errorbar(Freq_arr, Res_out_arr, Res_out_err_arr, '-r', 'Parent', Ax2);
ylabel([Res_label ', Ohm'], 'Parent', Ax2);
set(Ax2, 'xscale', 'log')



