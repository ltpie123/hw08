% compute_lyapunov_QR_3D.m
% Computes Lyapunov exponents for a 3D discrete map using QR factorization.
%
% This function implements the Benettin algorithm with QR decomposition
% for computing Lyapunov exponents of 3D maps.
%
% Input:
%   map_func: Function handle for the map (takes P, returns P_next)
%   map_params: Cell array of parameters to pass to map_func
%   x0: Initial x-coordinate
%   y0: Initial y-coordinate
%   z0: Initial z-coordinate
%   Ntrans: Number of transient iterations
%   Nit: Number of iterations for LE computation
%   epsilon: Separation for contraction (default: 1e-8)
%   plot_flag: Whether to plot convergence (default: false)
%
% Output:
%   LE: 3x1 vector containing the three Lyapunov exponents [lambda1, lambda2, lambda3]
%   allLE: Matrix of LE values at intermediate steps (for plotting)
%   allt: Vector of iteration numbers at which LE was computed
%   trajectory: 3xNit matrix of trajectory points

function [LE, allLE, allt, trajectory] = compute_lyapunov_QR_3D(map_func, map_params, x0, y0, z0, Ntrans, Nit, epsilon, plot_flag)
    
    if nargin < 8
        epsilon = 1e-8;
    end
    if nargin < 9
        plot_flag = false;
    end
    
    % Initialize
    H = [x0; y0; z0];
    sumLog = 0;
    allLE = [];
    allt = [];
    trajectory = [];
    trajectories = cell(3,1);  % Store three trajectories for three colors
    disp = 100; % Points to display for convergence
    fs = 20;
    
    if plot_flag
        figure; clf;
    end
    
    % Transients
    for ii = 1:Ntrans
        H = map_func(H, map_params{:});
    end
    
    % Initial basis (3 orthogonal vectors)
    p0 = H;
    p1 = H + epsilon.*[1; 0; 0];
    p2 = H + epsilon.*[0; 1; 0];
    p3 = H + epsilon.*[0; 0; 1];
    
    % Initialize three trajectories from nearby initial conditions
    % These will be colored differently to represent the three lambda directions
    offset = 0.001;  % Small offset for nearby trajectories
    H1 = H + offset.*[1; 0; 0];  % First trajectory (lambda1 direction)
    H2 = H + offset.*[0; 1; 0];  % Second trajectory (lambda2 direction)
    H3 = H + offset.*[0; 0; 1];  % Third trajectory (lambda3 direction)
    
    trajectories{1} = [];
    trajectories{2} = [];
    trajectories{3} = [];
    
    % Main loop
    for jj = 1:Nit
        H_p0 = map_func(p0, map_params{:});
        H_p1 = map_func(p1, map_params{:});
        H_p2 = map_func(p2, map_params{:});
        H_p3 = map_func(p3, map_params{:});
        
        M = [H_p1-H_p0, H_p2-H_p0, H_p3-H_p0];
        [Q, R] = qr(M);
        sumLog = sumLog + log(abs(diag(R))./epsilon);
        
        % Store trajectory for plotting (main trajectory)
        trajectory = [trajectory, H_p0];
        
        % Evolve the three colored trajectories
        H1 = map_func(H1, map_params{:});
        H2 = map_func(H2, map_params{:});
        H3 = map_func(H3, map_params{:});
        
        trajectories{1} = [trajectories{1}, H1];
        trajectories{2} = [trajectories{2}, H2];
        trajectories{3} = [trajectories{3}, H3];
        
        if plot_flag && (mod(jj, Nit/disp) == 0)
            allt = [allt jj];
            allLE = [allLE sumLog/jj];
            subplot(1,2,1)
            plot(allt, allLE, 'o', [0 allt(end)], kron(allLE(:,end), ones(2,2)), 'k-')
            title(['LE: ', num2str(allLE(:,end)', 8)], 'FontSize', fs)
            xlabel('n', 'FontSize', fs);
            ylabel('LE', 'FontSize', fs);
            legend('\lambda_1', '\lambda_2', '\lambda_3', 'Location', 'best')
            grid on;
            
            % Plot 3D trajectory with three colors (one for each lambda)
            subplot(1,2,2)
            cla;  % Clear previous plot
            hold on
            colors = {'k', 'r', 'b'};  % black, red, blue for lambda1, lambda2, lambda3
            for traj_idx = 1:3
                if ~isempty(trajectories{traj_idx}) && size(trajectories{traj_idx}, 2) > 0
                    plot3(trajectories{traj_idx}(1,:), trajectories{traj_idx}(2,:), ...
                          trajectories{traj_idx}(3,:), [colors{traj_idx} '.'], 'MarkerSize', 1.5)
                end
            end
            hold off
            xlabel('x', 'FontSize', fs);
            ylabel('y', 'FontSize', fs);
            zlabel('z', 'FontSize', fs)
            title('3D Attractor', 'FontSize', fs)
            legend('\lambda_1', '\lambda_2', '\lambda_3', 'Location', 'best')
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
    
    if plot_flag && ~isempty(allLE)
        % Final plots
        subplot(1,2,1)
        plot(allt, allLE, 'o-')
        title(['LE: ', num2str(LE', 8)], 'FontSize', fs)
        xlabel('n', 'FontSize', fs);
        ylabel('LE', 'FontSize', fs)
        legend('\lambda_1', '\lambda_2', '\lambda_3', 'Location', 'best')
        grid on
        
        subplot(1,2,2)
        cla;  % Clear previous plot
        hold on
        colors = {'k', 'r', 'b'};  % black, red, blue for lambda1, lambda2, lambda3
        for traj_idx = 1:3
            if ~isempty(trajectories{traj_idx}) && size(trajectories{traj_idx}, 2) > 0
                plot3(trajectories{traj_idx}(1,:), trajectories{traj_idx}(2,:), ...
                      trajectories{traj_idx}(3,:), [colors{traj_idx} '.'], 'MarkerSize', 2)
            end
        end
        hold off
        xlabel('x', 'FontSize', fs);
        ylabel('y', 'FontSize', fs);
        zlabel('z', 'FontSize', fs)
        title(sprintf('3D Attractor (IC: %.2f, %.2f, %.2f)', x0, y0, z0), 'FontSize', fs)
        legend('\lambda_1', '\lambda_2', '\lambda_3', 'Location', 'best')
        grid on
        view(45, 30)
    end
end

