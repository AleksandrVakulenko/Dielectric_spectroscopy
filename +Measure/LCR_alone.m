% LCR_ALONE Measure a frequency list using only an external LCR meter.
%   Result = LCR_alone(LCR_dev_class_name, Settings, LCR_dev_GPIB_num,
%   Fig_FRA) returns an array of Aster_FRA.LCR_result_type objects.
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
%
%   OUTPUTS:
%       Result             - LCR results in the order of the filtered input
%                            frequency list. Frequencies below 10 Hz are
%                            omitted. An empty result is returned when no
%                            eligible frequencies remain or LCR is unavailable.
%
%   NOTES:
%       This function does not connect to Aster and does not return diagnostic
%       Extra data. Use data_operation.save_result_file to save the result.
%
%   See also Measure.single_sweep, Aster_FRA.LCR_measure,
%   data_operation.save_result_file.

function Result = LCR_alone(LCR_dev_class_name, Settings, ...
    LCR_dev_GPIB_num, Fig_FRA)
arguments
    LCR_dev_class_name string
    Settings % FIXME: (2) type
    LCR_dev_GPIB_num
    Fig_FRA = []
end

if isempty(LCR_dev_class_name) || LCR_dev_class_name == ""
    LCR_type = Aster_FRA_helper.LCR_device_name_type.empty;
elseif LCR_dev_class_name == "LCR_8230_dev"
    LCR_type = Aster_FRA_helper.LCR_device_name_type(LCR_dev_class_name, ...
        LCR_dev_GPIB_num);
else
    error('LCR_dev_class_name: wrong value.');
end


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


if isempty(Freq_arr_LCR)
    Result = Aster_FRA.LCR_result_type.empty;
    return;
end


LCR_avilable = Aster_FRA_helper.check_LCR_avilable(LCR_type);
if ~LCR_avilable
    warning('LCR dev unavailable'); % FIXME: disp
    Result = Aster_FRA.LCR_result_type.empty;
    return;
end


% FIXME: (2) init LCR here and do loop whitout reconnect

try
    Result = Aster_FRA.LCR_result_type.empty;
    N = numel(Freq_arr_LCR);
    for i = 1:N
        disp([newline 'LCR freq list: ' num2str(i) '/' num2str(N)]); % FIXME: disp
    
        Gen_freq = Freq_arr_LCR(i);
        LCR_Result = Aster_FRA.LCR_measure(LCR_type, Gen_freq, ...
            Gen_Voltage_level, Time_profile);
        if ~isempty(LCR_Result)
            LCR_Result.freq = Gen_freq;
            Result = [Result LCR_Result];
            gui.plot_fra_data(Fig_FRA, Result);
        end
    end

catch err
    Aster_FRA_helper.LCR_terminate(LCR_type);
    rethrow(err);
end

Aster_FRA_helper.LCR_terminate(LCR_type);


end
