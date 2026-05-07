function [t, w] = my_rk4(f, tspan, alpha, N)
% my_rk4 solves an Initial Value Problem using the 4th Order Runge-Kutta method.
% It is designed to handle systems of equations automatically.

% --- PART 1 & 2: SETUP AND PRE-ALLOCATION ---
% Extract start and end times, calculate step size
a = tspan(1);
b = tspan(2);
h = (b - a) / N;             

% Create a column vector of time steps
t = (a:h:b)';    

% Force alpha (initial conditions) to be a row vector
alpha = alpha(:)';           
num_equations = length(alpha);

% Pre-allocate the 'w' matrix with zeros for speed. 
% Rows = time steps, Columns = number of equations
w = zeros(N+1, num_equations);
w(1, :) = alpha; % Insert initial conditions into the first row

% --- PART 3 & 4: THE CORE LOOP AND UPDATE ---
for i = 1:N
    t_i = t(i);

    % Extract current state and force it to a column vector
    w_i = w(i, :)'; 

    % Calculate the four RK4 slopes (Note the multiplication by h)
    k1 = h * f(t_i, w_i);
    k2 = h * f(t_i + h/2, w_i + k1/2);
    k3 = h * f(t_i + h/2, w_i + k2/2);
    k4 = h * f(t_i + h, w_i + k3);

    % Calculate the next step, transpose it back to a row, 
    % and store it in the i+1 row of our matrix
    w(i+1, :) = (w_i + (1/6) * (k1 + 2*k2 + 2*k3 + k4))';
end
end


%This is explicitly designed to handle y in {R}^n efficiently 
% through matrix pre allocation and strict management of column vectors,
% ensuring seamless element wise operations for systems of any dimension.