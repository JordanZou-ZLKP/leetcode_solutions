-spec can_make_subsequence(S :: unicode:unicode_binary(), T :: unicode:unicode_binary()) -> boolean().
can_make_subsequence(S, T) ->
    N = byte_size(S),
    M = byte_size(T),
    case N > M of
        true ->
            false;
        false ->
            PrefList = build_pref(S, T, 0, 0, N, M, []),
            check_suff(S, T, N - 1, M, PrefList)
    end.

build_pref(S, T, I, J, N, M, Acc) ->
    NewAcc = [J | Acc],
    case I + 1 =:= N of
        true ->
            NewAcc;
        false ->
            NextJ = find_forward(T, binary:at(S, I), J, M),
            build_pref(S, T, I + 1, NextJ, N, M, NewAcc)
    end.

find_forward(_T, _Char, J, M) when J >= M ->
    M + 1;
find_forward(T, Char, J, M) ->
    case binary:at(T, J) =:= Char of
        true ->
            J + 1;
        false ->
            find_forward(T, Char, J + 1, M)
    end.

check_suff(_S, _T, _I, _J, []) ->
    false;
check_suff(_S, _T, _I, J, [Pref | _Rest]) when Pref < J ->
    true;
check_suff(_S, _T, 0, _J, [_Pref]) ->
    false;
check_suff(S, T, I, J, [_Pref | Rest]) ->
    case find_backward(T, binary:at(S, I), J - 1) of
        -1 ->
            false;
        NextJ ->
            check_suff(S, T, I - 1, NextJ, Rest)
    end.

find_backward(_T, _Char, J) when J < 0 ->
    -1;
find_backward(T, Char, J) ->
    case binary:at(T, J) =:= Char of
        true ->
            J;
        false ->
            find_backward(T, Char, J - 1)
    end.

