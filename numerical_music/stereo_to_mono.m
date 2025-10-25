function mono = stereo_to_mono(stereo)
  % Convert stereo signal to mono by averaging across channels
  mono = mean(stereo, 2);

  % Normalize
  mono = mono / max(abs(mono));
end
