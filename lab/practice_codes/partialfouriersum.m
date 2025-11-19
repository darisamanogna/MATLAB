% rollnumber=2022102021;
% last1=rem(rollnumber,10);
% last=last1+6;
% f=last/10;
% % disp(last);
% n=0:last/10000:2*last*pi;
% M=last;
% N=100*last;
% xn=sin(2*pi*f*n);

% function y= partialfouriersum(A,T,time_grid)
% N=(length(A)-1)/2;
% y=zeros(size(time_grid));
% wo=2*pi/T;
% for k=-N:N
%     y=y+A(k+N+1)*exp(1i*k*wo*time_grid);
% 
% end
% end

function y = partialfouriersum(A, T, time_grid)
    N = (length(A) - 1) / 2;
    y = zeros(size(time_grid));
    w0 = 2*pi/T;

    for k = -N:N
        y = y + A(k + N + 1) * exp(1i * k * w0 * time_grid);
    end
end