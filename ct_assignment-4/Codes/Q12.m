N = 12000; 
bits = randbit(N);
sixteenqam_symbols = sixteenqammap(reshape(bits, 4, N/4)');

EbN0_dB = 10; 
EbN0_raw = 10^(EbN0_dB/10);
Es = mean(abs(sixteenqam_symbols).^2);
Eb = Es / 4;
N0 = Eb / EbN0_raw;
sigma2 = N0 / 2;

noise = sqrt(sigma2) * (randn(1, length(sixteenqam_symbols)) + 1j*randn(1, length(sixteenqam_symbols)));
received_symbols_noisy = sixteenqam_symbols + noise;

decision_stats = received_symbols_noisy;
figure;
plot(real(decision_stats), imag(decision_stats), 'b.');
xlabel('Real Part');
ylabel('Imaginary Part');
title('Decision Statistics for 16QAM');
grid on;

decoded_bits = zeros(1, N);
for k = 1:N/4
    index = find(abs(decision_stats(k) - [-3-3j, -3+3j, 3-3j, 3+3j]) == min(abs(decision_stats(k) - [-3-3j, -3+3j, 3-3j, 3+3j])));
    decoded_bits(4*k-3:4*k) = de2bi(index-1, 4, 'left-msb');
end

bit_errors = sum(decoded_bits ~= bits);
Pe_16QAM = bit_errors / N;
disp(['Bit Error Probability for 16QAM: ', num2str(Pe_16QAM)]);
N = 12000;
bits = randbit(N);
sixteenqam_symbols = sixteenqammap(reshape(bits, 4, N/4)');

EbN0_dB = 10; 
EbN0_raw = 10^(EbN0_dB/10);
Es = mean(abs(sixteenqam_symbols).^2);
Eb = Es / 4;
N0 = Eb / EbN0_raw;
sigma2 = N0 / 2;

noise = sqrt(sigma2) * (randn(1, length(sixteenqam_symbols)) + 1j*randn(1, length(sixteenqam_symbols)));
received_symbols_noisy = sixteenqam_symbols + noise;

decision_stats = received_symbols_noisy;
figure;
plot(real(decision_stats), imag(decision_stats), 'b.');
xlabel('Real Part');
ylabel('Imaginary Part');
title('Decision Statistics for 16QAM');
grid on;

decoded_bits = zeros(1, N);
for k = 1:N/4
    index = find(abs(decision_stats(k) - [-3-3j, -3+3j, 3-3j, 3+3j]) == min(abs(decision_stats(k) - [-3-3j, -3+3j, 3-3j, 3+3j])));
    decoded_bits(4*k-3:4*k) = de2bi(index-1, 4, 'left-msb');
end

bit_errors = sum(decoded_bits ~= bits);
Pe_16QAM = bit_errors / N;
disp(['Bit Error Probability for 16QAM: ', num2str(Pe_16QAM)]);
function symbols = sixteenqammap(bits)
    bc = 2*(2*bits(:, 1) - 1) + (2*bits(:, 2) - 1);
    bs = 2*(2*bits(:, 3) - 1) + (2*bits(:, 4) - 1);
    symbols = bc + 1j*bs;
end
