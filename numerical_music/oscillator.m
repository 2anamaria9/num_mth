function x = oscillator(freq, fs, dur, A, D, S, R)
  x = 0;

  % Generate time vector
  t = 0 : 1 / fs : dur;
  t = t (1 : end - 1);

  % Generate sinusoidal signal
  x = sin(2 * pi * freq * t)';
  total = length(t);

  % Calculate number of samples
  attack_samples = floor(A * fs);
  decay_samples = floor(D * fs);
  release_samples = floor(R * fs);
  sustain_samples = total - attack_samples - decay_samples - release_samples;

  % Compute ADSR envelope segments
  attack_env = linspace(0, 1, attack_samples);
  decay_env = linspace(1, S, decay_samples);
  sustain_env = S * ones(1, sustain_samples);
  release_env = linspace(S, 0, release_samples);

  % Combine ADSR envelope segments
  env = [attack_env, decay_env, sustain_env, release_env]';

  % Adjust envelope length to match signal length
  if length(env) < length(x)
    env (end + 1 : length(x)) = 0;
  elseif length(env) > length(x)
    env = env(1 : length(x));
  endif

  % Apply envelope to signal
  x = x .* env;
end

