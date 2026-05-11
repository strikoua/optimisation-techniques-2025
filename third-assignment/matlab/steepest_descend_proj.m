% clear;

% define function using symbolic toolbox
syms f(x1, x2);
f(x1, x2) = (1/3) * (x1^2) + 3 * (x2^2);
gradf = gradient(f);

% define boundaries for variables
x_mins = [-10 -8];
x_maxs = [5 12];

% define constants
epsilon = 0.01;
constants = [0.5 5 [5 -5];
            0.1 15 [-5 10];
            0.2 0.1 [8 -10]];

for i=1:3
    step = constants(i,1);
    sk = constants(i, 2);
    f_point = constants(i, 3:4);

    points = zeros([1 2]);
    points(1, :) = f_point;
    k = 1;

    gradf_value = double(gradf(f_point(1), f_point(2)))';
    max_f_value = 1e10;
    if i == 1
        max_iter = 400;
    else 
        max_iter = 1500;
    end

    while norm(gradf_value) >= epsilon && k < max_iter
        cand_point = f_point - sk * gradf_value;
        % find projection if point out of bounds
        x_proj = projection(cand_point, x_mins, x_maxs);

        % stationary point
        if f_point == x_proj
            break
        end

        f_point = f_point + step * (x_proj - f_point);
        points(end + 1, :) = f_point;
        gradf_value = double(gradf(f_point(1), f_point(2)))';
        k = k + 1;
    end

    % visualise results
    figure("Name", sprintf("Steepest Descent with Projection, step = %.1f, sk = %.1f, starting point = %.1f", step, sk, constants(i, 3:4)));
    fsurf(f);
    hold on;
    xlabel("x1");
    ylabel("x2");
    zlabel("f(x1, x2)");
    plot3(points(:, 1), points(:, 2), f(points(:, 1), points(:, 2)), "r*");
    saveas(gcf, sprintf("sd_proj_q_%.1f.png", i + 1));
    figure("Name", sprintf("f value at each iteration, starting point = %.1f, step = %.1f, sk = %.1f", constants(i, 3:4), step, sk));
    size_zr = size(points);
    plot(1:size_zr(1), f(points(:, 1), points(:, 2)));
    xlabel("iteration no");
    ylabel("function value");
    saveas(gcf, sprintf("sd_proj_q_%.1f_iter_fval.png", i + 1));
end
