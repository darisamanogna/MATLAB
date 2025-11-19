decision_stats_QPSK = received_symbols_noisy / gC(1);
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
