% main.m
% Main script to compute Lyapunov exponents for Hénon map, Ikeda map,
% and 3-species symbiotic interaction map using QR factorization method.
%
% This script organizes all computations in a structured manner similar to Q2.

clear; clc; close all;

% ============================================================================
% Computational Parameters
% ============================================================================
Ntrans = 1000;  % Number of transient iterations
Nit = 1000;     % Number of iterations for LE computation
epsilon = 1e-8; % Separation for contraction

fprintf('====================================================================\n');
fprintf('Lyapunov Exponents Computation using QR Factorization Method\n');
fprintf('====================================================================\n\n');

% ============================================================================
% Part (a): Hénon Map
% ============================================================================
fprintf('--- Part (a): Hénon Map ---\n');

% Hénon map parameters
a_henon = 1.4;
b_henon = 0.3;

% Initial conditions
x0_henon = 0.1;
y0_henon = 0.1;

fprintf('Parameters: a = %.2f, b = %.2f\n', a_henon, b_henon);
fprintf('Initial Conditions: x0 = %.4f, y0 = %.4f\n', x0_henon, y0_henon);
fprintf('Computing...\n');

% Compute Lyapunov exponents
[LE_henon, allLE_henon, allt_henon] = compute_lyapunov_QR_2D(@henon_map_q1, ...
    {a_henon, b_henon}, x0_henon, y0_henon, Ntrans, Nit, epsilon, true);

% Plot and save
figure(1); clf;
plot(allt_henon, allLE_henon, 'o-');
title(['Hénon Map - LE: ', num2str(LE_henon', 8)], 'FontSize', 20);
xlabel('n', 'FontSize', 16);
ylabel('LE', 'FontSize', 16);
legend('\lambda_1', '\lambda_2', 'Location', 'best');
grid on;
print('figures/henon_lyapunov.png', '-dpng', '-r150');
fprintf('Figure saved as figures/henon_lyapunov.png\n');

% Display results
fprintf('\nLyapunov Exponents:\n');
fprintf('  lambda1 = %.6f\n', LE_henon(1));
fprintf('  lambda2 = %.6f\n', LE_henon(2));
fprintf('  Sum = %.6f\n', sum(LE_henon));
fprintf('\n');

% ============================================================================
% Part (b): Ikeda Map
% ============================================================================
fprintf('--- Part (b): Ikeda Map ---\n');

% Ikeda map parameters
R = 1;
C1 = 0.4;
C2 = 0.9;
C3 = 6;

% Initial conditions
x0_ikeda = 0.1;
y0_ikeda = 0.1;

fprintf('Parameters: R = %.2f, C1 = %.2f, C2 = %.2f, C3 = %.2f\n', R, C1, C2, C3);
fprintf('Initial Conditions: x0 = %.4f, y0 = %.4f\n', x0_ikeda, y0_ikeda);
fprintf('Computing...\n');

% Compute Lyapunov exponents
[LE_ikeda, allLE_ikeda, allt_ikeda] = compute_lyapunov_QR_2D(@ikeda_map, ...
    {R, C1, C2, C3}, x0_ikeda, y0_ikeda, Ntrans, Nit, epsilon, true);

% Plot and save
figure(2); clf;
plot(allt_ikeda, allLE_ikeda, 'o-');
title(['Ikeda Map - LE: ', num2str(LE_ikeda', 8)], 'FontSize', 20);
xlabel('n', 'FontSize', 16);
ylabel('LE', 'FontSize', 16);
legend('\lambda_1', '\lambda_2', 'Location', 'best');
grid on;
print('figures/ikeda_lyapunov.png', '-dpng', '-r150');
fprintf('Figure saved as figures/ikeda_lyapunov.png\n');

% Display results
fprintf('\nLyapunov Exponents:\n');
fprintf('  lambda1 = %.6f\n', LE_ikeda(1));
fprintf('  lambda2 = %.6f\n', LE_ikeda(2));
fprintf('  Sum = %.6f\n', sum(LE_ikeda));
fprintf('\n');

% ============================================================================
% Part (c): 3-Species Symbiotic Interaction Map
% ============================================================================
fprintf('--- Part (c): 3-Species Symbiotic Interaction Map ---\n');

% 3-species map parameter
a_species = 1.17;

% Initial conditions for three attractors
ICs = [0.1, 0.1, 0.1;    % Attractor 1
       0.5, 0.2, 0.3;    % Attractor 2
       0.3, 0.6, 0.1];   % Attractor 3

LE_species = zeros(3, 3);  % [3 attractors, 3 exponents]

for att = 1:3
    fprintf('\n  Attractor %d:\n', att);
    fprintf('  Initial Conditions: x0 = %.2f, y0 = %.2f, z0 = %.2f\n', ...
        ICs(att,1), ICs(att,2), ICs(att,3));
    fprintf('  Computing...\n');
    
    % Compute Lyapunov exponents
    [LE_species(att,:), allLE_species, allt_species, trajectory] = compute_lyapunov_QR_3D(@species_map, ...
        {a_species}, ICs(att,1), ICs(att,2), ICs(att,3), Ntrans, Nit, epsilon, true);
    
    % Plot and save (function already creates the plot, just save it)
    if ~isempty(allLE_species)
        figure(2+att);
        filename = sprintf('figures/3species_attractor%d.png', att);
        print(filename, '-dpng', '-r150');
        fprintf('  Figure saved as %s\n', filename);
    end
    
    % Display results
    fprintf('  Lyapunov Exponents:\n');
    fprintf('    lambda1 = %.6f\n', LE_species(att,1));
    fprintf('    lambda2 = %.6f\n', LE_species(att,2));
    fprintf('    lambda3 = %.6f\n', LE_species(att,3));
    fprintf('    Sum = %.6f\n', sum(LE_species(att,:)));
end

fprintf('\n====================================================================\n');
fprintf('All computations complete!\n');
fprintf('====================================================================\n');

