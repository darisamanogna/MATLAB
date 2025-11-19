bit_rate_bps = 1536000; 
symbols_per_second = bit_rate_bps / 2;
symbol_period = 1 / symbols_per_second;
fc = 1 / (4 * symbol_period);  
delta_f = 1 / (2 * symbol_period);  

[audio_signal,Fs] = audioread("project.wav");
audio_binary = dec2bin(typecast( single(audio_signal(:)), 'uint8'), 8 ) - '0';
audio_size = size(audio_signal);
samp_freq=Fs;
bit_stream =audio_binary;
symbol_sequence = zeros(1, length(bit_stream)/2);
for i = 1:2:length(bit_stream)
    bits = bit_stream(i:i+1);

    if bits(1) == 0 && bits(2) == 0
        frequency = fc;
    elseif bits(1) == 0 && bits(2) == 1
        frequency = fc + delta_f;
    elseif bits(1) == 1 && bits(2) == 0
        frequency = fc + 2 * delta_f;
    elseif bits(1) == 1 && bits(2) == 1
        frequency = fc + 3 * delta_f;
    else
        error('Invalid bit pair');
    end

    symbol_sequence((i+1)/2) = frequency;
end

stem(1:1000,symbol_sequence(1:1000));
title('Symbol Sequence');
xlabel('Symbol Index');
ylabel('Frequency (Hz)');

