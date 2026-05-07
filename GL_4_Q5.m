% Script: run_q5_predator_prey.m
% Extra Credit: Simulating the Lotka-Volterra Predator-Prey Model

clear; clc; clf;

% 1. Model Parameters
alpha = 0.5;   % Prey growth rate
beta = 0.02;   % Prey death rate per predator
delta = 0.01;  % Predator growth rate per prey eaten
gamma = 0.4;   % Predator death rate

% 2. Define the System of ODEs
% y(1) = Prey (x), y(2) = Predator (y)
f = @(t, y) [
    alpha * y(1) - beta * y(1) * y(2);
    delta * y(1) * y(2) - gamma * y(2)
    ];

% 3. Initial Conditions and Time Span
% Start with 40 prey and 20 predators
initial_populations = [40; 20]; 
tspan = [0, 50];  % Simulate for 50 time units
h = 0.1;          % Step size
N_steps = round((tspan(2) - tspan(1)) / h);

% 4. Run the RK4 Simulation
[t, w] = my_rk4(f, tspan, initial_populations, N_steps);

% Extract populations for plotting
prey = w(:, 1);
predator = w(:, 2);

% 5. Plotting the Results
figure(1);

% Plot 1: Time Series (Populations over time)
subplot(1, 2, 1);
plot(t, prey, '-b', 'LineWidth', 1.5); hold on;
plot(t, predator, '-r', 'LineWidth', 1.5);
title('Time Series: Population Dynamics');
xlabel('Time');
ylabel('Population Size');
legend('Prey', 'Predator', 'Location', 'best');
grid on;

% Plot 2: Phase Portrait (Prey vs Predator)
subplot(1, 2, 2);
plot(prey, predator, '-k', 'LineWidth', 1.5); hold on;
plot(prey(1), predator(1), 'go', 'MarkerSize', 8, 'MarkerFaceColor', 'g'); % Start point
title('Phase Portrait: Predator vs. Prey');
xlabel('Prey Population');
ylabel('Predator Population');
legend('System Trajectory', 'Start Point', 'Location', 'best');
grid on;