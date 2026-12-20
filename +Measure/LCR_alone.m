% LCR_ALONE Measure a frequency list using only an external LCR meter.
%   Result_arr_LCR = LCR_alone(LCR_dev_class_name, Settings, ...
%       LCR_dev_GPIB_num, Fig_FRA, Temp_ctrl) returns an array of
%   Aster_FRA.LCR_result_type objects.
%   [Result_arr_LCR, Misc_data_arr] = LCR_alone(...) additionally returns
%   acquisition timestamps and optional temperature samples for each result.
%
%   INPUTS:
%       LCR_dev_class_name - "LCR_8230_dev", or empty to disable LCR.
%       Settings           - Structure with fields gen_amp, freq_list and
%                            time_profile used by this function. Fields
%                            dc_bias, harm_num and noise_env_flag are read
%                            but do not affect the measurement.
%       LCR_dev_GPIB_num   - GPIB address of the LCR meter.
%       Fig_FRA            - Optional result figure from gui.init_FRA_figure.
%                            Default = [].
%       Temp_ctrl          - Optional temperature controller implementing
%                            adev_traits.Temp_ctrl_traits. Default =
%                            adev_dummy.temp_ctrl.
%
%   OUTPUTS:
%       Result_arr_LCR - LCR results in the order of the filtered input
%                        frequency list. Frequencies below 10 Hz are omitted.
%       Misc_data_arr  - Array of TDFRA_fit_core.Misc_data objects matching
%                        Result_arr_LCR by index. Each element contains
%                        wall-clock timestamps from Aster_FRA.LCR_measure in
%                        time_data. If a temperature controller is available,
%                        temp_data contains one sample at relative time zero;
%                        otherwise temp_data is an empty Temperature_data array.
%
%   Both outputs are empty arrays when no eligible frequencies remain or the
%   LCR meter is unavailable.
%
%   NOTES:
%       This function does not connect to Aster and does not return diagnostic
%       Extra data. Use data_operation.save_result_file to save Result_arr_LCR.
%       Misc_data_arr can be saved separately with MATLAB save.
%
%   See also Measure.single_sweep, Aster_FRA.LCR_measure,
%   TDFRA_fit_core.Misc_data, data_operation.save_result_file.


function [Result_arr_LCR, Misc_data_arr] = LCR_alone(LCR_dev_class_name, Settings, ...
    LCR_dev_GPIB_num, Fig_FRA, Temp_ctrl)
arguments
    LCR_dev_class_name string
    Settings % FIXME: (2) type
    LCR_dev_GPIB_num
    Fig_FRA = []
    Temp_ctrl adev_traits.Temp_ctrl_traits = adev_dummy.temp_ctrl;
end

if isempty(LCR_dev_class_name) || LCR_dev_class_name == ""
    LCR_type = Aster_FRA_helper.LCR_device_name_type.empty;
elseif LCR_dev_class_name == "LCR_8230_dev"
    LCR_type = Aster_FRA_helper.LCR_device_name_type(LCR_dev_class_name, ...
        LCR_dev_GPIB_num);
else
    error('LCR_dev_class_name: wrong value.');
end

% FIXME: could not be empty
Temp_ctrl_avilable = ~isempty(Temp_ctrl) && ...
                     ~isa(Temp_ctrl, "adev_dummy.temp_ctrl");


Gen_Voltage_level = Settings.gen_amp;
DC_bias = Settings.dc_bias; % FIXME: unused
Freq_arr = Settings.freq_list;
Harm_num = Settings.harm_num; % FIXME: unused
Time_profile = Settings.time_profile;
Noisy_env = Settings.noise_env_flag; % FIXME: unused


% NOTE: hard code constant for LCR_8230
LCR_lowest_freq = 10; % FIXME: (0) get from instrument

F_range_LCR = Freq_arr >= LCR_lowest_freq; 

Freq_arr_LCR = Freq_arr(F_range_LCR);


Result_arr_LCR = Aster_FRA.LCR_result_type.empty;
Misc_data_arr = TDFRA_fit_core.Misc_data.empty;

if isempty(Freq_arr_LCR)
    return;
end


LCR_avilable = Aster_FRA_helper.check_LCR_avilable(LCR_type);
if ~LCR_avilable
    warning('LCR dev unavailable'); % FIXME: disp
    Result_arr_LCR = Aster_FRA.LCR_result_type.empty;
    return;
end


% FIXME: (2) init LCR here and do loop whitout reconnect

try
    N = numel(Freq_arr_LCR);
    for i = 1:N
        disp([newline 'LCR freq list: ' num2str(i) '/' num2str(N)]); % FIXME: disp
    
        Gen_freq = Freq_arr_LCR(i);
        [LCR_Result, Time_data] = Aster_FRA.LCR_measure(LCR_type, Gen_freq, ...
            Gen_Voltage_level, Time_profile);
        if ~isempty(LCR_Result)
            if Temp_ctrl_avilable
                Temp_data = TDFRA_fit_core.Temperature_data;
                Temp_data.time = 0;
                Temp_data.temp_a = Temp_ctrl.get_actual_temp();
                disp(['    T = ' num2str(Temp_data.temp_a) ' K' newline]); % FIXME: disp
            else
                Temp_data = TDFRA_fit_core.Temperature_data.empty;
            end
            Misc_data = TDFRA_fit_core.Misc_data;
            Misc_data.time_data = Time_data;
            Misc_data.temp_data = Temp_data;
            Misc_data_arr = [Misc_data_arr Misc_data];
            LCR_Result.freq = Gen_freq;
            Result_arr_LCR = [Result_arr_LCR LCR_Result];
            gui.plot_fra_data(Fig_FRA, Result_arr_LCR);
        end
    end

catch err
    Aster_FRA_helper.LCR_terminate(LCR_type);
    rethrow(err);
end

Aster_FRA_helper.LCR_terminate(LCR_type);


end
























