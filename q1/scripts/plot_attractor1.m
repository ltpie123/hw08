% Plot Attractor 1 with 3 nearby initial conditions
% Matches the style of the example PDFs

format compact;

% Parameters
a = 1.17;
Species_map = @(P) [a*(P(1) + P(2) + P(3) + 1)*P(1)*(1 - P(1));
                    a*(P(1) + P(2) + P(3) + 1)*P(2)*(1 - P(2));
                    a*(P(1) + P(2) + P(3) + 1)*P(3)*(1 - P(3))];

Ntrans = 1000;
Nplot = 5000;  % Reduced for faster rendering and stable PDF export

% Three VERY nearby initial conditions for Attractor 1 (same basin)
ICs = [0.100, 0.100, 0.100;
       0.101, 0.100, 0.100;
       0.100, 0.101, 0.100];

colors = {'k', 'r', 'b'};  % black, red, blue

fprintf('Computing trajectories...\n');
% Pre-compute all trajectories
all_trajectories = cell(3,1);
for traj = 1:3
    fprintf('  Trajectory %d/%d...\n', traj, 3);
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
figure(1); clf;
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

% Export as PDF with explicit settings to prevent freezing
fprintf('Exporting PDF (this may take 30-60 seconds)...\n');
try
    print('../figures/attractor1.pdf', '-dpdf', '-r150');
    fprintf('Successfully saved as figures/attractor1.pdf\n');
catch ME
    fprintf('Warning: PDF export failed. Trying alternative method...\n');
    % Alternative: save as figure first, then export
    saveas(gcf, '../figures/attractor1.fig');
    print('../figures/attractor1.pdf', '-dpdf');
    fprintf('Saved as figures/attractor1.pdf (using alternative method)\n');
end