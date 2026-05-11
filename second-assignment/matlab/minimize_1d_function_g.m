function [minArg, minValue] = minimize_1d_function_g(f_numeric, starting_point, direction)
    % Use golden section search instead of bisection
    upper = 1;
    lower = 0;
    tolerance = 0.01;
    phi = (1 + sqrt(5)) / 2; % golden ratio
    
    % Define 1D function along direction
    g = @(alpha) f_numeric(starting_point(1) + alpha * direction(1), ...
                           starting_point(2) + alpha * direction(2));
    
    % Golden section search
    while (upper - lower) > tolerance
        x1 = upper - (upper - lower) / phi;
        x2 = lower + (upper - lower) / phi;
        
        if g(x1) < g(x2)
            upper = x2;
        else
            lower = x1;
        end
    end
    
    minArg = (upper + lower) / 2;
    minValue = g(minArg);
end