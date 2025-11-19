T = 1; 
fs = 4/T; 
bits = randbit(12000);
symbols = bpskmap(bits);
tx_filter = ones(1, fs);
rx_filter = fliplr(tx_filter); 

tx_signal = upsample(symbols, fs); 
tx_signal = conv(tx_signal, tx_filter); 
t = (0:length(tx_signal)-1)/fs;
rx_signal = conv(tx_signal, rx_filter); 

figure;

subplot(3,1,1);
stem(bits(1:20), 'LineWidth', 2);
title('Generated Bits');
xlabel('Bit Index');
ylabel('Bit Value');
ylim([-0.5, 1.5]);

subplot(3,1,2);
stem(symbols(1:20));
title('Transmitted Signal');
xlabel('Time (s)');
ylabel('Amplitude');

subplot(3,1,3);
plot(t, rx_signal(1:length(tx_signal)), 'LineWidth', 2);
title('Received Signal (Noiseless)');
xlabel('Time (s)');
ylabel('Amplitude');

xlim([0, 5*T]);
