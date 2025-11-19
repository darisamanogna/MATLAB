ac=1;
fc=1000000;
t = linspace(-0.05, 0.05,1000);
delf=5;
delt=pi/3;
m_t=message_signal(t);
mmod=multiplier_modulator(m_t,c_t);
phase_c=phase_carrier(fc,delf,delt,ac,t);
phase_mod=phase_modulator(m_t,phase_c);
phase_demod=phase_demodulator(phase_mod,phase_c);



figure;
subplot(3,1,1)
plot(t,m_t)
title("message signal")
xlabel("time")
ylabel("m(t)")


subplot(3,1,2)
plot(t,phase_mod)
title("phase modulated signal")
xlabel("time")
ylabel("φ_D_s_b_-_s_c(t)")

subplot(3,1,3)
plot(t,phase_demod)
title("phase demodulated signal")
xlabel("time")
ylabel("φ_D_s_b_-_s_c(t)")