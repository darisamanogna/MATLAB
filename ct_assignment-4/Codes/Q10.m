N = 12000; 
bits1 = randbit(N);
bits2 = randbit(N);
qpsk_symbols = qpskmap(bits1, bits2);

T = 1; 
gT = ones(1, 4);
gC = gT; 

received_symbols = filter(gT, 1, qpsk_symbols);
received_symbols = filter(gC, 1, received_symbols);

EbN0_dB = 10; 
EbN0_raw = 10^(EbN0_dB/10);
Es = mean(abs(qpsk_symbols).^2);
Eb = Es / 2;
N0 = Eb / EbN0_raw;
sigma2 = N0 / 2;

noise = sqrt(sigma2) * (randn(1, length(received_symbols)) + 1j*randn(1, length(received_symbols)));
received_symbols_noisy = received_symbols + noise;

decision_stats = received_symbols_noisy / gC(1);
Pe_QPSK = 0.5*erfc(sqrt(2*EbN0_raw));

figure;
plot(real(decision_stats_QPSK), imag(decision_stats_QPSK), 'b.');
xlabel('Real Part');
ylabel('Imaginary Part');
title('Decision Statistics for QPSK');
grid on;

decoded_bits1 = (real(decision_stats_QPSK) > 0);
decoded_bits2 = (imag(decision_stats_QPSK) > 0);
bit_errors_input_QPSK = sum(decoded_bits1 ~= bits1) + sum(decoded_bits2 ~= bits2);

Pe_input_QPSK = bit_errors_input_QPSK / (2*N);
disp(['Bit Error Probability at Input for QPSK: ', num2str(Pe_input_QPSK)]);

Pe_ideal_QPSK = 0.5*erfc(sqrt(2*EbN0_raw));
disp(['Ideal Bit Error Probability for QPSK: ', num2str(Pe_ideal_QPSK)]);
