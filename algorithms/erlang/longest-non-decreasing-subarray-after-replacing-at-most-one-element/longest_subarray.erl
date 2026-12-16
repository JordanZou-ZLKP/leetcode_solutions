-spec longest_subarray(Nums :: [integer()]) -> integer().
longest_subarray([_]) ->
    1;
longest_subarray([A, B | Rest]) ->
    NoMod = if B >= A -> 2; true -> 1 end,
    loop(Rest, B, A, NoMod, 2, 2, 2).

loop([], _Prev1, _Prev2, _NoMod, _ModCurr, _ModPrev, Ans) ->
    Ans;
loop([Curr | Rest], Prev1, Prev2, NoMod, ModCurr, ModPrev, Ans) ->
    NewNoMod = if Curr >= Prev1 -> NoMod + 1; true -> 1 end,
    NewModCurr = NoMod + 1,
    FromPrev = if Curr >= Prev1 -> ModPrev + 1; true -> 1 end,
    FromCurr = if Curr >= Prev2 -> ModCurr + 1; true -> 2 end,
    NewModPrev = max(FromPrev, FromCurr),
    NewAns = max(Ans, max(NewModCurr, NewModPrev)),
    loop(Rest, Curr, Prev1, NewNoMod, NewModCurr, NewModPrev, NewAns).

