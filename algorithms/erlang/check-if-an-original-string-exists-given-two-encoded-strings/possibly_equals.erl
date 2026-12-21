-spec possibly_equals(S1 :: unicode:unicode_binary(), S2 :: unicode:unicode_binary()) -> boolean().
possibly_equals(S1, S2) ->
    N1 = byte_size(S1),
    N2 = byte_size(S2),
    {Res, _} = dfs(0, 0, 0, S1, S2, N1, N2, #{}),
    Res.

dfs(N1, N2, Diff, _S1, _S2, N1, N2, Visited) ->
    {Diff =:= 0, Visited};
dfs(I, J, Diff, S1, S2, N1, N2, Visited) ->
    Key = {I, J, Diff},
    case maps:is_key(Key, Visited) of
        true ->
            {false, Visited};
        false ->
            V1 = Visited#{Key => true},
            if
                Diff =:= 0 ->
                    step_zero(I, J, S1, S2, N1, N2, V1);
                Diff > 0 ->
                    step_pos(I, J, Diff, S1, S2, N1, N2, V1);
                true ->
                    step_neg(I, J, Diff, S1, S2, N1, N2, V1)
            end
    end.

step_zero(I, J, S1, S2, N1, N2, Visited) ->
    case I < N1 andalso is_digit(binary:at(S1, I)) of
        true ->
            try_s1_digits(I, J, 0, 0, S1, S2, N1, N2, Visited);
        false ->
            case J < N2 andalso is_digit(binary:at(S2, J)) of
                true ->
                    try_s2_digits(I, J, 0, 0, S1, S2, N1, N2, Visited);
                false ->
                    case I < N1 andalso J < N2 andalso binary:at(S1, I) =:= binary:at(S2, J) of
                        true ->
                            dfs(I + 1, J + 1, 0, S1, S2, N1, N2, Visited);
                        false ->
                            {false, Visited}
                    end
            end
    end.

step_pos(_I, N2, _Diff, _S1, _S2, _N1, N2, Visited) ->
    {false, Visited};
step_pos(I, J, Diff, S1, S2, N1, N2, Visited) ->
    case is_digit(binary:at(S2, J)) of
        true ->
            try_s2_digits(I, J, Diff, 0, S1, S2, N1, N2, Visited);
        false ->
            dfs(I, J + 1, Diff - 1, S1, S2, N1, N2, Visited)
    end.

step_neg(N1, _J, _Diff, _S1, _S2, N1, _N2, Visited) ->
    {false, Visited};
step_neg(I, J, Diff, S1, S2, N1, N2, Visited) ->
    case is_digit(binary:at(S1, I)) of
        true ->
            try_s1_digits(I, J, Diff, 0, S1, S2, N1, N2, Visited);
        false ->
            dfs(I + 1, J, Diff + 1, S1, S2, N1, N2, Visited)
    end.

try_s1_digits(I, J, Diff, Acc, S1, S2, N1, N2, Visited) ->
    case I < N1 andalso is_digit(binary:at(S1, I)) of
        true ->
            Num = Acc * 10 + (binary:at(S1, I) - $0),
            case dfs(I + 1, J, Diff + Num, S1, S2, N1, N2, Visited) of
                {true, V1} ->
                    {true, V1};
                {false, V1} ->
                    try_s1_digits(I + 1, J, Diff, Num, S1, S2, N1, N2, V1)
            end;
        false ->
            {false, Visited}
    end.

try_s2_digits(I, J, Diff, Acc, S1, S2, N1, N2, Visited) ->
    case J < N2 andalso is_digit(binary:at(S2, J)) of
        true ->
            Num = Acc * 10 + (binary:at(S2, J) - $0),
            case dfs(I, J + 1, Diff - Num, S1, S2, N1, N2, Visited) of
                {true, V1} ->
                    {true, V1};
                {false, V1} ->
                    try_s2_digits(I, J + 1, Diff, Num, S1, S2, N1, N2, V1)
            end;
        false ->
            {false, Visited}
    end.

is_digit(C) ->
    C >= $1 andalso C =< $9.

