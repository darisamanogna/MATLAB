% load echo.mat;
% soundsc(xx,fs);
% fs = 22050; 
% t = (0:length(xx) - 1) / fs; 
% figure;
% plot(t, xx)
% xlabel('Time (s)')
% ylabel('Amplitude')
% title('Speech Waveform')
% 
% pause(1);
% h=soundsc(xx,fs/4);
% y=conv(h,xx);


load echo.mat;
fs = 22050;
t = (0:length(xx) - 1) / fs; 
delay_seconds = 1;
delay_samples = round(delay_seconds * fs);
impulse_response = [1; zeros(delay_samples - 1, 1); 0.25; zeros(length(xx) - delay_samples - 1, 1)];
impulse_response = impulse_response(1:length(xx));
y = conv(xx, impulse_response);
t_output = (0:length(y) - 1) / fs;
figure;
plot(t_output, y)
xlabel('Time (s)')
ylabel('Amplitude')
title('Echoed Speech Waveform')
soundsc(xx, fs/4);
