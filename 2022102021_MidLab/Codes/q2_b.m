mean=0;
stdDev=2;
last1=rem(2022102021,10);
last=last1+6;
f=last;
t=0:last/1000:2*pi;
t1=0:last/1000:pi/last;
noise=mean+stdDev*rand(1,length(t));

pn=5*sin(2*pi*f1*t);