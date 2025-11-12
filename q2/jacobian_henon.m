% jacobian_henon.m
% Computes the Jacobian matrix of the Hénon map at a given point.
%
% Input:
%   x_k: Current x-coordinate
%   a: Hénon map parameter 'a'
%   b: Hénon map parameter 'b'
%
% Output:
%   J_k: 2x2 Jacobian matrix at (x_k, y_k)

function J_k = jacobian_henon(x_k, a, b)
    J_k = [-2*a*x_k, 1;
           b,        0];
end
