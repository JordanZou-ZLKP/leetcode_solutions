-spec max_length(Nums :: [integer()]) -> integer().
max_length(Nums) ->
    solve(Nums, Nums, 0, 0, 2).

solve([], _Left, _Mask, _Len, MaxLen) ->
    MaxLen;
solve([R | RRest], Left, Mask, Len, MaxLen) ->
    RMask = prime_mask(R),
    {NewLeft, NewMask, NewLen} = shrink(Left, Mask, Len, RMask),
    NextMask = NewMask bor RMask,
    NextLen = NewLen + 1,
    solve(RRest, NewLeft, NextMask, NextLen, max(MaxLen, NextLen)).

shrink(Left, Mask, Len, RMask) when (Mask band RMask) =:= 0 ->
    {Left, Mask, Len};
shrink([L | LRest], Mask, Len, RMask) ->
    shrink(LRest, Mask bxor prime_mask(L), Len - 1, RMask).

prime_mask(1) -> 0;
prime_mask(2) -> 1;
prime_mask(3) -> 2;
prime_mask(4) -> 1;
prime_mask(5) -> 4;
prime_mask(6) -> 3;
prime_mask(7) -> 8;
prime_mask(8) -> 1;
prime_mask(9) -> 2;
prime_mask(10) -> 5.

