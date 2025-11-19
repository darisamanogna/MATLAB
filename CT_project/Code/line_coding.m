[audio_data_1, sample_rate] = audioread('project.wav', [1, 1000]);
wavbinary = dec2bin(typecast(single(audio_data_1(:)), 'uint8'), 8) - '0';
orig_size = size(audio_data_1);
fc = 100;
delta_f = 24000;

symbol_sequence = zeros(1, size(wavbinary, 1) * size(wavbinary, 2) / 2); 
index = 1;
for row = 1:size(wavbinary, 1)
    for col = 1:2:size(wavbinary, 2)
        if col + 1 <= size(wavbinary, 2)
            if wavbinary(row, col) == 0 && wavbinary(row, col+1) == 0
                symbol_sequence(index) = fc;
            elseif wavbinary(row, col) == 0 && wavbinary(row, col+1) == 1
                symbol_sequence(index) = fc + delta_f;
            elseif wavbinary(row, col) == 1 && wavbinary(row, col+1) == 0
                symbol_sequence(index) = fc + 2 * delta_f;
            elseif wavbinary(row, col) == 1 && wavbinary(row, col+1) == 1
                symbol_sequence(index) = fc + 3 * delta_f;
            end
            index = index + 1;
        end
    end
end

disp(symbol_sequence(1:10));

Tb = 1 / (8 * sample_rate);

rectangular_pulse = ones(1, round(Tb * sample_rate));
roll_off_factor = 0.5;
t =  -100 * Tb / 2 : 1/sample_rate : 100 * Tb / 2;

raised_cosine_pulse = raised_cosine(roll_off_factor, length(t), length(t));
figure;
plot(raised_cosine_pulse);

line_coded_rectangular = zeros(1, length(symbol_sequence) * length(rectangular_pulse));
line_coded_raised_cosine = zeros(1, length(symbol_sequence) * length(raised_cosine_pulse));

index_rectangular = 1;
for i = 1:length(symbol_sequence)
    line_coded_rectangular(index_rectangular:index_rectangular+length(rectangular_pulse)-1) = symbol_sequence(i) * rectangular_pulse;
    index_rectangular = index_rectangular + length(rectangular_pulse);
end

index_raised_cosine = 1;
for i = 1:length(symbol_sequence)
    line_coded_raised_cosine(index_raised_cosine:index_raised_cosine+length(raised_cosine_pulse)-1) = symbol_sequence(i) * raised_cosine_pulse;
    index_raised_cosine = index_raised_cosine + length(raised_cosine_pulse);
end


figure;

plot(0:length(line_coded_raised_cosine)-1, line_coded_raised_cosine, 'b');
plot(1:5000,line_coded_raised_cosine(1:5000));
title('Line Coded Signal with Raised Cosine Pulse');
xlabel('Sample Index');
ylabel('Amplitude');

function rc = raised_cosine(a, m, n)
    if mod(m * n, 2) ~= 0
        if mod(m, 2) == 0
            n = n + 1; 
        else
            m = m + 1; 
        end
    end
    rc = rcosdesign(a, n, m, 'sqrt');
end



