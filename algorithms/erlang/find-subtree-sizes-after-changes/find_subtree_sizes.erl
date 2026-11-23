-spec find_subtree_sizes(Parent :: [integer()], S :: unicode:unicode_binary()) -> [integer()].
find_subtree_sizes(Parent, S) ->
  {N, Tree} = build_tree(Parent),
  LastSeen = erlang:make_tuple(26, -1),
  FinalSizes = dfs(0, -1, Tree, S, LastSeen, #{}),
  [maps:get(I, FinalSizes) || I <- lists:seq(0, N - 1)].

build_tree([_ | Rest]) ->
  build_tree(Rest, 1, #{}).

build_tree([], N, Acc) ->
  {N, Acc};
build_tree([P | Rest], Idx, Acc) ->
  Children = maps:get(P, Acc, []),
  build_tree(Rest, Idx + 1, Acc#{P => [Idx | Children]}).

dfs(Node, OrigParent, Tree, S, LastSeen, Sizes) ->
  CharIdx = binary:at(S, Node) - $a + 1,
  Ancestor = element(CharIdx, LastSeen),
  NewLastSeen = setelement(CharIdx, LastSeen, Node),
  Children = maps:get(Node, Tree, []),
  Sizes1 = lists:foldl(
    fun(Child, AccSizes) ->
      dfs(Child, Node, Tree, S, NewLastSeen, AccSizes)
    end,
    Sizes,
    Children
  ),
  MySize = maps:get(Node, Sizes1, 1),
  Sizes2 = Sizes1#{Node => MySize},
  case OrigParent of
    -1 ->
      Sizes2;
    _ ->
      Target = case Ancestor of
        -1 -> OrigParent;
        _ -> Ancestor
      end,
      TargetSize = maps:get(Target, Sizes2, 1),
      Sizes2#{Target => TargetSize + MySize}
  end.

