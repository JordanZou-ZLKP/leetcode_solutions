-spec can_alice_win(N :: integer()) -> boolean().
can_alice_win(N) ->
    K = trunc((21 - math:sqrt(441 - 8 * N)) / 2),
    K rem 2 =:= 1.

