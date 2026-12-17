-spec longest_arithmetic(Nums :: [integer()]) -> integer().
longest_arithmetic([First | Rest]) ->
    {RevLeft, MaxNoMod, N} = build_left(Rest, First, none, 1, [{First, none, 1}], 1, 1),
    InitBest = min(N, MaxNoMod + 1),
    case RevLeft of
        [{LastVal, _, _} | Tail] ->
            scan_right(Tail, LastVal, none, 1, InitBest);
        _ ->
            InitBest
    end.

build_left([], _PrevVal, _PrevDiff, _PrevLen, Acc, MaxLen, N) ->
    {Acc, MaxLen, N};
build_left([Val | Rest], PrevVal, PrevDiff, PrevLen, Acc, MaxLen, N) ->
    Diff = Val - PrevVal,
    Len =
        case Diff of
            PrevDiff -> PrevLen + 1;
            _ -> 2
        end,
    NewMax = max(MaxLen, Len),
    build_left(Rest, Val, Diff, Len, [{Val, Diff, Len} | Acc], NewMax, N + 1).

scan_right([_], _NextVal, _NextDiff, _NextLen, Best) ->
    Best;
scan_right([{CurrVal, _, _}, {PrevVal, PrevDiff, PrevLen} = Prev | Rest], NextVal, NextDiff, NextLen, Best) ->
    DiffSum = NextVal - PrevVal,
    MergeLen =
        case DiffSum rem 2 of
            0 ->
                D = DiffSum div 2,
                LPart =
                    case PrevDiff of
                        D -> PrevLen;
                        _ -> 1
                    end,
                RPart =
                    case NextDiff of
                        D -> NextLen;
                        _ -> 1
                    end,
                LPart + 1 + RPart;
            _ ->
                0
        end,
    NewBest = max(Best, MergeLen),
    NewDiff = NextVal - CurrVal,
    NewLen =
        case NewDiff of
            NextDiff -> NextLen + 1;
            _ -> 2
        end,
    scan_right([Prev | Rest], CurrVal, NewDiff, NewLen, NewBest).

