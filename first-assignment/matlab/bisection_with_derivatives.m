%% Bisection with Derivatives

% Define functioss
syms f1(x);
syms f2(x);
syms f3(x);
f1(x) = 5^x + (2 - cos(x))^2;
f2(x) = (x - 1)^2 + exp(x - 5) * sin(x + 3);
f3(x) = exp(-3*x) - (sin(x - 2) - 2)^2;

% Initialisation of variables
a = -1; % Upper bound
b = 3; % Lower bound
df1 = diff(f1);
df2 = diff(f2);
df3 = diff(f3);

l_l = 0.001;
l_u = 0.1;
n_l = 100;
l_array = linspace(l_l, l_u, n_l);
num_of_iterations_array = zeros(n_l);

for i=1:n_l
    l = l_array(i);
    calc_num = l / (b - a);

    % Finding number of iterations for f calculations
    iterations_num = 1;
    while (1/2) ^ iterations_num >= calc_num
        iterations_num = iterations_num + 1;
    end
    num_of_iterations_array(i) = iterations_num;
    
    % f1
    ak1 = a;
    bk1 = b;
    for k = 1 : iterations_num - 1
        x = (ak1 + bk1) / 2;
        if df1(x) == 0
            break
        elseif df1(x) > 0
            bk1 = x;
        else
            ak1 = x;
        end
    end

    % f2
    ak2 = a;
    bk2 = b;
    for k = 1 : iterations_num - 1
        x = (ak2 + bk2) / 2;
        if df2(x) == 0
            break
        elseif df2(x) > 0
            bk2 = x;
        else
            ak2 = x;
        end
    end

    % f3
    ak3 = a;
    bk3 = b;
    for k = 1 : iterations_num - 1
        x = (ak3 + bk3) / 2;
        if df3(x) == 0
            break
        elseif df3(x) > 0
            bk3 = x;
        else
            ak3 = x;
        end
    end
end

figure
plot(l_array, num_of_iterations_array, ...
     l_array, num_of_iterations_array, '--', ...
     l_array, num_of_iterations_array, ':');
title('Bisection with Derivatives', 'Number of f value calculations');
xlabel('l'); ylabel('Num of calculations');
legend('f1', 'f2', 'f3');
grid on;
saveas(gcf, 'Bisection with Derivatives - calculations.png');

% Convergence diagrams
% l = 0.003
l = 0.003;
calc_num = l / (b - a);

% Finding number of iterations for f calculations
iterations_num = 1;
while (1/2) ^ iterations_num >= calc_num
    iterations_num = iterations_num + 1;
end
num_of_iterations_array(i) = iterations_num;

% f1
ak1 = a;
bk1 = b;
for k = 1 : iterations_num - 1
    results_f1_1(k, :) = [ak1, bk1];
    x = (ak1 + bk1) / 2;
    if df1(x) == 0
        break
    elseif df1(x) > 0
        bk1 = x;
    else
        ak1 = x;
    end
   
end

% f2
ak2 = a;
bk2 = b;
for k = 1 : iterations_num - 1
    results_f2_1(k, :) = [ak2, bk2];
    x = (ak2 + bk2) / 2;
    if df2(x) == 0
        break
    elseif df2(x) > 0
        bk2 = x;
    else
        ak2 = x;
    end    
end

% f3
ak3 = a;
bk3 = b;
for k = 1 : iterations_num - 1
    results_f3_1(k, :) = [ak3, bk3];
    x = (ak3 + bk3) / 2;
    if df3(x) == 0
        break
    elseif df3(x) > 0
        bk3 = x;
    else
        ak3 = x;
    end
end

% Plot results
figure
plot(1:length(results_f1_1(:, 1)), results_f1_1(:, 1), ...
    1:length(results_f1_1(:, 2)), results_f1_1(:, 2),'--');
title('Bisection with Derivatives', 'f1: a1k and b1k per k, l = 0.003');
xlabel('k'); ylabel('boundary value');
legend('a1k', 'b1k');
saveas(gcf, 'Bisection with Derivatives - Bounds f1, l = 0.003.png');

figure
plot(1:length(results_f2_1(:, 1)), results_f2_1(:, 1), ...
    1:length(results_f2_1(:, 2)), results_f2_1(:, 2),'--');
title('Bisection with Derivatives', 'f2: a2k and b2k per k, l = 0.003');
xlabel('k'); ylabel('boundary value');
legend('a2k', 'b2k');
saveas(gcf, 'Bisection with Derivatives - Bounds f2, l = 0.003.png');

figure
plot(1:length(results_f3_1(:, 1)), results_f3_1(:, 1), ...
    1:length(results_f3_1(:, 2)), results_f3_1(:, 2),'--');
title('Bisection with Derivatives', 'f3: a3k and b3k per k, l = 0.003');
xlabel('k'); ylabel('boundary value');
legend('a3k', 'b3k');
saveas(gcf, 'Bisection with Derivatives - Bounds f3, l = 0.003.png');

% l = 0.01
l = 0.01;
calc_num = l / (b - a);

% Finding number of iterations for f calculations
iterations_num = 1;
while (1/2) ^ iterations_num >= calc_num
    iterations_num = iterations_num + 1;
end
num_of_iterations_array(i) = iterations_num;

% f1
ak1 = a;
bk1 = b;
for k = 1 : iterations_num - 1
    results_f1_1(k, :) = [ak1, bk1];
    x = (ak1 + bk1) / 2;
    if df1(x) == 0
        break
    elseif df1(x) > 0
        bk1 = x;
    else
        ak1 = x;
    end
   
end

% f2
ak2 = a;
bk2 = b;
for k = 1 : iterations_num - 1
    results_f2_1(k, :) = [ak2, bk2];
    x = (ak2 + bk2) / 2;
    if df2(x) == 0
        break
    elseif df2(x) > 0
        bk2 = x;
    else
        ak2 = x;
    end    
end

% f3
ak3 = a;
bk3 = b;
for k = 1 : iterations_num - 1
    results_f3_1(k, :) = [ak3, bk3];
    x = (ak3 + bk3) / 2;
    if df3(x) == 0
        break
    elseif df3(x) > 0
        bk3 = x;
    else
        ak3 = x;
    end
end

% Plot results
figure
plot(1:length(results_f1_1(:, 1)), results_f1_1(:, 1), ...
    1:length(results_f1_1(:, 2)), results_f1_1(:, 2),'--');
title('Bisection with Derivatives', 'f1: a1k and b1k per k, l = 0.01');
xlabel('k'); ylabel('boundary value');
legend('a1k', 'b1k');
saveas(gcf, 'Bisection with Derivatives - Bounds f1, l = 0.01.png');

figure
plot(1:length(results_f2_1(:, 1)), results_f2_1(:, 1), ...
    1:length(results_f2_1(:, 2)), results_f2_1(:, 2),'--');
title('Bisection with Derivatives', 'f2: a2k and b2k per k, l = 0.01');
xlabel('k'); ylabel('boundary value');
legend('a2k', 'b2k');
saveas(gcf, 'Bisection with Derivatives - Bounds f2, l = 0.01.png');

figure
plot(1:length(results_f3_1(:, 1)), results_f3_1(:, 1), ...
    1:length(results_f3_1(:, 2)), results_f3_1(:, 2),'--');
title('Bisection with Derivatives', 'f3: a3k and b3k per k, l = 0.01');
xlabel('k'); ylabel('boundary value');
legend('a3k', 'b3k');
saveas(gcf, 'Bisection with Derivatives - Bounds f3, l = 0.01.png');

% l = 0.1
l = 0.1;
calc_num = l / (b - a);

% Finding number of iterations for f calculations
iterations_num = 1;
while (1/2) ^ iterations_num >= calc_num
    iterations_num = iterations_num + 1;
end
num_of_iterations_array(i) = iterations_num;

% f1
ak1 = a;
bk1 = b;
for k = 1 : iterations_num - 1
    results_f1_1(k, :) = [ak1, bk1];
    x = (ak1 + bk1) / 2;
    if df1(x) == 0
        break
    elseif df1(x) > 0
        bk1 = x;
    else
        ak1 = x;
    end
   
end

% f2
ak2 = a;
bk2 = b;
for k = 1 : iterations_num - 1
    results_f2_1(k, :) = [ak2, bk2];
    x = (ak2 + bk2) / 2;
    if df2(x) == 0
        break
    elseif df2(x) > 0
        bk2 = x;
    else
        ak2 = x;
    end    
end

% f3
ak3 = a;
bk3 = b;
for k = 1 : iterations_num - 1
    results_f3_1(k, :) = [ak3, bk3];
    x = (ak3 + bk3) / 2;
    if df3(x) == 0
        break
    elseif df3(x) > 0
        bk3 = x;
    else
        ak3 = x;
    end
end

% Plot results
figure
plot(1:length(results_f1_1(:, 1)), results_f1_1(:, 1), ...
    1:length(results_f1_1(:, 2)), results_f1_1(:, 2),'--');
title('Bisection with Derivatives', 'f1: a1k and b1k per k, l = 0.1');
xlabel('k'); ylabel('boundary value');
legend('a1k', 'b1k');
saveas(gcf, 'Bisection with Derivatives - Bounds f1, l = 0.1.png');

figure
plot(1:length(results_f2_1(:, 1)), results_f2_1(:, 1), ...
    1:length(results_f2_1(:, 2)), results_f2_1(:, 2),'--');
title('Bisection with Derivatives', 'f2: a2k and b2k per k, l = 0.1');
xlabel('k'); ylabel('boundary value');
legend('a2k', 'b2k');
saveas(gcf, 'Bisection with Derivatives - Bounds f2, l = 0.1.png');

figure
plot(1:length(results_f3_1(:, 1)), results_f3_1(:, 1), ...
    1:length(results_f3_1(:, 2)), results_f3_1(:, 2),'--');
title('Bisection with Derivatives', 'f3: a3k and b3k per k, l = 0.1');
xlabel('k'); ylabel('boundary value');
legend('a3k', 'b3k');
saveas(gcf, 'Bisection with Derivatives - Bounds f3, l = 0.1.png');