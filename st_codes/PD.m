clc;
% Define  initial conditions
s0 = [0; 0; 0.1; 0.1; 0; 0];

% Define  time span
tspan = 1:30;
kp1=150;ki1=0;kd1=90;
kp2=100;ki2=0;kd2=100;

% ode45 to solve the system
[t,U] = ode45( @(t,s) ode_function(s,t,kp1,ki1,kd1,kp2,ki2,kd2), tspan, s0);
               
% Extract the solutions for q1 and q2
q1_solution = U(:, 3);
q2_solution = U(:, 4);

% Plot q1 vs. t
figure;
plot(t, q1_solution);
xlabel('Time');
ylabel('q1');
title('q1 vs. Time');

% Plot q2 vs. t
figure;
plot(t, q2_solution);
xlabel('Time');
ylabel('q2');
title('q2 vs. Time');