fs=2000;
t=0:0.00001:0.5;
Am=5;
fm=100;
xt=Am*sin(2*fm*pi*t);
yt=cos(wo*t).*xt;

figure

subplot(3,1,1)
plot(t,xt)
xlabel('time')
ylabel('xt')
title('message signal')

subplot(3,1,2)
plot(t,yt)
xlabel('time')
ylabel('yt')
title('carrier signal')

subplot(3,1,3)
plot(t,xt.*yt);
xlabel('time')
ylabel('At')
title('modulated signal')
