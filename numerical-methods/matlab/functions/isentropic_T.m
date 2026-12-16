function T2 = isentropic_T(T1, P1, P2, k)
% isentropic_T  Temperature after an isentropic process
%   T2 = isentropic_T(T1, P1, P2, k)
%   Works with scalars or vectors of P2.
    T2 = T1 * (P2 ./ P1).^((k-1)/k);
end
