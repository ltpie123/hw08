% compute_lyapunov_QR_2D.m
% Computes Lyapunov exponents for a 2D discrete map using QR factorization.
%
% This function implements the Benettin algorithm with QR decomposition
% for computing Lyapunov exponents of 2D maps.
%
% Input:
%   map_func: Function handle for the map (takes P, returns P_next)
%   map_params: Cell array of parameters to pass to map_func
%   x0: Initial x-coordinate
%   y0: Initial y-coordinate
%   Ntrans: Number of transient iterations
%   Nit: Number of iterations for LE computation
%   epsilon: Separation for contraction (default: 1e-8)
%   plot_flag: Whether to plot convergence (default: false)
%
% Output:
%   LE: 2x1 vector containing the two Lyapunov exponents [lambda1, lambda2]
%   allLE: Matrix of LE values at intermediate steps (for plotting)
%   allt: Vector of iteration numbers at which LE was computed

function [LE, allLE, allt] = compute_lyapunov_QR_2D(map_func, map_params, x0, y0, Ntrans, Nit, epsilon, plot_flag)
    
    if nargin < 7
        epsilon = 1e-8;
    end
    if nargin < 8
        plot_flag = false;
    end
    
    % Initialize
    H = [x0; y0];
    sumLog = 0;
    allLE = [];
    allt = [];
    disp = 100; % Points to display for convergence
    fs = 20;
    
    if plot_flag
        figure; clf;
        set(gca, 'FontSize', fs);
    end
    
    % Transients
    for ii = 1:Ntrans
        H = map_func(H, map_params{:});
    end
    
    % Initial basis
    p0 = H;
    p1 = H + epsilon.*[1; 0];
    p2 = H + epsilon.*[0; 1];
    
    % Main loop
    for jj = 1:Nit
        H_p0 = map_func(p0, map_params{:});
        H_p1 = map_func(p1, map_params{:});
        H_p2 = map_func(p2, map_params{:});
        
        M = [H_p1-H_p0, H_p2-H_p0];
        [Q, R] = qr(M);
        sumLog = sumLog + log(abs(diag(R))./epsilon);
        
        if plot_flag && (mod(jj, Nit/disp) == 0)
            allt = [allt jj];
            allLE = [allLE sumLog/jj];
            plot(allt, allLE, 'o', [0 allt(end)], kron(allLE(:,end), ones(2,2)), 'k-')
            title(['LE: ', num2str(allLE(:,end)', 8)], 'FontSize', fs)
            xlabel('n', 'FontSize', fs);
            ylabel('LE', 'FontSize', fs);
            legend('\lambda_1', '\lambda_2', 'Location', 'best');
            grid on;
            drawnow;
        end
        
        p0 = H_p0;
        p1 = H_p0 + epsilon.*Q(:,1);
        p2 = H_p0 + epsilon.*Q(:,2);
    end
    
    LE = sumLog/Nit;
    
    if plot_flag && ~isempty(allLE)
        % Final plot
        plot(allt, allLE, 'o-');
        title(['LE: ', num2str(LE', 8)], 'FontSize', fs);
        xlabel('n', 'FontSize', fs);
        ylabel('LE', 'FontSize', fs);
        legend('\lambda_1', '\lambda_2', 'Location', 'best');
        grid on;
    end
end

