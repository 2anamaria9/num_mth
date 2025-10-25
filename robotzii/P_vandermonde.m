function y_interp = P_vandermonde (coef, x_interp)
	% P_vandermonde(x) = a0 + a1 * x + a2 * x^2 + ... + an * x^n
	% coef = [a0, a1, a2, ..., an]'
	% y_interp(i) = P_vandermonde(x_interp(i)), i = 0 : length(x_interp) - 1

	% TODO: Calcualte y_interp using the Vandermonde coefficients

  % Determine the polynomial degree
  n = length(coef) - 1;
  y_interp = zeros(size(x_interp));

  % Iterate over each interpolation point
  for k = 1 : length(x_interp)
    y_interp(k) = 0;
    % Compute polynomial value
    for j = 0 : n
      y_interp(k) = y_interp(k) + coef(j + 1) * (x_interp(k) ^ j);
    endfor
  endfor
endfunction
