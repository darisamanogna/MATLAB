last1=rem(2022102021,10);
last=last1+6;
f=last;
t=0:last/1000:2*pi;
t1=0:last/1000:pi/last;
pn=5*sin(2*pi*f1*t1);
if t>=0 & t<pi/last
    xn=5*sin(2*pi*f*t);
else if x>=pi/last & t<(2*pi)-(pi/last)
    xn=5*cos(2*pi*f*t);
else if t>=(2*pi)-(pi/last) & t<=(2*pi)
    xn=5*sin(2*pi*f*t);

end
end
end

an=rand(last,1);
yn=xn+an;
figure

subplot(3,1,1)
plot(t,xn);
xlabel('time')
ylabel('amplitude')
title('signal using filter')

subplot(3,1,2)
plot(t,pn);
xlabel('time')
ylabel('amplitude')
title('signal using filter')

subplot(3,1,3)
plot(t,xn);
xlabel('time')
ylabel('amplitude')
title('signal using filter')