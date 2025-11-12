% ikeda_map.m
% Implements a single iteration of the Ikeda map.
%
% Map definition:
% x_{n+1} = R + C2*(x_n*cos(τ) - y_n*sin(τ))
% y_{n+1} = C2*(x_n*sin(τ) + y_n*cos(τ))
% where: τ = C1 - C3/(1 + x_n^2 + y_n^2)
%
% Input:
%   P: 2x1 column vector [x; y]
%   R: Ikeda map parameter R
%   C1: Ikeda map parameter C1
%   C2: Ikeda map parameter C2
%   C3: Ikeda map parameter C3
%
% Output:
%   P_next: 2x1 column vector [x_{n+1}; y_{n+1}]

function P_next = ikeda_map(P, R, C1, C2, C3)
    tau = C1 - C3/(1 + P(1)^2 + P(2)^2);
    P_next = [R + C2*(P(1)*cos(tau) - P(2)*sin(tau));
              C2*(P(1)*sin(tau) + P(2)*cos(tau))];
end

