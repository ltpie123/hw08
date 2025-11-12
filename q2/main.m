% main_script.m
% Main script to compute and compare Lyapunov exponents for the Hénon map.

clear; clc; close all;

% Hénon map parameters
a = 1.4;
b = 0.3;

% Initial point (can be chosen randomly or a fixed point in the attractor)
% For calculating Lyapunov exponents, the choice of initial point might
% not be critical for large N if it lies on the attractor.
x0 = 0.1;
y0 = 0.1;

% Values of n to compute Lyapunov exponents for
n_values = 5:5:50; % From 5 to 50 with steps of 5

% Initialize storage for results
lyapunov_exponents_results = zeros(length(n_values), 2);

fprintf('Computing Lyapunov exponents for the Hénon map:\n');
fprintf('Parameters: a = %g, b = %g\n', a, b);
fprintf('Initial point: (x0, y0) = (%g, %g)\n', x0, y0);
fprintf('-----------------------------------------------------\n');

for i = 1:length(n_values)
    n = n_values(i);
    fprintf('Calculating for n = %d...\n', n);
    lambda = compute_lyapunov_exponents(n, x0, y0, a, b);
    lyapunov_exponents_results(i, :) = lambda;
    fprintf('  Lambda_1 = %f, Lambda_2 = %f\n', lambda(1), lambda(2));
end

fprintf('-----------------------------------------------------\n');
fprintf('Summary of Lyapunov Exponents:\n');
for i = 1:length(n_values)
    fprintf('n = %d: Lambda_1 = %f, Lambda_2 = %f\n', ...
            n_values(i), lyapunov_exponents_results(i, 1), lyapunov_exponents_results(i, 2));
end

% --- Plotting Results ---
figure;
plot(n_values, lyapunov_exponents_results(:, 1), '-o', 'DisplayName', 'Lambda_1');
hold on;
plot(n_values, lyapunov_exponents_results(:, 2), '-x', 'DisplayName', 'Lambda_2');
title('Lyapunov Exponents of Hénon Map vs. Number of Iterations (n)');
xlabel('Number of Iterations (n)');
ylabel('Lyapunov Exponent');
legend('Location', 'southeast');
grid on;

% --- Comparison with previous problem (Part a) ---
% Note: Q1 used a different Hénon map definition (x_{n+1} = a - x_n^2 + b*y_n)
% and QR factorization method, resulting in λ₁ = 0.4348
% Q2 uses the standard Hénon map (x_{n+1} = 1 - a*x_n^2 + y_n) and Jacobian product method
lyapunov_prev_a_val = 0.4348; % From Q1 part (a) - different map definition

fprintf('\nComparison with result from part (a) of previous problem:\n');
fprintf('Result from previous problem (a): %f\n', lyapunov_prev_a_val);

% Find the closest lambda_1 to the previous result
[~, idx] = min(abs(lyapunov_exponents_results(:, 1) - lyapunov_prev_a_val));
fprintf('Closest Lambda_1 from current computation (at n = %d): %f\n', ...
        n_values(idx), lyapunov_exponents_results(idx, 1));

% Comment/explain/elaborate:
fprintf('\n--- Explanation and Elaboration ---\n');
fprintf('The plot shows how the calculated Lyapunov exponents change as the number of iterations (n) increases.\n');
fprintf('For chaotic systems like the Hénon map, the Lyapunov exponents should ideally converge to constant values\n');
fprintf('as n approaches infinity. We expect one positive exponent (indicating stretching/divergence) and one negative\n');
fprintf('exponent (indicating shrinking/convergence).\n');
fprintf('As n increases, the calculated Lyapunov exponents should stabilize. If the system is chaotic,\n');
fprintf('the largest Lyapunov exponent (Lambda_1) should be positive. For the Hénon map with a=1.4, b=0.3,\n');
fprintf('Lambda_1 is typically around 0.418, and Lambda_2 is around -1.619.\n');
fprintf('The comparison with the result from part (a) helps us assess the convergence of this method.\n');
fprintf('If the method in part (a) used a different approach (e.g., direct computation of the trace and determinant\n');
fprintf('of the Jacobian product, or the Benettin algorithm), we are looking to see if these two methods yield similar results for large n.\n');
fprintf('Any discrepancies for smaller n are expected as the limit n -> infinity is an approximation.\n');
fprintf('The convergence speed can depend on the initial point and the specific orbit being followed, though for truly\n');
fprintf('ergodic systems, the exponents are independent of the initial condition (given it starts on the attractor).\n');

% Add a horizontal line for the previous result on the plot
hold on;
plot(n_values, ones(size(n_values)) * lyapunov_prev_a_val, '--r', ...
     'DisplayName', sprintf('Previous (a) result: %.3f', lyapunov_prev_a_val));
legend('Location', 'southeast');

% Save the figure
print('lyapunov_convergence.png', '-dpng', '-r150');
fprintf('\nFigure saved as lyapunov_convergence.png\n');
