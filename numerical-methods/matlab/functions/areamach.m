function AR = areamach(M, k)
% areamach  Isentropic area ratio A/A* as a function of Mach number
%   AR = areamach(M, k)
%   Works with scalars or vectors of M.
    AR = (1./M) .* ((2/(k+1)) .* (1 + ((k-1)/2).*M.^2)).^((k+1)/(2*(k-1)));
end
