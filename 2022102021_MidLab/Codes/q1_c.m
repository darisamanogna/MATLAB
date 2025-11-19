fs=120;
t=0:0.00001:0.5;
Am=5;

xt=sin(2*fs*pi*t);
xt1=Am*sin(2*fs*pi*t);
yt=Am*sin(2*50*pi*t);

figure;

subplot(3,1,1);
plot(t,xt);
xlabel('time')
ylabel('xt');
title('original signal')

subplot(3,1,2);
plot(t,xt1);
xlabel('time')
ylabel('xt1');
title('message signal')

subplot(3,1,3);
plot(t,yt);
xlabel('time')
ylabel('yt');
title('sampled signal')


