


Aster_addr = 5;
LCR_dev_class_name = "LCR_8230_dev";
LCR_dev_GPIB_num = 7;
% NOTE: replace with real TC
TC311_port_number = 8;



Gen_Voltage_level = 1.0; % [V]
DC_bias = 0.0; % [V] % NOTE: do not use
F_min = 10;
F_max = 500e3;
F_num = 50;



Freq_arr = freq_gen.td_fra(F_min, F_max, F_num);
numel(Freq_arr)


Settings.gen_amp = Gen_Voltage_level;
Settings.dc_bias = DC_bias; % NOTE: do not use
Settings.freq_list = Freq_arr;
Settings.harm_num = [];
Settings.time_profile = "ultra_fast";
Settings.noise_env_flag = false;



%% LCR only

Save_folder = 'Test_data_exclude';

exist = f_helper.find_file_in_dir('.', Save_folder, "folder");
if ~exist
    mkdir(Save_folder);
end


Temp_controller = Cryotel_TC311(TC311_port_number);

try
    Aster_FRA.switch_to_LCR(Aster_addr); % FIXME: uses Aster connection

    Fig_FRA = gui.init_FRA_figure();

    Profile_list = ["ultra_fast", "common", "fine", "most_accurate"];

    for i = 1:numel(Profile_list)

        Profile = Profile_list(i);

        disp(['Test for ' char(Profile) ': START']);

        Settings.time_profile = Profile;
        [Result, Misc_data] = Measure.LCR_alone(LCR_dev_class_name, Settings, ...
            LCR_dev_GPIB_num, Fig_FRA, Temp_controller);

        disp(['Test for ' char(Profile) ': FINISH']);

        save([Save_folder filesep 'test_' num2str(i) '.mat'], "Result", "Misc_data")

        disp(['Test for ' char(Profile) ': SAVE DATA']);
        disp(newline)

    end


    close(Fig_FRA);


catch err
    delete(Temp_controller)
    rethrow(err)

end

delete(Temp_controller)



