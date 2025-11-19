% ac = 1;
% fc = 1000000;
% kf=1;
% kp=1;
% t=linspace(-0.05,0.05,1000);
% m_t = message_signal(t);
% c_t = carrier_signal(ac, fc, t);
% 
% p_mod=ac*cos(2*pi*fc*t+kf*m_t);
% at=cumsum(m_t);
% f_mod=ac*cos(2*pi*fc*t+kp*at);
% 
% 
% % Crude discriminator (Differentiator)
% fm_signal = diff(f_mod);
% demodulated_fm_signal=abs(hilbert(fm_signal));
% pm_signal = diff(p_mod);
% demodulated_pm_signal=abs(hilbert(pm_signal));
% % Plotting
% figure;
% 
% % FM Signal and Demodulated FM Signal
% subplot(2, 1, 1);
% plot(t(1:end-1), fm_signal);
% title('FM Signal and Demodulated FM Signal');
% legend('FM Signal', 'Demodulated FM Signal');
% xlabel('Time');
% ylabel('Amplitude');
% 
% % PM Signal and Demodulated PM Signal
% subplot(2, 1, 2);
% plot(t(1:end-1), pm_signal, 'r');
% title('PM Signal and Demodulated PM Signal');
% legend('PM Signal', 'Demodulated PM Signal');
% xlabel('Time');
% ylabel('Amplitude');
% 
% 
% 
% 
% ac = 1;
% fc = 1000000;
% kf = 1;
% kp = 1;
% t = linspace(-0.05, 0.05, 1000);
% m_t = message_signal(t);
% c_t = carrier_signal(ac, fc, t);
% 
% p_mod = ac * cos(2 * pi * fc * t + kf * m_t);
% at = cumsum(m_t);
% f_mod = ac * cos(2 * pi * fc * t + kp * at);
% 
% % Crude discriminator (Differentiator)
% fm_signal = diff(f_mod);
% pm_signal = diff(p_mod);
% 
% % Demodulation
% demodulated_fm_signal = abs(hilbert(fm_signal));
% demodulated_pm_signal = abs(hilbert(pm_signal));
% 
% % Plotting
% figure;
% 
% % FM Signal and Demodulated FM Signal
% subplot(2, 1, 1);
% plot(t(2:end), demodulated_fm_signal); % Note: Using t(2:end) due to diff operation
% title('Demodulated FM Signal');
% legend('Demodulated FM Signal');
% xlabel('Time');
% ylabel('Amplitude');
% 
% % PM Signal and Demodulated PM Signal
% subplot(2, 1, 2);
% plot(t(2:end), demodulated_pm_signal, 'r'); % Note: Using t(2:end) due to diff operation
% title('Demodulated PM Signal');
% legend('Demodulated PM Signal');
% xlabel('Time');
% ylabel('Amplitude');


ac = 1;
fc = 1000000;
kf = 1;
kp = 1;
t = linspace(-0.05, 0.05, 1000);
m_t = message_signal(t);
c_t = carrier_signal(ac, fc, t);

p_mod = ac * cos(2 * pi * fc * t + kf * m_t);
at = cumsum(m_t);
f_mod = ac * cos(2 * pi * fc * t + kp * at);

% Envelope of the modulated signals
fm_envelope = abs(hilbert(f_mod));
pm_envelope = abs(hilbert(p_mod));

% FM Demodulation
demodulated_fm_signal = diff(fm_envelope) / (t(2) - t(1));

% PM Demodulation
demodulated_pm_signal = diff(pm_envelope) / (t(2) - t(1));

% Plotting
figure;

% FM Signal and Demodulated FM Signal
subplot(2, 1, 1);
plot(t(1:end-1), demodulated_fm_signal);
title('Demodulated FM Signal');
legend('Demodulated FM Signal');
xlabel('Time');
ylabel('Amplitude');

% PM Signal and Demodulated PM Signal
subplot(2, 1, 2);
plot(t(1:end-1), demodulated_pm_signal, 'r');
title('Demodulated PM Signal');
legend('Demodulated PM Signal');
xlabel('Time');
ylabel('Amplitude');
