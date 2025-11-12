% Generate all 3 attractor plots efficiently
% This script generates all attractors in one go

format compact;

% Parameters
a = 1.17;
Species_map = @(P) [a*(P(1) + P(2) + P(3) + 1)*P(1)*(1 - P(1));
                    a*(P(1) + P(2) + P(3) + 1)*P(2)*(1 - P(2));
                    a*(P(1) + P(2) + P(3) + 1)*P(3)*(1 - P(3))];

Ntrans = 1000;
Nplot = 3000;  % Balanced between detail and speed

% Initial conditions for all 3 attractors
% Using TINY perturbations (0.00001) to stay in same basin
all_ICs = {
    [0.100000, 0.100000, 0.100000;  % Attractor 1
     0.100001, 0.100000, 0.100000;
     0.100000, 0.100001, 0.100000],

    [0.500000, 0.200000, 0.300000;  % Attractor 2
     0.500001, 0.200000, 0.300000;
     0.500000, 0.200001, 0.300000],

    [0.300000, 0.600000, 0.100000;  % Attractor 3
     0.300001, 0.600000, 0.100000;
     0.300000, 0.600001, 0.100000]
};

colors = {'k', 'r', 'b'};  % black, red, blue
filenames = {'../figures/attractor1.pdf', '../figures/attractor2.pdf', '../figures/attractor3.pdf'};

for att_num = 1:3
    fprintf('\n=== Processing Attractor %d ===\n', att_num);

    ICs = all_ICs{att_num};

    fprintf('Computing trajectories...\n');
    % Pre-compute all trajectories
    all_trajectories = cell(3,1);
    for traj = 1:3
        H = ICs(traj,:)';
        trajectory = zeros(3, Nplot);

        % Transients
        for ii = 1:Ntrans
            H = Species_map(H);
        end

        % Collect trajectory points
        for ii = 1:Nplot
            H = Species_map(H);
            trajectory(:,ii) = H;
        end

        all_trajectories{traj} = trajectory;
    end

    fprintf('Plotting...\n');
    figure(att_num); clf;
    hold on
    for traj = 1:3
        trajectory = all_trajectories{traj};
        plot3(trajectory(1,:), trajectory(2,:), trajectory(3,:), [colors{traj} '.'], 'MarkerSize', 1.5)
    end
    hold off

    xlabel('x_n', 'FontSize', 14)
    ylabel('y_n', 'FontSize', 14)
    zlabel('z_n', 'FontSize', 14)
    grid on
    view(45, 30)
    axis tight
    set(gca, 'FontSize', 12)

    fprintf('Exporting PDF (be patient, may take 30-60s)...\n');
    tic;
    print(filenames{att_num}, '-dpdf', '-r150');
    elapsed = toc;
    fprintf('Done! Saved as %s (took %.1f seconds)\n', filenames{att_num}, elapsed);
end

fprintf('\n=== All attractors generated successfully! ===\n');