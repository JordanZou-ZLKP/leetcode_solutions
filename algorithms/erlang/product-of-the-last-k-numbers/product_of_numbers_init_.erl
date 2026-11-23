-spec product_of_numbers_init_() -> any().
product_of_numbers_init_() ->
  erase(),
  put(count, 0),
  put(0, 1).

-spec product_of_numbers_add(Num :: integer()) -> any().
product_of_numbers_add(0) ->
  put(count, 0),
  put(0, 1);
product_of_numbers_add(Num) ->
  Count = get(count),
  Prev = get(Count),
  NewCount = Count + 1,
  put(NewCount, Prev * Num),
  put(count, NewCount).

-spec product_of_numbers_get_product(K :: integer()) -> integer().
product_of_numbers_get_product(K) ->
  Count = get(count),
  case K > Count of
    true -> 0;
    false -> get(Count) div get(Count - K)
  end.

