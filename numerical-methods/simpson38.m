f = @(x) 25 .* sqrt((1 + x) ./ (1 - x));
X = 0:0.1:0.8;
tau = zeros(size(X));
for i = 1:length(X)
    b = X(i);
    if b == 0, continue; end
    h = b / 3;
    x = linspace(0, b, 4);
    y = f(x);
    tau(i) = (3 * h / 8) * (y(1) + 3 * y(2) + 3 * y(3) + y(4));
end

    disp([(0:3)', x', (y / 25)', [1; 3; 3; 1]]);

    disp(tau(end) / 25);
    disp(tau(end));


plot(X, tau, 'm-^', 'LineWidth', 1.5);
grid on;
xlabel('Conversion (X_A)');
ylabel('Space-time \tau (s)');
title('Simpson 3/8 Rule: \tau vs X_A');