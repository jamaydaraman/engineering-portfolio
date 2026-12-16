%% Day 4 - RK4 and ode45
% Needs rk4solve.m (and eulersolve.m once written) in the same folder or on the path.
clear; clc; close all
format long

%% 1. RK4 on the cooling problem
% dT/dt = -0.1*(T - 20), T(0) = 100, from t = 0 to 50
f = @(t, T) -0.1*(T - 20);
exact = 20 + 80*exp(-0.1*50);      % exact T at t = 50

[t, y] = rk4solve(f, 0, 50, 100, 1);
y(2)        % expect ~92.387
y(end)      % expect ~20.53904

%% 2. RK4 vs. Euler: error and order of accuracy
% Objective: write eulersolve(f, t0, tEnd, y0, dt) with the same inputs/outputs
% as rk4solve. For dt = 5, 1, 0.1, store both errors |y(end) - exact|,
% print a table, compute consecutive error ratios, and (optional) plot
% both errors vs. dt with loglog.
% Expect: Euler ratio ~10 per 10x smaller dt (1st order), RK4 ~10,000 (4th order).

dts = [5 1 0.1];
errEuler = zeros(size(dts));
errRK4   = zeros(size(dts));

for i = 1:length(dts)
    dt = dts(i);
    [~, yE] = eulersolve(f, 0, 50, 100, dt);
    [~, yR] = rk4solve(f, 0, 50, 100, dt);
    errEuler(i) = abs(yE(end) - exact);
    errRK4(i)   = abs(yR(end) - exact); 
end

% table
fprintf('   dt      Euler error     RK4 error\n')
for i = 1:length(dts)
    fprintf('%5.1f   %12.4e   %12.4e\n', dts(i), errEuler(i), errRK4(i))
end

% ratios: error at one dt divided by error at the next (10x smaller) dt
ratioEuler = errEuler(1:end-1) ./ errEuler(2:end)
ratioRK4   = errRK4(1:end-1) ./ errRK4(2:end)

% plot
figure
loglog(dts, errEuler, 'o-', dts, errRK4, 's-')
xlabel('Time step, dt'); ylabel('|Error| at t = 50')
legend('Euler', 'RK4', 'Location', 'southeast'); grid on
title('Order of Accuracy: Euler vs. RK4')

%% 3. ode45
% Objective: solve the same problem with ode45, compare with RK4 (dt = 1)
% and the exact solution. Look at length(t) and plot diff(t) to see the
% adaptive step sizes. Then tighten with
% odeset('RelTol', 1e-10, 'AbsTol', 1e-12) and compare error and step count.

f = @(t, T) -0.1*(T - 20);
exact = 20 + 80*exp(-0.1*50);          % exact T at t = 50

% --- 3a. Default ode45 vs. RK4 vs. exact ---
[tA, yA] = ode45(f, [0 50], 100);
[tR, yR] = rk4solve(f, 0, 50, 100, 1);
Texact   = 20 + 80*exp(-0.1*tR);       % exact curve on RK4's time points

errOde = abs(yA(end) - exact);
errRK4 = abs(yR(end) - exact);
fprintf('Default ode45 error: %e\nRK4 (dt = 1) error:  %e\n', errOde, errRK4)

figure
plot(tA, yA, 'o', tR, yR, '-', tR, Texact, '--')
xlabel('Time (s)'); ylabel('Temperature (\circC)')
legend('ode45', 'RK4 (dt = 1)', 'Exact'); grid on
title('Cooling: ode45 vs. RK4 vs. Exact')

% --- 3b. ode45's actual step sizes ---
opts1 = odeset('Refine', 1);           % turn off the extra interpolated points
[tA1, yA1] = ode45(f, [0 50], 100, opts1);

nSteps1 = length(tA1) - 1;
errA1   = abs(yA1(end) - exact);
fprintf('Default tolerance: %d steps, error = %e\n', nSteps1, errA1)

figure
plot(tA1(1:end-1), diff(tA1), 'o-')
xlabel('Time (s)'); ylabel('Step size, \Deltat')
title('ode45 Adaptive Step Size (default tolerance)'); grid on

% --- 3c. Tighter tolerance ---
opts2 = odeset('RelTol', 1e-10, 'AbsTol', 1e-12, 'Refine', 1);
[tA2, yA2] = ode45(f, [0 50], 100, opts2);

nSteps2 = length(tA2) - 1;
errA2   = abs(yA2(end) - exact);
fprintf('Tight tolerance:   %d steps, error = %e\n', nSteps2, errA2)
fprintf('RK4 (dt = 1):      50 steps, error = %e\n', errRK4)

figure
plot(tA2(1:end-1), diff(tA2), 'o-')
xlabel('Time (s)'); ylabel('Step size, \Deltat')
title('ode45 Adaptive Step Size (tight tolerance)'); grid on