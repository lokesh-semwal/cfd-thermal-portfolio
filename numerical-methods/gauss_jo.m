 A = [1 1 1; 0.04 0.54 0.26; 0.93 0.24 0];
b = [10; 2; 6];
n = size(A, 1);
Aug = [A b];

for i = 1:n
    Aug(i,:) = Aug(i,:) / Aug(i,i);
    for j = 1:n
        if i ~= j
            factor = Aug(j,i);
            Aug(j,:) = Aug(j,:) - factor * Aug(i,:);
        end
    end
end

x = Aug(:, n+1);

disp('flow rates x1 x2 x3 are :');
disp(x);