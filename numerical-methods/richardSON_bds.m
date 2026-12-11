t = [0; 20; 40; 60; 80; 100; 120];
C = [0.01756; 0.00933; 0.00531; 0.00255; 0.00167; 0.00094; 0.00014];
h = 20;
n = length(t);

t_eval = t(3:n);
rate = zeros(length(t_eval), 1);

for i = 3:n
    rate(i-2) = -(-4*C(i-1) + 3*C(i) + C(i-2)) / (2 * h);
end

table(t_eval, rate)

plot(t_eval, rate, '-^', 'Color', [0 0.5 0], 'LineWidth', 1.5);
title('Backward Difference Scheme (BDS): Rate vs Time');
xlabel('Time');
ylabel('Rate');
grid on;