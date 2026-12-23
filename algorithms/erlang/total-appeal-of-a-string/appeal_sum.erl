-spec appeal_sum(S :: unicode:unicode_binary()) -> integer().
appeal_sum(S) ->
    appeal_sum(S, 0, #{}, 0, 0).

appeal_sum(<<>>, _Index, _LastPos, _CurrSum, TotalSum) ->
    TotalSum;
appeal_sum(<<C, Rest/binary>>, Index, LastPos, CurrSum, TotalSum) ->
    LastIdx = maps:get(C, LastPos, -1),
    NewCurrSum = CurrSum + (Index - LastIdx),
    NewTotalSum = TotalSum + NewCurrSum,
    NewLastPos = LastPos#{C => Index},
    appeal_sum(Rest, Index + 1, NewLastPos, NewCurrSum, NewTotalSum).

