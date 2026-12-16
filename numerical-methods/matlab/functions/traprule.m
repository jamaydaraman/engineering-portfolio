function I = traprule(f, a, b, n)
%traprule Approximates integral of function using trapezoid rule
%n represents number of segments
h = (b - a) / n;
x = linspace(a, b, n+1);
y = f(x);
    
I = (h/2) * ( y(1) + 2*sum(y(2 : end-1)) + y(end) );

end