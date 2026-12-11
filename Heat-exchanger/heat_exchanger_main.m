%% heat_exchanger_main.m — Week 6 Mini Assignment
% ======================================================
% Project: Heat Exchanger Design
% ======================================================
clear; clc;

%% ── Section 1: User Inputs ─────────────────────────────
fprintf('=== Heat Exchanger Design Tool ===\n\n');

% By default, this asks for user input in the command window. 
% For the Slide 16 data, type these in when prompted:
% T_hi=120, T_ho=70, T_ci=25, T_co=65
% m_h=1.2, m_c=1.5, Cp_h=4200, Cp_c=4180, U=600

T_hi = input('Hot fluid inlet  temperature (deg C): ');
T_ho = input('Hot fluid outlet temperature (deg C): ');
T_ci = input('Cold fluid inlet  temperature (deg C): ');
T_co = input('Cold fluid outlet temperature (deg C): ');

m_h  = input('Hot  fluid flow rate (kg/s): ');
m_c  = input('Cold fluid flow rate (kg/s): ');
Cp_h = input('Hot  fluid Cp (J/kg.K): ');
Cp_c = input('Cold fluid Cp (J/kg.K): ');
U    = input('Overall heat transfer coeff U (W/m2.K): ');

%% ── Section 2: Input Validation (Task 4) ───────────────
if T_hi <= T_ho
    error('Hot inlet must be hotter than hot outlet!');
end
if T_ci >= T_co
    error('Cold outlet must be hotter than cold inlet!');
end

%% ── Section 3: Calculations ────────────────────────────
lmtd = calc_lmtd(T_hi, T_ho, T_ci, T_co, 'counter');

dT_h = T_hi - T_ho;
dT_c = T_co - T_ci;

% Check energy balance (triggers warning if >5% error)
[Q_h, Q_c, err] = calc_Qbalance(m_h, Cp_h, dT_h, m_c, Cp_c, dT_c);

A = calc_area(Q_h, U, lmtd);

%% ── Section 4: Formatted Summary Table (Task 2) ────────
fprintf('\n');
fprintf('=========================================\n');
fprintf('   HEAT EXCHANGER DESIGN — RESULTS       \n');
fprintf('=========================================\n');
fprintf('%-28s %10s\n', 'Parameter', 'Value');
fprintf('-----------------------------------------\n');
fprintf('%-28s %8.2f C\n',   'Hot inlet temp (T_hi)',   T_hi);
fprintf('%-28s %8.2f C\n',   'Hot outlet temp (T_ho)',  T_ho);
fprintf('%-28s %8.2f C\n',   'Cold inlet temp (T_ci)',  T_ci);
fprintf('%-28s %8.2f C\n',   'Cold outlet temp (T_co)', T_co);
fprintf('-----------------------------------------\n');
fprintf('%-28s %8.2f C\n',   'LMTD',                    lmtd);
fprintf('%-28s %8.0f W\n',   'Heat Duty Q',             Q_h);
fprintf('%-28s %8.4f m2\n',  'Required Area A',         A);
fprintf('%-28s %8.2f %%\n',  'Energy Balance Error',    err);
fprintf('=========================================\n');

%% ── Section 5: Parametric Sweep — Vary Flow Rate (Task 3)
m_h_range = linspace(0.5, 3.0, 20);   
A_counter  = zeros(1, 20);
A_co       = zeros(1, 20);

for k = 1:length(m_h_range)
    m_h_k  = m_h_range(k);
    Q_k    = m_h_k * Cp_h * (T_hi - T_ho);
    
    lmtd_ctr = calc_lmtd(T_hi, T_ho, T_ci, T_co, 'counter');
    lmtd_co  = calc_lmtd(T_hi, T_ho, T_ci, T_co, 'co');
    
    A_counter(k) = calc_area(Q_k, U, lmtd_ctr);
    A_co(k)      = calc_area(Q_k, U, lmtd_co);
end

%% ── Section 6: Plot & Save Flow Rate Data (Task 3) ─────
figure(1);
plot(m_h_range, A_counter, 'b-o', 'LineWidth', 2); hold on;
plot(m_h_range, A_co,      'r--s', 'LineWidth', 2);
xlabel('Hot Fluid Flow Rate (kg/s)'); 
ylabel('Required Area (m^2)');
title('Area vs Flow Rate — Counter vs Co-current');
legend('Counter-current', 'Co-current'); 
grid on;
saveas(gcf, 'area_vs_flowrate.png');
fprintf('\nPlot saved as area_vs_flowrate.png\n');

%% ── Section 7: Stretch Goal — Vary U (Slide 16) ────────
U_range = linspace(300, 900, 20);
A_U_sweep = zeros(1, 20);

for k = 1:length(U_range)
    A_U_sweep(k) = calc_area(Q_h, U_range(k), lmtd);
end

figure(2);
plot(U_range, A_U_sweep, 'g-^', 'LineWidth', 2);
xlabel('Overall Heat Transfer Coefficient U (W/m^2.K)');
ylabel('Required Area (m^2)');
title('Area vs U — Counter-current');
grid on;
saveas(gcf, 'area_vs_U.png');
fprintf('Stretch Goal plot saved as area_vs_U.png\n\n');
