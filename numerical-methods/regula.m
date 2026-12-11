clc;
clear;
close all;

T = 523;
a = 4.238448;
b = 0.037556;
R = 0.08206;
P = 10;

f = @(v) P - (R*T)./(v - b) + a./(v.^2);

tol = 1e-8;
max_iter = 100;

xl = 3.5;
xu = 4.5;

fl = f(xl);
fu = f(xu);

hist_v = zeros(max_iter, 1);

for k = 1:max_iter
    xr = (xl * fu - xu * fl) / (fu - fl);
    hist_v(k) = xr;
    fr = f(xr);

    if abs(fr) < tol || (xu - xl)/2 < tol
        iter = k;
        root = xr;
        break;
    end

    if sign(fr) == sign(fl)
        xl = xr;
        fl = fr;
    else
        xu = xr;
        fu = fr;
    end
end

fprintf('Regula Falsi root (L/mol): %.12f\n', root);
fprintf('Iterations: %d\n', iter);

figure('Color', 'w');
plot(1:iter, hist_v(1:iter), 'o-', 'LineWidth', 1.5, 'MarkerSize', 6);
xlabel('Regula Falsi Iteration');
ylabel('Molar Volume (L/mol)');
title('Regula Falsi Iterations vs Molar Volume');
grid on;