function signal = apply_reverb(signal, impulse_response)
  % Convert impulse response to mono
  impulse_response = stereo_to_mono(impulse_response);

  % Apply convolution
  signal = fftconv(signal, impulse_response);

  % Normalize signal
  max_val = max(abs(signal));
  if max_val > 0
    signal = signal / max_val;
  endif
end
