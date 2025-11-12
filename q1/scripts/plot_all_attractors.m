% Plot all 3 attractors from the 3-species symbiotic map
% This creates a visual comparison

format compact;

% Parameters
a = 1.17;
Species_map = @(P) [a*(P(1) + P(2) + P(3) + 1)*P(1)*(1 - P(1));
                    a*(P(1) + P(2) + P(3) + 1)*P(2)*(1 - P(2));
                    a*(P(1) + P(2) + P(3) + 1)*P(3)*(1 - P(3))];

Ntrans = 1000;
Nplot = 5000;  % More points for better visualization

% Initial conditions for 3 attractors
ICs = [0.1, 0.1, 0.1;
       0.5, 0.2, 0.3;
       0.3, 0.6, 0.1];

colors = {'b', 'r', 'g'};
figure(1); clf;

for att = 1:3
    % Initialize
    H = ICs(att,:)';
    trajectory = zeros(3, Nplot);

    % Transients
    for ii = 1:Ntrans
        H = Species_map(H);
    end

    % Collect trajectory
    for ii = 1:Nplot
        H = Species_map(H);
        trajectory(:,ii) = H;
    end

    % Plot in separate subplots
    subplot(2,2,att)
    plot3(trajectory(1,:), trajectory(2,:), trajectory(3,:), [colors{att} '.'], 'MarkerSize', 1)
    xlabel('x'); ylabel('y'); zlabel('z')
    title(sprintf('Attractor %d (IC: %.1f, %.1f, %.1f)', att, ICs(att,1), ICs(att,2), ICs(att,3)))
    grid on
    view(45, 30)
    axis tight
end

% Plot all together
subplot(2,2,4)
hold on
for att = 1:3
    % Initialize
    H = ICs(att,:)';
    trajectory = zeros(3, Nplot);

    % Transients
    for ii = 1:Ntrans
        H = Species_map(H);
    end

    % Collect trajectory
    for ii = 1:Nplot
        H = Species_map(H);
        trajectory(:,ii) = H;
    end

    plot3(trajectory(1,:), trajectory(2,:), trajectory(3,:), [colors{att} '.'], 'MarkerSize', 1)
end
hold off
xlabel('x'); ylabel('y'); zlabel('z')
title('All 3 Attractors Together')
legend('Attractor 1', 'Attractor 2', 'Attractor 3', 'Location', 'northeastoutside')
grid on
view(45, 30)
axis tight

% Save as PDF
print('../figures/3species_all_attractors.pdf', '-dpdf', '-r150');
fprintf('Figure saved as figures/3species_all_attractors.pdf\n');
