
% RC_CALC Convert impedance magnitude and phase to an equivalent RC circuit.
%   [C, R, C_err, R_err] = RC_calc(Z_abs, Z_abs_err, Phi, Phi_err, Freq,
%   Circuit) calculates capacitance, resistance and their uncertainties for a
%   series or parallel RC equivalent at the specified frequency.
%
%   INPUTS:
%       Z_abs     - Impedance magnitude, ohm.
%       Z_abs_err - Standard uncertainty of the impedance magnitude, ohm.
%       Phi       - Impedance phase, degrees.
%       Phi_err   - Standard uncertainty of the phase, degrees.
%       Freq      - Frequency, Hz.
%       Circuit   - "series" or "parallel".
%
%   OUTPUTS:
%       C         - Equivalent capacitance, farad.
%       R         - Equivalent resistance, ohm.
%       C_err     - Standard uncertainty of C, farad.
%       R_err     - Standard uncertainty of R, ohm.
%
%   NOTES:
%       Uncertainties are propagated independently; covariance terms are not
%       included. The two circuit options are frequency-dependent equivalent
%       representations, not identification of the physical sample structure.
%       Most operations are element-wise. Some capacitance expressions use
%       matrix multiplication between Omega and Z_abs, so array inputs must
%       have dimensions compatible with every operation. Scalar expansion is
%       supported where MATLAB applies it.
%
%   See also data_conversion.RC_calc_reverse, TDFRA_fit_viewer.RC_calc.

function [C, R, C_err, R_err] = RC_calc(Z_abs, Z_abs_err, Phi, ...
    Phi_err, Freq, Circuit)

    arguments
        Z_abs double
        Z_abs_err double
        Phi double
        Phi_err double
        Freq double
        Circuit {mustBeMember(Circuit, ["series", "parallel"])}
    end
    
    if Circuit == "series"
        [C, R, C_err, R_err] = RC_calc_series(Z_abs, Z_abs_err, Phi, ...
            Phi_err, Freq);
    else
        [C, R, C_err, R_err] = RC_calc_parallel(Z_abs, Z_abs_err, Phi, ...
            Phi_err, Freq);
    end
end


function [C_par, R_par, C_par_err, R_par_err] = RC_calc_parallel(Z_abs, ...
    Z_abs_err, Phi, Phi_err, Freq)

    Omega = 2*pi*Freq;
    
    Phi_err_rad = Phi_err * pi/180;
    
    R_par = Z_abs./cosd(Phi);
    C_par = -sind(Phi)./(Omega.*Z_abs);

    R_par_err = sqrt((Z_abs_err./cosd(Phi)).^2 + ...
        ((Phi_err_rad .* Z_abs.*sind(Phi))./(cosd(Phi)).^2).^2);

    C_par_err = abs(1./(Omega.*Z_abs)) .* sqrt(((sind(Phi).*Z_abs_err)./Z_abs).^2 + ...
        (cosd(Phi) .* Phi_err_rad).^2);
end


function [C_ser, R_ser, C_ser_err, R_ser_err] = RC_calc_series(Z_abs, ...
    Z_abs_err, Phi, Phi_err, Freq)

    Omega = 2*pi*Freq;
    Phi_err_rad = Phi_err * pi/180;
    
    R_ser = Z_abs .* cosd(Phi);
    C_ser = -1./(Omega.*Z_abs.*sind(Phi));

    R_ser_err = sqrt((cosd(Phi) .* Z_abs_err).^2 + ...
        (Z_abs .* sind(Phi) .* Phi_err_rad).^2);


    C_ser_err = abs(1./(Omega.*Z_abs.*(sind(Phi)))) .* sqrt((Z_abs_err./Z_abs).^2 + ...
        ((cosd(Phi).*Phi_err_rad)./sind(Phi)).^2);
end
