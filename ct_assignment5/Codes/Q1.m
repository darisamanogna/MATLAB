E = 1; 
num_samples = 100; 
sigma_values = [0.1, 0.3, 0.5];

for idx = 1:length(sigma_values)
    sigma = sigma_values(idx);

    n0 = sqrt(sigma) * randn(num_samples, 1);
    n1 = sqrt(sigma) * randn(num_samples, 1);

    r0_1 = sqrt(E) + n0;
    r1_1 = n1;
    r0_2 = n0;
    r1_2 = sqrt(E) + n1;

    figure;
    scatter(r0_1, r1_1, 'b', 'DisplayName', '(r0, r1) = (√E + n0, n1)');
    hold on;
    scatter(r0_2, r1_2, 'r', 'DisplayName', '(r0, r1) = (n0, √E + n1)');
    title(['Sigma = ', num2str(sigma)]);
    xlabel('r0');
    ylabel('r1');
    legend;
    grid on;
    hold off;
end
