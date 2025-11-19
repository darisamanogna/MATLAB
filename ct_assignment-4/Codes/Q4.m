T = 1; 
fs = 4/T; 
EbN0_dB = 10;
EbN0 = 10^(EbN0_dB/10); 
Es = 1;
Eb = Es / 1; 
N0 = Eb / EbN0;
sigma2 = N0 / 2;
bits = randbit(12000);
symbols = bpskmap(bits);
tx_filter = ones(1, fs);
rx_filter = fliplr(tx_filter);

tx_signal = upsample(symbols, fs);
tx_signal = conv(tx_signal, tx_filter); 

t = (0:length(tx_signal)-1)/fs;

noise_real = sqrt(sigma2) * randn(1, length(tx_signal));
noise_imag = sqrt(sigma2) * randn(1, length(tx_signal));
noise = noise_real + 1i * noise_imag;

rx_signal = conv(tx_signal, rx_filter); 
rx_signal_noisy = rx_signal(1:length(noise)) + noise;
figure;

subplot(4,1,1);
stem(bits(1:10), 'LineWidth', 2);
title('Generated Bits');
xlabel('Bit Index');
ylabel('Bit Value');
ylim([-0.5, 1.5]);

subplot(4,1,2);
stem(symbols(1:10))
title('Transmitted Signal');
xlabel('Time (s)');
ylabel('Amplitude');

subplot(4,1,3);
plot(rx_signal(1:100));
title('Received Signal without Noise');
xlabel('Time (s)');
ylabel('Amplitude');

subplot(4, 1, 4);
plot(real(received_samples(1:400)));
hold on;
plot(imag(received_samples(1:400)), 'r');
hold off;
title('Received Samples (With Noise)');
xlabel('Sample Index');
ylabel('Value');
legend('Real Part', 'Imaginary Part');
sgtitle(['BPSK Symbol Generation and Reception with AWGN (Eb/N0 = ', num2str(EbN0_dB), ' dB)']);
xlim([0, 5*T]);