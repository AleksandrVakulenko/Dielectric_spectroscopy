
% SAVE_RESULT_FILE Save a measurement result and optional diagnostic data.
%   save_result_file(Result) saves Result in Result_LCR_01 with a generated
%   timestamp-based MAT-file name.
%   save_result_file(Result, Extra, File_name) also saves diagnostic data and
%   uses the specified base file name.
%
%   INPUTS:
%       Result    - Aster_FRA.LCR_result_type array. An empty array is not
%                   saved and produces a warning.
%       Extra     - Optional Aster_FRA.LCR_extra_data_type array. Default =
%                   Aster_FRA.LCR_extra_data_type.empty.
%       File_name - Optional base name. The .mat extension is appended.
%                   Default = [], which enables generated naming.
%
%   NOTES:
%       The destination folder is Result_LCR_01 and is created if necessary.
%       The MAT-file contains Result and, when Extra is nonempty, Extra.
%       If the requested name already exists, it is replaced by a generated
%       timestamp-based name until an unused name is found.
%
%   See also data_operation.open_result_file.


% FIMXE: (0) check if file exist


function save_result_file(Result, Extra, File_name)
arguments
    Result Aster_FRA.LCR_result_type
    Extra Aster_FRA.LCR_extra_data_type = Aster_FRA.LCR_extra_data_type.empty;
    File_name string = []
end

if isempty(Result)
    warning('Empty data, nothing to save')
    return
end

Save_folder_name = "Result_LCR_01";


Save_folder_name = char(Save_folder_name);

exist = f_helper.find_file_in_dir('.', Save_folder_name, "folder");
if ~exist
    mkdir(Save_folder_name);
end

if isempty(File_name)
    File_name = genereate_filename();
else
    File_name = [char(File_name) '.mat'];
end

exist = f_helper.find_file_in_dir(Save_folder_name, File_name, "file");
if exist
    stop = false;
    while ~stop
        pause(0.2);
        File_name = genereate_filename(); % FIXME: lost original name
        exist = f_helper.find_file_in_dir(Save_folder_name, File_name, "file");
        if ~exist
            stop = true;
        end
    end
end

File_path = [Save_folder_name filesep File_name];
if isempty(Extra)
    save(File_path, "Result"); % NOTE: use this name to read file
else
    save(File_path, "Result", "Extra"); % NOTE: use this name to read file
end
disp('Save OK'); % FIXME: disp

end


function File_name = genereate_filename(add)
arguments
    add string = "";
end
DT = datetime;

Year = year(DT);
Month = month(DT);
Day = day(DT);

Hour = hour(DT);
Minute = minute(DT);
Second = round(second(DT));

Date_str = [num2str(Year, '%04d') '_' ...
            num2str(Month, '%02d') '_' ...
            num2str(Day, '%02d') '_' ...
            num2str(Hour, '%02d') '_' ...
            num2str(Minute, '%02d') '_' ...
            num2str(Second, '%02d')];

File_name = char([Date_str char(add) '.mat']);

end
