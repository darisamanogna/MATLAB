function switchmod=switching_modulator(fc,mt,t)
switching_signal = square(2 * pi * fc * t);
switchmod= mt .* switching_signal;
end

