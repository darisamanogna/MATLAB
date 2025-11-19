ac = 1;
fc = 1000000;
kf=1;
kp=1;
t=linspace(-0.05,0.05,1000);
m_t = message_signal(t);
c_t = carrier_signal(ac, fc, t);

p_mod=ac*cos(2*pi*fc*t+kf*m_t);
at=cumsum(m_t);
f_mod=ac*cos(2*pi*fc*t+kp*at);

figure;
subplot(3,1,1)
plot(t, m_t);
xlabel('Time')
ylabel('m(t)')
title('Message Signal')

subplot(3,1,2)
plot(t, f_mod);
xlabel('Time')
ylabel('φ_F_M(t)')
title('frequency Modulated Signal')

subplot(3,1,3)
plot(t, p_mod);
xlabel('Time')
ylabel('φ_P_M(t)')
title('phase Modulated Signal')
