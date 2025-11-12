% species_map.m
% Implements a single iteration of the 3-species symbiotic interaction map.
%
% Map definition:
% x_{n+1} = a(x_n + y_n + z_n + 1) x_n (1 - x_n)
% y_{n+1} = a(x_n + y_n + z_n + 1) y_n (1 - y_n)
% z_{n+1} = a(x_n + y_n + z_n + 1) z_n (1 - z_n)
%
% Input:
%   P: 3x1 column vector [x; y; z]
%   a: 3-species map parameter
%
% Output:
%   P_next: 3x1 column vector [x_{n+1}; y_{n+1}; z_{n+1}]

function P_next = species_map(P, a)
    S = P(1) + P(2) + P(3) + 1;
    P_next = [a*S*P(1)*(1 - P(1));
              a*S*P(2)*(1 - P(2));
              a*S*P(3)*(1 - P(3))];
end

