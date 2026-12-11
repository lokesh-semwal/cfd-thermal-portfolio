tau = 3;
Cao = 10;
K = 0.1;
dt = 0.5;
t = 0:dt:12;

f = @(Ca) (Cao - Ca)/tau - K*Ca;

Ca = zeros(size(t));
Ca(1) = Cao;

for i = 1:length(t)-1
    Ca(i+1) = Ca(i) + dt*f(Ca(i));
end

Ca_anal = (10/1.3) + (3/1.3)*exp(-(1.3/3)*t);
Ca_ss = 10/1.3;

disp(['Euler result at 12s: ', num2str(Ca(end))])
disp(['Analytical result at 12s: ', num2str(Ca_anal(end))])
disp(['Steady state Ca: ', num2str(Ca_ss)])

plot(t, Ca, 'ro--', t, Ca_anal, 'b-')
xlabel('Time (s)')
ylabel('Concentration Ca (mol/L)')
legend('Euler', 'Analytical')
grid on

    

