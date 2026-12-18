-spec minimum_cost(Nums :: [integer()], Cost :: [integer()], K :: integer()) -> integer().
minimum_cost(Nums, Cost, K) ->
    TotalC = lists:sum(Cost),
    Q = queue:in({0, 0}, queue:new()),
    loop(Nums, Cost, 0, 0, TotalC, K, Q, 0).

loop([], [], _P, _C, _TotalC, _K, _Q, LastDP) ->
    LastDP;
loop([Num | RestNums], [CostVal | RestCost], P, C, TotalC, K, Q, _LastDP) ->
    NewP = P + Num,
    NewC = C + CostVal,
    X = NewP + K,
    Q1 = pop_front(Q, X),
    {value, {BestC, BestDP}} = queue:peek(Q1),
    CurDP = BestDP + NewP * (NewC - BestC) + K * (TotalC - BestC),
    Q2 = push_back(Q1, {NewC, CurDP}),
    loop(RestNums, RestCost, NewP, NewC, TotalC, K, Q2, CurDP).

pop_front(Q, X) ->
    case queue:out(Q) of
        {{value, {C1, DP1}}, Q1} ->
            case queue:peek(Q1) of
                {value, {C2, DP2}} when (DP2 - DP1) =< X * (C2 - C1) ->
                    pop_front(Q1, X);
                _ ->
                    queue:in_r({C1, DP1}, Q1)
            end;
        {empty, Q} ->
            Q
    end.

push_back(Q, {C3, DP3}) ->
    case queue:out_r(Q) of
        {{value, {C2, DP2}}, Q1} ->
            case queue:peek_r(Q1) of
                {value, {C1, DP1}} when (DP2 - DP1) * (C3 - C2) >= (DP3 - DP2) * (C2 - C1) ->
                    push_back(Q1, {C3, DP3});
                _ ->
                    queue:in({C3, DP3}, queue:in({C2, DP2}, Q1))
            end;
        {empty, _} ->
            queue:in({C3, DP3}, Q)
    end.

