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

v0 = 0.5;
v1 = 5.0;

v_history = [v0; v1];

for k = 1:max_iter
    fv0 = f(v0);
    fv1 = f(v1);

    v_new = v1 - fv1 * (v1 - v0) / (fv1 - fv0);
    v_history = [v_history; v_new];

    if abs(v_new - v1) < tol
        iter = k;
        break;
    end

    v0 = v1;
    v1 = v_new;
end

fprintf('Secant root (L/mol): %.12f\n', v_new);
fprintf('Iterations: %d\n', iter);

figure('Color', 'w');
plot(0:length(v_history)-1, v_history, 'o-', 'LineWidth', 1.5, 'MarkerSize', 6);
xlabel('Iteration Number');
ylabel('Molar Volume (L/mol)');
title('Secant Method Iterations vs Molar Volume');
grid on;