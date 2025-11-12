% Parameter study for 3-species symbiotic map
% Study what happens to attractors as a varies from 0.5 to 1.5

format compact;

% Parameter range
a_values = 0.5:0.02:1.5;  % 51 values
n_params = length(a_values);

% Initial conditions for the 3 attractors (at a=1.17)
ICs = [0.1, 0.1, 0.1;    % Attractor 1
       0.5, 0.2, 0.3;    % Attractor 2
       0.3, 0.6, 0.1];   % Attractor 3

% Computational parameters
Ntrans = 1000;
Nit = 1000;
epsilon = 1e-8;

% Storage for Lyapunov exponents
LE_results = zeros(n_params, 3, 3);  % [n_params, 3 attractors, 3 exponents]

fprintf('Starting parameter study from a=%.2f to a=%.2f\n', a_values(1), a_values(end));
fprintf('This will take several minutes...\n\n');

for idx = 1:n_params
    a = a_values(idx);

    if mod(idx, 5) == 0
        fprintf('Progress: a = %.2f (%.0f%%)\n', a, 100*idx/n_params);
    end

    Species_map = @(P) [a*(P(1) + P(2) + P(3) + 1)*P(1)*(1 - P(1));
                        a*(P(1) + P(2) + P(3) + 1)*P(2)*(1 - P(2));
                        a*(P(1) + P(2) + P(3) + 1)*P(3)*(1 - P(3))];

    % Compute LE for each attractor IC
    for att = 1:3
        H = ICs(att,:)';
        sumLog = 0;

        % Transients
        for ii = 1:Ntrans
            H = Species_map(H);
            % Check for numerical issues
            if any(isnan(H)) || any(isinf(H))
                LE_results(idx, att, :) = NaN;
                break;
            end
        end

        if any(isnan(LE_results(idx, att, :)))
            continue;
        end

        % Initial basis
        p0 = H;
        p1 = H + epsilon.*[1;0;0];
        p2 = H + epsilon.*[0;1;0];
        p3 = H + epsilon.*[0;0;1];

        % Main loop
        for jj = 1:Nit
            H_p0 = Species_map(p0);
            H_p1 = Species_map(p1);
            H_p2 = Species_map(p2);
            H_p3 = Species_map(p3);

            M = [H_p1-H_p0, H_p2-H_p0, H_p3-H_p0];
            [Q,R] = qr(M);
            sumLog = sumLog + log(abs(diag(R))./epsilon);

            p0 = H_p0;
            p1 = H_p0 + epsilon.*Q(:,1);
            p2 = H_p0 + epsilon.*Q(:,2);
            p3 = H_p0 + epsilon.*Q(:,3);
        end

        LE = sumLog/Nit;
        LE_results(idx, att, :) = LE;
    end
end

fprintf('\n=== Parameter study complete! ===\n\n');

% Plot results
figure(1); clf;
colors = {'b', 'r', 'g'};
attractor_names = {'Attractor 1 (0.1,0.1,0.1)', 'Attractor 2 (0.5,0.2,0.3)', 'Attractor 3 (0.3,0.6,0.1)'};

for att = 1:3
    subplot(3,1,att)
    hold on
    plot(a_values, squeeze(LE_results(:,att,1)), 'k-', 'LineWidth', 1.5)
    plot(a_values, squeeze(LE_results(:,att,2)), 'r-', 'LineWidth', 1.5)
    plot(a_values, squeeze(LE_results(:,att,3)), 'b-', 'LineWidth', 1.5)
    plot([a_values(1) a_values(end)], [0 0], 'k--', 'LineWidth', 0.5)
    plot([1.17 1.17], ylim, 'g--', 'LineWidth', 1)  % Mark a=1.17
    hold off
    xlabel('Parameter a', 'FontSize', 12)
    ylabel('Lyapunov Exponents', 'FontSize', 12)
    title(attractor_names{att}, 'FontSize', 12)
    legend('\lambda_1', '\lambda_2', '\lambda_3', 'Location', 'best')
    grid on
end

% Save the figure
print('../figures/parameter_study_3species.pdf', '-dpdf', '-r150');
fprintf('Figure saved as figures/parameter_study_3species.pdf\n');

% Save data
save('../data/parameter_study_data.mat', 'a_values', 'LE_results', 'ICs');
fprintf('Saved data to data/parameter_study_data.mat\n');

% Print summary for a=1.17
[~, idx_117] = min(abs(a_values - 1.17));
fprintf('\n=== Summary at a=1.17 ===\n');
for att = 1:3
    fprintf('Attractor %d: lambda = [%.4f, %.4f, %.4f], sum = %.4f\n', ...
            att, LE_results(idx_117,att,1), LE_results(idx_117,att,2), ...
            LE_results(idx_117,att,3), sum(LE_results(idx_117,att,:)));
end