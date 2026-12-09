-spec match_replacement(S :: unicode:unicode_binary(), Sub :: unicode:unicode_binary(), Mappings :: [[char()]]) -> boolean().
match_replacement(S, Sub, Mappings) ->
    Table = build_table(Mappings),
    Limit = byte_size(S) - byte_size(Sub),
    scan(S, Sub, Limit, Table).

build_table(Mappings) ->
    Map = lists:foldl(
        fun([Old, New], Acc) ->
            Mask = maps:get(Old, Acc, 1 bsl Old),
            maps:put(Old, Mask bor (1 bsl New), Acc)
        end,
        #{},
        Mappings
    ),
    list_to_tuple([maps:get(C, Map, 1 bsl C) || C <- lists:seq(0, 127)]).

scan(_S, _Sub, Limit, _Table) when Limit < 0 ->
    false;
scan(S, Sub, Limit, Table) ->
    case check_prefix(S, Sub, Table) of
        true ->
            true;
        false when Limit > 0 ->
            <<_, RestS/binary>> = S,
            scan(RestS, Sub, Limit - 1, Table);
        false ->
            false
    end.

check_prefix(_S, <<>>, _Table) ->
    true;
check_prefix(<<CS, RestS/binary>>, <<CSub, RestSub/binary>>, Table) ->
    case (element(CSub + 1, Table) band (1 bsl CS)) =/= 0 of
        true ->
            check_prefix(RestS, RestSub, Table);
        false ->
            false
    end.

