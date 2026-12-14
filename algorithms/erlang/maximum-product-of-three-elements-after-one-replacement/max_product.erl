-spec max_product(Nums :: [integer()]) -> integer().
max_product(Nums) ->
    find_top2(Nums, 0, 0).

find_top2([], Max1, Max2) ->
    Max1 * Max2 * 100000;
find_top2([H | T], Max1, Max2) ->
    A = abs(H),
    if
        A >= Max1 ->
            find_top2(T, A, Max1);
        A > Max2 ->
            find_top2(T, Max1, A);
        true ->
            find_top2(T, Max1, Max2)
    end.

