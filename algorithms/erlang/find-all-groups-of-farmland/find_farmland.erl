-spec find_farmland(Land :: [[integer()]]) -> [[integer()]].
find_farmland(Land) ->
    process_rows(Land, 0, [], []).

process_rows([], R, Active, Acc) ->
    flush_active(Active, R - 1, Acc);
process_rows([Row | Rest], R, Active, Acc) ->
    Segments = extract_segments(Row, 0, []),
    {NextActive, NewAcc} = merge(Active, Segments, R, [], Acc),
    process_rows(Rest, R + 1, NextActive, NewAcc).

extract_segments([], _Col, Acc) ->
    lists:reverse(Acc);
extract_segments([0 | Rest], Col, Acc) ->
    extract_segments(Rest, Col + 1, Acc);
extract_segments([1 | Rest], Col, Acc) ->
    {EndCol, NextRest} = consume_ones(Rest, Col),
    extract_segments(NextRest, EndCol + 1, [{Col, EndCol} | Acc]).

consume_ones([1 | Rest], Col) ->
    consume_ones(Rest, Col + 1);
consume_ones(Rest, Col) ->
    {Col, Rest}.

merge([], [], _R, NextActive, Acc) ->
    {lists:reverse(NextActive), Acc};
merge([{R1, C1, C2} | RestA], [], R, NextActive, Acc) ->
    merge(RestA, [], R, NextActive, [[R1, C1, R - 1, C2] | Acc]);
merge([], [{C1, C2} | RestS], R, NextActive, Acc) ->
    merge([], RestS, R, [{R, C1, C2} | NextActive], Acc);
merge([{R1, AC1, AC2} | RestA] = Active, [{SC1, SC2} | RestS] = Segments, R, NextActive, Acc) ->
    if
        AC1 =:= SC1 ->
            merge(RestA, RestS, R, [{R1, AC1, AC2} | NextActive], Acc);
        AC1 < SC1 ->
            merge(RestA, Segments, R, NextActive, [[R1, AC1, R - 1, AC2] | Acc]);
        true ->
            merge(Active, RestS, R, [{R, SC1, SC2} | NextActive], Acc)
    end.

flush_active([], _LastR, Acc) ->
    Acc;
flush_active([{R1, C1, C2} | Rest], LastR, Acc) ->
    flush_active(Rest, LastR, [[R1, C1, LastR, C2] | Acc]).

