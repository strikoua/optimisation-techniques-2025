%% Golden Section

% Define functions
f1 = @(x) 5^x + (2 - cos(x))^2;
f2 = @(x) (x - 1)^2 + exp(x - 5) * sin(x + 3);
f3 = @(x) exp(-3*x) - (sin(x - 2) - 2)^2;

% Initialisation of variables
a = -1; % Upper bound
b = 3; % Lower bound
gamma = 0.618;

% Keep epsilon constant, change l
l_l = 0.001;
l_u = 0.1;
n = 100;
l_array = linspace(l_l, l_u, n);
results = zeros(3,n);

for i=1:n
    l = l_array(i);
    
    % f1
    ak1 = a;
    bk1 = b;
    iterations_1 = 1;
    x1 = ak1 + (1 - gamma) * (bk1 - ak1);
    x2 = ak1 + gamma * (bk1 - ak1);
    while (bk1 - ak1 > l)        
        if (f1(x1) > f1(x2))
            ak1 = x1;
            x1 = x2;
            x2 = ak1 + gamma * (bk1 - ak1);
        else
            bk1 = x2;
            x2 = x1;
            x1 = ak1 + (1 - gamma) * (bk1 - ak1);
        end
        iterations_1 = iterations_1 + 1;
    end
    
    % f2
    ak2 = a;
    bk2 = b;
    iterations_2 = 1;
    x1 = ak2 + (1 - gamma) * (bk2 - ak2);
    x2 = ak2 + gamma * (bk2 - ak2);
    while (bk2 - ak2 > l)        
        if (f2(x1) > f2(x2))
            ak2 = x1;
            x1 = x2;
            x2 = ak2 + gamma * (bk2 - ak2);
        else
            bk2 = x2;
            x2 = x1;
            x1 = ak2 + (1 - gamma) * (bk2 - ak2);
        end
        iterations_2 = iterations_2 + 1;
    end
    
    % f3
    ak3 = a;
    bk3 = b;
    iterations_3 = 1;
    x1 = ak3 + (1 - gamma) * (bk3 - ak3);
    x2 = ak3 + gamma * (bk3 - ak3);
    while (bk3 - ak3 > l)        
        if (f3(x1) > f3(x2))
            ak3 = x1;
            x1 = x2;
            x2 = ak3 + gamma * (bk3 - ak3);
        else
            bk3 = x2;
            x2 = x1;
            x1 = ak3 + (1 - gamma) * (bk3 - ak3);
        end
        iterations_3 = iterations_3 + 1;
    end

    % Store results for each function
    results(:,i) = [iterations_1 * 2, iterations_2 * 2, iterations_3 * 2];
end

% Plot results
figure
plot(l_array, results(1, :), ...
     l_array, results(2, :), '--', ...
     l_array, results(3, :), ':');
title('Golden Section', 'Number of f value calculations');
xlabel('l'); ylabel('Num of calculations');
legend('f1', 'f2', 'f3');
grid on;
saveas(gcf, 'Golden Section - calculations.png');

% Convergence diagrams
% l = 0.003
l = 0.003;

% f1
ak1 = a;
bk1 = b;
x1 = ak1 + (1 - gamma) * (bk1 - ak1);
x2 = ak1 + gamma * (bk1 - ak1);
i = 1;
while (bk1 - ak1 > l)
    results_f1_1(i, :) = [ak1, bk1];
    if (f1(x1) > f1(x2))
        ak1 = x1;
        x1 = x2;
        x2 = ak1 + gamma * (bk1 - ak1);
    else
        bk1 = x2;
        x2 = x1;
        x1 = ak1 + (1 - gamma) * (bk1 - ak1);
    end
    
    i = i + 1;    
end

% f2
ak2 = a;
bk2 = b;
i = 1;
x1 = ak2 + (1 - gamma) * (bk2 - ak2);
x2 = ak2 + gamma * (bk2 - ak2);
while (bk2 - ak2 > l)
    results_f2_1(i, :) = [ak2, bk2];
    if (f2(x1) > f2(x2))
        ak2 = x1;
        x1 = x2;
        x2 = ak2 + gamma * (bk2 - ak2);
    else
        bk2 = x2;
        x2 = x1;
        x1 = ak2 + (1 - gamma) * (bk2 - ak2);
    end
    
    i = i + 1;
end

% f3
ak3 = a;
bk3 = b;
i = 1;
x1 = ak3 + (1 - gamma) * (bk3 - ak3);
x2 = ak3 + gamma * (bk3 - ak3);
while (bk3 - ak3 > l)
    results_f3_1(i, :) = [ak3, bk3];
    if (f3(x1) > f3(x2))
        ak3 = x1;
        x1 = x2;
        x2 = ak3 + gamma * (bk3 - ak3);
    else
        bk3 = x2;
        x2 = x1;
        x1 = ak3 + (1 - gamma) * (bk3 - ak3);
    end
    
    i = i + 1;
end



% Plot results
figure
plot(1:length(results_f1_1(:, 1)), results_f1_1(:, 1), ...
    1:length(results_f1_1(:, 2)), results_f1_1(:, 2),'--');
title('Golden Section', 'f1: a1k and b1k per k, l = 0.003');
xlabel('k'); ylabel('boundary value');
legend('a1k', 'b1k');
saveas(gcf, 'Golden Section - Bounds f1, l = 0.003.png');

figure
plot(1:length(results_f2_1(:, 1)), results_f2_1(:, 1), ...
    1:length(results_f2_1(:, 2)), results_f2_1(:, 2),'--');
title('Golden Section', 'f2: a2k and b2k per k, l = 0.003');
xlabel('k'); ylabel('boundary value');
legend('a2k', 'b2k');
saveas(gcf, 'Golden Section - Bounds f2, l = 0.003.png');

figure
plot(1:length(results_f3_1(:, 1)), results_f3_1(:, 1), ...
    1:length(results_f3_1(:, 2)), results_f3_1(:, 2),'--');
title('Golden Section', 'f3: a3k and b3k per k, l = 0.003');
xlabel('k'); ylabel('boundary value');
legend('a3k', 'b3k');
saveas(gcf, 'Golden Section - Bounds f3, l = 0.003.png');

% l = 0.01
l = 0.01;

% f1
ak1 = a;
bk1 = b;
x1 = ak1 + (1 - gamma) * (bk1 - ak1);
x2 = ak1 + gamma * (bk1 - ak1);
i = 1;
while (bk1 - ak1 > l)
    results_f1_1(i, :) = [ak1, bk1];
    if (f1(x1) > f1(x2))
        ak1 = x1;
        x1 = x2;
        x2 = ak1 + gamma * (bk1 - ak1);
    else
        bk1 = x2;
        x2 = x1;
        x1 = ak1 + (1 - gamma) * (bk1 - ak1);
    end
    
    i = i + 1;    
end

% f2
ak2 = a;
bk2 = b;
i = 1;
x1 = ak2 + (1 - gamma) * (bk2 - ak2);
x2 = ak2 + gamma * (bk2 - ak2);
while (bk2 - ak2 > l)
    results_f2_1(i, :) = [ak2, bk2];
    if (f2(x1) > f2(x2))
        ak2 = x1;
        x1 = x2;
        x2 = ak2 + gamma * (bk2 - ak2);
    else
        bk2 = x2;
        x2 = x1;
        x1 = ak2 + (1 - gamma) * (bk2 - ak2);
    end
    
    i = i + 1;
end

% f3
ak3 = a;
bk3 = b;
i = 1;
x1 = ak3 + (1 - gamma) * (bk3 - ak3);
x2 = ak3 + gamma * (bk3 - ak3);
while (bk3 - ak3 > l)
    results_f3_1(i, :) = [ak3, bk3];
    if (f3(x1) > f3(x2))
        ak3 = x1;
        x1 = x2;
        x2 = ak3 + gamma * (bk3 - ak3);
    else
        bk3 = x2;
        x2 = x1;
        x1 = ak3 + (1 - gamma) * (bk3 - ak3);
    end
    
    i = i + 1;
end

% Plot results
figure
plot(1:length(results_f1_2(:, 1)), results_f1_2(:, 1), ...
    1:length(results_f1_2(:, 2)), results_f1_2(:, 2),'--');
title('Golden Section', 'f1: a1k and b1k per k, l = 0.01');
xlabel('k'); ylabel('boundary value');
legend('a1k', 'b1k');
saveas(gcf, 'Golden Section - Bounds f1, l = 0.01.png');

figure
plot(1:length(results_f2_2(:, 1)), results_f2_2(:, 1), ...
    1:length(results_f2_2(:, 2)), results_f2_2(:, 2),'--');
title('Golden Section', 'f2: a2k and b2k per k, l = 0.01');
xlabel('k'); ylabel('boundary value');
legend('a2k', 'b2k');
saveas(gcf, 'Golden Section - Bounds f2, l = 0.01.png');

figure
plot(1:length(results_f3_2(:, 1)), results_f3_2(:, 1), ...
    1:length(results_f3_2(:, 2)), results_f3_2(:, 2),'--');
title('Golden Section', 'f3: a3k and b3k per k, l = 0.01');
xlabel('k'); ylabel('boundary value');
legend('a3k', 'b3k');
saveas(gcf, 'Golden Section - Bounds f3, l = 0.01.png');

% l = 0.1
l = 0.1;

% f1
ak1 = a;
bk1 = b;
x1 = ak1 + (1 - gamma) * (bk1 - ak1);
x2 = ak1 + gamma * (bk1 - ak1);
i = 1;
while (bk1 - ak1 > l)
    results_f1_1(i, :) = [ak1, bk1];
    if (f1(x1) > f1(x2))
        ak1 = x1;
        x1 = x2;
        x2 = ak1 + gamma * (bk1 - ak1);
    else
        bk1 = x2;
        x2 = x1;
        x1 = ak1 + (1 - gamma) * (bk1 - ak1);
    end
    
    i = i + 1;    
end

% f2
ak2 = a;
bk2 = b;
i = 1;
x1 = ak2 + (1 - gamma) * (bk2 - ak2);
x2 = ak2 + gamma * (bk2 - ak2);
while (bk2 - ak2 > l)
    results_f2_1(i, :) = [ak2, bk2];
    if (f2(x1) > f2(x2))
        ak2 = x1;
        x1 = x2;
        x2 = ak2 + gamma * (bk2 - ak2);
    else
        bk2 = x2;
        x2 = x1;
        x1 = ak2 + (1 - gamma) * (bk2 - ak2);
    end
    
    i = i + 1;
end

% f3
ak3 = a;
bk3 = b;
i = 1;
x1 = ak3 + (1 - gamma) * (bk3 - ak3);
x2 = ak3 + gamma * (bk3 - ak3);
while (bk3 - ak3 > l)
    results_f3_1(i, :) = [ak3, bk3];
    if (f3(x1) > f3(x2))
        ak3 = x1;
        x1 = x2;
        x2 = ak3 + gamma * (bk3 - ak3);
    else
        bk3 = x2;
        x2 = x1;
        x1 = ak3 + (1 - gamma) * (bk3 - ak3);
    end
    
    i = i + 1;
end

% Plot results
figure
plot(1:length(results_f1_3(:, 1)), results_f1_3(:, 1), ...
    1:length(results_f1_3(:, 2)), results_f1_3(:, 2),'--');
title('Golden Section', 'f1: a1k and b1k per k, l = 0.1');
xlabel('k'); ylabel('boundary value');
legend('a1k', 'b1k');
saveas(gcf, 'Golden Section - Bounds f1, l = 0.1.png');

figure
plot(1:length(results_f2_3(:, 1)), results_f2_3(:, 1), ...
    1:length(results_f2_3(:, 2)), results_f2_3(:, 2),'--');
title('Golden Section', 'f2: a2k and b2k per k, l = 0.1');
xlabel('k'); ylabel('boundary value');
legend('a2k', 'b2k');
saveas(gcf, 'Golden Section - Bounds f2, l = 0.1.png');

figure
plot(1:length(results_f3_3(:, 1)), results_f3_3(:, 1), ...
    1:length(results_f3_3(:, 2)), results_f3_3(:, 2),'--');
title('Golden Section', 'f3: a3k and b3k per k, l = 0.1');
xlabel('k'); ylabel('boundary value');
legend('a3k', 'b3k');
saveas(gcf, 'Golden Section - Bounds f3, l = 0.1.png');
