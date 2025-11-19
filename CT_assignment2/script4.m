ac=1;
fc=1000000;
t= linspace(-0.05,0.05,1000);
fs=100000;
c_t=carrier_signal(ac,fc,t);
m_t=message_signal(t);
switch_mod=switching_modulator(fc,m_t,t);
switch_demod=switching_demodulator(switch_mod,fc,m_t,c_t,t);
m_freq=frequencyspectrum_message(m_t);

figure;

subplot(3,1,1)
fft_m_t = fftshift(fft(m_t));
frequencies = linspace(-fc/2, fc/2, length(t));
plot(frequencies, abs(fft_m_t))
xlabel('Frequency (Hz)')
ylabel('M(f)')
title('Frequency Spectrum of Message Signal')

subplot(3,1,2)
fft_switch_mod = fftshift(fft(switch_mod));
plot(frequencies, abs(fft_switch_mod))
xlabel('Frequency (Hz)')
ylabel('M(f)')
title('Frequency Spectrum of  Modulated signal')

subplot(3,1,3)
fft_switch_demod = fftshift(fft(switch_demod));
plot(frequencies, abs(fft_switch_demod))
xlabel('Frequency (Hz)')
ylabel('M(f)')
title('Frequency Spectrum of Demodulated signal')