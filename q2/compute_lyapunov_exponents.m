% compute_lyapunov_exponents.m Computes the Lyapunov exponents of the Hénon map for a given 'n'.
%
% Input:
%   n: Number of iterations
%   x0: Initial x-coordinate
%   y0: Initial y-coordinate
%   a: Hénon map parameter 'a'
%   b: Hénon map parameter 'b'
%
% Output:
%   lambda: A 1x2 vector containing the two Lyapunov exponents [lambda1, lambda2]

function lambda = compute_lyapunov_exponents(n, x0, y0, a, b)
    % Initialize current point
    x_current = x0;
    y_current = y0;

    % Initialize the accumulated Jacobian matrix product
    % Start with the identity matrix since J = J_n * ... * J_1
    J_total = eye(2);

    % Iterate the map and accumulate the Jacobian product
    for k = 1:n
        % Compute the Jacobian at the current point (x_current, y_current)
        J_k = jacobian_henon(x_current, a, b);

        % Update the accumulated Jacobian product
        % The problem states J = J_n ... J_2 J_1.
        % This means we multiply J_k on the left for each new step.
        % So, J_total becomes J_k * J_{k-1} * ... * J_1
        % If we track the point, x_0 -> x_1 -> ... -> x_n
        % and J_1 is at x_0, J_2 at x_1, etc.
        % Then J_n...J_1 is actually the Jacobian of the n-th iterate from x_0.
        % This order seems correct, if J_total is starting from J_1.
        J_total = J_k * J_total; % Accumulate Jacobians

        % Update the current point using the Hénon map
        [x_current, y_current] = henon_map(x_current, y_current, a, b);
    end

    % Compute J * J_transpose
    JJT = J_total * J_total';

    % Find the eigenvalues of JJT
    eigenvalues = eig(JJT);

    % Sort eigenvalues in descending order
    eigenvalues = sort(abs(eigenvalues), 'descend'); % Use absolute value for safety, although they should be positive

    % Compute Lyapunov exponents
    % lambda_i = (1/(2n)) * ln(mu_i)
    lambda(1) = (1 / (2 * n)) * log(eigenvalues(1));
    lambda(2) = (1 / (2 * n)) * log(eigenvalues(2));

end
