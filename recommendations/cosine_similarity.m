function similarity = cosine_similarity(A, B)
  # TODO: Compute the cosine similarity between two column vectors.

  % Compute dot product of A and B
  dot = A' * B;

  % Compute Euclidean norms of A and B
  norm1 = sqrt(sum(A .^ 2));
  norm2 = sqrt(sum(B .^ 2));

  % Calculate cosine similarity
  similarity = dot / (norm1 * norm2);
endfunction
