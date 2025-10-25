function [S f t] = spectrogram(signal, fs, window_size)
	S = 0;
  f = 0;
  t = 0;

  % Calculate signal length and number of windows
  n = length(signal);
  nr_windows = floor(n / window_size);
  S = zeros(window_size, nr_windows);

  % Process each window of the signal
  for i = 1 : nr_windows
    % Select signal segment
    idx1 = (i - 1) * window_size + 1;
    idx2 = idx1 + window_size - 1;
    window_signal = signal(idx1 : idx2);

    % Apply Hanning
    hann = hanning(window_size);
    window_signal = window_signal .* hann;

    % Compute FFT of the windowed segment
    window_fft = fft(window_signal, window_size * 2);
    S(:, i) = abs(window_fft(1 : window_size));
  endfor

  % Calculate frequency vector
  delta_f = fs / (window_size * 2);
  f = zeros(window_size, 1);
  for k = 0 : window_size - 1
    f(k + 1) = k * delta_f;
  endfor

  % Calculate time vector
  delta_t = window_size / fs;
  t = zeros(nr_windows, 1);
  for k = 0 : nr_windows - 1
    t(k + 1) = k * delta_t;
  endfor
end
