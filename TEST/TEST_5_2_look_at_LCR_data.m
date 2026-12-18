

load("TEST_data\LCR_Capacity_100_pF_2026-12-17_16-19-24.mat");


%%

% Data = Cap_ar.FAST.fr_20.capacity;
Data = Cap_ar.SLOW.fr_20.capacity;
% Data = Cap_ar.FAST.fr_1265.capacity;


plot(Data*1e12, '.')

%%

histogram(Data*1e12)
















