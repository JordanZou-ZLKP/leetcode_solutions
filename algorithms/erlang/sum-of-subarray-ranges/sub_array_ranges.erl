-spec sub_array_ranges(Nums :: [integer()]) -> integer().
sub_array_ranges(Nums) ->
    loop(Nums, 0, [], [], 0).

loop([], N, MaxStack, MinStack, Acc) ->
    Acc1 = flush_max(MaxStack, N, Acc),
    flush_min(MinStack, N, Acc1);
loop([Val | Rest], Idx, MaxStack, MinStack, Acc) ->
    {MaxStack1, Acc1} = pop_max(MaxStack, Idx, Val, Acc),
    {MinStack1, Acc2} = pop_min(MinStack, Idx, Val, Acc1),
    loop(Rest, Idx + 1, [{Idx, Val} | MaxStack1], [{Idx, Val} | MinStack1], Acc2).

pop_max([{TopIdx, TopVal} | Rest], Idx, Val, Acc) when TopVal =< Val ->
    PrevIdx = prev_idx(Rest),
    NewAcc = Acc + TopVal * (TopIdx - PrevIdx) * (Idx - TopIdx),
    pop_max(Rest, Idx, Val, NewAcc);
pop_max(Stack, _Idx, _Val, Acc) ->
    {Stack, Acc}.

pop_min([{TopIdx, TopVal} | Rest], Idx, Val, Acc) when TopVal >= Val ->
    PrevIdx = prev_idx(Rest),
    NewAcc = Acc - TopVal * (TopIdx - PrevIdx) * (Idx - TopIdx),
    pop_min(Rest, Idx, Val, NewAcc);
pop_min(Stack, _Idx, _Val, Acc) ->
    {Stack, Acc}.

flush_max([], _N, Acc) ->
    Acc;
flush_max([{TopIdx, TopVal} | Rest], N, Acc) ->
    PrevIdx = prev_idx(Rest),
    NewAcc = Acc + TopVal * (TopIdx - PrevIdx) * (N - TopIdx),
    flush_max(Rest, N, NewAcc).

flush_min([], _N, Acc) ->
    Acc;
flush_min([{TopIdx, TopVal} | Rest], N, Acc) ->
    PrevIdx = prev_idx(Rest),
    NewAcc = Acc - TopVal * (TopIdx - PrevIdx) * (N - TopIdx),
    flush_min(Rest, N, NewAcc).

prev_idx([{P, _} | _]) ->
    P;
prev_idx([]) ->
    -1.

