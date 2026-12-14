-spec replace_digits(S :: unicode:unicode_binary()) -> unicode:unicode_binary().
replace_digits(S) ->
    replace_digits(S, <<>>).

replace_digits(<<>>, Acc) ->
    Acc;
replace_digits(<<C>>, Acc) ->
    <<Acc/binary, C>>;
replace_digits(<<C, D, Rest/binary>>, Acc) ->
    replace_digits(Rest, <<Acc/binary, C, (C + D - $0)>>).

