clc;
clear;
close all;

T = 523;
a = 4.238448;
b = 0.037556;
R = 0.08206;
P = 10;

f = @(v) P - (R*T)./(v - b) + a./(v^2);

tol = 1e-8;
max_iter = 100;

xl = 0.5;
xu = 5.0;

fl = f(xl);
fu = f(xu);

mid_hist = zeros(max_iter, 1);

for k = 1:max_iter
    xm = 0.5 * (xl + xu);
    mid_hist(k) = xm;
    fm = f(xm);

    if abs(fm) < tol || (xu - xl)/2 < tol
        iter = k;
        root = xm;
        break;
    end

    if sign(fm) == sign(fl)
        xl = xm;
        fl = fm;
    else
        xu = xm;
        fu = fm;
    end
end

fprintf('Bisection root (L/mol): %.12f\n', root);
fprintf('Iterations: %d\n', iter);

figure('Color', 'w');
plot(1:iter, mid_hist(1:iter), 'o-', 'LineWidth', 1.5, 'MarkerSize', 6);
xlabel('Bisection Iteration');
ylabel('Molar Volume (L/mol)');
title('Bisection Iterations vs Molar Volume');
grid on;