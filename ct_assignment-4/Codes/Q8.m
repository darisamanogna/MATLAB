tx_bits1 = randi([0, 1], 1, 6000);
tx_bits2 = randi([0, 1], 1, 6000);

tx_symbols1 = fourpammap(tx_bits1);
tx_symbols2 = fourpammap(tx_bits2);

tx_symbols = [tx_symbols1; tx_symbols2];

N = length(tx_symbols); 
EbN0_dB_range = 0:0.1:10; 
EbN0_range = 10.^(EbN0_dB_range / 10); 

Q_function = @(x) 0.5 * erfc(sqrt(x / 5));
bit_error_prob = Q_function(2 * EbN0_range);

figure;
semilogy(EbN0_dB_range, bit_error_prob, 'b', 'LineWidth', 2);
grid on;
xlabel('Eb/N0 (dB)');
ylabel('Bit Error Probability');
title('Bit Error Probability for Gray Coded 4PAM');
ylim([1e-6, 1]);
xlim([0, 10]);
hold on;
plot([EbN0_dB_range(find(bit_error_prob <= 1e-2, 1, 'first')),...
    EbN0_dB_range(find(bit_error_prob <= 1e-2, 1, 'first'))],...
    [1e-6, 1], 'r--', 'LineWidth', 2);
text(EbN0_dB_range(find(bit_error_prob <= 1e-2, 1, 'first')), 1e-2,...
    sprintf('Eb/N0 = %.2f dB', EbN0_dB_range(find(bit_error_prob <= 1e-2, 1, 'first'))),...
    'VerticalAlignment', 'bottom', 'HorizontalAlignment', 'right', 'FontSize', 12);
legend('4PAM', '10^{-2} BER', 'Location', 'best');

function symbols = fourpammap(bits)
    L = length(bits);
    symbols = zeros(1, L / 2);
    
    for i = 1:2:L
        if bits(i) == 0 && bits(i + 1) == 0
            symbols((i + 1) / 2) = -3;
        elseif bits(i) == 0 && bits(i + 1) == 1
            symbols((i + 1) / 2) = -1;
        elseif bits(i) == 1 && bits(i + 1) == 1
            symbols((i + 1) / 2) = 1;
        elseif bits(i) == 1 && bits(i + 1) == 0
            symbols((i + 1) / 2) = 3;
        end
    end
end
