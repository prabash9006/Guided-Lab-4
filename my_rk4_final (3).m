


function w_final = my_rk4_final(f, tspan, alpha, N)
% my_rk4_final: Memory-efficient RK4 solver.
% Only stores the current step to avoid memory limits for very small h.

a = tspan(1);
b = tspan(2);
h = (b - a) / N;             

% Initialize the current state
w_curr = alpha(:); % Force column vector
t_curr = a;

% Iterate without saving history
for i = 1:N
    k1 = h * f(t_curr, w_curr);
    k2 = h * f(t_curr + h/2, w_curr + k1/2);
    k3 = h * f(t_curr + h/2, w_curr + k2/2);
    k4 = h * f(t_curr + h, w_curr + k3);

    % Overwrite the previous state with the new update
    w_curr = w_curr + (1/6) * (k1 + 2*k2 + 2*k3 + k4);
    t_curr = t_curr + h;
end

% Return only the final computed state
w_final = w_curr';
end