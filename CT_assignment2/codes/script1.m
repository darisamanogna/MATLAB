ac=1;
fc=1000000;
cutoff_freq=100000;
t = linspace(-0.05, 0.05,1000);
c_t=carrier_signal(ac,fc,t);
m_t=message_signal(t);
mmod=multiplier_modulator(m_t,c_t);
nlmod=nonlinear_modulator(m_t,c_t);
switchmod=switching_modulator(fc,m_t,t);

figure;
subplot(2,2,1)
plot(t,m_t)
title("message signal")
xlabel("time")
ylabel("m(t)")


subplot(2,2,2)
plot(t,mmod);
title("multiplier_modulator")
xlabel("time")
ylabel("φ_D_s_b_-_s_c(t)")


subplot(2,2,3)
plot(t,nlmod)
title("Non linear modulator")
xlabel("time")
ylabel("φ_D_s_b_-_s_c(t)")


subplot(2,2,4)
plot(t,switchmod)
title("switching modulator")
xlabel("time")
ylabel("φ_D_s_b_-_s_c(t)")