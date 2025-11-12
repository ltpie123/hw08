% henon_map_q1.m
% Implements a single iteration of the Hénon map (Q1 version).
%
% Map definition:
% x_{n+1} = a - x_n^2 + b*y_n
% y_{n+1} = x_n
%
% Input:
%   P: 2x1 column vector [x; y]
%   a: Hénon map parameter 'a'
%   b: Hénon map parameter 'b'
%
% Output:
%   P_next: 2x1 column vector [x_{n+1}; y_{n+1}]

function P_next = henon_map_q1(P, a, b)
    P_next = [a - P(1)^2 + b*P(2); P(1)];
end

