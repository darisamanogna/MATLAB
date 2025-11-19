ac=1;
fc=1000000;
t = linspace(-0.05, 0.05,1000);
c_t=carrier_signal(ac,fc,t);
m_t=message_signal(t);
switchmod=switching_modulator(fc,m_t,t);
demod=switching_demodulator(switchmod,fc,t);


figure;
subplot(1,2,1)
plot(t,m_t)
title("message signal")
xlabel("time")
ylabel("m(t)")

subplot(1,2,2)
plot(t,demod)
title("demodulated signal")
xlabel("time")
ylabel("φ_D_s_b_-_s_c(t)")