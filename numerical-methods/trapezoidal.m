f = @(x) 25 .* sqrt((1 + x) ./ (1 - x));
X = 0:0.1:0.8;
tau = zeros(size(X));
for i = 1:length(X)
    b = X(i);
    if b == 0, continue; end
    h = b / 4;
    x = linspace(0, b, 5);
    y = f(x);
    tau(i) = (h / 2) * (y(1) + 2 * sum(y(2:4)) + y(5));
end

disp(tau(end) / 25);
disp(tau(end));

plot(X, tau, 'r-o', 'LineWidth', 1.5);
grid on;
xlabel('Conversion (X_A)');
ylabel('Space-time \tau (s)');
title('Trapezoidal Rule: \tau vs X_A');