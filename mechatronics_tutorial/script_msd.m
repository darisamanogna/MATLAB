clear all;
clc;
close all;

x0=1;
v0=1;

dt=0.01;
tend=20;
t=0:dt:tend;

m=20;
k=20;
c=[0 8 40];

f0=0;
f=@(t) f0 + 0*t;

% options=odeset('RelTol',1e-6,'AbsTol',1e-6);
xc=zeros(length(c),length(t));
vc=0*xc;

for i=1:length(c)
    [~,xc(i,:),vc(i,:)]=msd(m,c(i),k,f,t,x0,v0);

end

figure
sgtitle("effect of damping")

subplot(2,1,1)
plot(t,xc,'linewidth',2)
grid on;
hold on;
xlabel('time(s)')
ylabel ('position (m)')

subplot(2,1,2)
plot(t,vc,'LineWidth',2)
grid on;
hold on;
xlabel('time(s)')
ylabel('velocity(m/s)')
