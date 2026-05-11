function x_proj = projection(x, x_mins, x_maxs)
x_proj = x;

for i=1:length(x)
    if x_proj(i) < x_mins(i)
        x_proj(i) = x_mins(i);
    elseif x_proj(i) > x_maxs(i)
        x_proj(i) = x_maxs(i);
    end
end
end