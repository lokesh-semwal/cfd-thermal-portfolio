A = [1 1 1; 0.04 0.54 0.26; 0.93 0.24 0];
b = [10; 2; 6];

% Swap row 1 and row 3 to prevent division by zero
A([1, 3], :) = A([3, 1], :);
b([1, 3]) = b([3, 1]);

n = size(A, 1);
x = zeros(n, 1);
tol = 1e-5;
max_iter = 500;

for iter = 1:max_iter
    x_old = x;
    for i = 1:n
        cols = [1:i-1, i+1:n];
        sigma = A(i,cols) * x(cols);
        x(i) = (b(i) - sigma) / A(i,i);
    end

    if max(abs(x - x_old)) < tol
        break;
    end
end

disp('flow rates x1 x2 x3 are :');
disp(x);