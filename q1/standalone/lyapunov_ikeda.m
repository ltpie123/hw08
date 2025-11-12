% Computation of Lyapunov Exponents for a discrete
% dyn. syst. using QR factorization
% Ikeda Map
%
% NOTE: This is a standalone script. For organized execution, use main.m
% which calls compute_lyapunov_QR_2D() and ikeda_map() functions.
%
% Map definition:
% x_{n+1} = R + C2*(x_n*cos(τ) - y_n*sin(τ))
% y_{n+1} = C2*(x_n*sin(τ) + y_n*cos(τ))
% where: τ = C1 - C3/(1 + x_n^2 + y_n^2)

format compact;

% Parameters
Ntrans = 1000; % transients
Nit = 1000; % number of iterations
disp = 100; % points to display for convergence
fs = 20;

% Ikeda map parameters
R = 1;
C1 = 0.4;
C2 = 0.9;
C3 = 6;

% Define Ikeda map (column vector)
Ikeda_map = @(P) [R + C2*(P(1)*cos(C1 - C3/(1 + P(1)^2 + P(2)^2)) - P(2)*sin(C1 - C3/(1 + P(1)^2 + P(2)^2)));
                  C2*(P(1)*sin(C1 - C3/(1 + P(1)^2 + P(2)^2)) + P(2)*cos(C1 - C3/(1 + P(1)^2 + P(2)^2)))];

% Separation for contraction
epsilon = 1e-8;

% Initial conditions
x0 = 0.1;
y0 = 0.1;
H = [x0; y0];

sumLog = 0;
allLE = [];
allt = [];
figure(1); clf;
set(gca, 'FontSize', fs);

% Transients
for ii = 1:Ntrans
    H = Ikeda_map(H);
end

% Initial basis
p0 = H;
p1 = H + epsilon.*[1; 0];
p2 = H + epsilon.*[0; 1];

% Main loop
for jj = 1:Nit
    H_p0 = Ikeda_map(p0);
    H_p1 = Ikeda_map(p1);
    H_p2 = Ikeda_map(p2);

    M = [H_p1-H_p0, H_p2-H_p0];
    [Q, R] = qr(M);
    sumLog = sumLog + log(abs(diag(R))./epsilon);

    if(mod(jj, Nit/disp) == 0)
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

% Final plot
plot(allt, allLE, 'o-');
title(['LE: ', num2str(LE', 8)], 'FontSize', fs);
xlabel('n', 'FontSize', fs);
ylabel('LE', 'FontSize', fs);
legend('\lambda_1', '\lambda_2', 'Location', 'best');
grid on;

% Save the figure
print('ikeda_lyapunov.png', '-dpng', '-r150');
fprintf('Figure saved as ikeda_lyapunov.png\n');

% Display results
fprintf('\n=== Ikeda Map ===\n');
fprintf('Parameters: R = %.2f, C1 = %.2f, C2 = %.2f, C3 = %.2f\n', R, C1, C2, C3);
fprintf('Initial Conditions: x0 = %.4f, y0 = %.4f\n', x0, y0);
fprintf('\nLyapunov Exponents:\n');
fprintf('lambda1 = %.6f\n', LE(1));
fprintf('lambda2 = %.6f\n', LE(2));
fprintf('Sum = %.6f\n', sum(LE));
fprintf('\n');
