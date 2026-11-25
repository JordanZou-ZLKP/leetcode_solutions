-spec smallest_unique_subarray(Nums :: [integer()]) -> integer().
smallest_unique_subarray(Nums) ->
    N = length(Nums),
    InitState = {0, 1, #{0 => 0}, #{0 => -1}, #{0 => #{}}, #{0 => 0}},
    {_Last, Size, Len, Link, _Next, Cnt} = lists:foldl(fun extend/2, InitState, Nums),
    Buckets = build_buckets(Size - 1, Len, #{}),
    FinalCnt = propagate_cnt(N, Buckets, Link, Cnt),
    find_min_len(Size - 1, FinalCnt, Link, Len, N).

extend(C, {Last, Size, Len, Link, Next, Cnt}) ->
    Cur = Size,
    NewSize = Size + 1,
    CurLen = maps:get(Last, Len) + 1,
    Len1 = Len#{Cur => CurLen},
    Next1 = Next#{Cur => #{}},
    Cnt1 = Cnt#{Cur => 1},
    {P, Next2} = add_transitions(Last, C, Cur, Link, Next1),
    case P of
        -1 ->
            Link1 = Link#{Cur => 0},
            {Cur, NewSize, Len1, Link1, Next2, Cnt1};
        _ ->
            Q = maps:get(C, maps:get(P, Next2)),
            case maps:get(P, Len1) + 1 =:= maps:get(Q, Len1) of
                true ->
                    Link1 = Link#{Cur => Q},
                    {Cur, NewSize, Len1, Link1, Next2, Cnt1};
                false ->
                    Clone = NewSize,
                    NewSize2 = NewSize + 1,
                    Len2 = Len1#{Clone => maps:get(P, Len1) + 1},
                    Next3 = Next2#{Clone => maps:get(Q, Next2)},
                    Link2 = Link#{Clone => maps:get(Q, Link), Q => Clone, Cur => Clone},
                    Cnt2 = Cnt1#{Clone => 0},
                    Next4 = redirect_transitions(P, C, Q, Clone, Link2, Next3),
                    {Cur, NewSize2, Len2, Link2, Next4, Cnt2}
            end
    end.

add_transitions(-1, _C, _Cur, _Link, Next) ->
    {-1, Next};
add_transitions(P, C, Cur, Link, Next) ->
    PMap = maps:get(P, Next),
    case maps:is_key(C, PMap) of
        true ->
            {P, Next};
        false ->
            Next1 = Next#{P => PMap#{C => Cur}},
            add_transitions(maps:get(P, Link), C, Cur, Link, Next1)
    end.

redirect_transitions(-1, _C, _Q, _Clone, _Link, Next) ->
    Next;
redirect_transitions(P, C, Q, Clone, Link, Next) ->
    PMap = maps:get(P, Next),
    case maps:get(C, PMap, -1) of
        Q ->
            Next1 = Next#{P => PMap#{C => Clone}},
            redirect_transitions(maps:get(P, Link), C, Q, Clone, Link, Next1);
        _ ->
            Next
    end.

build_buckets(0, _Len, Buckets) ->
    Buckets;
build_buckets(U, Len, Buckets) ->
    L = maps:get(U, Len),
    List = maps:get(L, Buckets, []),
    build_buckets(U - 1, Len, Buckets#{L => [U | List]}).

propagate_cnt(0, _Buckets, _Link, Cnt) ->
    Cnt;
propagate_cnt(L, Buckets, Link, Cnt) ->
    States = maps:get(L, Buckets, []),
    Cnt1 = lists:foldl(
        fun(U, AccCnt) ->
            P = maps:get(U, Link),
            case P > 0 of
                true ->
                    AccCnt#{P => maps:get(P, AccCnt) + maps:get(U, AccCnt)};
                false ->
                    AccCnt
            end
        end,
        Cnt,
        States
    ),
    propagate_cnt(L - 1, Buckets, Link, Cnt1).

find_min_len(0, _Cnt, _Link, _Len, Ans) ->
    Ans;
find_min_len(U, Cnt, Link, Len, Ans) ->
    NewAns = case maps:get(U, Cnt) of
        1 ->
            Cand = maps:get(maps:get(U, Link), Len) + 1,
            min(Ans, Cand);
        _ ->
            Ans
    end,
    find_min_len(U - 1, Cnt, Link, Len, NewAns).

