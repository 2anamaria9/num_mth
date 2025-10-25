function recoms = recommendations(path, liked_theme, num_recoms, min_reviews, num_features)
  # TODO: Get the best `num_recoms` recommandations similar with 'liked_theme'.

  % Read input matrix from file
  mat = read_mat(path);

  % Preprocess matrix
  mat = preprocess(mat, min_reviews);

  % Perform SVD with specified number of features
  [~, ~, V] = svds(mat, num_features);

  % Extract feature vector for the liked theme
  target = V(liked_theme, :)';
  % Get number of items
  [n, ~] = size(V);
  similarities = zeros(n, 1);

  % Compute cosine similarity between liked theme and the rest of items
  for i = 1 : n
    similarities(i) = cosine_similarity(target, V(i, :)');
  endfor
  similarities(liked_theme) = -Inf;

  % Sort similarities in descending order
  [~, sorted] = sort(similarities, 'descend');

  % Select top num_recoms indices as recommendations
  recoms = zeros(1, num_recoms);
  for i = 1 : num_recoms
    recoms(i) = sorted(i);
  endfor
endfunction
