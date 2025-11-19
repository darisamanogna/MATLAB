f=25;
fs = 400; 
t = 0:1/fs:1;

xt = 8 * cos(2*pi*f*t);

quantization_error_2 = xt - xq_2;
quantization_error_6 = xt - xq_6;

SNR_2 = 10 * log10(var(xt) / var(quantization_error_2));
SNR_6 = 10 * log10(var(xt) / var(quantization_error_6));

fprintf('SNR (2-bit quantization): %.2f dB\n', SNR_2);
fprintf('SNR (6-bit quantization): %.2f dB\n', SNR_6);