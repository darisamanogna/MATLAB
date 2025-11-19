k=1;
odeequation=@(t,y) -k*y;
tspan=[0,10];
y0=2;
[t,y]=ode45(odeequation,tspan,y0);
plot(t,y);