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
