tau = 3;
Cao = 10;
K = 0.1;
dt = 0.5;
t = 0:dt:12;

f = @(Ca) (Cao - Ca)/tau - K*Ca;

Ca = zeros(size(t));
Ca(1) = Cao;

for i = 1:length(t)-1
    k1 = f(Ca(i));
    k2 = f(Ca(i) + 0.5*dt*k1);
    k3 = f(Ca(i) + 0.5*dt*k2);
    k4 = f(Ca(i) + dt*k3);
    Ca(i+1) = Ca(i) + (dt/6)*(k1 + 2*k2 + 2*k3 + k4);
end

Ca_anal = (10/1.3) + (3/1.3)*exp(-(1.3/3)*t);
Ca_ss = 10/1.3;

disp(['RK4 result at 12s: ', num2str(Ca(end))])
disp(['Analytical result at 12s: ', num2str(Ca_anal(end))])
disp(['Steady state Ca: ', num2str(Ca_ss)])

plot(t, Ca, 'ro--', t, Ca_anal, 'b-')
xlabel('Time (s)')
ylabel('Concentration Ca (mol/L)')
legend('RK4', 'Analytical')
grid on