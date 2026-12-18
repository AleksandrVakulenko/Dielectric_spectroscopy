
clc


if ispc
    % NOTE: case for full test
    Aster_addr = 5;
    LCR_dev_class_name = "LCR_8230_dev";
    LCR_dev_GPIB_num = 7;
elseif isunix
    % NOTE: case for home linux test
    Aster_addr = "/dev/ttyACM0";
    LCR_dev_class_name = "";
    LCR_dev_GPIB_num = [];
end


Harm_num = [3]; % NOTE: set max harm number you want to find
Time_profile = "most_accurate"; % "ultra_fast", "common", "fine", "most_accurate"
Noisy_env = false; % NOTE: set if noise level is high

Gen_Voltage_level = 1.0; % [V]
DC_bias = 0.0; % [V] % NOTE: do not use
F_min = 0.05;
F_max = 30e6;
F_num = 20;

% F_min = 0.2;
% F_max = 0.2;
% F_num = 1;

% F_min = 0.005;
% F_max = 200;
% F_num = 80;

Freq_arr = freq_gen.td_fra(F_min, F_max, F_num);
numel(Freq_arr)

Time_prediction_m = Aster_FRA_helper.time_prediction(Freq_arr, Time_profile);
disp(['Time prediction: ' num2str(Time_prediction_m, '%0.1f') ' min']);


Settings.gen_amp = Gen_Voltage_level;
Settings.dc_bias = DC_bias; % NOTE: do not use
Settings.freq_list = Freq_arr;
Settings.harm_num = Harm_num;
Settings.time_profile = Time_profile;
Settings.noise_env_flag = Noisy_env;


Always_save_extra_data = true;

%% LCR only
Fig_FRA = gui.init_FRA_figure();
Result = Measure.LCR_alone(LCR_dev_class_name, Settings, LCR_dev_GPIB_num, Fig_FRA);

%% Run without temp controller

Save_file_name = [];

full_timer = tic;
Fig_FRA = gui.init_FRA_figure();

[Result1, Extra_data_1, Misc_data] = Measure.single_sweep(LCR_dev_class_name, ...
    Aster_addr, Settings, LCR_dev_GPIB_num, Fig_FRA, ...
    Always_save_extra_data);

data_operation.save_result_file(Result1, Extra_data_1, Save_file_name);

Full_time = toc(full_timer);
disp([newline num2str(Full_time/60, '%.1f') ' min']);
disp(['Time prediction: ' num2str(Time_prediction_m, '%.1f') ' min'])


%% Run with temp controller

% NOTE: replace with real TC
TC311_port_number = 8;
Temp_controller = Cryotel_TC311(TC311_port_number);

try

Save_file_name = [];

full_timer = tic;
Fig_FRA = gui.init_FRA_figure();

[Result1, Extra_data_1, Misc_data] = Measure.single_sweep(LCR_dev_class_name, ...
    Aster_addr, Settings, LCR_dev_GPIB_num, Fig_FRA, ...
    Always_save_extra_data, Temp_controller);

data_operation.save_result_file(Result1, Extra_data_1, Save_file_name);

Full_time = toc(full_timer);
disp([newline num2str(Full_time/60, '%.1f') ' min']);
disp(['Time prediction: ' num2str(Time_prediction_m, '%.1f') ' min'])


catch err
    delete(Temp_controller)
    rethrow(err)
    
end

delete(Temp_controller)





