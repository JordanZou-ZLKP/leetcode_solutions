-spec minimum_buckets(Hamsters :: unicode:unicode_binary()) -> integer().
minimum_buckets(Hamsters) ->
    solve(Hamsters, false, 0).

solve(<<>>, _CanPlaceLeft, Count) ->
    Count;
solve(<<$., Rest/binary>>, _CanPlaceLeft, Count) ->
    solve(Rest, true, Count);
solve(<<$H, $., $H, Rest/binary>>, _CanPlaceLeft, Count) ->
    solve(Rest, false, Count + 1);
solve(<<$H, $., Rest/binary>>, _CanPlaceLeft, Count) ->
    solve(Rest, false, Count + 1);
solve(<<$H, Rest/binary>>, true, Count) ->
    solve(Rest, false, Count + 1);
solve(<<$H, _Rest/binary>>, false, _Count) ->
    -1.

