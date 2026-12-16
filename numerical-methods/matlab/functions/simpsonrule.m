function I = simpsonrule(f, a, b, n)
%simpson rule Approximate integral of a function using the simpson rule

if (mod(n, 2) ~= 0 )
    error("n must be even.");
end

h = (b - a) / n;
x = linspace(a, b, n + 1);
y = f(x);

I = (h/3) * ( y(1) + 4*(sum(y(2:2:end-1))) + 2*(sum(y(3:2:end-2))) + y(end));

end