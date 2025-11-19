clear;clf;
 L=1000000;
 f_ovsamp=8;
 delay_rc=4;
 prcos=rcosflt([ 1 ], 1, f_ovsamp, 'sqrt', 0.5, delay_rc);
 prcos=prcos(1:end-f_ovsamp+1);
 prcos=prcos/norm(prcos);
 pcmatch=prcos(end:-1:1);
 s_data=4*round(rand(L,1))+2*round(rand(L,1))-3+...
 +j*(4*round(rand(L,1))+2*round(rand(L,1))-3);
 s_up=upsample(s_data,f_ovsamp);
 delayrc=2*delay_rc*f_ovsamp;
 xrcos=conv(s_up,prcos);
 Lrcos=length(xrcos);
 SER=[];
 noiseq=randn(Lrcos,1)+j*randn(Lrcos,1);
 Es=10;
 for i=1:9,
 Eb2N(i)=i*2;
 Eb2N_num=10^(Eb2N(i)/10);
 Var_n=Es/(2*Eb2N_num);
 signois=sqrt(Var_n/2);
 awgnois=signois*noiseq;
 yrcos=xrcos+awgnois;
 z1=conv(yrcos,pcmatch);clear awgnois, yrcos;
 z1=z1(delayrc+1:f_ovsamp:end);
 dec1=sign(real(z1(1:L)))+sign(real(z1(1:L))-2)+...
 sign(real(z1(1:L))+2)+...
 j*(sign(imag(z1(1:L)))+sign(imag(z1(1:L))-2)+...
 sign(imag(z1(1:L))+2));

 SER=[SER;sum(s_data~=dec1)/L];
 Q(i)=3*0.5*erfc(sqrt((2*Eb2N_num/5)/2));
 end
 figure(1)
 subplot(111)
 figber=semilogy(Eb2N,Q,'k-',Eb2N,SER,'b-*');
 axis([2 18 .99e-5 1]);
 legend('Analytical', 'Root-raised cosine');
 xlabel('E_b/N (dB)');ylabel('Symbol error probability');
 set(figber,'Linewidth',2);
 figure(2)
 subplot(111)
 plot(real(z1(1:min(L,4000))),imag(z1(1:min(L,4000))),'.');
 axis('square')
 xlabel('Real part of matched filter output samples')
 ylabel('Imaginary part of matched filter output samples')


