function coef = spline_c2 (x, y)
	% Remember that the indexes in Matlab start from 1, not 0

	% si(x)   = ai + bi(x - xi) + ci(x - xi)^2 + di(x - xi)^3
	% si'(x)  =      bi         + 2ci(x - xi)  + 3di(x - xi)^2
	% si''(x) =                   2ci          + 6di(x - xi)
  n = length(x) - 1;
  nr_coef = 4 * n;
  A = zeros(nr_coef, nr_coef);
  b = zeros(nr_coef, 1);
  h = x(2 : end) - x(1 : end - 1);
  nr = 1;

	% TOOD 1: si(xi) = yi, i = 0 : n - 1
  for i = 1 : n
    A(nr, (i - 1) * 4 + 1) = 1;
    b(nr) = y(i);
    nr = nr + 1;
  endfor

	% TODO 2: s_n-1(xn) = yn
  A(nr, (n - 1) * 4 + 1) = 1;
  A(nr, (n - 1) * 4 + 2) = h(n);
  A(nr, (n - 1) * 4 + 3) = h(n) ^ 2;
  A(nr, (n - 1) * 4 + 4) = h(n) ^ 3;
  b(nr) = y(n + 1);
  nr = nr + 1;

	% TODO 3: si(x_i+1) = s_i+1(x_i+1), i = 0 : n - 1
  for i = 1 : n - 1
    A(nr, (i - 1) * 4 + 1) = 1;
    A(nr, (i - 1) * 4 + 2) = h(i);
    A(nr, (i - 1) * 4 + 3) = h(i) ^ 2;
    A(nr, (i - 1) * 4 + 4) = h(i) ^ 3;
    A(nr, i * 4 + 1) = -1;
    b(nr) = 0;
    nr = nr + 1;
  endfor

	% TODO 4: si'(x_i+1) = s_i+1'(x_i+1), i = 0 : n - 1
  for i = 1 : n - 1
    A(nr, (i - 1) * 4 + 2) = 1;
    A(nr, (i - 1) * 4 + 3) = 2 * h(i);
    A(nr, (i - 1) * 4 + 4) = 3 * h(i) ^ 2;
    A(nr, i * 4 + 2) = -1;
    b(nr) = 0;
    nr = nr + 1;
  endfor

	% TODO 5: si''(x_i+1) = s_i+1''(x_i+1), i = 0 : n - 1
  for i = 1 : n - 1
    A(nr, (i - 1) * 4 + 3) = 2;
    A(nr, (i - 1) * 4 + 4) = 6 * h(i);
    A(nr, i * 4 + 3) = -2;
    b(nr) = 0;
    nr = nr + 1;
  endfor

	% TODO 6: s0''(x0) = 0
  A(nr, 3) = 2;
  b(nr) = 0;
  nr = nr  + 1;

	% TODO 7: s_n-1''(x_n) = 0
  A(nr, (n - 1) * 4 + 3) = 2;
  A(nr, (n - 1) * 4 + 4) = 6 * h(n);
  b(nr) = 0;

	% Solve the system of equations
  coef = A \ b;
endfunction
