N=5;
k=0:N;
w=2*pi*k/N;

xn1=ones(n==-3);
xn2=-1*ones(n==-1);
xn3=2*ones(n==0);
xn4=3*ones(n==2);
xn=xn1+xn2+xn3+xn4;

X=DT_Fourier(xn,N,w);
 
figure;

plot(w,abs(X));
xlabel('frequency')
ylabel('amplitude')
title('real part of X')