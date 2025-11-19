% Generate random binary data
L = 1000000;
s_data = 2 * round(rand(L, 1)) - 1;
f_ovsamp = 8;
delay_rc = 3;

% Generate root-raised cosine pulse
prcos = rcosdesign(0.5, delay_rc * f_ovsamp, f_ovsamp, 'sqrt');
prcos = prcos / norm(prcos);

% Generate rectangular pulse
prect = ones(1, f_ovsamp);
prect = prect / norm(prect);

% Upsample the binary data
s_up = upsample(s_data, f_ovsamp);

% Convolve with root-raised cosine pulse and rectangular pulse
xrcos = conv(s_up, prcos);
xrect = conv(s_up, prect);

% Plot the waveforms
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

% Parameters for channel simulation
SNR_dB = 10;
a = 0.5; 
b = 1;
Tb = 1;
num_bits = 10000; 

% Generate random binary data
tx_bits = randi([0, 1], 1, num_bits);
tx_symbols = 2 * tx_bits - 1;

% Generate Gaussian noise for memoryless AWGN channel
noise_memoryless = sqrt(10^(-SNR_dB/10)) * randn(1, length(tx_symbols));

% Generate Gaussian noise for AWGN channel with memory
noise_with_memory = sqrt(10^(-SNR_dB/10)) * randn(1, length(tx_symbols));

% Apply memoryless AWGN channel
rx_symbols_memoryless = tx_symbols + noise_memoryless;

% Apply AWGN channel with memory
h = @(t) a * dirac(t) + (1 - a) * dirac(t - b * Tb);
rx_symbols_with_memory = conv(tx_symbols, h(linspace(0, Tb * num_bits, length(tx_symbols))), 'same');
rx_symbols_with_memory = rx_symbols_with_memory + noise_with_memory;

% Decode received symbols
rx_bits_decoded_memoryless = rx_symbols_memoryless > 0;
rx_bits_decoded_with_memory = rx_symbols_with_memory > 0;

% Calculate bit error rates
ber_memoryless = sum(tx_bits ~= rx_bits_decoded_memoryless) / num_bits;
ber_with_memory = sum(tx_bits ~= rx_bits_decoded_with_memory) / num_bits;

fprintf('Bit Error Rate (Memoryless AWGN Channel): %.4f\n', ber_memoryless);
fprintf('Bit Error Rate (AWGN Channel with Memory): %.4f\n', ber_with_memory);

% Matched filtering
filtered_memoryless = conv(rx_symbols_memoryless, prcos, 'same');
filtered_with_memory = conv(rx_symbols_with_memory, prcos, 'same');

% Slicing
threshold = 0; % Adjust the threshold based on your system characteristics

% Demodulate memoryless channel
rx_bits_demod_memoryless = filtered_memoryless > threshold;

% Demodulate channel with memory
rx_bits_demod_with_memory = filtered_with_memory > threshold;

% Calculate bit error rates after demodulation
ber_memoryless_demod = sum(tx_bits ~= rx_bits_demod_memoryless) / num_bits;
ber_with_memory_demod = sum(tx_bits ~= rx_bits_demod_with_memory) / num_bits;

fprintf('Bit Error Rate after Demodulation (Memoryless AWGN Channel): %.4f\n', ber_memoryless_demod);
fprintf('Bit Error Rate after Demodulation (AWGN Channel with Memory): %.4f\n', ber_with_memory_demod);

% Plot the filtered signals
figure;
subplot(2, 1, 1);
plot(t, filtered_memoryless(delay_rc * f_ovsamp / 2 : delay_rc * f_ovsamp / 2 + 1999));
title('(a) Filtered Signal (Memoryless AWGN Channel)');
xlabel('Time (s)');
ylabel('Amplitude');

subplot(2, 1, 2);
plot(t, filtered_with_memory(delay_rc * f_ovsamp / 2 : delay_rc * f_ovsamp / 2 + 1999));
title('(b) Filtered Signal (AWGN Channel with Memory)');
xlabel('Time (s)');
ylabel('Amplitude');

% Plot the demodulated signals
figure;
subplot(2, 1, 1);
plot(rx_bits_demod_memoryless(1:100));
title('(a) Demodulated Signal (Memoryless AWGN Channel)');
xlabel('Bit Index');
ylabel('Received Bit');

subplot(2, 1, 2);
plot(rx_bits_demod_with_memory(1:100));
title('(b) Demodulated Signal (AWGN Channel with Memory)');
xlabel('Bit Index');
ylabel('Received Bit');


% Line decoding
rx_bits_decoded_memoryless_line = rx_bits_decoded_memoryless;
rx_bits_decoded_with_memory_line = rx_bits_decoded_with_memory;

% Convert to line code: Replace zeros with -1
rx_bits_decoded_memoryless_line(rx_bits_decoded_memoryless_line == 0) = -1;
rx_bits_decoded_with_memory_line(rx_bits_decoded_with_memory_line == 0) = -1;

% Plot the decoded signals after line decoding
figure;
subplot(2, 1, 1);
plot(rx_bits_decoded_memoryless_line(1:100));
title('(a) Decoded Signal after Line Decoding (Memoryless AWGN Channel)');
xlabel('Bit Index');
ylabel('Received Bit');

subplot(2, 1, 2);
plot(rx_bits_decoded_with_memory_line(1:100));
title('(b) Decoded Signal after Line Decoding (AWGN Channel with Memory)');
xlabel('Bit Index');
ylabel('Received Bit');
