clear all;
clc;
close all;

l=1;
t=linspace(0,20,150);
x0=[0,3];

figure

[t,x]=ode45('pendulum',t,x0);
subplot(2,1,1)
plot(t,x(:,1),'-b','linewidth',3);
xlabel('time (s)');
ylabel('angular displacement');
grid on

subplot(2,1,2)
plot(t,x(:,2),'-r','linewidth',3);
xlabel('time');
ylabel('angular velocity');
grid on

