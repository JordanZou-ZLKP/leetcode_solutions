is_prefix_string(<<>>, _Words) ->
    true;
is_prefix_string(_S, []) ->
    false;
is_prefix_string(S, [W | Rest]) ->
    Len = byte_size(W),
    case S of
        <<W:Len/binary, Tail/binary>> ->
            is_prefix_string(Tail, Rest);
        _ ->
            false
    end.

