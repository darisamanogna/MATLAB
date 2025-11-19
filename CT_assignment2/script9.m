ac = 1;
fc = 1000000;
kf = 1;
kp = 1;
t = linspace(-0.05, 0.05, 1000);
m_t = message_signal(t);
c_t = carrier_signal(ac, fc, t);
p_mod = ac*cos(2*pi*fc*t + kf*m_t);
at = cumsum(m_t);
f_mod = ac*cos(2*pi*fc*t + kp*at);
M_f = abs(fftshift(fft(m_t)));
F_mod_f = abs(fftshift(fft(f_mod)));
P_mod_f = abs(fftshift(fft(p_mod)));
frequencies = linspace(-fc/2, fc/2, length(t));
figure;
subplot(3,1,1)
plot(frequencies, M_f);
xlabel('Frequency (Hz)')
ylabel('|M(f)|')
title('Message Signal Spectrum')

subplot(3,1,2)
plot(frequencies, F_mod_f);
xlabel('Frequency (Hz)')
ylabel('|F_{FM}(f)|')
title('Frequency Modulated Signal Spectrum')

subplot(3,1,3)
plot(frequencies, P_mod_f);
xlabel('Frequency (Hz)')
ylabel('|F_{PM}(f)|')
title('Phase Modulated Signal Spectrum')
