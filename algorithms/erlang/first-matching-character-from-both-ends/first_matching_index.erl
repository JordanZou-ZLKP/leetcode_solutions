-spec first_matching_index(S :: unicode:unicode_binary()) -> integer().
first_matching_index(S) ->
  N = byte_size(S),
  find_match(S, 0, N - 1).

find_match(_S, I, J) when I > J ->
  -1;
find_match(S, I, J) ->
  case binary:at(S, I) =:= binary:at(S, J) of
    true -> I;
    false -> find_match(S, I + 1, J - 1)
  end.

