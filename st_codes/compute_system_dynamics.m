% % Parameters
% m1 = 10;  % Mass of link 1 (kg)
% m2 = 5;   % Mass of link 2 (kg)
% l1 = 0.2; % Length of link 1 (m)
% l2 = 0.1; % Length of link 2 (m)
% g = 9.81; % Gravity acceleration (m/s^2)
% 
% % Initial joint angles and velocities
% q1_0 = 0.1;  % Initial angle for link 1 (rad)
% q2_0 = 0.1;  % Initial angle for link 2 (rad)
% dq1_0 = 0;   % Initial angular velocity for link 1 (rad/s)
% dq2_0 = 0;   % Initial angular velocity for link 2 (rad/s)
% 
% % Time settings
% t_span = [0 10]; % Simulation time span
% 
% % Define a function for the system dynamics (e.g., using a function handle)
% system_dynamics = @(t, x) compute_system_dynamics(t, x, m1, m2, l1, l2, g);
% 
% % Implement the compute_system_dynamics function to calculate q1_dot and q2_dot
% function dxdt = compute_system_dynamics(t, x, m1, m2, l1, l2, g)
%     % Extract state variables
%     q1 = x(1);
%     q2 = x(2);
%     dq1 = x(3);
%     dq2 = x(4);
% 
%     % Define the system dynamics equations
%     M11 = (m1 + m2) * (l1^2) + m2 * l2 * (l2 + 2 * l1 * cos(q2));
%     M12 = m2 * l2 * (l2 + l1 * cos(q2));
%     M22 = m2 * (l2^2);
% 
%     C11 = -m2 * l1 * l2 * sin(q2) * dq2;
%     C12 = -m2 * l1 * l2 * sin(q2) * (dq1 + dq2);
%     C21 = m2 * l1 * l2 * sin(q2) * dq1;
%     C22 = 0;
% 
%     G1 = (m1 * l1 * g * cos(q1)) + (m2 * g * (l2 * cos(q1 + q2) + l1 * cos(q1)));
%     G2 = m2 * l2 * g * cos(q1 + q2);
% 
%     % Calculate accelerations (q1_ddot and q2_ddot)
%     M = [M11, M12; M12, M22];
%     C = [C11, C12; C21, C22];
%     G = [G1; G2];
% 
%     q_ddot = M \ (x(5:6) - C * x(3:4) - G);
% 
%     % Construct state derivatives
%     dxdt = [dq1; dq2; q_ddot];
% end
% Parameters
m1 = 10; % kg
l1 = 0.2; % m
q1_initial = 0.1; % rad
m2 = 5; % kg
l2 = 0.1; % m
q2_initial = 0.1; % rad
g = 9.81; % m/s^2

% Initial conditions
q_initial = [q1_initial; q2_initial];

% Control gains (you can adjust these)
Kp = [Kp1; Kp2]; % Proportional gains
Ki = [Ki1; Ki2]; % Integral gains
Kd = [Kd1; Kd2]; % Derivative gains

% Simulation time
tspan = [0 10]; % Adjust the simulation time as needed
