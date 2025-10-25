function signal = high_pass(signal, fs, cutoff_freq)
  % Compute FFT of the input signal
  X = fft(signal);
  n = length(signal);

  % Generate frequency vector
  freq = (0:n-1) * fs / n

  % Create mask for frequencies above cutoff_freq
  mask = zeros(n, 1);
  for i = 1:n
    if freq(i) > cutoff_freq
      mask(i) = 1;
    endif
  endfor

  % Ensure symmetry
  for i = 1 : floor(n / 2)
    mask(n - i + 1) = mask(i);
  endfor

  % Apply mask
  X_filtered = X .* mask;

  % Compute inverse FFT to obtain filtered signal
  x_filtered = ifft(X_filtered);

  % Normalize filtered signal
  max_val = max(abs(x_filtered));
  if max_val > 0
    signal = x_filtered / max_val;
  else
    signal = x_filtered;
  endif
end
