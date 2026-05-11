%% Fibonacci

% Define functions
f1 = @(x) 5^x + (2 - cos(x))^2;
f2 = @(x) (x - 1)^2 + exp(x - 5) * sin(x + 3);
f3 = @(x) exp(-3*x) - (sin(x - 2) - 2)^2;

% Initialisation of variables
a = -1; % Upper bound
b = 3; % Lower bound
epsilon = 0.0001;

% Keep epsilon constant, change l
l_l = 0.001;
l_u = 0.1;
n_l = 100;
l_array = linspace(l_l, l_u, n_l);
num_of_iterations_array = zeros(n_l);

for i=1:n_l
    l = l_array(i);
    calc_num = (b - a) / l; % We want Fn to be more than this number
    
    % Finding number of iterations for f calculations
    iterations_num = 1;
    while fibonacci(iterations_num) <= calc_num
        iterations_num = iterations_num + 1;
    end
    num_of_iterations_array(i) = iterations_num;
    Fn = fibonacci(iterations_num);
    Fn_minus_1 = fibonacci(iterations_num - 1);
    Fn_minus_2 = fibonacci(iterations_num - 2);

    % f1
    ak1 = a;
    bk1 = b;
    
    x1 = ak1 + (Fn_minus_2 / Fn) * (bk1 - ak1);
    x2 = ak1 + (Fn_minus_1 / Fn) * (bk1 - ak1);
    for k = 1 : iterations_num - 1
        if k == iterations_num - 1
            x2 = x1 + epsilon;
            if f1(x1) > f1(x2)
                ak1 = x1;
            else
                bk1 = x2;
            end
        elseif (f1(x1) > f1(x2))
            ak1 = x1;
            x1 = x2;
            x2 = ak1 + (fibonacci(iterations_num - k - 1) / fibonacci(iterations_num - k)) * (bk1 - ak1);
        else
            bk1 = x2;
            x2 = x1;
            x1 = ak1 + (fibonacci(iterations_num - k - 2) / fibonacci(iterations_num - k)) * (bk1 - ak1);
        end
    end

    % f2
    ak2 = a;
    bk2 = b;
    
    x1 = ak2 + (Fn_minus_2 / Fn) * (bk2 - ak2);
    x2 = ak2 + (Fn_minus_1 / Fn) * (bk2 - ak2);
    for k = 1 : iterations_num - 1
        if k == iterations_num - 1
            x2 = x1 + epsilon;
            if f2(x1) > f2(x2)
                ak2 = x1;
            else
                bk2 = x2;
            end
        elseif (f2(x1) > f2(x2))
            ak2 = x1;
            x1 = x2;
            x2 = ak2 + (fibonacci(iterations_num - k - 1) / fibonacci(iterations_num - k)) * (bk2 - ak2);
        else
            bk2 = x2;
            x2 = x1;
            x1 = ak2 + (fibonacci(iterations_num - k - 2) / fibonacci(iterations_num - k)) * (bk2 - ak2);
        end
    end

    % f3
    ak3 = a;
    bk3 = b;
    
    x1 = ak3 + (Fn_minus_2 / Fn) * (bk3 - ak3);
    x2 = ak3 + (Fn_minus_1 / Fn) * (bk3 - ak3);
    for k = 1 : iterations_num - 1
        if k == iterations_num - 1
            x2 = x1 + epsilon;
            if f3(x1) > f3(x2)
                ak3 = x1;
            else
                bk3 = x2;
            end
        elseif (f3(x1) > f3(x2))
            ak3 = x1;
            x1 = x2;
            x2 = ak3 + (fibonacci(iterations_num - k - 1) / fibonacci(iterations_num - k)) * (bk3 - ak3);
        else
            bk3 = x2;
            x2 = x1;
            x1 = ak3 + (fibonacci(iterations_num - k - 2) / fibonacci(iterations_num - k)) * (bk3 - ak3);
        end
    end
end

% Plot results
figure
plot(l_array, num_of_iterations_array, ...
     l_array, num_of_iterations_array, '--', ...
     l_array, num_of_iterations_array, ':');
title('Fibonacci', 'Number of f value calculations');
xlabel('l'); ylabel('Num of calculations');
legend('f1', 'f2', 'f3');
grid on;
saveas(gcf, 'Fibonacci - calculations.png');

% Convergence diagrams
% l = 0.003
l = 0.003;
calc_num = (b - a) / l; % We want Fn to be more than this number

% Finding number of iterations for f calculations
iterations_num = 1;
while fibonacci(iterations_num) <= calc_num
    iterations_num = iterations_num + 1;
end

Fn = fibonacci(iterations_num);
Fn_minus_1 = fibonacci(iterations_num - 1);
Fn_minus_2 = fibonacci(iterations_num - 2);

% f1
ak1 = a;
bk1 = b;

x1 = ak1 + (Fn_minus_2 / Fn) * (bk1 - ak1);
x2 = ak1 + (Fn_minus_1 / Fn) * (bk1 - ak1);
for k = 1 : iterations_num - 1
    results_f1_1(k, :) = [ak1, bk1];
    if k == iterations_num - 1
        x2 = x1 + epsilon;
        if f1(x1) > f1(x2)
            ak1 = x1;
        else
            bk1 = x2;
        end
    elseif (f1(x1) > f1(x2))
        ak1 = x1;
        x1 = x2;
        x2 = ak1 + (fibonacci(iterations_num - k - 1) / fibonacci(iterations_num - k)) * (bk1 - ak1);
    else
        bk1 = x2;
        x2 = x1;
        x1 = ak1 + (fibonacci(iterations_num - k - 2) / fibonacci(iterations_num - k)) * (bk1 - ak1);
    end
end

% f2
ak2 = a;
bk2 = b;

x1 = ak2 + (Fn_minus_2 / Fn) * (bk2 - ak2);
x2 = ak2 + (Fn_minus_1 / Fn) * (bk2 - ak2);
for k = 1 : iterations_num - 1
    results_f2_1(k, :) = [ak2, bk2];
    if k == iterations_num - 1
        x2 = x1 + epsilon;
        if f2(x1) > f2(x2)
            ak2 = x1;
        else
            bk2 = x2;
        end
    elseif (f2(x1) > f2(x2))
        ak2 = x1;
        x1 = x2;
        x2 = ak2 + (fibonacci(iterations_num - k - 1) / fibonacci(iterations_num - k)) * (bk2 - ak2);
    else
        bk2 = x2;
        x2 = x1;
        x1 = ak2 + (fibonacci(iterations_num - k - 2) / fibonacci(iterations_num - k)) * (bk2 - ak2);
    end
end

% f3
ak3 = a;
bk3 = b;

x1 = ak3 + (Fn_minus_2 / Fn) * (bk3 - ak3);
x2 = ak3 + (Fn_minus_1 / Fn) * (bk3 - ak3);
for k = 1 : iterations_num - 1
    results_f3_1(i, :) = [ak3, bk3];
    if k == iterations_num - 1
        x2 = x1 + epsilon;
        if f3(x1) > f3(x2)
            ak3 = x1;
        else
            bk3 = x2;
        end
    elseif (f3(x1) > f3(x2))
        ak3 = x1;
        x1 = x2;
        x2 = ak3 + (fibonacci(iterations_num - k - 1) / fibonacci(iterations_num - k)) * (bk3 - ak3);
    else
        bk3 = x2;
        x2 = x1;
        x1 = ak3 + (fibonacci(iterations_num - k - 2) / fibonacci(iterations_num - k)) * (bk3 - ak3);
    end
end

% Plot results
figure
plot(1:length(results_f1_1(:, 1)), results_f1_1(:, 1), ...
    1:length(results_f1_1(:, 2)), results_f1_1(:, 2),'--');
title('Fibonacci', 'f1: a1k and b1k per k, l = 0.003');
xlabel('k'); ylabel('boundary value');
legend('a1k', 'b1k');
saveas(gcf, 'Fibonacci - Bounds f1, l = 0.003.png');

figure
plot(1:length(results_f2_1(:, 1)), results_f2_1(:, 1), ...
    1:length(results_f2_1(:, 2)), results_f2_1(:, 2),'--');
title('Fibonacci', 'f2: a2k and b2k per k, l = 0.003');
xlabel('k'); ylabel('boundary value');
legend('a2k', 'b2k');
saveas(gcf, 'Fibonacci - Bounds f2, l = 0.003.png');

figure
plot(1:length(results_f3_1(:, 1)), results_f3_1(:, 1), ...
    1:length(results_f3_1(:, 2)), results_f3_1(:, 2),'--');
title('Fibonacci', 'f3: a3k and b3k per k, l = 0.003');
xlabel('k'); ylabel('boundary value');
legend('a3k', 'b3k');
saveas(gcf, 'Fibonacci - Bounds f3, l = 0.003.png');

% l = 0.01
l = 0.01;
calc_num = (b - a) / l; % We want Fn to be more than this number

% Finding number of iterations for f calculations
iterations_num = 1;
while fibonacci(iterations_num) <= calc_num
    iterations_num = iterations_num + 1;
end

Fn = fibonacci(iterations_num);
Fn_minus_1 = fibonacci(iterations_num - 1);
Fn_minus_2 = fibonacci(iterations_num - 2);

% f1
ak1 = a;
bk1 = b;

x1 = ak1 + (Fn_minus_2 / Fn) * (bk1 - ak1);
x2 = ak1 + (Fn_minus_1 / Fn) * (bk1 - ak1);
for k = 1 : iterations_num - 1
    results_f1_1(k, :) = [ak1, bk1];
    if k == iterations_num - 1
        x2 = x1 + epsilon;
        if f1(x1) > f1(x2)
            ak1 = x1;
        else
            bk1 = x2;
        end
    elseif (f1(x1) > f1(x2))
        ak1 = x1;
        x1 = x2;
        x2 = ak1 + (fibonacci(iterations_num - k - 1) / fibonacci(iterations_num - k)) * (bk1 - ak1);
    else
        bk1 = x2;
        x2 = x1;
        x1 = ak1 + (fibonacci(iterations_num - k - 2) / fibonacci(iterations_num - k)) * (bk1 - ak1);
    end
end

% f2
ak2 = a;
bk2 = b;

x1 = ak2 + (Fn_minus_2 / Fn) * (bk2 - ak2);
x2 = ak2 + (Fn_minus_1 / Fn) * (bk2 - ak2);
for k = 1 : iterations_num - 1
    results_f2_1(k, :) = [ak2, bk2];
    if k == iterations_num - 1
        x2 = x1 + epsilon;
        if f2(x1) > f2(x2)
            ak2 = x1;
        else
            bk2 = x2;
        end
    elseif (f2(x1) > f2(x2))
        ak2 = x1;
        x1 = x2;
        x2 = ak2 + (fibonacci(iterations_num - k - 1) / fibonacci(iterations_num - k)) * (bk2 - ak2);
    else
        bk2 = x2;
        x2 = x1;
        x1 = ak2 + (fibonacci(iterations_num - k - 2) / fibonacci(iterations_num - k)) * (bk2 - ak2);
    end
end

% f3
ak3 = a;
bk3 = b;

x1 = ak3 + (Fn_minus_2 / Fn) * (bk3 - ak3);
x2 = ak3 + (Fn_minus_1 / Fn) * (bk3 - ak3);
for k = 1 : iterations_num - 1
    results_f3_1(i, :) = [ak3, bk3];
    if k == iterations_num - 1
        x2 = x1 + epsilon;
        if f3(x1) > f3(x2)
            ak3 = x1;
        else
            bk3 = x2;
        end
    elseif (f3(x1) > f3(x2))
        ak3 = x1;
        x1 = x2;
        x2 = ak3 + (fibonacci(iterations_num - k - 1) / fibonacci(iterations_num - k)) * (bk3 - ak3);
    else
        bk3 = x2;
        x2 = x1;
        x1 = ak3 + (fibonacci(iterations_num - k - 2) / fibonacci(iterations_num - k)) * (bk3 - ak3);
    end
end

% Plot results
figure
plot(1:length(results_f1_1(:, 1)), results_f1_1(:, 1), ...
    1:length(results_f1_1(:, 2)), results_f1_1(:, 2),'--');
title('Fibonacci', 'f1: a1k and b1k per k, l = 0.01');
xlabel('k'); ylabel('boundary value');
legend('a1k', 'b1k');
saveas(gcf, 'Fibonacci - Bounds f1, l = 0.01.png');

figure
plot(1:length(results_f2_1(:, 1)), results_f2_1(:, 1), ...
    1:length(results_f2_1(:, 2)), results_f2_1(:, 2),'--');
title('Fibonacci', 'f2: a2k and b2k per k, l = 0.01');
xlabel('k'); ylabel('boundary value');
legend('a2k', 'b2k');
saveas(gcf, 'Fibonacci - Bounds f2, l = 0.01.png');

figure
plot(1:length(results_f3_1(:, 1)), results_f3_1(:, 1), ...
    1:length(results_f3_1(:, 2)), results_f3_1(:, 2),'--');
title('Fibonacci', 'f3: a3k and b3k per k, l = 0.01');
xlabel('k'); ylabel('boundary value');
legend('a3k', 'b3k');
saveas(gcf, 'Fibonacci - Bounds f3, l = 0.01.png');

% l = 0.1
l = 0.1;
calc_num = (b - a) / l; % We want Fn to be more than this number

% Finding number of iterations for f calculations
iterations_num = 1;
while fibonacci(iterations_num) <= calc_num
    iterations_num = iterations_num + 1;
end

Fn = fibonacci(iterations_num);
Fn_minus_1 = fibonacci(iterations_num - 1);
Fn_minus_2 = fibonacci(iterations_num - 2);

% f1
ak1 = a;
bk1 = b;

x1 = ak1 + (Fn_minus_2 / Fn) * (bk1 - ak1);
x2 = ak1 + (Fn_minus_1 / Fn) * (bk1 - ak1);
for k = 1 : iterations_num - 1
    results_f1_1(k, :) = [ak1, bk1];
    if k == iterations_num - 1
        x2 = x1 + epsilon;
        if f1(x1) > f1(x2)
            ak1 = x1;
        else
            bk1 = x2;
        end
    elseif (f1(x1) > f1(x2))
        ak1 = x1;
        x1 = x2;
        x2 = ak1 + (fibonacci(iterations_num - k - 1) / fibonacci(iterations_num - k)) * (bk1 - ak1);
    else
        bk1 = x2;
        x2 = x1;
        x1 = ak1 + (fibonacci(iterations_num - k - 2) / fibonacci(iterations_num - k)) * (bk1 - ak1);
    end
end

% f2
ak2 = a;
bk2 = b;

x1 = ak2 + (Fn_minus_2 / Fn) * (bk2 - ak2);
x2 = ak2 + (Fn_minus_1 / Fn) * (bk2 - ak2);
for k = 1 : iterations_num - 1
    results_f2_1(k, :) = [ak2, bk2];
    if k == iterations_num - 1
        x2 = x1 + epsilon;
        if f2(x1) > f2(x2)
            ak2 = x1;
        else
            bk2 = x2;
        end
    elseif (f2(x1) > f2(x2))
        ak2 = x1;
        x1 = x2;
        x2 = ak2 + (fibonacci(iterations_num - k - 1) / fibonacci(iterations_num - k)) * (bk2 - ak2);
    else
        bk2 = x2;
        x2 = x1;
        x1 = ak2 + (fibonacci(iterations_num - k - 2) / fibonacci(iterations_num - k)) * (bk2 - ak2);
    end
end

% f3
ak3 = a;
bk3 = b;

x1 = ak3 + (Fn_minus_2 / Fn) * (bk3 - ak3);
x2 = ak3 + (Fn_minus_1 / Fn) * (bk3 - ak3);
for k = 1 : iterations_num - 1
    results_f3_1(i, :) = [ak3, bk3];
    if k == iterations_num - 1
        x2 = x1 + epsilon;
        if f3(x1) > f3(x2)
            ak3 = x1;
        else
            bk3 = x2;
        end
    elseif (f3(x1) > f3(x2))
        ak3 = x1;
        x1 = x2;
        x2 = ak3 + (fibonacci(iterations_num - k - 1) / fibonacci(iterations_num - k)) * (bk3 - ak3);
    else
        bk3 = x2;
        x2 = x1;
        x1 = ak3 + (fibonacci(iterations_num - k - 2) / fibonacci(iterations_num - k)) * (bk3 - ak3);
    end
end

% Plot results
figure
plot(1:length(results_f1_1(:, 1)), results_f1_1(:, 1), ...
    1:length(results_f1_1(:, 2)), results_f1_1(:, 2),'--');
title('Fibonacci', 'f1: a1k and b1k per k, l = 0.1');
xlabel('k'); ylabel('boundary value');
legend('a1k', 'b1k');
saveas(gcf, 'Fibonacci - Bounds f1, l = 0.1.png');

figure
plot(1:length(results_f2_1(:, 1)), results_f2_1(:, 1), ...
    1:length(results_f2_1(:, 2)), results_f2_1(:, 2),'--');
title('Fibonacci', 'f2: a2k and b2k per k, l = 0.1');
xlabel('k'); ylabel('boundary value');
legend('a2k', 'b2k');
saveas(gcf, 'Fibonacci - Bounds f2, l = 0.1.png');

figure
plot(1:length(results_f3_1(:, 1)), results_f3_1(:, 1), ...
    1:length(results_f3_1(:, 2)), results_f3_1(:, 2),'--');
title('Fibonacci', 'f3: a3k and b3k per k, l = 0.1');
xlabel('k'); ylabel('boundary value');
legend('a3k', 'b3k');
saveas(gcf, 'Fibonacci - Bounds f3, l = 0.1.png');