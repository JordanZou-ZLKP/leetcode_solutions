-spec count_pyramids(Grid :: [[integer()]]) -> integer().
count_pyramids(Grid) ->
    count_dir(Grid) + count_dir(lists:reverse(Grid)).

count_dir([]) ->
    0;
count_dir([FirstRow | RestRows]) ->
    fold_rows(RestRows, FirstRow, 0).

fold_rows([], _PrevDp, Acc) ->
    Acc;
fold_rows([Row | RestRows], PrevDp, Acc) ->
    {CurrDp, NewAcc} = calc_row(Row, PrevDp, Acc),
    fold_rows(RestRows, CurrDp, NewAcc).

calc_row([C1 | RestRow], [P1, P2, P3 | RestPrev], CountAcc) ->
    calc_mid(RestRow, P1, P2, P3, RestPrev, [C1], CountAcc);
calc_row(Row, _PrevDp, CountAcc) ->
    {Row, CountAcc}.

calc_mid([C, LastC], L, M, R, [], DpAcc, CountAcc) ->
    {V, Add} = cell_dp(C, L, M, R),
    {lists:reverse([LastC, V | DpAcc]), CountAcc + Add};
calc_mid([C | RestRow], L, M, R, [NextR | RestPrev], DpAcc, CountAcc) ->
    {V, Add} = cell_dp(C, L, M, R),
    calc_mid(RestRow, M, R, NextR, RestPrev, [V | DpAcc], CountAcc + Add).

cell_dp(0, _L, _M, _R) ->
    {0, 0};
cell_dp(1, L, M, R) ->
    Min = min(L, min(M, R)),
    {1 + Min, Min}.

