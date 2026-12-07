-spec resulting_string(S :: unicode:unicode_binary()) -> unicode:unicode_binary().
resulting_string(S) ->
    process(S, []).

process(<<>>, Stack) ->
    list_to_binary(lists:reverse(Stack));
process(<<C, Rest/binary>>, [Top | StackRest]) when abs(C - Top) =:= 1; abs(C - Top) =:= 25 ->
    process(Rest, StackRest);
process(<<C, Rest/binary>>, Stack) ->
    process(Rest, [C | Stack]).

