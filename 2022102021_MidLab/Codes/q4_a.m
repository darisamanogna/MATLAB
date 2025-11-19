N=5;
% w=2*pi/N;
% syms n;
n=0:1000;
xn1=ones(n==-3);
xn2=-1*ones(n==-1);
xn3=2*ones(n==0);
xn4=3*ones(n==2);
xn=xn1+xn2+xn3+xn4;
X=DT_Fourier(xn,N,w);

figure

% subplot(2,1,1)
plot(n,X);
xlabel('frequency');
ylabel('real part');

% subplot(2,1,2)
% plot(N,imag(X));
% xlabel('frequency');
% ylabel('img part');

sgtitle('DTFT')