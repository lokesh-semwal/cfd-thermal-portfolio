clc;
clear;
close all;

T = 523;
a = 4.238448;
b = 0.037556;
R = 0.08206;
P = 10;

f = @(v) P - (R*T)./(v - b) + a./(v.^2);
df = @(v) (R*T)./((v - b).^2) - (2*a)./(v.^3);

tol = 1e-8;
max_iter = 100;
v = 0.5;

hist_v = zeros(max_iter, 1);

for k = 1:max_iter
    fv = f(v);
    dfv = df(v);

    v_new = v - fv / dfv;
    hist_v(k) = v_new;

    if abs(v_new - v) < tol
        iter = k;
        v = v_new;   
        break;
    end

    v = v_new;       
end                  

disp(v);
disp(iter);