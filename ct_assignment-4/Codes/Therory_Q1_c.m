f = @(a, x) sinc(1-a).^2 .* sinc(a).^2;
a_values = linspace(0, 1, 1000);
integral_values = zeros(size(a_values));
for i = 1:length(a_values)
    integral_values(i) = integral(@(x) f(a_values(i), x), 0, 0.95*(1-4*a_values(i)/3)/(2*(1-a_values(i))^2), 'ArrayValued', true);
end
plot(a_values, integral_values, 'LineWidth', 2);
xlabel('a');
ylabel('Integral value');
title('Relationship between 95% Bandwidth and a');
grid on;
