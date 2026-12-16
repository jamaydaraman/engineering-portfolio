%% Day 1 Practice
clear; clc; close all

%% 1. Ideal Gas Isotherms
R = 0.287;                    % kJ/(kg*K)
m = 1;                        % kg
V = linspace(0.1, 1, 100);    % m^3
T = 300:100:500;              % K

tiledlayout(2, 2, "TileSpacing", "compact")
sgtitle('Day 1 Practice')

nexttile
hold on
for i = 1:3
    P = m*R*T(i) ./ V;        % kPa
    plot(V, P)
end
hold off
title('Pressure-Volume Isotherms')
xlabel('Volume (m^3)')
ylabel('Pressure (kPa)')
legend('300 K', '400 K', '500 K')

%% 2. Isentropic Compression
T2_single = isentropic_T(300, 100, 800, 1.4)     % should be ~543.4 K

P2 = linspace(100, 1000, 50);                    % kPa
T2 = isentropic_T(300, 100, P2, 1.4);

nexttile
plot(P2, T2, 'ro')
xlabel('P_2 (kPa)'); ylabel('T_2 (K)')
title('Isentropic Compression from 300 K, 100 kPa')

%% 3. Taylor Series for e^x
% while loop with a relative tolerance
tol = 1e-8;
for x = [1 5 10 200]
    total = 0;
    term = 1;      % n = 0 term: x^0/0! = 1
    n = 0;
    while abs(term) > tol * abs(total)
        total = total + term;
        n = n + 1;
        term = term * x / n;     % builds x^n/n! one step at a time
    end
    fprintf('x = %g: series = %.10e, exp(x) = %.10e, terms = %d\n', ...
            x, total, exp(x), n)
end

%% 4. Newton's Law of Cooling (Euler's method)
k = 0.1; Tinf = 20; T0 = 100;
tEnd = 50;
dt = 1;                  % try 5, 1, 0.1 -- and 25 (with tEnd = 250) for instability
N = round(tEnd/dt);      % number of steps

t  = zeros(1, N+1);
Tc = zeros(1, N+1);
t(1)  = 0;
Tc(1) = T0;

for i = 1:N
    slope = -k*(Tc(i) - Tinf);
    Tc(i+1) = Tc(i) + dt*slope;
    t(i+1)  = t(i) + dt;
end

Texact = Tinf + (T0 - Tinf)*exp(-k*t);

nexttile
plot(t, Tc, 'o', t, Texact, '-')
xlabel('Time (s)'); ylabel('Temperature (\circC)')
title(sprintf('Newton''s Law of Cooling, dt = %g', dt))
legend('Euler', 'Exact')

fprintf('Euler T(end) = %.4f, exact = %.4f, error = %.4f\n', ...
        Tc(end), Texact(end), abs(Tc(end) - Texact(end)))

%% 5. Area-Mach Relation
kAir = 1.4;
M  = linspace(0.1, 3, 300);
AR = areamach(M, kAir);

nexttile
plot(M, AR)
xline(1, '--')
xlabel('Mach number, M'); ylabel('A/A^*')
title('Area-Mach Relation (k = 1.4)'); grid on

min(AR)                    % should be ~1
interp1(M, AR, 2)          % should be ~1.6875
