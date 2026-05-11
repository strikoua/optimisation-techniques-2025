% clear;

% define function using symbolic toolbox
syms f(x1, x2);
f(x1, x2) = (1/3) * (x1^2) + 3 * (x2^2);
gradf = gradient(f);

% plot function
figure("Name", "Function plot");
fsurf(f);
xlabel("x1");
ylabel("x2");
zlabel("f(x1, x2)");
saveas(gcf, 'function_plot.png');

% epsilon for all runs
epsilon = 0.001;

% create array holding gamma values
gamma = [0.1 0.3 3 5];
max_iter = 150;
max_f_value = 1e6;

for i=1:4
    step = gamma(i);

    % arbitrary starting point
    f_point = [10 25];
    points = zeros([1 2]);
    points(1, :) = f_point;
    k = 1;

    gradf_value = double(gradf(f_point(1), f_point(2)))';

    while norm(gradf_value) >= epsilon && k <=max_iter
        f_point = f_point - step * gradf_value;
        points(end + 1, :) = f_point;
        gradf_value = double(gradf(f_point(1), f_point(2)))';
        k = k + 1;

        
    end

    % visualise results
    figure("Name", sprintf("Steepest Descent, step = %.1f", step));
    fsurf(f);
    hold on;
    xlabel("x1");
    ylabel("x2");
    zlabel("f(x1, x2)");
    plot3(points(:, 1), points(:, 2), f(points(:, 1), points(:, 2)), "r*");
    saveas(gcf, sprintf("sd_step_%.1f.png", step));
    figure("Name", sprintf("f value at each iteration, starting point = (10, 25), step = %.1f", step));
    size_zr = size(points);
    plot(1:size_zr(1), f(points(:, 1), points(:, 2)));
    xlabel("iteration no");
    ylabel("function value");
    saveas(gcf, sprintf("sd_step_%.1f_iter_fval.png", step));
end
