% clearvars;
load("test.mat")
fs=10000;
f=0:fs;
f1=50;
hf=zeros(f);
lf=zeros(f);
for k=0:length(x)
    if x(k)<=50
        lf=x(k);
    else if x(k)>400
        hf=x(k);
    end
    end
end
% display(length(x));

subplot(2,1,1)
plot(f,lf);
xlabel('frequency')
ylabel('lf')
title('low frequency')

subplot(2,1,2)
plot(f,hf);
xlabel('frequency')
ylabel('hf')
title('high frequency')
% x is the signal recorded from microphone.