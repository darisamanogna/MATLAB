z0 = 1;   
y0 = 1;    

tspan = 0:0.1:20; 
initial_conditions = [y0; z0; 1]; 
[t, result] = ode45(@ode_system, tspan, initial_conditions);

y = result(:, 1);
z = result(:, 2);
x = result(:, 3);

x_step = zeros(size(t));
x_step(t >= 5 & t < 10) = 2;
x_step(t >= 10 & t < 15) = 4;
x_step(t >= 15 & t <=20) = 8;

figure;

subplot(3,1,1);
plot(t,x_step, 'g-', 'LineWidth', 2);
title('X (input)');
xlabel('Time');
ylabel('x');

subplot(3,1,2);
plot(t, y, 'b-', 'LineWidth', 2);
title('Y (internal variable)');
xlabel('Time');
ylabel('y');
ylim([min(y), max(y)]); 

subplot(3,1,3);
plot(t, z, 'r-', 'LineWidth', 2);
title('Z (output)');
xlabel('Time');
ylabel('z');
ylim([min(z), max(z)]); 

function dydt = ode_system(t, yzx)
    persistent x0  
    
    y = yzx(1);
    z = yzx(2);
    x = yzx(3);

    z0 = 1;

    if isempty(x0)
        x0 = x;
    end
    
    if t >= 5 && t < 10
        x_input = 2 * x0; 
    elseif t >= 10 && t < 15
        x_input = 4 * x0; 
    elseif t >= 15 && t < 20
        x_input = 8 * x0; 
    else
        x_input = x; 
    end

    dydt = [
        z * y * (z - z0);
        x / y - z;
        x_input - x; 
    ];
end
