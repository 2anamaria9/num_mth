function reduced_mat = preprocess(mat, min_reviews)
  # TODO: Remove all user rows from `mat` that have strictly less then `min_reviews` reviews.
  [n, m] = size(mat);

  % Count non-zero reviews for each user
  reviews = sum(mat != 0, 2);

  % Create logical vector to mark users with sufficient reviews
  valid = reviews >= min_reviews;

  % Filter matrix to keep only rows with sufficient reviews
  reduced_mat = mat(valid, :);
endfunction
