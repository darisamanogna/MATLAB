% function y=DT_Fourier(xn,No,w)
% y=zeros(length(w));
% 
% for k=-No:No
%     y=sum((x)*exp(-1i*w*k));
% end

function X = DT_Fourier(x, N0, w)
    N = length(x);
    X = zeros(size(w));
    for i = 1:length(w)
        X(i) = sum(x .* exp(-1j * w(i) * (0:N-1 - N0)));
    end
end