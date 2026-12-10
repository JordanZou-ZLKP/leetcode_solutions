-spec array_change(Nums :: [integer()], Operations :: [[integer()]]) -> [integer()].
array_change(Nums, Operations) ->
  FinalMap = lists:foldl(
    fun([Old, New], Acc) ->
      Target = maps:get(New, Acc, New),
      Acc#{Old => Target}
    end,
    #{},
    lists:reverse(Operations)
  ),
  [maps:get(X, FinalMap, X) || X <- Nums].

