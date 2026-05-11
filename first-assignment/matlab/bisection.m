%% Bisection

% Define functioss
f1 = @(x) 5^x + (2 - cos(x))^2;
f2 = @(x) (x - 1)^2 + exp(x - 5) * sin(x + 3);
f3 = @(x) exp(-3*x) - (sin(x - 2) - 2)^2;

% Initialisation of variables
a = -1; % Upper bound
b = 3; % Lower bound

% Keep l constant, change epsilon
l = 0.01;
e_l = 0.00001; % Setting up lower and upper epsilon
e_u = (l / 2) - e_l;
n = 100;
epsilon_array = linspace(e_l, e_u, n);
results_con_l = zeros(3,n);

for i=1:n
    epsilon = epsilon_array(i);
    
    % f1
    ak1 = a;
    bk1 = b;
    iterations_1 = 1;
    while (bk1 - ak1 > l)
        x1 = ((ak1 + bk1) / 2) - epsilon;
        x2 = ((ak1 + bk1) / 2) + epsilon;
        if (f1(x1) < f1(x2))
            bk1 = x2;
        else
            ak1 = x1;
        end
        iterations_1 = iterations_1 + 1;
    end
    
    % f2
    ak2 = a;
    bk2 = b;
    iterations_2 = 1;
    while (bk2 - ak2 > l)
        x1 = ((ak2 + bk2) / 2) - epsilon;
        x2 = ((ak2 + bk2) / 2) + epsilon;
        if (f2(x1) < f2(x2))
            bk2 = x2;
        else
            ak2 = x1;
        end
        iterations_2 = iterations_2 + 1;
    end
    
    % f3
    ak3 = a;
    bk3 = b;
    iterations_3 = 1;
    while (bk3 - ak3 > l)
        x1 = ((ak3 + bk3) / 2) - epsilon;
        x2 = ((ak3 + bk3) / 2) + epsilon;
        if (f3(x1) < f3(x2))
            bk3 = x2;
        else
            ak3 = x1;
        end
        iterations_3 = iterations_3 + 1;
    end

    % Store results for each function
    results_con_l(:,i) = [iterations_1 * 2, iterations_2 * 2, iterations_3 * 2];
end

% Plot results
figure
plot(epsilon_array, results_con_l(1, :), ...
     epsilon_array, results_con_l(2, :), '--', ...
     epsilon_array, results_con_l(3, :), ':');
title('Bisection', 'Number of f value calculations, l = const.');
xlabel('Epsilon'); ylabel('Num of calculations');
legend('f1', 'f2', 'f3');
grid on;
saveas(gcf, 'Bisection - const l.png');

% Keep epsilon constant, change l
epsilon = 0.001;
l_l = 0.003;
l_u = 0.1;
l_array = linspace(l_l, l_u, n);
results_var_l = zeros(3,n);

for i=1:n
    l = l_array(i);
    
    % f1
    ak1 = a;
    bk1 = b;
    iterations_1 = 1;
    while (bk1 - ak1 > l)
        x1 = ((ak1 + bk1) / 2) - epsilon;
        x2 = ((ak1 + bk1) / 2) + epsilon;
        if (f1(x1) < f1(x2))
            bk1 = x2;
        else
            ak1 = x1;
        end
        iterations_1 = iterations_1 + 1;
    end
    
    % f2
    ak2 = a;
    bk2 = b;
    iterations_2 = 1;
    while (bk2 - ak2 > l)
        x1 = ((ak2 + bk2) / 2) - epsilon;
        x2 = ((ak2 + bk2) / 2) + epsilon;
        if (f2(x1) < f2(x2))
            bk2 = x2;
        else
            ak2 = x1;
        end
        iterations_2 = iterations_2 + 1;
    end
    
    % f3
    ak3 = a;
    bk3 = b;
    iterations_3 = 1;
    while (bk3 - ak3 > l)
        x1 = ((ak3 + bk3) / 2) - epsilon;
        x2 = ((ak3 + bk3) / 2) + epsilon;
        if (f3(x1) < f3(x2))
            bk3 = x2;
        else
            ak3 = x1;
        end
        iterations_3 = iterations_3 + 1;
    end

    % Store results for each function
    results_var_l(:,i) = [iterations_1 * 2, iterations_2 * 2, iterations_3 * 2];
end

% Plot results
figure
plot(l_array, results_var_l(1, :), ...
     l_array, results_var_l(2, :), '--', ...
     l_array, results_var_l(3, :), ':');
title('Bisection', 'Number of f value calculations, epsilon = const.');
xlabel('l'); ylabel('Num of calculations');
legend('f1', 'f2', 'f3');
grid on;
saveas(gcf, 'Bisection - const epsilon.png');

% Convergence diagrams
% l = 0.003
epsilon = 0.001;
l = 0.003;

% f1
ak1 = a;
bk1 = b;
i = 1;
while (bk1 - ak1 > l)    
    results_f1_1(i, :) = [ak1, bk1];
    x1 = ((ak1 + bk1) / 2) - epsilon;
    x2 = ((ak1 + bk1) / 2) + epsilon;
    if (f1(x1) < f1(x2))
        bk1 = x2;
    else
        ak1 = x1;
    end
    
    i = i + 1;
end

% f2
ak2 = a;
bk2 = b;
i = 1;
while (bk2 - ak2 > l)
    results_f2_1(i, :) = [ak2, bk2];
    x1 = ((ak2 + bk2) / 2) - epsilon;
    x2 = ((ak2 + bk2) / 2) + epsilon;
    if (f2(x1) < f2(x2))
        bk2 = x2;
    else
        ak2 = x1;
    end
        
    i = i + 1;
end

% f3
ak3 = a;
bk3 = b;
i = 1;
while (bk3 - ak3 > l)
    results_f3_1(i, :) = [ak3, bk3];
    x1 = ((ak3 + bk3) / 2) - epsilon;
    x2 = ((ak3 + bk3) / 2) + epsilon;
    if (f3(x1) < f3(x2))
        bk3 = x2;
    else
        ak3 = x1;
    end
    
    i = i + 1;
end



% Plot results
figure
plot(1:length(results_f1_1(:, 1)), results_f1_1(:, 1), ...
    1:length(results_f1_1(:, 2)), results_f1_1(:, 2),'--');
title('Bisection', 'f1: a1k and b1k per k, l = 0.003, epsilon = const.');
xlabel('k'); ylabel('boundary value');
legend('a1k', 'b1k');
saveas(gcf, 'Bisection - Bounds f1, l = 0.003.png');

figure
plot(1:length(results_f2_1(:, 1)), results_f2_1(:, 1), ...
    1:length(results_f2_1(:, 2)), results_f2_1(:, 2),'--');
title('Bisection', 'f2: a2k and b2k per k, l = 0.003, epsilon = const.');
xlabel('k'); ylabel('boundary value');
legend('a2k', 'b2k');
saveas(gcf, 'Bisection - Bounds f2, l = 0.003.png');

figure
plot(1:length(results_f3_1(:, 1)), results_f3_1(:, 1), ...
    1:length(results_f3_1(:, 2)), results_f3_1(:, 2),'--');
title('Bisection', 'f3: a3k and b3k per k, l = 0.003, epsilon = const.');
xlabel('k'); ylabel('boundary value');
legend('a3k', 'b3k');
saveas(gcf, 'Bisection - Bounds f3, l = 0.003.png');

% l = 0.01
epsilon = 0.001;
l = 0.01;

% f1
ak1 = a;
bk1 = b;
i = 1;
while (bk1 - ak1 > l)    
    results_f1_2(i, :) = [ak1, bk1];
    x1 = ((ak1 + bk1) / 2) - epsilon;
    x2 = ((ak1 + bk1) / 2) + epsilon;
    if (f1(x1) < f1(x2))
        bk1 = x2;
    else
        ak1 = x1;
    end
    
    i = i + 1;
end

% f2
ak2 = a;
bk2 = b;
i = 1;
while (bk2 - ak2 > l)
    results_f2_2(i, :) = [ak2, bk2];
    x1 = ((ak2 + bk2) / 2) - epsilon;
    x2 = ((ak2 + bk2) / 2) + epsilon;
    if (f2(x1) < f2(x2))
        bk2 = x2;
    else
        ak2 = x1;
    end
    
    
    i = i + 1;
end

% f3
ak3 = a;
bk3 = b;
i = 1;
while (bk3 - ak3 > l)
    results_f3_2(i, :) = [ak3, bk3];
    x1 = ((ak3 + bk3) / 2) - epsilon;
    x2 = ((ak3 + bk3) / 2) + epsilon;
    if (f3(x1) < f3(x2))
        bk3 = x2;
    else
        ak3 = x1;
    end
    
    i = i + 1;
end



% Plot results
figure
plot(1:length(results_f1_2(:, 1)), results_f1_2(:, 1), ...
    1:length(results_f1_2(:, 2)), results_f1_2(:, 2),'--');
title('Bisection', 'f1: a1k and b1k per k, l = 0.01;, epsilon = const.');
xlabel('k'); ylabel('boundary value');
legend('a1k', 'b1k');
saveas(gcf, 'Bisection - Bounds f1, l = 0.01.png');

figure
plot(1:length(results_f2_2(:, 1)), results_f2_2(:, 1), ...
    1:length(results_f2_2(:, 2)), results_f2_2(:, 2),'--');
title('Bisection', 'f2: a2k and b2k per k, l = 0.01;, epsilon = const.');
xlabel('k'); ylabel('boundary value');
legend('a2k', 'b2k');
saveas(gcf, 'Bisection - Bounds f2, l = 0.01.png');

figure
plot(1:length(results_f3_2(:, 1)), results_f3_2(:, 1), ...
    1:length(results_f3_2(:, 2)), results_f3_2(:, 2),'--');
title('Bisection', 'f3: a3k and b3k per k, l = 0.01;, epsilon = const.');
xlabel('k'); ylabel('boundary value');
legend('a3k', 'b3k');
saveas(gcf, 'Bisection - Bounds f3, l = 0.01.png');

% l = 0.1
epsilon = 0.001;
l = 0.1;

% f1
ak1 = a;
bk1 = b;
i = 1;
while (bk1 - ak1 > l)    
    results_f1_3(i, :) = [ak1, bk1];
    x1 = ((ak1 + bk1) / 2) - epsilon;
    x2 = ((ak1 + bk1) / 2) + epsilon;
    if (f1(x1) < f1(x2))
        bk1 = x2;
    else
        ak1 = x1;
    end
    
    i = i + 1;
end

% f2
ak2 = a;
bk2 = b;
i = 1;
while (bk2 - ak2 > l)
    results_f2_3(i, :) = [ak2, bk2];
    x1 = ((ak2 + bk2) / 2) - epsilon;
    x2 = ((ak2 + bk2) / 2) + epsilon;
    if (f2(x1) < f2(x2))
        bk2 = x2;
    else
        ak2 = x1;
    end
    
    
    i = i + 1;
end

% f3
ak3 = a;
bk3 = b;
i = 1;
while (bk3 - ak3 > l)
    results_f3_3(i, :) = [ak3, bk3];
    x1 = ((ak3 + bk3) / 2) - epsilon;
    x2 = ((ak3 + bk3) / 2) + epsilon;
    if (f3(x1) < f3(x2))
        bk3 = x2;
    else
        ak3 = x1;
    end
    
    i = i + 1;
end



% Plot results
figure
plot(1:length(results_f1_3(:, 1)), results_f1_3(:, 1), ...
    1:length(results_f1_3(:, 2)), results_f1_3(:, 2),'--');
title('Bisection', 'f1: a1k and b1k per k, l = 0.1;, epsilon = const.');
xlabel('k'); ylabel('boundary value');
legend('a1k', 'b1k');
saveas(gcf, 'Bisection - Bounds f1, l = 0.1.png');

figure
plot(1:length(results_f2_3(:, 1)), results_f2_3(:, 1), ...
    1:length(results_f2_3(:, 2)), results_f2_3(:, 2),'--');
title('Bisection', 'f2: a2k and b2k per k, l = 0.1;, epsilon = const.');
xlabel('k'); ylabel('boundary value');
legend('a2k', 'b2k');
saveas(gcf, 'Bisection - Bounds f2, l = 0.1.png');

figure
plot(1:length(results_f3_3(:, 1)), results_f3_3(:, 1), ...
    1:length(results_f3_3(:, 2)), results_f3_3(:, 2),'--');
title('Bisection', 'f3: a3k and b3k per k, l = 0.1;, epsilon = const.');
xlabel('k'); ylabel('boundary value');
legend('a3k', 'b3k');
saveas(gcf, 'Bisection - Bounds f3, l = 0.1.png');