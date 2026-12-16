%% Day 3 - Numerical Integration and RK4
clear; clc; close all
format long

%% 1. Trapezoid rule
% Objective: test traprule on the integral of sin(x) from 0 to pi (exact = 2).
f = @(x) sin(x);
a = 0;  
b = pi;

I_trap4   = traprule(f, a, b, 4)      % expect ~1.8961
I_trap100 = traprule(f, a, b, 100)    % expect ~1.99984

%% 2. Simpson's 1/3 rule
% Objective: write simpsonrule(f, a, b, n) in its own file (n must be even;
% guard with error). Test on the same integral.
% Expect ~2.0046 with n = 4.

f = @(x) sin(x);
a = 0;
b = pi;
n = 4;

I_simp4 = simpsonrule(f, a, b, n)

%% 3. Convergence: trapezoid vs. Simpson
% Objective: run both rules for n = 4, 8, 16, 32, 64. Record the error
% against the exact value (2) and plot error vs. n with loglog.
% Expect: doubling n cuts the trapezoid error ~4x and Simpson's ~16x.

f = @(x) sin(x);
a = 0; b = pi;
exact = integral(f, a, b);

ns = [4 8 16 32 64 128 256 512 1024 2048];
errTrap = zeros(size(ns));
errSimp = zeros(size(ns));

for (i = 1:length(ns))
    n = ns(i);
    errTrap(i) = abs(traprule(f, a, b, n) - exact);
    errSimp(i) = abs(simpsonrule(f, a, b, n) - exact);
end

figure
loglog(ns, errTrap, 'o-', ns, errSimp, 's-')
xlabel('Number of Segments, n');
legend('Trapezoid', 'Simpson'); grid on
title('COnvergence of Numerical Integration')

ratioTrap = errTrap(1:end-1) ./ errTrap(2:end)
ratioSimp = errSimp(1:end-1) ./ errSimp(2:end)

%% 4. Compare with MATLAB's built-ins
% Objective: check your results against trapz(x, y) (works on data points)
% and integral(f, a, b) (works on a function).

f = @(x) sin(x);

x = linspace(0, pi, 5);
y = sin(x);

trapz(x, y)
traprule(f, 0, pi, 4)

%% 5. Thermo application: isothermal compression work
% Objective: compute W = integral of P dV from V = 0.1 to 1 m^3 at 300 K,
% with P = m*R*T/V (m = 1 kg, R = 0.287 kJ/(kg*K)), using both rules.
% Exact: W = m*R*T*ln(V2/V1) ~ 198.3 kJ.

m = 1;
R = 0.287;
T = 300;
V1 = 0.1; V2 = 1;

n = 100;
P = @(V) (m*R*T) ./ V;

W_trap = traprule(P, V1, V2, n)  
W_simp = simpsonrule(P, V1, V2, n)