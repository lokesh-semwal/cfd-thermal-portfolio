C = [0.1, 0.2, 0.3, 0.4, 0.5, 0.6, 0.7, 0.8, 1.0, 1.3, 2.0];
r = [0.1, 0.3, 0.5, 0.6, 0.5, 0.25, 0.1, 0.06, 0.05, 0.045, 0.042];

x = log(C);
y = log(r);

N = length(x);
b = (N * sum(x .* y) - sum(x) * sum(y)) / (N * sum(x.^2) - (sum(x))^2);
a = (sum(y) - b * sum(x)) / N;

n = b;
k = exp(a);

disp(k);
disp(n);

figure;
plot(x, y, 'ro', 'MarkerFaceColor', 'r', 'DisplayName', 'Data Points');
hold on;
plot(x, a + b*x, 'b-', 'LineWidth', 1.5, 'DisplayName', 'Linear Fit');
xlabel('ln(C_A)');
ylabel('ln(-r_A)');
title('Linear Regression: ln(-r_A) vs ln(C_A)');
legend('Location', 'best');
grid on;