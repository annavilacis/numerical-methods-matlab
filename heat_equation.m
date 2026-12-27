clear all;
clc;
close all; % clear the workspace, command window and close the figures
% Parameters
L = 1; % Length of the rod
T = 1; % Total time
c = 0.05; % Thermal diffusivity
n = 11; % Number of spatial points
dx = L/(n-1); % Spatial step size
dt = 0.2; % Time step size
mu = 1;
% Parameters to solve the linear system
max_iter = 10; % Maximum number of iterations for Jacobi
tol = 1e-6; % Tolerance for convergence
num_steps = round(T / dt); % Number of time steps
%-----------------------------------------------%
% Initial condition
u0 = 25 * ones(n, 1);
u0(1) = 100; % Boundary condition at x = 0
u0(end) = -20; % Boundary condition at x = L
%-----------------------------------------------%
% Matrix A
A = (1 + 2 * mu) * eye(n);
for i = 2:n-1
   A(i, i-1) = -mu;
   A(i, i+1) = -mu;
end
A(1, :) = 0;
A(1, 1) = 1;
A(n, :) = 0;
A(n, n) = 1;
disp(A) % Display the matrix
% Direct solver
h_old = u0;
for t = 1:num_steps
   b = h_old;
   b(1) = u0(1);
   b(end) = u0(end);
   h_new = A \ b;
   h_old = h_new;
end
disp('(Direct) Temperatures at each position at t = 1s:');
disp(h_new);
%-----------------------------------------------%
% Iterative solver using Jacobi
u_results = zeros(n, num_steps + 1); % Initialize the results matrix
u_results(:, 1) = u0; % Store initial condition
u_old = u0; % initializes the old temperature vector u_old to the initial
%             temperature distribution, setting up for the iterative process
% This code segment should iteratively solve the heat equation
% over a specified number of time steps using the implicit finite
% difference method and the Jacobi iterative method.
% At each time step, it updates the temperature distribution
% for the internal points, applies boundary conditions,
% checks for convergence, and stores the results for later visualization.
% Time-Stepping Loop
%   This loop iterates over the number of time steps.
for t = 1:num_steps
  
   % Initial guess for the new time step
   u_new = u_old;
  
   % Jacobi Iteration Loop
   %   This loop performs the Jacobi iterative method to solve the system
   %   of equations for the new temperature distribution.
   %   The iterations are capped at max_iter.
   for iter = 1:max_iter
        % Create a copy to use for the Jacobi update
       %   A temporary copy of u_new is created to use
       %   for iteratively update the temperature values.
       % Create a copy to use for the Jacobi update
       u_temp = u_new;
      
       % Update Internal Points
       for i = 2:n-1
           u_new(i) = (1 / (1 + 2 * mu)) * (mu * (u_temp(i-1) + u_temp(i+1)) + u_old(i));
       end
      
       % Apply boundary conditions
       u_new(1) = u0(1);
       u_new(end) = u0(end);
      
       % Check for convergence
       if max(abs(u_new - u_temp)) < tol
           break;
       end
   end
  
   % Update old temperature and store results
   u_old = u_new;
   u_results(:, t + 1) = u_new;
end
% Plot the results
x = linspace(0, L, n);
figure(1);
hold on;
for t = 0:num_steps
   if mod(t, round(num_steps/10)) == 0 % Plot every 10% of the total time steps
       plot(x, u_results(:, t + 1), 'DisplayName', ['t = ', num2str(t * dt)]);
   end
end
xlabel('Position (m)');
ylabel('Temperature (°C)');
title('Temperature Distribution in a Rod Over Time (Jacobi Method)');
legend show;
grid on;
hold off;
disp('(Jacobi) Temperatures at each position at t = 1s:');
disp(u_results(:,end))
