% Script: convergence_test.m
% Solves the IVP for various h and plots the error convergence

% Setup parameters
f = @(t, y) 1 - y + exp(2*t) * y^2;
tspan = [0, 0.9];
alpha = 0;

% Exact solution evaluated only at the final time t = 0.9
y_exact_final = exp(-0.9) * tan(exp(0.9) - 1);

% Define step sizes from 10^-1 down to 10^-9
h_vals = 10.^(-1:-1:-9);
errors = zeros(size(h_vals));

% Loop over each step size
for i = 1:length(h_vals)
    h = h_vals(i);
    N = round((tspan(2) - tspan(1)) / h);

    % Call the memory-efficient solver
    w_final = my_rk4_final(f, tspan, alpha, N);

    % Calculate and store the final absolute error
    errors(i) = abs(y_exact_final - w_final);
end

% Generate the Log-Log Plot
figure('Visible', 'off'); % Do not attempt to open a window on the cluster
loglog(h_vals, errors, '-o', 'LineWidth', 2, 'DisplayName', 'RK4 Error');
hold on;

% Add the theoretical O(h^4) reference line
ref_line = h_vals.^4;
loglog(h_vals, ref_line, '--r', 'LineWidth', 1.5, 'DisplayName', '\mathcal{O}(h^4) Reference');

% Formatting the plot
set(gca, 'XDir', 'reverse'); % Standard practice to show h decreasing to the right
xlabel('Step Size (h)');
ylabel('Absolute Error at t=0.9');
title('RK4 Convergence Verification');
legend('Location', 'best');
grid on;

% Save the plot to the cluster directory
saveas(gcf, 'rk4_convergence_plot.png');


%I have attached the table as a jpg file.

%Convergence Verification:
%The generated log-log plot of the global truncation error at $t=0.9$ versus
%the step size h visually verifies the theoretical convergence rate of the 
%RK4 method. For step sizes between h=10^{-1} and roughly h=10^{-6}, 
%the numerical error decreases linearly on the logarithmic scale. 
%Furthermore, the slope of this data perfectly parallels the 
%reference line y = h^4. Because a slope of 4 on a log-log plot indicates
%a proportional relationship of Error  is proportional to h^4, this confirms that our
%implemented method achieves {O}(h^4) convergence.

%I have attached the table as a jpg file.


%As step sizes are reduced past $h=10^{-7}$ down to $h=10^{-9}$, the plot
% deviates from the theoretical $\mathcal{O}(h^4)$ line. The error stops 
% decreasing and begins to behave erratically. This is not a failure of 
% the mathematical algorithm, but a limitation of machine precision. 
% At these microscopic step sizes, the finite precision of floating-point
% arithmetic (round-off error) becomes larger than the mathematical
% truncation error. 