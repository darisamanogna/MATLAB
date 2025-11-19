clc;
clear all;

[audio_signal,Fs] = audioread("project.wav");
audio_binary = dec2bin(typecast( single(audio_signal(:)), 'uint8'), 8 ) - '0';
audio_size = size(audio_signal);
samp_freq=Fs;
disp('samp_freq:');
disp(Fs);

figure;
plot(audio_signal);
title('analog Signal');
xlabel('Sample Index');
ylabel('Amplitude');
figure;
plot(1:1000, audio_binary(1:1000)); 
title('Digital Signal');
xlabel('Sample Index');
ylabel('Amplitude');

sound(audio_signal,Fs);