% clear;

% define function using symbolic toolbox
syms f(x, y);
f(x, y) = (x^3) * exp(-x^2 - y^4);
h = hessian(f);
gradf = gradient(f);

% convert to numeric functions for faster computations
f_numeric = matlabFunction(f, 'Vars', [x, y]);
gradf_numeric = matlabFunction(gradf, 'Vars', [x, y]);
h_numeric = matlabFunction(h, 'Vars', [x, y]);

% plot function
figure("Name", "Function plot");
fsurf(f);
xlabel("x");
ylabel("y");
zlabel("f(x, y)");

% epsilon for all runs
epsilon = 0.01;

% constant step
step = 0.005;

% start from (0, 0)
f_point = [0 0];
points_zero_const = zeros([1 2]);
points_zero_const(1, :) = f_point;
k = 1;

gradf_value = gradf_numeric(f_point(1), f_point(2));

while norm(gradf_value) >= epsilon
    h_val = h_numeric(f_point(1), f_point(2));
    mk = 0;
    eigvals = eig(h_val);
    if min(eigvals) <= 0
        mk = abs(min(eigvals)) + 0.1;
    end

    dk = inv(h_val + mk * eye(2));
    f_point = f_point - step * (dk * gradf_value)';
    points_zero_const(end + 1, :) = f_point;
    gradf_value = gradf_numeric(f_point(1), f_point(2));
    k = k + 1;
end

% start from (-1, -1)
f_point = [-1 -1];
points_one_const = zeros([1 2]);
points_one_const(1, :) = f_point;
k = 1;

gradf_value = gradf_numeric(f_point(1), f_point(2));

while norm(gradf_value) >= epsilon
    h_val = h_numeric(f_point(1), f_point(2));
    mk = 0;
    eigvals = eig(h_val);
    if min(eigvals) <= 0
        mk = abs(min(eigvals)) + 0.1;
    end

    dk = inv(h_val + mk * eye(2));
    f_point = f_point - step * (dk * gradf_value)'; 
    points_one_const(end + 1, :) = f_point;
    gradf_value = gradf_numeric(f_point(1), f_point(2));
    k = k + 1;
end

% start from (1, 1)
f_point = [1 1];
points_two_const = zeros([1 2]);
points_two_const(1, :) = f_point;
k = 1;

gradf_value = gradf_numeric(f_point(1), f_point(2));

while norm(gradf_value) >= epsilon
    h_val = h_numeric(f_point(1), f_point(2));
    mk = 0;
    eigvals = eig(h_val);
    if min(eigvals) <= 0
        mk = abs(min(eigvals)) + 0.1;
    end

    dk = inv(h_val + mk * eye(2));
    f_point = f_point - step * (dk * gradf_value)'; 
    points_two_const(end + 1, :) = f_point;
    gradf_value = gradf_numeric(f_point(1), f_point(2));
    k = k + 1;
end

% step that minimizes condition

% start from (0, 0)
f_point = [0 0];
points_zero_min = zeros([1 2]);
points_zero_min(1, :) = f_point;
k = 1;

gradf_value = gradf_numeric(f_point(1), f_point(2));
h_val = h_numeric(f_point(1), f_point(2));
mk = 0;
eigvals = eig(h_val);
if min(eigvals) <= 0
    mk = abs(min(eigvals)) + 0.1;
end
dk = inv(h_val + mk * eye(2));
direction = -(dk * gradf_value)';
[step, ~] = minimize_1d_function_g(f_numeric, f_point, direction);

while norm(gradf_value) >= epsilon
    h_val = h_numeric(f_point(1), f_point(2));
    mk = 0;
    eigvals = eig(h_val);
    if min(eigvals) <= 0
        mk = abs(min(eigvals)) + 0.1;
    end

    dk = inv(h_val + mk * eye(2));
    direction = -(dk * gradf_value)';
    f_point = f_point + step * direction; 
    points_zero_min(end + 1, :) = f_point;
    gradf_value = gradf_numeric(f_point(1), f_point(2));
    [step, ~] = minimize_1d_function_g(f_numeric, f_point, direction);
    k = k + 1;
end

% start from (-1, -1)
f_point = [-1 -1];
points_one_min = zeros([1 2]);
points_one_min(1, :) = f_point;
k = 1;

gradf_value = gradf_numeric(f_point(1), f_point(2));
h_val = h_numeric(f_point(1), f_point(2));
mk = 0;
eigvals = eig(h_val);
if min(eigvals) <= 0
    mk = abs(min(eigvals)) + 0.1;
end
dk = inv(h_val + mk * eye(2));
direction = -(dk * gradf_value)';
[step, ~] = minimize_1d_function_g(f_numeric, f_point, direction);

while norm(gradf_value) >= epsilon
    h_val = h_numeric(f_point(1), f_point(2));
    mk = 0;
    eigvals = eig(h_val);
    if min(eigvals) <= 0
        mk = abs(min(eigvals)) + 0.1;
    end

    dk = inv(h_val + mk * eye(2));
    direction = -(dk * gradf_value)';
    f_point = f_point + step * direction;
    points_one_min(end + 1, :) = f_point;
    gradf_value = gradf_numeric(f_point(1), f_point(2));
    [step, ~] = minimize_1d_function_g(f_numeric, f_point, direction);
    k = k + 1;
end

% start from (1, 1)
f_point = [1 1];
points_two_min = zeros([1 2]);
points_two_min(1, :) = f_point;
k = 1;

gradf_value = gradf_numeric(f_point(1), f_point(2));
h_val = h_numeric(f_point(1), f_point(2));
mk = 0;
eigvals = eig(h_val);
if min(eigvals) <= 0
    mk = abs(min(eigvals)) + 0.1;
end
dk = inv(h_val + mk * eye(2));
direction = -(dk * gradf_value)';
[step, ~] = minimize_1d_function_g(f_numeric, f_point, direction);

while norm(gradf_value) >= epsilon
    h_val = h_numeric(f_point(1), f_point(2));
    mk = 0;
    eigvals = eig(h_val);
    if min(eigvals) <= 0
        mk = abs(min(eigvals)) + 0.1;
    end

    dk = inv(h_val + mk * eye(2));
    direction = -(dk * gradf_value)';
    f_point = f_point + step * direction;
    points_two_min(end + 1, :) = f_point;
    gradf_value = gradf_numeric(f_point(1), f_point(2));
    [step, ~] = minimize_1d_function_g(f_numeric, f_point, direction);
    k = k + 1;
end


% armijo rule

% arbitrary constant selection
a = 0.001;
b = 0.5;
s = 1;

% start from (0, 0)
f_point = [0 0];
points_zero_arm = zeros([1 2]);
points_zero_arm(1, :) = f_point;
k = 1;
step = 1; % initial step

gradf_value = gradf_numeric(f_point(1), f_point(2));

while norm(gradf_value) >= epsilon
    f_old = f_numeric(f_point(1), f_point(2));
    h_val = h_numeric(f_point(1), f_point(2));
    mk = 0;
    eigvals = eig(h_val);
    if min(eigvals) <= 0
        mk = abs(min(eigvals)) + 0.1;
    end

    dk = inv(h_val + mk * eye(2));
    direction = -(dk * gradf_value)';
    
    % Armijo line search
    step = s;
    m = 0;
    max_armijo = 20;
    while m < max_armijo
        f_point_new = f_point + step * direction;
        f_new = f_numeric(f_point_new(1), f_point_new(2));
        
        if f_old - f_new >= -a * step * (gradf_value' * direction')
            break;
        end
        step = b * step;
        m = m + 1;
    end
    
    f_point = f_point + step * direction;
    points_zero_arm(end + 1, :) = f_point;
    gradf_value = gradf_numeric(f_point(1), f_point(2));
    k = k + 1;
end

% start from (-1, -1)
f_point = [-1 -1];
points_one_arm = zeros([1 2]);
points_one_arm(1, :) = f_point;
k = 1;
step = 1; % initial step

gradf_value = gradf_numeric(f_point(1), f_point(2));

while norm(gradf_value) >= epsilon
    f_old = f_numeric(f_point(1), f_point(2));
    h_val = h_numeric(f_point(1), f_point(2));
    mk = 0;
    eigvals = eig(h_val);
    if min(eigvals) <= 0
        mk = abs(min(eigvals)) + 0.1;
    end

    dk = inv(h_val + mk * eye(2));
    direction = -(dk * gradf_value)';
    
    % Armijo line search
    step = s;
    m = 0;
    max_armijo = 20;
    while m < max_armijo
        f_point_new = f_point + step * direction;
        f_new = f_numeric(f_point_new(1), f_point_new(2));
        
        if f_old - f_new >= -a * step * (gradf_value' * direction')
            break;
        end
        step = b * step;
        m = m + 1;
    end
    
    f_point = f_point + step * direction;
    points_one_arm(end + 1, :) = f_point;
    gradf_value = gradf_numeric(f_point(1), f_point(2));
    k = k + 1;
end

% start from (1, 1)
f_point = [1 1];
points_two_arm = zeros([1 2]);
points_two_arm(1, :) = f_point;
k = 1;
step = 1; % initial step

gradf_value = gradf_numeric(f_point(1), f_point(2));

while norm(gradf_value) >= epsilon
    f_old = f_numeric(f_point(1), f_point(2));
    h_val = h_numeric(f_point(1), f_point(2));
    mk = 0;
    eigvals = eig(h_val);
    if min(eigvals) <= 0
        mk = abs(min(eigvals)) + 0.1;
    end

    dk = inv(h_val + mk * eye(2));
    direction = -(dk * gradf_value)';
    
    % Armijo line search
    step = s;
    m = 0;
    max_armijo = 20;
    while m < max_armijo
        f_point_new = f_point + step * direction;
        f_new = f_numeric(f_point_new(1), f_point_new(2));
        
        if f_old - f_new >= -a * step * (gradf_value' * direction')
            break;
        end
        step = b * step;
        m = m + 1;
    end
    
    f_point = f_point + step * direction;
    points_two_arm(end + 1, :) = f_point;
    gradf_value = gradf_numeric(f_point(1), f_point(2));
    k = k + 1;
end

% visualise results
% constant step
figure("Name", "Constant step = 0.005, Starting point = (0, 0)");
fsurf(f);
hold on;
xlabel("x");
ylabel("y");
zlabel("f(x, y)");
plot3(points_zero_const(:, 1), points_zero_const(:, 2), f(points_zero_const(:, 1), points_zero_const(:, 2)), "r*");
saveas(gcf, 'lm_const_step_zero.png');

figure("Name", "f value at each iteration, constant step = 0.005, starting point = (0, 0)");
size_zr = size(points_zero_const);
plot(1:size_zr(1), f(points_zero_const(:, 1), points_zero_const(:, 2)));
xlabel("iteration no");
ylabel("function value");
saveas(gcf, 'lm_const_step_zero_iter_fval.png');
lm_const_step_zero_iter = size_zr;

figure("Name", "Constant step = 0.005, Starting point = (-1, -1)");
fsurf(f);
hold on;
xlabel("x");
ylabel("y");
zlabel("f(x, y)");
plot3(points_one_const(:, 1), points_one_const(:, 2), f(points_one_const(:, 1), points_one_const(:, 2)), "r*");
saveas(gcf, 'lm_const_step_one.png');

figure("Name", "f value at each iteration, constant step = 0.005, starting point = (-1, -1)");
size_zr = size(points_one_const);
plot(1:size_zr(1), f(points_one_const(:, 1), points_one_const(:, 2)));
xlabel("iteration no");
ylabel("function value");
saveas(gcf, 'lm_const_step_one_iter_fval.png');
lm_const_step_one_iter = size_zr;

figure("Name", "Constant step = 0.005, Starting point = (1, 1)");
fsurf(f);
hold on;
xlabel("x");
ylabel("y");
zlabel("f(x, y)");
plot3(points_two_const(:, 1), points_two_const(:, 2), f(points_two_const(:, 1), points_two_const(:, 2)), "r*");
saveas(gcf, 'lm_const_step_two.png');

figure("Name", "f value at each iteration, constant step = 0.005, starting point = (1, -1)");
size_zr = size(points_two_const);
plot(1:size_zr(1), f(points_two_const(:, 1), points_two_const(:, 2)));
xlabel("iteration no");
ylabel("function value");
saveas(gcf, 'lm_const_step_two_iter_fval.png');
lm_const_step_two_iter = size_zr;

% minimal step
figure("Name", "Minimizing step, Starting point = (0, 0)");
fsurf(f);
hold on;
xlabel("x");
ylabel("y");
zlabel("f(x, y)");
plot3(points_zero_min(:, 1), points_zero_min(:, 2), f(points_zero_min(:, 1), points_zero_min(:, 2)), "r*");
saveas(gcf, 'lm_min_step_zero.png');

figure("Name", "f value at each iteration, minimizing step, starting point = (0, 0)");
size_zr = size(points_zero_min);
plot(1:size_zr(1), f(points_zero_min(:, 1), points_zero_min(:, 2)));
xlabel("iteration no");
ylabel("function value");
saveas(gcf, 'lm_min_step_zero_iter_fval.png');
lm_min_step_zero_iter = size_zr;

figure("Name", "Minimizing step, Starting point = (-1, -1)");
fsurf(f);
hold on;
xlabel("x");
ylabel("y");
zlabel("f(x, y)");
plot3(points_one_min(:, 1), points_one_min(:, 2), f(points_one_min(:, 1), points_one_min(:, 2)), "r*");
saveas(gcf, 'lm_min_step_one.png');

figure("Name", "f value at each iteration, minimizing step, starting point = (-1, -1)");
size_zr = size(points_one_min);
plot(1:size_zr(1), f(points_one_min(:, 1), points_one_min(:, 2)));
xlabel("iteration no");
ylabel("function value");
saveas(gcf, 'lm_min_step_one_iter_fval.png');
lm_min_step_one_iter = size_zr;

figure("Name", "Minimizing, Starting point = (1, 1)");
fsurf(f);
hold on;
xlabel("x");
ylabel("y");
zlabel("f(x, y)");
plot3(points_two_min(:, 1), points_two_min(:, 2), f(points_two_min(:, 1), points_two_min(:, 2)), "r*");
saveas(gcf, 'lm_min_step_two.png');

figure("Name", "f value at each iteration, minimizing step, starting point = (1, 1)");
size_zr = size(points_two_min);
plot(1:size_zr(1), f(points_two_min(:, 1), points_two_min(:, 2)));
xlabel("iteration no");
ylabel("function value");
saveas(gcf, 'lm_min_step_two_iter_fval.png');
lm_min_step_two_iter = size_zr;

% armijo's rule
figure("Name", "Armijo's rule step, Starting point = (0, 0)");
fsurf(f);
hold on;
xlabel("x");
ylabel("y");
zlabel("f(x, y)");
plot3(points_zero_arm(:, 1), points_zero_arm(:, 2), f(points_zero_arm(:, 1), points_zero_arm(:, 2)), "r*");
saveas(gcf, 'lm_arm_step_zero.png');

figure("Name", "f value at each iteration, armijo's rule step, starting point = (0, 0)");
size_zr = size(points_zero_arm);
plot(1:size_zr(1), f(points_zero_arm(:, 1), points_zero_arm(:, 2)));
xlabel("iteration no");
ylabel("function value");
saveas(gcf, 'lm_arm_step_zero_iter_fval.png');
lm_arm_step_zero_iter = size_zr;

figure("Name", "Armijo's rule step, Starting point = (-1, -1)");
fsurf(f);
hold on;
xlabel("x");
ylabel("y");
zlabel("f(x, y)");
plot3(points_one_arm(:, 1), points_one_arm(:, 2), f(points_one_arm(:, 1), points_one_arm(:, 2)), "r*");
saveas(gcf, 'lm_arm_step_one.png');

figure("Name", "f value at each iteration, armijo's rule step, starting point = (-1, -1)");
size_zr = size(points_one_arm);
plot(1:size_zr(1), f(points_one_arm(:, 1), points_one_arm(:, 2)));
xlabel("iteration no");
ylabel("function value");
saveas(gcf, 'lm_arm_step_one_iter_fval.png');
lm_arm_step_one_iter = size_zr;

figure("Name", "Armijo's rule step, Starting point = (1, 1)");
fsurf(f);
hold on;
xlabel("x");
ylabel("y");
zlabel("f(x, y)");
plot3(points_two_arm(:, 1), points_two_arm(:, 2), f(points_two_arm(:, 1), points_two_arm(:, 2)), "r*");
saveas(gcf, 'lm_arm_step_two.png');

figure("Name", "f value at each iteration, armijo's rule step, starting point = (1, 1)");
size_zr = size(points_two_arm);
plot(1:size_zr(1), f(points_two_arm(:, 1), points_two_arm(:, 2)));
xlabel("iteration no");
ylabel("function value");
saveas(gcf, 'lm_arm_step_two_iter_fval.png');
lm_arm_step_two_iter = size_zr;