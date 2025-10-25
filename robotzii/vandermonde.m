function coef = vandermonde(x, y)
    % x = [x0, x1, ..., xn]'
    % y = [y0, y1, ..., yn]'
    % coef = [a0, a1, a2, ..., an]'

    % TODO: Calculate the Vandermonde coefficients
    n = length(x);

    % Initialize Vandermonde Matrix
    V = zeros(n , n);

    % Build Vandermonde Matrix
    for i = 1 : n
      for j = 0 : n - 1
        V(i, j + 1) = x(i) ^ j
      endfor
    endfor

    % Obtain coefficients
    coef = V \ y;
endfunction
