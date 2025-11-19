ac = 1;
fc = 1000000;
t=linspace(-0.05,0.05,1000);
m_t = message_signal(t);
c_t = carrier_signal(ac, fc, t);

switch_mod = switching_modulator(fc, m_t, t);
modulated_signal = (ac + m_t) .* square(2*pi*fc*t);
demodulated_signal = modulated_signal .* square(2*pi*fc*t);

figure;
subplot(3,1,1)
plot(t, m_t);
xlabel('Time')
ylabel('m(t)')
title('Message Signal')

subplot(3,1,2)
plot(t, modulated_signal)
xlabel('Time')
ylabel('φ_D_s_b_-_F_C(t)')
title('Modulated Signal')

subplot(3,1,3)
plot(t, demodulated_signal)
xlabel('Time')
ylabel('φ_D_s_b_-_F_C(t)')
title('Demodulated Signal')
