function A = calc_area(Q, U, lmtd)
% Calculates required heat exchanger area
A = Q / (U * lmtd);
end
