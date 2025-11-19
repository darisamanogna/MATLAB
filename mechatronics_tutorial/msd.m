function [tt,x,v]=msd(m,c,k,f,t,x0,v0)
zdot=@(t,z) [0 1;(-k/m) (-c/m)]*[z(1) ; z(2)] + [0 ; (1/m)]*f(t);
[tt,z]=ode45(zdot,t,[x0 v0]);
x=z(:,1);
v=z(:,2);

end