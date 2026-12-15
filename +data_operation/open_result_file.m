
% OPEN_RESULT_FILE Load a measurement result saved by save_result_file.
%   Result = open_result_file(Filename, Folder) loads the variable Result.
%   [Result, Extra] = open_result_file(Filename, Folder) additionally tries
%   to load the optional variable Extra.
%
%   INPUTS:
%       Filename - MAT-file name, including the .mat extension.
%       Folder   - Folder containing the file.
%
%   OUTPUTS:
%       Result   - Loaded Aster_FRA.LCR_result_type array.
%       Extra    - Loaded diagnostic data, or [] when Extra cannot be loaded.
%
%   NOTES:
%       With no requested output the function returns without loading data.
%       With one output only Result is loaded. With two outputs any failure
%       to load Extra is caught and Extra is set to [].
%
%   See also data_operation.save_result_file.

function [Result, Extra] = open_result_file(Filename, Folder)

File_addr = [char(Folder) filesep char(Filename)];


if nargout == 0
    return;

elseif nargout == 1
    Bundle = load(File_addr, 'Result');
    Result = Bundle.Result;
    Extra = [];

else
    Bundle = load(File_addr, 'Result');
    Result = Bundle.Result;
    try
        Bundle = load(File_addr, 'Extra');
        Extra = Bundle.Extra;
    catch
        Extra = [];
    end


end

end


% NOTE: unused function
function Names = get_matfile_vars(File_addr)
Info = matfile(File_addr);
Prop_names = properties(Info);
Prop_names(Prop_names == "Properties") = [];
Prop_names = cellfun(@(x) string(x), Prop_names);
Names = Prop_names;
end
