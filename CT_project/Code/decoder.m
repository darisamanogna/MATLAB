SNR_dB = 60;
Tb = 1;
num_bits = 1000;
fc = 100;
delta_f = 50; 

tx_bits = randi([0, 1], 1, num_bits); 
tx_symbols = zeros(1, length(tx_bits)/2);
for i = 1:2:length(tx_bits)
    if tx_bits(i) == 0 && tx_bits(i+1) == 0
        tx_symbols((i+1)/2) = fc;
    elseif tx_bits(i) == 0 && tx_bits(i+1) == 1
        tx_symbols((i+1)/2) = fc + delta_f;
    elseif tx_bits(i) == 1 && tx_bits(i+1) == 0
        tx_symbols((i+1)/2) = fc + 2 * delta_f;
    else
        tx_symbols((i+1)/2) = fc + 3 * delta_f;
    end
end

noise_power = 10^(-SNR_dB/10);
noise = sqrt(noise_power) * randn(1, length(tx_symbols));

rx_symbols = tx_symbols + noise;

rx_bits = zeros(1, 2 * length(rx_symbols));
for i = 1:length(rx_symbols)
    if rx_symbols(i) < fc + delta_f/2
        rx_bits(2*i-1) = 0;
        rx_bits(2*i) = 0;
    elseif rx_symbols(i) < fc + 1.5*delta_f
        rx_bits(2*i-1) = 0;
        rx_bits(2*i) = 1;
    elseif rx_symbols(i) < fc + 2.5*delta_f
        rx_bits(2*i-1) = 1;
        rx_bits(2*i) = 0;
    else
        rx_bits(2*i-1) = 1;
        rx_bits(2*i) = 1;
    end
end
BER = sum(tx_bits ~= rx_bits) / length(tx_bits);

fprintf('Bit Error Rate (BER): %.4f\n', BER);

figure;
subplot(2, 1, 1);
plot(tx_symbols);
title('Transmitted Symbols (Modulated Signal)');
xlabel('Time Index');
ylabel('Frequency (Hz)');

subplot(2, 1, 2);
plot(rx_symbols); 
title('Received Symbols (Demodulated Signal)');
xlabel('Time Index');
ylabel('Frequency (Hz)');
