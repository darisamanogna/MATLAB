ac = 1;
fc = 1000000;
t=linspace(-0.05,0.05,1000);
m_t = message_signal(t);
c_t = carrier_signal(ac, fc, t);

switch_mod = switching_modulator(fc, m_t, t);
modulated_signal = (ac + m_t) .* square(2*pi*fc*t);
demodulated_signal = modulated_signal .* square(2*pi*fc*t);

figure;
subplot(2,1,1)
fft_m_t = fftshift(fft(m_t));
frequencies = linspace(-fc/2, fc/2, length(t));
plot(frequencies, abs(fft_m_t))
xlabel('Frequency (Hz)')
ylabel('M(f)')
title('Frequency Spectrum of Message Signal')

subplot(2,1,2)
fft_switch_mod = fftshift(fft(switch_mod));
plot(frequencies, abs(fft_switch_mod))
xlabel('Frequency (Hz)')
ylabel('M(f)')
title('Frequency Spectrum of  Modulated signal')