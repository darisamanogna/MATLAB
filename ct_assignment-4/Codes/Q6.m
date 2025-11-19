symbols = bpskmap(bits);
EbN0_dB = 0:0.1:30;
EbN0 = 10.^(EbN0_dB/10);
P_error = 0.5 * erfc(sqrt(EbN0)); 
[~, idx_1] = min(abs(P_error - 1e-2));
[~, idx_2] = min(abs(P_error - 1e-5));
EbN0_1 = EbN0_dB(idx_1);
EbN0_2 = EbN0_dB(idx_2);

figure;
semilogy(EbN0_dB, P_error, 'LineWidth', 2);
hold on;
semilogy([EbN0_1, EbN0_1], [1e-5, 1], '--r', 'LineWidth', 1.5);
semilogy([EbN0_2, EbN0_2], [1e-5, 1], '--g', 'LineWidth', 1.5);
hold off;

title('Bit Error Probability for BPSK');
xlabel('Eb/N0 (dB)');
ylabel('Bit Error Probability');
legend('Theoretical', 'Eb/N0 for 10^{-2}', 'Eb/N0 for 10^{-5}', 'Location', 'best');
grid on;
xlim([0, 30]);
ylim([1e-5, 1]);

fprintf('Eb/N0 for P_error = 10^-2: %.2f dB\n', EbN0_1);
fprintf('Eb/N0 for P_error = 10^-5: %.2f dB\n', EbN0_2);

Es = 1; 
Eb = Es / 1;
N0 = Eb / 10^(EbN0_1/10);
sigma2 = N0 / 2; 

tx_filter = ones(1, fs);
rx_filter = fliplr(tx_filter); 
tx_signal = upsample(symbols, fs); 
tx_signal = conv(tx_signal, tx_filter);  

noise_real = sqrt(sigma2) * randn(1, length(tx_signal));
noise_imag = sqrt(sigma2) * randn(1, length(tx_signal));
noise = noise_real + 1i * noise_imag;

rx_signal = conv(tx_signal, rx_filter);
rx_signal_noisy = rx_signal(1:length(noise)) + noise;

dec_stat = rx_signal_noisy(1:fs:end);

figure;
scatter(real(dec_stat), imag(dec_stat), 5, 'b', 'filled');
hold on;
scatter(real(symbols), imag(symbols), 50, 'r', 'x');
hold off;

title('Noisy Constellation Diagram');
xlabel('Real Part');
ylabel('Imaginary Part');
legend('Noisy Received Symbols', 'Transmitted Symbols', 'Location', 'best');
grid on;
axis square;
