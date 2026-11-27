-spec maximum_sale_items(Items :: [[integer()]], Budget :: integer()) -> integer().
maximum_sale_items(Items, Budget) ->
    {Freq, MaxFactor, MinPrice} = lists:foldl(
        fun([F, P], {AccFreq, AccMaxF, AccMinP}) ->
            {maps:update_with(F, fun(C) -> C + 1 end, 1, AccFreq),
             max(AccMaxF, F),
             min(AccMinP, P)}
        end,
        {#{}, 0, infinity},
        Items
    ),
    Mult = maps:map(
        fun(F, _) ->
            count_multiples(F, F, MaxFactor, Freq, 0)
        end,
        Freq
    ),
    InitDP = lists:duplicate(Budget + 1, 0),
    FinalDP = lists:foldl(
        fun([F, P], DP) ->
            case P > Budget of
                true ->
                    DP;
                false ->
                    update_dp(DP, P, maps:get(F, Mult))
            end
        end,
        InitDP,
        Items
    ),
    calc_max(FinalDP, 0, Budget, MinPrice, 0).

count_multiples(Cur, _, MaxFactor, _, Acc) when Cur > MaxFactor ->
    Acc;
count_multiples(Cur, Step, MaxFactor, Freq, Acc) ->
    count_multiples(Cur + Step, Step, MaxFactor, Freq, Acc + maps:get(Cur, Freq, 0)).

update_dp(DP, Price, Value) ->
    {Prefix, Suffix} = lists:split(Price, DP),
    Prefix ++ merge_dp(Suffix, DP, Value).

merge_dp([], _, _) ->
    [];
merge_dp([Old | OldT], [Prev | PrevT], Value) ->
    [max(Old, Prev + Value) | merge_dp(OldT, PrevT, Value)].

calc_max([], _, _, _, Acc) ->
    Acc;
calc_max([Val | Rest], W, Budget, MinPrice, Acc) ->
    Total = Val + (Budget - W) div MinPrice,
    calc_max(Rest, W + 1, Budget, MinPrice, max(Acc, Total)).

