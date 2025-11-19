time_grid=-0.5:0.001:0.5;
T=1;
N=(numel(time_grid)-1)/2;
syms t;
xt=2*cos(2*pi*t)+cos(6*pi*t);
F=fourierCoeff(t,xt,T,-T/2,T/2,N);
y=partialfouriersum(F,T,time_grid);
mae=max(abs(xt(time_grid)-real(y)));
rms_error=sqrt(mean(xt(time_grid)-real(y)).^2);
% plot(time_grid,xt,'b',time_grid,y,'r');
% xlabel('time')
% ylabel('Amplitude spectrum');
disp(mae);
disp(rms_error);
