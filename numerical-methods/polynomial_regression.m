T = [0, 5, 10, 15, 20, 25, 30];
CA = [14.6, 12.8, 11.3, 10.1, 9.09, 8.26, 7.56];

n = length(T);

sx = sum(T);
sx2 = sum(T.^2);
sx3 = sum(T.^3);
sx4 = sum(T.^4);

sy = sum(CA);
sxy = sum(T .* CA);
sx2y = sum((T.^2) .* CA);

A = [n,    sx,   sx2;
    sx,   sx2,  sx3;
    sx2,  sx3,  sx4];

B = [sy;
    sxy;
    sx2y];

a = A \ B;

disp(a);

a0 = a(1);
a1 = a(2);
a2 = a(3);
eq_str = sprintf('C(T) = %.4f + (%.4f)*T + (%.4f)*T^2', a0, a1, a2);
disp(eq_str);



T_fit = linspace(0, 30, 100);
CA_fit = a(1) + a(2)*T_fit + a(3)*(T_fit.^2);


plot(T, CA, 'ro', 'MarkerFaceColor', 'r');
hold on;
plot(T_fit, CA_fit, 'b-', 'LineWidth', 1.5);
xlabel('Temperature (\circC)');
ylabel('C_A (mg/L)');
legend('Data Points', 'Quadratic Fit');
grid on;
hold off;