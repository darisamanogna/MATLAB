clear all;
close all;
clc;

M = 16; % Number of symbols
EbNo_dB = 0:1:20; % Eb/No values in dB
EbNo = 10.^(EbNo_dB/10); % Eb/No values in linear scale
N = 1e5; % Number of bits
num_iter = 3; % Number of iterations

% Generate random bits
data = randi([0 1], N, 1);

% Modulation schemes
QAM = qammod(data, M);
ASK = askmod(data, M);
FSK = fskmod(data, M);

% Preallocate arrays for BER
sim_QAM = zeros(length(EbNo), num_iter);
sim_ASK = zeros(length(EbNo), num_iter);
sim_FSK = zeros(length(EbNo), num_iter);

% Received signals and tessellations for different Eb/No values
for k = 1:length(EbNo)
    sigma = sqrt(1/(2*EbNo(k)));
    
    for iter = 1:num_iter
        % Received signals
        QAM_received = QAM + sigma.*randn(size(QAM));
        ASK_received = ASK + sigma.*randn(size(ASK));
        FSK_received = FSK + sigma.*randn(size(FSK));

        % Error calculation
        QAM_detected = qamdemod(QAM_received, M);
        ASK_detected = askdemod(ASK_received, M);
        FSK_detected = fskdemod(FSK_received, M);

        sim_QAM(k, iter) = sum(QAM_detected ~= data)/N;
        sim_ASK(k, iter) = sum(ASK_detected ~= data)/N;
        sim_FSK(k, iter) = sum(FSK_detected ~= data)/N;
    end
end

% Plot received signal tessellation for the current iteration in 1x3 subplot
for k = 1:length(EbNo)
    sigma = sqrt(1/(2*EbNo(k)));
    
    % Received signals
    QAM_received = QAM + sigma.*randn(size(QAM));
    ASK_received = ASK + sigma.*randn(size(ASK));
    FSK_received = FSK + sigma.*randn(size(FSK));

    figure;
    
    % QAM
    subplot(1, 3, 1);
    scatter(real(QAM_received(1:1000)), imag(QAM_received(1:1000)), 'b.');
    title(['QAM Received Signal Tessellation for Eb/No = ', num2str(EbNo_dB(k)), ' dB']);
    xlabel('In-Phase');
    ylabel('Quadrature');
    axis([-5 5 -5 5]);
    grid on;

    % ASK
    subplot(1, 3, 2);
    scatter(1:1000, ASK_received(1:1000), 'r.');
    title(['ASK Received Signal Tessellation for Eb/No = ', num2str(EbNo_dB(k)), ' dB']);
    xlabel('Time');
    ylabel('Amplitude');
    axis([0 1000 -5 5]);
    grid on;

    % FSK
    subplot(1, 3, 3);
    scatter(1:1000, FSK_received(1:1000), 'g.');
    title(['FSK Received Signal Tessellation for Eb/No = ', num2str(EbNo_dB(k)), ' dB']);
    xlabel('Time');
    ylabel('Frequency');
    axis([0 1000 -5 5]);
    grid on;
end

% Plot probability of error vs Eb/No
theory_QAM = 2*(1-1/sqrt(M))*qfunc(sqrt(3*EbNo/(M-1)));
theory_ASK = qfunc(sqrt(2*EbNo));
theory_FSK = qfunc(sqrt(2*EbNo));

figure;
semilogy(EbNo_dB, mean(sim_QAM, 2), 'b-*');
hold on;
semilogy(EbNo_dB, mean(sim_ASK, 2), 'r-o');
semilogy(EbNo_dB, mean(sim_FSK, 2), 'g-+');
semilogy(EbNo_dB, theory_QAM, 'b--');
semilogy(EbNo_dB, theory_ASK, 'r--');
semilogy(EbNo_dB, theory_FSK, 'g--');
title('Probability of Error vs Eb/No');
xlabel('Eb/No (dB)');
ylabel('Probability of Error');
legend('QAM (Simulation)', 'ASK (Simulation)', 'FSK (Simulation)', 'QAM (Theory)', 'ASK (Theory)', 'FSK (Theory)');
grid on;

% Functions for modulation and demodulation
function mod_signal = askmod(data, M)
    mod_signal = sqrt(2/M)*data*sqrt(M-1) - (M-1)/sqrt(M);
end

function demod_signal = askdemod(received_signal, M)
    demod_signal = round((received_signal + (M-1)/sqrt(M)) / sqrt(2/M));
end

function mod_signal = fskmod(data, M)
    mod_signal = cos(pi*data/M);
end

function demod_signal = fskdemod(received_signal, M)
    demod_signal = round(M*acos(received_signal)/pi);
end
