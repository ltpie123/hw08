% henon_map.m
% Implements a single iteration of the Hénon map.
%
% Input:
%   x_k: Current x-coordinate
%   y_k: Current y-coordinate
%   a: Hénon map parameter 'a'
%   b: Hénon map parameter 'b'
%
% Output:
%   x_kp1: Next x-coordinate (x_{k+1})
%   y_kp1: Next y-coordinate (y_{k+1})

function [x_kp1, y_kp1] = henon_map(x_k, y_k, a, b)
    x_kp1 = 1 - a * x_k^2 + y_k;
    y_kp1 = b * x_k;
end
