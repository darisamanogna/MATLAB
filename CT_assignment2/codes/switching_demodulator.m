function demod_switch=switching_demodulator(switching_modulator,fc,t)
switching_signal = square(2 * pi * fc * t);
demod_switch=switching_modulator.*switching_signal;
end