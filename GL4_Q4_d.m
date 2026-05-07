% Script for Question 4(d): Right Half-Plane Stability Analysis
clear; clc; clf;

% --- 1. Plotting the Stability Region and the Point ---
x = linspace(-3.5, 1.5, 400);
y = linspace(-3.5, 3.5, 400);
[X, Y] = meshgrid(x, y);
Z = X + 1i*Y; 

% RK4 Stability Polynomial
Q = 1 + Z + (1/2)*Z.^2 + (1/6)*Z.^3 + (1/24)*Z.^4;

figure(1);
subplot(1, 2, 1);
contourf(X, Y, abs(Q), [1 1], 'LineWidth', 2, 'LineColor', 'b'); hold on;
xline(0, 'k-'); yline(0, 'k-'); 

% Define and plot the specific point
lambda = 1 + 20i;
h = 0.1;
z_point = h * lambda;
plot(real(z_point), imag(z_point), 'ro', 'MarkerSize', 8, 'MarkerFaceColor', 'r');
text(real(z_point)+0.1, imag(z_point)-0.2, 'h\lambda = 0.1 + 2i', 'FontSize', 10);

title('RK4 Stability Region');
xlabel('Re(h\lambda)'); ylabel('Im(h\lambda)');
axis equal; axis([-3.5 1.5 -3.5 3.5]); grid on;

% --- 2. Numerical Simulation vs Exact Solution ---
f = @(t, y) lambda * y;
tspan = [0, 5];
alpha = 1;
N = round((tspan(2) - tspan(1)) / h);

% Run RK4 simulation
[t_num, w_num] = my_rk4(f, tspan, alpha, N);

% Calculate Exact Solution
t_exact = linspace(0, 5, 500)';
y_exact = exp((1 + 20i) * t_exact);

subplot(1, 2, 2);
% Plot the real parts for comparison
plot(t_exact, real(y_exact), '-k', 'LineWidth', 1.5); hold on;
plot(t_num, real(w_num), '-ro', 'LineWidth', 1.5);

title('Exact vs Numerical (Real Part)');
xlabel('Time (t)'); ylabel('Re(y)');
legend('Exact (Grows)', 'RK4 (Decays to 0)', 'Location', 'best');
grid on;