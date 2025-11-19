L = 1000000;
s_data = 2 * round(rand(L, 1)) - 1;
f_ovsamp = 8;
delay_rc = 3;

prcos = rcosdesign(0.5, delay_rc * f_ovsamp, f_ovsamp, 'sqrt');
prcos = prcos / norm(prcos);
prect = ones(1, f_ovsamp);
prect = prect / norm(prect);
s_up = upsample(s_data, f_ovsamp);

xrcos = conv(s_up, prcos);
xrect = conv(s_up, prect);

t = (1:2000) / f_ovsamp;
subplot(211)
plot(t, xrcos(delay_rc * f_ovsamp / 2 : delay_rc * f_ovsamp / 2 + 1999));
title('(a) raised cosine pulse.');
xlabel('Time (s)');
ylabel('Amplitude');

subplot(212)
plot(t, xrect(f_ovsamp - 1 : f_ovsamp - 1 + 1999));
title('(b) Rectangular pulse.');
xlabel('Time (s)');
ylabel('Amplitude');
