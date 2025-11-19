[audio_signal, Fs] = audioread("project.wav");
audio_binary = dec2bin(typecast(single(audio_signal(:)), 'uint8'), 8) - '0';
audio_size = size(audio_signal);
samp_freq = Fs;

noise_power = 1; 
noise = sqrt(noise_power) * randn(size(audio_signal));

noisy_audio_signal = audio_signal + noise;

audio_binary_char = num2str(audio_binary);
audio_integers = bin2dec(audio_binary_char);
audio_reconstructed = typecast(uint8(audio_integers), 'int8');
% audio_reconstructed_normalized_raisedcosine = double(audio_reconstructed) / 32767;
audio_reconstructed_normalized_rect = double(audio_reconstructed) / 20000;
audiowrite('reconstructed_audio.wav', audio_reconstructed_normalized_raisedcosine, Fs);

% Play original audio signal
% sound(audio_signal, Fs);
% Play reconstructed audio signal
% sound(audio_reconstructed_normalized_raisedcosine, Fs);
% pause(length(audio_reconstructed_normalized_raisedcosine)/Fs + 1);
sound(audio_reconstructed_normalized_rect, Fs);

function continuous_signal = DAconverter(rx_symbols_upsampled, fs, interpolation_factor)
    continuous_signal = zeros(1, length(rx_symbols_upsampled) * interpolation_factor);
    continuous_signal(1:interpolation_factor:end) = rx_symbols_upsampled;
    continuous_signal = repmat(continuous_signal, interpolation_factor, 1);
    continuous_signal = continuous_signal(:)';
end
