
% INIT_FRA_FIGURE Create a figure for impedance-spectrum visualization.
%   Fig_FRA = init_FRA_figure() creates a figure with two axes and returns
%   its handle. The axes are stored as Fig_FRA.UserData.ax_arr.
%
%   OUTPUTS:
%       Fig_FRA - Figure handle used by gui.plot_fra_data. The upper axes
%                 display capacitance and the lower axes display phase.
%
%   NOTES:
%       This figure does not contain the Aster stop button, range indicators
%       or temperature indicator; those belong to TDFRA_fit_gui.init_Aster_FRA_gui.
%
%   See also gui.plot_fra_data, TDFRA_fit_gui.init_Aster_FRA_gui.

% FIXME: (1) add type for Fig_FRA

function Fig_FRA = init_FRA_figure()

Figure_pos = [468 218 686 783];
Fig_name = "Data plot";

Fig_FRA = figure('Position', Figure_pos, ...
             'Name', Fig_name, 'NumberTitle', 'off', ...
             'MenuBar', 'figure', 'Resize', 'on');

Ax1 = axes('Parent', Fig_FRA, 'Position', [0.105 0.57 0.83 0.38]);
hold(Ax1, "on");
xlabel('f, Hz', 'Parent', Ax1);
grid(Ax1, 'on')
grid(Ax1, 'minor')
box(Ax1, 'on')
hold(Ax1, 'on')
cla(Ax1)

Ax2 = axes('Parent', Fig_FRA, 'Position', [0.105 0.09 0.83 0.38]);
hold(Ax1, "on");
xlabel('f, Hz', 'Parent', Ax2);
grid(Ax2, 'on')
grid(Ax2, 'minor')
box(Ax2, 'on')
hold(Ax2, 'on')
cla(Ax2)

Ax_arr = [Ax1, Ax2];

Fig_FRA.UserData = struct('ax_arr', Ax_arr);

end
