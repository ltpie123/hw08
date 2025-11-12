% Computation of Lyapunov Exponents for a discrete
% dyn. syst. using QR factorization - 3D System
% 3-Species Symbiotic Interaction Map
%
% NOTE: This is a standalone script. For organized execution, use main.m
% which calls compute_lyapunov_QR_3D() and species_map() functions.
%
% Map definition:
% x_{n+1} = a(x_n + y_n + z_n + 1) x_n (1 - x_n)
% y_{n+1} = a(x_n + y_n + z_n + 1) y_n (1 - y_n)
% z_{n+1} = a(x_n + y_n + z_n + 1) z_n (1 - z_n)

format compact;

% Parameters
Ntrans = 1000; % transients
Nit = 1000; % number of iterations
disp = 100; % points to display for convergence
fs = 20;

% 3-species symbiotic map parameter
a = 1.17;

% Define 3-species symbiotic map
Species_map = @(P) [a*(P(1) + P(2) + P(3) + 1)*P(1)*(1 - P(1));
                    a*(P(1) + P(2) + P(3) + 1)*P(2)*(1 - P(2));
                    a*(P(1) + P(2) + P(3) + 1)*P(3)*(1 - P(3))];

% Separation for contraction
epsilon = 1e-8;

% Initial conditions - Attractor 1
x0 = 0.1;
y0 = 0.1;
z0 = 0.1;

H = [x0; y0; z0];
sumLog = 0;
allLE = [];
allt = [];
trajectory = [];
figure(1); clf;

%Transients
for ii = 1:Ntrans
    H = Species_map(H);
end

% Initial basis (3 orthogonal vectors)
p0 = H;
p1 = H + epsilon.*[1; 0; 0];
p2 = H + epsilon.*[0; 1; 0];
p3 = H + epsilon.*[0; 0; 1];

% Main loop
for jj = 1:Nit
    H_p0 = Species_map(p0);
    H_p1 = Species_map(p1);
    H_p2 = Species_map(p2);
    H_p3 = Species_map(p3);

    M = [H_p1-H_p0, H_p2-H_p0, H_p3-H_p0];
    [Q, R] = qr(M);
    sumLog = sumLog + log(abs(diag(R))./epsilon);

    % Store trajectory for plotting
    trajectory = [trajectory, H_p0];

    if(mod(jj, Nit/disp) == 0)
        allt = [allt jj];
        allLE = [allLE sumLog/jj];
        subplot(1,2,1)
        plot(allt, allLE, 'o', [0 allt(end)], kron(allLE(:,end), ones(2,2)), 'k-')
        title(['LE: ', num2str(allLE(:,end)', 8)], 'FontSize', fs)
        xlabel('n', 'FontSize', fs);
        ylabel('LE', 'FontSize', fs);
        legend('\lambda_1', '\lambda_2', '\lambda_3', 'Location', 'best')
        grid on;

        % Plot 3D trajectory
        subplot(1,2,2)
        plot3(trajectory(1,:), trajectory(2,:), trajectory(3,:), 'b.', 'MarkerSize', 1)
        xlabel('x', 'FontSize', fs);
        ylabel('y', 'FontSize', fs);
        zlabel('z', 'FontSize', fs)
        title('3D Attractor', 'FontSize', fs)
        grid on
        view(45, 30)
        drawnow
    end

    p0 = H_p0;
    p1 = H_p0 + epsilon.*Q(:,1);
    p2 = H_p0 + epsilon.*Q(:,2);
    p3 = H_p0 + epsilon.*Q(:,3);
end

LE = sumLog/Nit;

% Final plots
subplot(1,2,1)
plot(allt, allLE, 'o-')
title(['LE: ', num2str(LE', 8)], 'FontSize', fs)
xlabel('n', 'FontSize', fs);
ylabel('LE', 'FontSize', fs)
legend('\lambda_1', '\lambda_2', '\lambda_3', 'Location', 'best')
grid on

subplot(1,2,2)
plot3(trajectory(1,:), trajectory(2,:), trajectory(3,:), 'b.', 'MarkerSize', 2)
xlabel('x', 'FontSize', fs);
ylabel('y', 'FontSize', fs);
zlabel('z', 'FontSize', fs)
title(sprintf('3D Attractor (IC: %.2f, %.2f, %.2f)', x0, y0, z0), 'FontSize', fs)
grid on
view(45, 30)

% Save the figure
print('3species_attractor1.png', '-dpng', '-r150');
fprintf('Figure saved as 3species_attractor1.png\n');

% Display results
fprintf('\n=== 3-Species Symbiotic Map - Attractor 1 ===\n');
fprintf('Parameter: a = %.2f\n', a);
fprintf('Initial Conditions: x0 = %.4f, y0 = %.4f, z0 = %.4f\n', x0, y0, z0);
fprintf('\nLyapunov Exponents:\n');
fprintf('lambda1 = %.6f\n', LE(1));
fprintf('lambda2 = %.6f\n', LE(2));
fprintf('lambda3 = %.6f\n', LE(3));
fprintf('Sum = %.6f\n', sum(LE));
fprintf('\n');
