function [t, y] = eulersolve(f, t0, tEnd, y0, dt)
%eulersolve Solves dy/dt = f(t,y) from t0 to tEnd using Euler's method

N = round((tEnd - t0) / dt);
t = zeros(1, N+1);
y = zeros(1, N+1);

t(1) = t0;
y(1) = y0;

for (i = 1:N)
    slope = f( t(i), y(i) );
    y(i+1) = y(i) + dt*slope;
    t(i+1) = t(i) + dt;
end

end