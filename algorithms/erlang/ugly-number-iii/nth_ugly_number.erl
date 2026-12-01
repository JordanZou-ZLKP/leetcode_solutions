-spec nth_ugly_number(N :: integer(), A :: integer(), B :: integer(), C :: integer()) -> integer().
nth_ugly_number(N, A, B, C) ->
    AB = lcm(A, B),
    AC = lcm(A, C),
    BC = lcm(B, C),
    ABC = lcm(AB, C),
    binary_search(1, 2000000000, N, A, B, C, AB, AC, BC, ABC).

binary_search(Low, High, _N, _A, _B, _C, _AB, _AC, _BC, _ABC) when Low >= High ->
    Low;
binary_search(Low, High, N, A, B, C, AB, AC, BC, ABC) ->
    Mid = Low + ((High - Low) div 2),
    Count = (Mid div A) + (Mid div B) + (Mid div C)
            - (Mid div AB) - (Mid div AC) - (Mid div BC)
            + (Mid div ABC),
    if
        Count >= N ->
            binary_search(Low, Mid, N, A, B, C, AB, AC, BC, ABC);
        true ->
            binary_search(Mid + 1, High, N, A, B, C, AB, AC, BC, ABC)
    end.

gcd(X, 0) ->
    X;
gcd(X, Y) ->
    gcd(Y, X rem Y).

lcm(X, Y) ->
    (X div gcd(X, Y)) * Y.

