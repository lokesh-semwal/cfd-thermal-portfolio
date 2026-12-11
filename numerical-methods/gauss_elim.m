A = [1 1 1; 0.04 0.54 0.26; 0.93 0.24 0];
b = [10; 2; 6];
n = size(A, 1);
Aug = [A b];

for i = 1:n-1
    for j = i+1:n
        factor = Aug(j,i) / Aug(i,i);
        Aug(j,:) = Aug(j,:) - factor * Aug(i,:);
    end
end

x = zeros(n,1);
x(n) = Aug(n,n+1) / Aug(n,n);
for i = n-1:-1:1
    x(i) = (Aug(i,n+1) - Aug(i,i+1:n)*x(i+1:n)) / Aug(i,i);
end

disp('flow rates x1 x2 x3 are :');
disp(x);