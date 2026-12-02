-spec smallest_string_with_swaps(S :: unicode:unicode_binary(), Pairs :: [[integer()]]) -> unicode:unicode_binary().
smallest_string_with_swaps(S, []) ->
    S;
smallest_string_with_swaps(S, Pairs) ->
    ParentMap = lists:foldl(
        fun([A, B], Acc) -> union(A, B, Acc) end,
        #{},
        Pairs
    ),
    {FinalParentMap, CompMap} = lists:foldl(
        fun(Idx, {PMap, CMap}) ->
            {Root, _, PMap1} = find(Idx, PMap),
            Char = binary:at(S, Idx),
            CMap1 = maps:update_with(Root, fun(List) -> [Char | List] end, [Char], CMap),
            {PMap1, CMap1}
        end,
        {ParentMap, #{}},
        maps:keys(ParentMap)
    ),
    SortedCompMap = maps:map(fun(_, Chars) -> lists:sort(Chars) end, CompMap),
    build_result(0, byte_size(S), S, FinalParentMap, SortedCompMap, <<>>).

find(X, Map) ->
    case maps:get(X, Map, -1) of
        P when P < 0 ->
            {X, P, Map};
        P ->
            {Root, Size, Map1} = find(P, Map),
            {Root, Size, Map1#{X => Root}}
    end.

union(A, B, Map) ->
    {RootA, SizeA, Map1} = find(A, Map),
    {RootB, SizeB, Map2} = find(B, Map1),
    if
        RootA =:= RootB ->
            Map2;
        SizeA =< SizeB ->
            Map2#{RootA => SizeA + SizeB, RootB => RootA};
        true ->
            Map2#{RootB => SizeA + SizeB, RootA => RootB}
    end.

build_result(Idx, Len, _S, _PMap, _CMap, Acc) when Idx =:= Len ->
    Acc;
build_result(Idx, Len, S, PMap, CMap, Acc) ->
    case maps:get(Idx, PMap, none) of
        none ->
            C = binary:at(S, Idx),
            build_result(Idx + 1, Len, S, PMap, CMap, <<Acc/binary, C>>);
        P ->
            Root = if P < 0 -> Idx; true -> P end,
            [C | Rest] = maps:get(Root, CMap),
            build_result(Idx + 1, Len, S, PMap, CMap#{Root => Rest}, <<Acc/binary, C>>)
    end.

