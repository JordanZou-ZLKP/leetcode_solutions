-spec valid_arrangement(Pairs :: [[integer()]]) -> [[integer()]].
valid_arrangement([[DefaultStart, _] | _] = Pairs) ->
    {Adj, Deg} = build_graph(Pairs, #{}, #{}),
    Start = find_start(Deg, DefaultStart),
    Path = hierholzer([Start], Adj, []),
    to_pairs(Path, []).

build_graph([], Adj, Deg) ->
    {Adj, Deg};
build_graph([[U, V] | Rest], Adj, Deg) ->
    Adj1 = maps:update_with(U, fun(List) -> [V | List] end, [V], Adj),
    Deg1 = maps:update_with(U, fun(D) -> D + 1 end, 1, Deg),
    Deg2 = maps:update_with(V, fun(D) -> D - 1 end, -1, Deg1),
    build_graph(Rest, Adj1, Deg2).

find_start(Deg, Default) ->
    find_start_iter(maps:next(maps:iterator(Deg)), Default).

find_start_iter(none, Default) ->
    Default;
find_start_iter({Node, 1, _NextIter}, _Default) ->
    Node;
find_start_iter({_Node, _Val, NextIter}, Default) ->
    find_start_iter(maps:next(NextIter), Default).

hierholzer([], _Adj, Path) ->
    Path;
hierholzer([U | RestStack] = Stack, Adj, Path) ->
    case maps:get(U, Adj, []) of
        [V | RestEdges] ->
            Adj1 = maps:put(U, RestEdges, Adj),
            hierholzer([V | Stack], Adj1, Path);
        [] ->
            hierholzer(RestStack, Adj, [U | Path])
    end.

to_pairs([U, V | Rest], Acc) ->
    to_pairs([V | Rest], [[U, V] | Acc]);
to_pairs(_, Acc) ->
    lists:reverse(Acc).

