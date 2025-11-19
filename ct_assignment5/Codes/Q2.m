M = 8;  
N = 1000; 
Eb_N0_dB = -10:10;  
frequencies = [1, 2, 3, 4, 5, 6, 7, 8];  

symbols = randi([0, M-1], 1, N);
ber_bandwidth_optimal = calculate_ber(Eb_N0_dB, frequencies, N, symbols);
ber_prob_error_optimal = calculate_ber(Eb_N0_dB, 1:M, N, symbols);

figure;
semilogy(Eb_N0_dB, ber_bandwidth_optimal, 'b-o', 'DisplayName', 'Bandwidth Optimal');
hold on;
semilogy(Eb_N0_dB, ber_prob_error_optimal, 'r-s', 'DisplayName', 'Probability of Error Optimal');
xlabel('Eb/N0 (dB)');
ylabel('Bit Error Rate (BER)');
title('8-ary FSK: BER vs Eb/N0');
grid on;
legend;
hold off;

% Plot spectrum for each frequency separation
figure;
stem(frequencies, ones(size(frequencies)), 'filled');
xlabel('Frequency (Hz)');
ylabel('Amplitude');
title('Spectrum for Frequency Separations');
xlim([0.5, M + 0.5]);
grid on;

function modulated_signal = modulate(symbols, frequencies)
    M = 8; 
    modulated_signal = exp(1j * 2 * pi * frequencies(symbols+1) / M);
end

function decoded_symbols = demodulate(received_signal, frequencies)
    M = 8;  
    decoded_symbols = zeros(1, length(received_signal));
    for i = 1:length(received_signal)
        distances = abs(received_signal(i) - exp(1j * 2 * pi * frequencies / M));
        [~, decoded_symbols(i)] = min(distances);
    end
    decoded_symbols = decoded_symbols - 1;
end

function ber = calculate_ber(Eb_N0_dB, frequencies, N, symbols)
    M = 8;
    ber = zeros(size(Eb_N0_dB));
    for i = 1:length(Eb_N0_dB)
        snr = 10^(Eb_N0_dB(i) / 10);
        noise = sqrt(1 / (2 * snr)) * (randn(1, N) + 1j * randn(1, N));
        received_signal = modulate(symbols, frequencies) + noise;
        decoded_symbols = demodulate(received_signal, frequencies);
        ber(i) = sum(decoded_symbols ~= symbols) / N;

        if i == 1
            figure;
            subplot(3,1,3);
            plot(decoded_symbols);
            title("Demodulated Signal");
            xlabel('Sample');
            ylabel('Symbol');

            subplot(3,1,1);
            plot(symbols);
            title("Original Signal");
            xlabel('Sample');
            ylabel('Symbol');

            subplot(3,1,2);
            plot(abs(received_signal));
            title("Modulated Signal");
            xlabel('Sample');
            ylabel('Amplitude');
        end
    end
end
