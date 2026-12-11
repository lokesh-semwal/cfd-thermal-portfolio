function lmtd = calc_lmtd(T_hi, T_ho, T_ci, T_co, flow_type)
% Calculates Log Mean Temperature Difference (LMTD)

if strcmp(flow_type, 'counter')
    dT1 = T_hi - T_co;
    dT2 = T_ho - T_ci;
elseif strcmp(flow_type, 'co')
    dT1 = T_hi - T_ci;
    dT2 = T_ho - T_co;
else
    error('flow_type must be ''counter'' or ''co''');
end

% Edge case handling: If dT1 equals dT2, LMTD is simply dT1
if dT1 == dT2
    lmtd = dT1;
else
    lmtd = (dT1 - dT2) / log(dT1 / dT2);
end
end