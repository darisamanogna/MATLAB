time_grid=-0.5:0.001:0.5;
T=1;
N=(numel(time_grid)-1)/2;
xt=2*cos(2*pi*t)+cos(6*pi*t);
y=partialfouriersum(xt,T,time_grid);
plot(t,y);
xlabel('time')
ylabel('Amplitude spectrum');