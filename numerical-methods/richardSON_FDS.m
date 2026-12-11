t = [0; 20; 40; 60; 80; 100; 120];
C = [0.01756; 0.00933; 0.00531; 0.00255; 0.00167; 0.00094; 0.00014];
h = 20;
n = length(t);

t_eval = t(1:n-2);
rate = zeros(length(t_eval), 1);

for i = 1:n-2
    rate(i) = -(4*C(i+1) - 3*C(i) - C(i+2)) / (2 * h);
end

table(t_eval, rate)

plot(t_eval, rate, '-s', 'Color', 'r', 'LineWidth', 1.5);
title('Forward Difference Scheme (FDS): Rate vs Time');
xlabel('Time');
ylabel('Rate');
grid on;