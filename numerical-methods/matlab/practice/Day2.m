%% Day 2 Practice - Newton's Method
% Calls newtraph and areamach functions
clear; clc; close all
format long

%% 1. Newton's method on x^2 - 2 (finding sqrt(2))
f  = @(x) x.^2 - 2;
df = @(x) 2*x;

[r, n, hist] = newtraph(f, df, 1, 1e-10, 50)

%% 2. Convergence: error at each iteration
err = abs(hist - sqrt(2))

figure
semilogy(1:n, err, 'o-')
xlabel('Iteration'); ylabel('|x - \surd2|'); grid on
title('Newton''s Method Convergence for x^2 - 2')

%% 3. cos(x) = x: newtraph vs. fzero
f3  = @(x) cos(x) - x;
df3 = @(x) -sin(x) - 1;

[r3, n3, hist3] = newtraph(f3, df3, 1, 1e-10, 50)

root3 = fzero(f3, 1, optimset('Display', 'iter', 'TolX', 1e-10))

%% 4. Inverting the area-Mach relation
% Objective: find both Mach numbers where A/A* = 2 using newtraph
% (one subsonic, one supersonic). Check against fzero.

tol = 1e-10;
maxIter = 50;
k = 1.4;    % k of air
h = 1e-6;
M = linspace(0.0001, 10, 1e3);
AR = areamach(M, k);

target = 5; % target area ratio A/A*

if (target < 1)
    error("Target area ratio must be >= 1 for this problem.")
end

sub = M < 1;
[d, i] = min(abs(AR(sub) - target));
if (d > 0.05*target)
    warning("Subsonic guess may be poor: grid did not reach the target")
end
Msub = M(sub);
nrguessSub = Msub(i);

sup = M > 1;
[d, j] = min(abs(AR(sup) - target));
if (d > 0.05*target)
    warning("Supersonic guess may be poor: grid did not reach the target")
end
Msup = M(sup);
nrguessSup = Msup(j);

f4 = @(M) areamach(M, k) - target;
df4 = @(M) (f4(M + h) - f4(M - h)) / (2*h);

[nrMachSub] = newtraph(f4, df4, nrguessSub, tol, maxIter);    % Could also output #int and hist if wanted
[nrMachSup] = newtraph(f4, df4, nrguessSup, tol, maxIter);

fMachSub = fzero(f4, nrguessSub)     % Check nr method against fzero
fMachSup = fzero(f4, nrguessSup)

% Could also just use fzero(f4, [1e-6, 1]) for the subsonic root
% and fzero(f4, [1, 100]) for the supersonic root

testsub = areamach(nrMachSub, k);   % Input the nr Mach # to check if the output is the set target
testsup = areamach(nrMachSup, k);


%% 5. Breaking Newton's method
% Objective: run newtraph on f(x) = x^3 - 2x + 2 from x0 = 0 and see what happens.
% Then try x0 = -2.

f5 = @(x) x^3 - 2*x + 2;
df5 = @(x) 3*x^2 - 2;

[nrroot, ~, hist] = newtraph(f5, df5, 0, 1e-10, 50);
froot = fzero(f5, 0);