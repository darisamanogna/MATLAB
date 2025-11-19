
w0 = pi/4;
b0 = 1; 
b = [b0,-2*b0*cos(w0),b0];
a = 1; 
N= 2001;
[H, w] = freqz(b,a,N);

figure;
subplot(2, 1, 1);
plot(w, 20*log10(abs(H)));
title('FIR Notch Filter Frequency Response');
xlabel('Frequency');
ylabel('Magnitude (dB)');
grid on;

subplot(2, 1, 2);
plot(w, angle(H));
title('Phase Response');
xlabel('Frequency');
ylabel('Phase (radians)');
grid on;
