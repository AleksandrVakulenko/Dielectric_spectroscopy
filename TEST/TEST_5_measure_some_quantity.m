% This script tests measuring of some quantity (chosen by user) on LCR8230 on low 
% level of command send
%%
LCR = LCR_8230_dev(7);
%%
Aster_FRA.switch_to_LCR(5)
%% Preliminary setup
LCR.SEND(":DISPlay:PAGE MEASure")
LCR.SEND(":FETCh:MODE QUERy")
LCR.SEND(":MEASure:TRIGger:MODE SINGle")
LCR.SEND(":MEASure:PARAmeter CP,OFF,OFF,OFF")
LCR.SEND(":MEASure:VOLTage:AC 1")
LCR.SEND(":MEASure:AVERage 1")
LCR.SEND(":MEASure:TRIGger:DELay 0")
%% Defining ranges
F_min = 20;
F_max = 5000;
F_num = 5;
Freq_arr = linspace(F_min, F_max, F_num);

Speed_profile = ["MAXimum", "FAST", "MEDium", "SLOW", "SLOW2"];

Number_of_measurement = 5;

Cap_ar = struct();
Speed_coefficient = 1052.5; % ms, from manual (sum of every time_profile speed)
Some_coefficient = 0.80;
Prediction_time = (Speed_coefficient * F_num * Number_of_measurement)/Some_coefficient;
disp("Prediction_time = " + Prediction_time/1000 + "s")
%% Main loop
global_start = tic;
for speed = Speed_profile
    CMD = ':MEASure:SPEEd ' + speed;
    LCR.SEND(CMD)
    disp("Speed_profile now is " + speed)

    speed_field = char(speed); 

    for freq = Freq_arr
        CMD = [':MEASure:FREQuency '  num2str(freq)];
        LCR.SEND(CMD)
        disp("Frequence now is " + num2str(freq))

        freq_field = "fr_" + strrep(string(freq), ".", "_");
        freq_field = char(freq_field); 
        
        caps = zeros(1, Number_of_measurement);

        t_start = tic;
        for measure = 1 : Number_of_measurement
            disp(measure + "/" + Number_of_measurement)
            raw_cap = LCR.QUERY(":TRIGger?");

            strs = string(raw_cap);
            nums = extractBefore(strs, ",");           
            caps(measure) = str2double(nums);
        end
        elapsed = toc(t_start);
        Cap_ar.(speed_field).(freq_field).capacity = caps;
        Cap_ar.(speed_field).(freq_field).time = elapsed;
    end
end
global_time = toc(global_start);
disp("Measuring is finished!")
disp("Global_time is " + global_time)
%% Data save
% Choose what you measure
Capacity   = '100 pF';
Resistance = '';

results_dir = fullfile(pwd, "TEST_5_measure_some_quantity");
if ~exist(results_dir, 'dir')
    mkdir(results_dir);
end

if ~isempty(Capacity)
    prefix = "Capacity";
    value  = string(Capacity);
elseif ~isempty(Resistance)
    prefix = "Resistance";
    value  = string(Resistance);
else
    error("Both Capacity and Resistance are empty — nothing to save.");
end

timestamp = string(datetime('now', 'Format', 'yyyy-MM-dd_HH-mm-ss'));
file_name = prefix + value + "_" + timestamp + ".mat";
file_path = fullfile(results_dir, file_name);

save(file_path, "Cap_ar", "Capacity", "Resistance");
disp("Saved: " + file_path);




