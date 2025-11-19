L = 1000000;
f_ovsamp = 8;
delay_rc = 3;

prcos = rcosdesign(0.5, delay_rc*f_ovsamp, f_ovsamp, 'sqrt');
prcos = prcos/norm(prcos);
pcmatch = prcos(end:-1:1);

prect = ones(1, f_ovsamp);
prect = prect/norm(prect);
prmatch = prect(end:-1:1);
s_data = 2*round(rand(L, 1))-1;
s_up = upsample(s_data, f_ovsamp);

delayrc = 2*delay_rc*f_ovsamp;
delayrt = f_ovsamp-1;

xrcos = conv(s_up, prcos);
xrect = conv(s_up, prect);

t = (1:200)/f_ovsamp;
subplot(211)
figwave1 = plot(t, xrcos(delayrc/2:delayrc/2+199));
title('(a) Root-raised cosine pulse.');
set(figwave1, 'Linewidth', 2);

subplot(212)
figwave2 = plot(t, xrect(delayrt:delayrt+199));
title('(b) Rectangular pulse.');
xlabel('Number of data symbol periods')
set(figwave2, 'Linewidth', 2);

alpha = 0.5;  
T = 1.0; 
A = 1.0;  
Eb_N0_dB = (-5:1:14);  
Eb_N0_lin = 10.^(Eb_N0_dB/10);  
Eb_RRC = A^2 * T / 2;
Eb_rect = A^2 * T;
BER_RRC = 0.5 * erfc(sqrt(Eb_N0_lin / (2 * (1 + alpha) * (1 - alpha))));

BER_rect = 0.5 * erfc(sqrt(Eb_N0_lin / 2));
t = linspace(-3*T, 3*T, 1000);
rrc_pulse = A * (sinc(t/T) .* cos(pi * alpha * t / T)) ./ (1 - (2 * alpha * t / T).^2);
rect_pulse = A * (abs(t) <= T/2);
figure;
semilogy(Eb_N0_dB, BER_RRC, '-bo', 'LineWidth', 2);
hold on;
semilogy(Eb_N0_dB, BER_rect, '-ro', 'LineWidth', 2);
title('BER vs Eb/N0');
xlabel('Eb/N0 (dB)');
ylabel('Bit Error Rate (BER)');
grid on;
legend('RRC Pulse', 'Rectangular Pulse');
ylim([1e-6, 1]);
grid on;
