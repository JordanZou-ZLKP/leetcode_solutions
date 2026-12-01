-spec cashier_init_(N :: integer(), Discount :: integer(), Products :: [integer()], Prices :: [integer()]) -> any().
cashier_init_(N, Discount, Products, Prices) ->
  PriceMap = maps:from_list(lists:zip(Products, Prices)),
  put(cashier_n, N),
  put(cashier_discount, (100 - Discount) / 100.0),
  put(cashier_prices, PriceMap),
  put(cashier_count, 0),
  ok.

-spec cashier_get_bill(Product :: [integer()], Amount :: [integer()]) -> float().
cashier_get_bill(Product, Amount) ->
  N = get(cashier_n),
  Count = get(cashier_count) + 1,
  put(cashier_count, Count),
  PriceMap = get(cashier_prices),
  Subtotal = calc_subtotal(Product, Amount, PriceMap, 0),
  case Count rem N of
    0 ->
      Subtotal * get(cashier_discount);
    _ ->
      float(Subtotal)
  end.

calc_subtotal([], [], _PriceMap, Acc) ->
  Acc;
calc_subtotal([P | Ps], [A | As], PriceMap, Acc) ->
  Price = maps:get(P, PriceMap),
  calc_subtotal(Ps, As, PriceMap, Acc + Price * A).

