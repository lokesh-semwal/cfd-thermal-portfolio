f = @(x) 25 .* sqrt((1 + x) ./ (1 - x));
X = linspace(0,0.8,8);
tau = zeros(size(X));
for i = 1:length(X)
    b = X(i);
    if b == 0, continue; end
    h = b / 4;
    x = linspace(0, b, 5);
    y = f(x);
    tau(i) = (h / 3) * (y(1) + 4 * (y(2) + y(4)) + 2 * y(3) + y(5));
end

    disp([(0:4)', x', (y / 25)', [1; 4; 2; 4; 1]]);
    
    disp(tau(end) / 25);
    disp(tau(end));

plot(X, tau, 'b-s', 'LineWidth', 1.5);
grid on;
xlabel('Conversion (X_A)');
ylabel('Space-time \tau (s)');
title('Simpson 1/3 Rule: \tau vs X_A');