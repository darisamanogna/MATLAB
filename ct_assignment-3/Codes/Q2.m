fs = 400;          
t = 0:1/fs:1-1/fs; 
f = 25;           
x = 8*cos(2*pi*f*t); 
range = 7;        

levels_2bit = linspace(-range, range, 2^2);
levels_6bit = linspace(-range, range, 2^6);

xq_2bit = quantize_signal(x, levels_2bit);
xq_6bit = quantize_signal(x, levels_6bit);

error_2bit = x - xq_2bit;
error_6bit = x - xq_6bit;

figure;
subplot(3,1,1);
plot(t, x);
title('Original Speech Signal');
xlabel('Time (s)');
ylabel('Amplitude');

subplot(3,1,2);
stem(t, xq_2bit);
title('Quantized Speech (2-bit)');
xlabel('Time (s)');
ylabel('Amplitude');


subplot(3,1,3);
plot(t, error_2bit);
title('Quantization Error (2-bit)');
xlabel('Time (s)');
ylabel('Error');

figure;
subplot(3,1,1);
plot(t, x);
title('Original Speech Signal');
xlabel('Time (s)');
ylabel('Amplitude');

subplot(3,1,2);
stem(t, xq_6bit);
title('Quantized Speech (6-bit)');
xlabel('Time (s)');
ylabel('Amplitude');

subplot(3,1,3);
plot(t, error_6bit);
title('Quantization Error (6-bit)');
xlabel('Time (s)');
ylabel('Error');

snr_2bit = 10*log10(var(x) / var(error_2bit));
snr_6bit = 10*log10(var(x) / var(error_6bit));

disp(['SNR for 2-bit quantization: ', num2str(snr_2bit), ' dB']);
disp(['SNR for 6-bit quantization: ', num2str(snr_6bit), ' dB']);

function xq = quantize_signal(x, levels)
    xq = zeros(size(x));
    for i = 1:length(x)
        [~, index] = min(abs(x(i) - levels));
        xq(i) = levels(index);
    end
end

