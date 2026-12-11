function [Q_hot, Q_cold, err_pct] = calc_Qbalance(m_h, Cp_h, dT_h, m_c, Cp_c, dT_c)
% Energy balance verification for heat exchanger

Q_hot  = m_h * Cp_h * dT_h;
Q_cold = m_c * Cp_c * dT_c;

err_pct = abs(Q_hot - Q_cold) / Q_hot * 100;

% Trigger a warning if the error exceeds 5% (Task 4)
if err_pct > 5
    warning('Energy balance error %.1f%% exceeds 5%% — check inputs!', err_pct);
end
end