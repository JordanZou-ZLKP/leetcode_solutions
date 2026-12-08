-spec minimum_average_difference(Nums :: [integer()]) -> integer().
minimum_average_difference(Nums) ->
    {TotalSum, N} = sum_and_len(Nums, 0, 0),
    find_min(Nums, 0, 0, TotalSum, N, infinity, 0).

sum_and_len([], Sum, Len) ->
    {Sum, Len};
sum_and_len([H | T], Sum, Len) ->
    sum_and_len(T, Sum + H, Len + 1).

find_min([], _Idx, _PreSum, _TotalSum, _N, _MinDiff, BestIdx) ->
    BestIdx;
find_min([H | T], Idx, PreSum, TotalSum, N, MinDiff, BestIdx) ->
    NewPreSum = PreSum + H,
    LeftCount = Idx + 1,
    RightCount = N - LeftCount,
    LeftAvg = NewPreSum div LeftCount,
    RightAvg = right_avg(TotalSum - NewPreSum, RightCount),
    Diff = abs(LeftAvg - RightAvg),
    case Diff of
        0 ->
            Idx;
        _ when Diff < MinDiff ->
            find_min(T, LeftCount, NewPreSum, TotalSum, N, Diff, Idx);
        _ ->
            find_min(T, LeftCount, NewPreSum, TotalSum, N, MinDiff, BestIdx)
    end.

right_avg(_Sum, 0) ->
    0;
right_avg(Sum, Count) ->
    Sum div Count.

