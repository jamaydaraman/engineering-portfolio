function [root, iters, hist] = newtraph(f,df, x0, tol, maxIter)
%newtraph Finds a root of f numerically using Newton Raphson method

x = x0;
iters = 0;
step = Inf;
hist = zeros(1, maxIter);

while iters < maxIter && abs(step) > tol*max(1, abs(x))
    step = (f(x) / df(x));
    x = x - step;

    iters = iters + 1;

    hist(iters) = x;
end

if (abs(step) > tol*max(1, abs(x)))
    warning("newtraph did not converge in %d iterations", maxIter)
end

hist = hist(1:iters);
root = x;

end