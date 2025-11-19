function nlmod=nonlinear_modulator(mt,ct)
a=4;
b=3;

x1=ct+mt;
x2=mt-ct;

y1=a.*x1+b.*x1.^2;
y2=a.*x2+b.*x2.^2;

z=y1-y2;
% nlmod=bandpass(z,[fc-f fc+f],1000);
nlmod=4*b*ct.*mt;

end