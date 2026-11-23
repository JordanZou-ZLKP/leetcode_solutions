-spec check_string(S :: unicode:unicode_binary()) -> boolean().
check_string(S) ->
  check_a(S).

check_a(<<$a, Rest/binary>>) ->
  check_a(Rest);
check_a(<<$b, Rest/binary>>) ->
  check_b(Rest);
check_a(<<>>) ->
  true.

check_b(<<$b, Rest/binary>>) ->
  check_b(Rest);
check_b(<<$a, _/binary>>) ->
  false;
check_b(<<>>) ->
  true.

