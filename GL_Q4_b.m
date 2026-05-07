% Script for 4(b) and 4(d)
clear; clc; clf;

% Define the complex grid as requested
x = linspace(-3.5, 1, 400);
y = linspace(-3.5, 3.5, 400);
[X, Y] = meshgrid(x, y);
Z = X + 1i*Y; % Z represents h*lambda

% Evaluate the stability polynomial Q(z)
Q = 1 + Z + (1/2)*Z.^2 + (1/6)*Z.^3 + (1/24)*Z.^4;

% Plot the absolute stability boundary (|Q| = 1)
figure(1);
contourf(X, Y, abs(Q), [1 1], 'LineWidth', 2, 'LineColor', 'b'); hold on;
xline(0, 'k--'); yline(0, 'k--'); % Add axes

title('Absolute Stability Region for RK4');
xlabel('Re(h\lambda)');
ylabel('Im(h\lambda)');
axis equal; grid on;



%For the numerical solution to remain bounded (stable), the magnitude of 
% the amplification factor must not exceed 1 (i.e.,|Q(h*lambda)| < 1).
% By treating z = h*lambda as a complex number and plotting the contour 
% where |Q(z)| = 1, we visualize the boundary of absolute stability.
% The area inside this closed contour is the stability region.