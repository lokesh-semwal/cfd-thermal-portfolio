clc;
clear;
close all;

T = 523;
a = 4.238448;
b = 0.037556;
R = 0.08206;
P = 10;

g = @(v) b + (R*T)./(P + a./(v.^2));

tol = 1e-8;
max_iter = 100;
v = 0.5;

hist_v = zeros(max_iter, 1);

for k = 1:max_iter
    v_new = g(v);
    hist_v(k) = v_new;

    if abs(v_new - v) < tol
        iter = k;
        break;
    end

    v = v_new;
end

fprintf('Fixed Point root (L/mol): %.12f\n', v_new);
fprintf('Iterations: %d\n', iter);

figure('Color', 'w');
plot(1:iter, hist_v(1:iter), 'o-', 'LineWidth', 1.5, 'MarkerSize', 6);
xlabel('Fixed Point Iteration');
ylabel('Molar Volume (L/mol)');
title('Fixed Point Iterations vs Molar Volume');
grid on;