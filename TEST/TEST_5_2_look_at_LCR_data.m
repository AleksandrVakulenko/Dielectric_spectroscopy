

load("TEST_data\LCR_Capacity_100_pF_2026-12-17_16-19-24.mat");
Freq_list = [20 1265 2510 3755 5000];
clearvars Resistance

%%

Freq_ind = 2;

% Speed_str = "MAXimum";
Speed_str = "FAST";
% Speed_str = "MEDium";
% Speed_str = "SLOW";
% Speed_str = "SLOW2";

Freq = Freq_list(Freq_ind);
Freq_str = string(['fr_' num2str(Freq)]);

Cap_arr = Cap_ar.(Speed_str).(Freq_str).capacity;
Full_time = Cap_ar.(Speed_str).(Freq_str).time;
N = numel(Cap_arr);
Time_pre_measure = Full_time/N;

Time_arr = (1:N)*Time_pre_measure;

% figure
% plot(Time_arr, Cap_arr*1e12, '.-')

hold on
% plot(Cap_arr*1e12, '.-')
plot(Time_arr, Cap_arr*1e12, '.-')

%%

% Data = Cap_ar.FAST.fr_20.capacity;
Data = Cap_ar.SLOW.fr_20.capacity;
% Data = Cap_ar.FAST.fr_1265.capacity;


plot(Data*1e12, '.')

%%

histogram(Data*1e12)
















