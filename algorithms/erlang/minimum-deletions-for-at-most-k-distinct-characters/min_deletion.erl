-spec min_deletion(S :: unicode:unicode_binary(), K :: integer()) -> integer().
min_deletion(S, K) ->
    Counts = count_chars(S, #{}),
    Freqs = maps:values(Counts),
    DistinctCount = length(Freqs),
    case DistinctCount =< K of
        true ->
            0;
        false ->
            SortedFreqs = lists:sort(Freqs),
            ToDelete = lists:sublist(SortedFreqs, DistinctCount - K),
            lists:sum(ToDelete)
    end.

count_chars(<<>>, Acc) ->
    Acc;
count_chars(<<C, Rest/binary>>, Acc) ->
    NewAcc = maps:update_with(C, fun(V) -> V + 1 end, 1, Acc),
    count_chars(Rest, NewAcc).

