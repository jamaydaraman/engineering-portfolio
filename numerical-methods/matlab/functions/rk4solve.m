function [t, y] = rk4solve(f, t0, tEnd, y0, dt)
%rk4solve Solves dy/dt = f(t,y) from t0 to tEnd using RK4 (3/8 rule)

N = round((tEnd - t0) / dt);
t = zeros(1, N+1);
y = zeros(1, N+1);

t(1) = t0;
y(1) = y0;

for (i = 1:N)
    k1 = f( t(i) , y(i) );
    k2 = f( t(i) + (1/3)*dt , y(i) + (1/3)*dt*k1 );
    k3 = f( t(i) + (2/3)*dt , y(i) - (1/3)*dt*k1 + dt*k2 );
    k4 = f( t(i) + dt , y(i) + dt*k1 - dt*k2 + dt*k3 );

    y(i+1) = y(i) + (1/8)*(k1 + 3*k2 + 3*k3 + k4) * dt;
    t(i+1) = t(i) + dt;
end

end