

% SINGLE_SWEEP Run a combined frequency measurement with LCR and Aster.
%   [Result, Extra_data, Misc_data] = single_sweep(LCR_dev_class_name, ...
%   Aster_addr, Settings, LCR_dev_GPIB_num, Fig_FRA, ...
%   Always_save_extra_data, Temp_ctrl) measures the requested frequencies
%   with an external LCR meter and Aster.
%
%   INPUTS:
%       LCR_dev_class_name - "LCR_8230_dev", or empty to disable LCR.
%       Aster_addr         - Address of the Aster device.
%       Settings           - Structure with fields gen_amp, dc_bias,
%                            freq_list, harm_num, time_profile and
%                            noise_env_flag.
%       LCR_dev_GPIB_num   - GPIB address of the LCR meter.
%       Fig_FRA            - Optional result figure from gui.init_FRA_figure.
%                            Default = [].
%       Always_save_extra_data - Save full diagnostic data for every valid
%                            Aster point. Default = false.
%       Temp_ctrl          - Temperature controller implementing
%                            adev_traits.Temp_ctrl_traits. Default =
%                            adev_dummy.temp_ctrl.
%
%   OUTPUTS:
%       Result             - Array of Aster_FRA.LCR_result_type objects.
%                            LCR points precede Aster points; global frequency
%                            sorting is not guaranteed.
%       Extra_data         - Array of Aster_FRA.LCR_extra_data_type objects
%                            corresponding to Result by index. LCR points and
%                            Aster points without retained diagnostics receive
%                            default containers.
%       Misc_data          - Array of TDFRA_fit_core.Misc_data objects
%                            corresponding to Result by index. Each element
%                            contains acquisition timestamps in time_data and
%                            temperature samples in temp_data. LCR elements use
%                            timestamps from Aster_FRA.LCR_measure; when a
%                            temperature controller is available, one sample is
%                            stored at relative time zero.
%
%   NOTES:
%       Frequencies <= 200 Hz are assigned to Aster and frequencies >= 100 Hz
%       to LCR, so the 100--200 Hz interval overlaps. If LCR is unavailable,
%       frequencies above 200 Hz are intentionally omitted.
%       Invalid Aster points are omitted from all three output arrays.
%       Full Aster diagnostics are retained when quality < 50, when their
%       size is below 200 KiB, or when Always_save_extra_data is true.
%       If the Aster frequency list is empty, the function returns after the
%       LCR part. Extra_data then contains default containers for all returned
%       LCR points, or an empty array when there are no such points.
%
%   See also Measure.LCR_alone, Aster_FRA.single_freq_measurment,
%   Aster_FRA.LCR_res_to_Zmodel, TDFRA_fit_core.Misc_data,
%   data_operation.save_result_file.
%
% TODO:
% 1) add master figure
% 2) give this figure slots to Aster_FRA_gui
% 3) init Aster frames on start and does not create them on second start
% 4) add a slots to every device used in experiment
% 5) replace disp by klog

function [Result, Extra_data, Misc_data] = single_sweep(LCR_dev_class_name, ...
    Aster_addr, Settings, LCR_dev_GPIB_num, Fig_FRA, ...
    Always_save_extra_data, Temp_ctrl)
arguments
    LCR_dev_class_name
    Aster_addr
    Settings % FIXME: (2) type
    LCR_dev_GPIB_num
    Fig_FRA = []
    Always_save_extra_data = false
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
DC_bias = Settings.dc_bias;
Freq_arr = Settings.freq_list;
Harm_num = Settings.harm_num;
Time_profile = Settings.time_profile;
Noisy_env = Settings.noise_env_flag;

% --------------------------------------------------------------




% FIXME: make it static and abstract:
% Limits = LCR_dev.get_max_amp_and_freq();
Aster_highest_freq = 200; % FIXME: get from instrument
LCR_lowest_freq = 100; % FIXME: get from instrument

F_range_Aster = Freq_arr <= Aster_highest_freq; 
F_range_LCR = Freq_arr >= LCR_lowest_freq; 

Freq_arr_Aster = Freq_arr(F_range_Aster);
Freq_arr_LCR = Freq_arr(F_range_LCR);

if ~isempty(Freq_arr_LCR)
    LCR_avilable = Aster_FRA_helper.check_LCR_avilable(LCR_type);
    if ~LCR_avilable
        warning('LCR dev unavailable'); % FIXME: disp
    end
else
    % USED is flag what we dont need an LCR measurments
    LCR_avilable = false; 
end


% NOTE: run LCR first if possible
Result_arr_LCR = Aster_FRA.LCR_result_type.empty;
Misc_data_arr = TDFRA_fit_core.Misc_data.empty();
if LCR_avilable
    Aster_FRA.switch_to_LCR(Aster_addr); % FIXME: uses Aster connection
   
    try
        N = numel(Freq_arr_LCR);
        for i = 1:N
            disp([newline 'LCR freq list: ' num2str(i) '/' num2str(N)]);
    
            Gen_freq = Freq_arr_LCR(i);
            [LCR_Result, Time_data] = Aster_FRA.LCR_measure(LCR_type, Gen_freq, ...
                Gen_Voltage_level, Time_profile);
            if ~isempty(LCR_Result)
                % FIXME: do we need && Aster_FRA.FRA_results_check_valid(Fit_Result) here?
                if Temp_ctrl_avilable
                    Temp_data = TDFRA_fit_core.Temperature_data;
                    Temp_data.time = 0;
                    Temp_data.temp_a = Temp_ctrl.get_actual_temp();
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






if isempty(Freq_arr_Aster)
    Result = Result_arr_LCR;
    Misc_data = Misc_data_arr;

    NN = numel(Result);
    if NN > 0
        Extra_data(1:NN) = Aster_FRA.LCR_extra_data_type;
    else
        Extra_data = Aster_FRA.LCR_extra_data_type.empty;
    end

    % FIXME: add Misc_data_arr

    return; % NOTE: early return
end


% NOTE: run GUI
Fig = TDFRA_fit_gui.init_Aster_FRA_gui();
Ax_arr = [Fig.UserData.axes_top Fig.UserData.axes_bot];
Stop_button = Fig.UserData.stop_button;
Resources.stop_button = Stop_button;
Resources.underrange_ind = Fig.UserData.underrange_ind;
Resources.range_ind = Fig.UserData.range_ind;
Resources.temp_indicator = Fig.UserData.temp_indicator;
if Temp_ctrl_avilable
    Resources.temp_controller = Temp_ctrl;
else
    Resources.temp_controller = [];
end
% FIXME: (2) place Ax_arr to Resourses


try
    % NOTE: init Aster and Gen(also Aster)
    [Aster, Gen] = Aster_FRA.connect_to_devices(Aster_addr);
    Dev_handles.aster = Aster;
    Dev_handles.gen = Gen;
catch err
    if ~isempty(Fig) && isvalid(Fig)
        close(Fig);
    end
    rethrow(err);
end


try
    Aster.set_connection_mode("I2V");
    Aster.ADC_1_direction("internal"); % "internal", "external"
    Aster.ADC_2_direction("internal"); % "internal", "external"
    Aster.initiate(); % FIXME: (2) updates current direction to internal I2V
    
    % NOTE: do not do pre measurments if LCR results avilable in freq range
    %   in range from 20 Hz to 200 Hz
    flag = Aster_FRA_helper.is_LCR_results_valid_as_pre(Result_arr_LCR);
    if ~flag
        disp(['RUN PRE MEASURMENTS' newline]) % FIXME: disp
        Results_arr_PRE = Aster_FRA.pre_measurment(Resources, Aster_addr, ...
            Gen_Voltage_level, Ax_arr, Dev_handles);
        disp(['PRE MEASURMENTS FINISH' newline]) % FIXME: disp
    else
        Results_arr_PRE = Aster_FRA.LCR_result_type.empty;
    end
    
    % Time_prediction_m = Aster_FRA_helper.time_prediction(Freq_arr, Time_profile);
    % disp(['Time prediction: ' num2str(Time_prediction_m, '%0.1f') ' min']); % FIXME: disp
    
    % Timer_Aster_Part = tic;
    Result_arr_Aster = Result_arr_LCR;
    NN = numel(Result_arr_Aster);
    if NN > 0
        Extra_data_arr(1:NN) = Aster_FRA.LCR_extra_data_type;
    else
        Extra_data_arr = Aster_FRA.LCR_extra_data_type.empty;
    end
    N = numel(Freq_arr_Aster);
    for i = 1:N
        disp([newline 'Aster freq list: ' num2str(i) '/' num2str(N)]); % FIXME: disp
    
        Gen_freq = Freq_arr_Aster(i);
    %     Gen_Voltage_level = Voltage_amp_arr(i);
    
        Zmodel = Aster_FRA.LCR_res_to_Zmodel(Result_arr_Aster, Results_arr_PRE);
        Z_est = struct('type', 'res', 'value', Zmodel(Gen_freq));
    
        Fixed_range = [];
        [Fit_Result, Extra_data, Misc_data] = Aster_FRA.single_freq_measurment(Resources, ...
            Aster_addr, Gen_freq, Gen_Voltage_level, DC_bias, Harm_num, ...
            Z_est, Time_profile, Ax_arr, Fixed_range, false, Noisy_env, Dev_handles);
        if ~isempty(Fit_Result) && Aster_FRA.FRA_results_check_valid(Fit_Result)
            Fit_Result.freq = Gen_freq;
            Result_arr_Aster = [Result_arr_Aster Fit_Result];
            Misc_data_arr = [Misc_data_arr Misc_data];
            if add_extra(Fit_Result, Extra_data) || Always_save_extra_data
                Extra_data_arr = [Extra_data_arr Extra_data];
            else
                Extra_data = Aster_FRA.LCR_extra_data_type; % NOTE: default is NaN
                Extra_data_arr = [Extra_data_arr Extra_data];
            end
            gui.plot_fra_data(Fig_FRA, Result_arr_Aster);
        end
    
        % FIXME: it is bad in shuffled freq array
    end
catch ERR
    Aster_FRA.disconnect_devices(Aster, Gen);
    if ~isempty(Fig) && isvalid(Fig)
        close(Fig);
    end
    rethrow(ERR);
end


Aster_FRA.disconnect_devices(Aster, Gen);

if ~isempty(Fig) && isvalid(Fig)
    close(Fig);
end

Result = Result_arr_Aster;
Extra_data = Extra_data_arr;
Misc_data = Misc_data_arr;

% FIXME: debug section
% Full_time = toc(Timer_Aster_Part);
% Time_to_compare = 2./Freq_arr_Aster;
% Time_to_compare(Time_to_compare < 1) = 1;
% Time_to_compare = sum(Time_to_compare);
% disp(['Full time: ' num2str(Full_time/60, '%0.1f') ' min | NC_time ~ ' ...
%     num2str(Time_to_compare/60, '%0.1f') ' min | ratio = ' ...
%     num2str(Full_time/Time_to_compare, '%0.1f') ])
% disp(['Time prediction: ' num2str(Time_prediction_m, '%0.1f') ' min']);


% disp('Finish')

% --------------------------------------------------------------

end


% NOTE: add more conditions
function flag = add_extra(Result, Extra)
arguments
    Result Aster_FRA.LCR_result_type
    Extra Aster_FRA.LCR_extra_data_type;
end

cond1 = Result.quality < 50;

Info = whos("Extra");
Size_kb = Info.bytes/1024;

cond2 = Size_kb < 200; % [kb] FIXME: (2) magic constant

flag = cond1 || cond2; 


end
