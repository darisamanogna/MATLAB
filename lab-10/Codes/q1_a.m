% td= 5; 
% fs = 10000; 
% t = 0:1/fs:td;
% A=[0.5,0.5];
% P=[0,0];
% F=[350,440];
% xn=SineSum(A,F,P,td,fs);
% sound(xn, fs);

% 
% % Define the system of ODEs
% ode_system = @(t, y) [
%     y(1);               % dx/dt = u
%     y(2);               % dy/dt = v
%     y(1)./y(2) - y(3)   % dz/dt = x/y - z
% ];
% 
% % Define the initial conditions
% initial_conditions = [0; 1; 1]; % Example initial conditions
% 
% % Define the time span for integration
% tspan = [0, 10]; % Example time span
% 
% % Solve the system of ODEs numerically
% [t, sol] = ode45(ode_system, tspan, initial_conditions);
% 
% % Extract the solutions for x, y, and z
% x = sol(:, 1);
% y = sol(:, 2);
% z = sol(:, 3);
% 
% % Create a step function for x
% x_step = zeros(size(t));
% x_step(t >= 2) = 2;
% 
% % Plot x, y, and z
% figure;
% subplot(3, 1, 1);
% stairs(t, x_step, 'r', 'LineWidth', 2);
% xlabel('Time');
% ylabel('x');
% title('Step Function for x');
% 
% subplot(3, 1, 2);
% plot(t, y, 'g');
% xlabel('Time');
% ylabel('y');
% 
% subplot(3, 1, 3);
% plot(t, z, 'b');
% xlabel('Time');
% ylabel('z');

% Define the parameters
z0 = 1;     % Initial value for z
y0 = 1;     % Initial value for y

% Define the time span for simulation
tspan = 0:0.1:20;  % Time span from 0 to 20 with a step size of 0.1

% Define the initial conditions
initial_conditions = [y0; z0; 1]; % Initial value for x

% Use ode45 to solve the system of ODEs
[t, result] = ode45(@ode_system, tspan, initial_conditions);

% Extract the solution for y, z, and x
y = result(:, 1);
z = result(:, 2);
x = result(:, 3);

% Plot the results
figure;
subplot(3,1,1);
plot(t, y, 'b-', 'LineWidth', 2);
title('Simulation of y(t)');
xlabel('Time');
ylabel('y');
ylim([min(y), max(y)]); % Adjust y-axis limits

subplot(3,1,2);
plot(t, z, 'r-', 'LineWidth', 2);
title('Simulation of z(t)');
xlabel('Time');
ylabel('z');
ylim([min(z), max(z)]); % Adjust y-axis limits

subplot(3,1,3);
stairs(t, x, 'g-', 'LineWidth', 2); % Use stairs for step function
title('Simulation of x(t)');
xlabel('Time');
ylabel('x');
ylim([min(x), max(x)]); % Adjust y-axis limits

% Function defining the system of ODEs
function dydt = ode_system(t, yzx)
    persistent x0  % Declare x0 as a persistent variable
    
    % Unpack the variables
    y = yzx(1);
    z = yzx(2);
    x = yzx(3);
    
    % Define parameters
    z0 = 1;
    
    % Initialize x0 on the first call
    if isempty(x0)
        x0 = x;
    end
    
    % Define the step function for fold change detection in x
    if t >= 5 && t < 10
        x_input = 2 * x0; % Double the initial value of x after 5 seconds
    elseif t >= 10 && t < 15
        x_input = 4 * x0; % Quadruple the initial value of x after 10 seconds
    elseif t >= 15 && t < 20
        x_input = 8 * x0; % Octuple the initial value of x after 15 seconds
    else
        x_input = x; % No change in x
    end
    
    % Define the system of ODEs
    dydt = [
        z * y * (z - z0);
        x / y - z;
        x_input - x; % Fold change detection in x
    ];
end

