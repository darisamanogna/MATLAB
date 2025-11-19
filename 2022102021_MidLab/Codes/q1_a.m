wo=1000*pi;
Am=5;
fm=10;
tfine=0:0.00001:0.2;
xt=Am*sin(2*pi*tfine*fm);
yt=cos(wo*tfine).*xt;
At=xt.*yt;

figure;

subplot(3,1,1);
plot(tfine,xt);
xlabel('time');
ylabel('message signal');

subplot(3,1,2);
plot(tfine,yt);
xlabel('time');
ylabel('carrier signal');

subplot(3,1,3);
plot(tfine,At);
xlabel('time');
ylabel('modulated signal');
