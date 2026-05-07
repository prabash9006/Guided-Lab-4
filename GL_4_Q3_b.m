% Script: run_q3_chemostat.m
% Simulates the cell production in a chemostat using RK4

clear; clc; clf;

% 1. Define the System of ODEs
% y(1) = s (substrate), y(2) = x (cells)
f = @(t, y) [
    1 - y(1) - (16 * y(1) * y(2)) / (0.25 + y(1));
    (16 * y(1) * y(2)) / (0.25 + y(1)) - y(2)
    ];

% 2. Define Parameters
tspan = [0, 12];
alpha = [0.5; 0.02]; % s(0)=0.5, x(0)=0.02

% --- Run for Part 3(b): h = 0.05 ---
h1 = 0.05;
N1 = round((tspan(2) - tspan(1)) / h1);
[t1, w1] = my_rk4(f, tspan, alpha, N1);
s1 = w1(:, 1);
x1 = w1(:, 2);

% --- Run for Part 3(c): h = 0.06 ---
h2 = 0.06;
N2 = round((tspan(2) - tspan(1)) / h2);
[t2, w2] = my_rk4(f, tspan, alpha, N2);
s2 = w2(:, 1);
x2 = w2(:, 2);

% 3. Plotting the Results
figure('Position', [100, 100, 900, 400]);

% Subplot for 3(b)
subplot(1, 2, 1);
plot(t1, s1, '-b', 'LineWidth', 1.5); hold on;
plot(t1, x1, '-r', 'LineWidth', 1.5);
title('Part 3(b): Numerically Stable (h = 0.05)');
xlabel('Time (t)'); ylabel('Concentration');
legend('Substrate (s)', 'Cells (x)', 'Location', 'best');
grid on;

% Subplot for 3(c)
subplot(1, 2, 2);
plot(t2, s2, '-b', 'LineWidth', 1.5); hold on;
plot(t2, x2, '-r', 'LineWidth', 1.5);
title('Part 3(c): Numerical Instability (h = 0.06)');
xlabel('Time (t)'); ylabel('Concentration');
legend('Substrate (s)', 'Cells (x)', 'Location', 'best');
grid on;


%When applying the RK4 method with a step size of h=0.05, the numerical 
% solution smoothly approaches the coexistence fixed point (1/60, 59/60).
% This visual result is entirely consistent with our linear stability analysis, 
% which proved that this state is a strongly attracting stable node.