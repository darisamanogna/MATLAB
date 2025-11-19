N = 12000; 
bits1 = randbit(N);
bits2 = randbit(N);
fourpam_symbols = fourpammap(bits1, bits2);

T = 1; 
gT = ones(1, 4);
gC = gT;

received_symbols = filter(gT, 1, fourpam_symbols);
received_symbols = filter(gC, 1, received_symbols);

EbN0_dB = 10; 
EbN0_raw = 10^(EbN0_dB/10);
Es = mean(abs(fourpam_symbols).^2);
Eb = Es / 2;
N0 = Eb / EbN0_raw;
sigma2 = N0 / 2;

noise = sqrt(sigma2) * (randn(1, length(received_symbols)) + 1j*randn(1, length(received_symbols)));
received_symbols_noisy = received_symbols + noise;

decision_stats = received_symbols_noisy / gC(1);
Pe_4PAM = 0.5*erfc(sqrt(0.8*EbN0_raw));
decision_stats_4PAM = received_symbols_noisy / gC(1);
figure;
plot(real(decision_stats_4PAM), imag(decision_stats_4PAM), 'b.');
xlabel('Real Part');
ylabel('Imaginary Part');
title('Decision Statistics for 4PAM');
grid on;

decoded_bits1 = (real(decision_stats_4PAM) > 0);
decoded_bits2 = (imag(decision_stats_4PAM) > 0);
bit_errors_input_4PAM = sum(decoded_bits1 ~= bits1) + sum(decoded_bits2 ~= bits2);

Pe_input_4PAM = bit_errors_input_4PAM / (2*N);
disp(['Bit Error Probability at Input for 4PAM: ', num2str(Pe_input_4PAM)]);

Pe_ideal_4PAM = 0.5*erfc(sqrt(0.8*EbN0_raw));
disp(['Ideal Bit Error Probability for 4PAM: ', num2str(Pe_ideal_4PAM)]);
