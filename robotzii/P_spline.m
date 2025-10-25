function y_interp = P_spline (coef, x, x_interp)
	% si(x)   = ai + bi(x - xi) + ci(x - xi)^2 + di(x - xi)^3, i = 0 : n - 1
	% coef = [a0, b0, c0, d0, a1, b1, c1, d1, ..., an-1, bn-1, cn-1, dn-1]
	% x = [x0, x1, ..., xn]
	% y_interp(i) = P_spline(x_interp(i)), i = 0 : length(x_interp) - 1
	% Be careful! Indexes in Matlab start from 1, not 0

	% TODO: Calculate y_interp using the Spline coefficients

  % Calculate number of segments
  n = length(x) - 1;
  y_interp = zeros(size(x_interp));

  % Iterate over each interpolation point
  for k = 1 : length(x_interp)
     % Find the interval [x(j), x(j+1)] containing x_interp(k)
     for j = 1 : n
       if x_interp(k) >= x(j) && x_interp(k) <= x(j + 1)
         % Extract coefficients for segment j (a, b, c, d)
         a = coef((j - 1) * 4 + 1);
         b = coef((j - 1) * 4 + 2);
         c = coef((j - 1) * 4 + 3);
         d = coef((j - 1) * 4 + 4);
         % Calculate difference from x(j)
         diff = x_interp(k) - x(j);
         % Evaluate cubic polynomial
         y_interp(k) = a + b * diff + c * diff ^ 2 + d * diff ^ 3;
         break;
       endif
     endfor

     % Handle extrapolation for points outside
     if x_interp(k) < x(1)
         % Use only the constant term of the first segment
         a = coef(1);
         diff = x_interp(k) - x(1);
     elseif x_interp(k) > x(n + 1)
            % Use coefficients a and c of the last segment
            a = coef((n - 1) * 4 + 1);
            c = coef((n - 1) * 4 + 3);
            diff = x_interp(k) - x(n);
         endif

     % Evaluate cubic polynomial for extrapolation cases
     y_interp(k) = a + b * diff + c * diff ^ 2 + d * diff ^ 3;
  endfor
endfunction
