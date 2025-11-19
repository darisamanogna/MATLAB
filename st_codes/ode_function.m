function dUdt = ode_function(s,t,Kp1,Ki1,Kd1,Kp2,Ki2,Kd2)
 % Define the parameters
m1 = 10; % kg
m2 = 5;  % kg
l1 = 0.2; % m
l2 = 0.1; % m
g = 9.81; % m/s^2

% Define  mass matrix M and its inverse

M = [(m1 + m2) * l1^2 + m2 * l2^2 + 2 * m2 * l1 * l2 * cos(s(4)),m2 * l2^2 + m2 * l1 * l2 * cos(s(4));
      m2 * l2^2 + m2 * l1 * l2 * cos(s(4)),m2 * l2^2];
M_inv = inv(M);

% Define the elements of the Coriolis matrix C symbolically
C=[-m2 * l1 * l2 * sin(s(4)) * s(6),-m2 * l1 * l2 * sin(s(4)) * (s(5) + s(6));
    0,m2 * l1 * l2 * sin(s(4)) * s(6)];

% Define  the gravity vector G 
G=[m1 * g * l1 * cos(s(3)) + m2 * g * (l1 * cos(s(3)) + l2 * cos(s(3) + s(4)));
     m2 * g * l2 * cos(s(3) + s(4))];

%Define input matrix for PID design
T1 = -Kp1*s(3) - Kd1*s(5) - Ki1*s(1);
T2 = -Kp2*s(4) - Kd2*s(6) - Ki2*s(2);
T = [T1;T2];

%define system dynamics
q_dot = [s(5);s(6)];
final1 = -1 * M_inv * C *q_dot;
final2 =-1* M_inv * G;
q_ddot = final1 + final2 + T;

%to find output matrix in terms of state variables
dUdt(1) = -s(3);
dUdt(2) = -s(4);
dUdt(3) = s(5);
dUdt(4) = s(6);
dUdt(5) = q_ddot(1);
dUdt(6) = q_ddot(2);
dUdt = dUdt';

end