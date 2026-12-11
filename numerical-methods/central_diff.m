
t = [0; 20; 40; 60; 80; 100; 120];
C = [0.01756; 0.00933; 0.00531; 0.00255; 0.00167; 0.00094; 0.00014];
h = 20;


n = length(t);
t_eval = t(2:n-1);
rate = zeros(n-2, 1);

for i = 2:n-1
    rate(i-1) = -(C(i+1) - C(i-1)) / (2 * h);
end


fprintf('%-12s %-20s\n', 'Time (min)', 'Rate [mol/(L*min)]');
for i = 1:length(t_eval)
    fprintf('%-12d %-20.6e\n', t_eval(i), rate(i));
end


figure;
plot(t_eval, rate, '-^', 'LineWidth', 1.8, 'MarkerSize', 6, 'Color', [0.466 0.674 0.188]);
xlabel('Time (min)');
ylabel('Rate of Reaction (mol/L-min))');
title('Decomposition Rate vs. Time (Central Difference Scheme)');
grid on;