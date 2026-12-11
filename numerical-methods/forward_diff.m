
t = [0; 20; 40; 60; 80; 100; 120];
C = [0.01756; 0.00933; 0.00531; 0.00255; 0.00167; 0.00094; 0.00014];
h = 20;


n = length(t);
t_eval = t(1:n-1);
rate = zeros(n-1, 1);

for i = 1:n-1
    rate(i) = -(C(i+1) - C(i)) / h;
end


fprintf('%-12s %-20s\n', 'Time (min)', 'Rate [mol/(L*min)]');
for i = 1:length(t_eval)
    fprintf('%-12d %-20.6e\n', t_eval(i), rate(i));
end



plot(t_eval, rate, '-o', 'LineWidth', 1.8, 'MarkerSize', 6, 'Color', [0 0.447 0.741]);
xlabel('Time (min)');
ylabel('Rate of Reaction (mol/L-min)');
title('Decomposition Rate vs. Time (Forward Difference Scheme)');
grid on;