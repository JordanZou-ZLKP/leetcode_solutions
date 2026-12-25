-spec flip_lights(N :: integer(), Presses :: integer()) -> integer().
flip_lights(_, 0) -> 1;
flip_lights(1, _) -> 2;
flip_lights(2, 1) -> 3;
flip_lights(2, _) -> 4;
flip_lights(_, 1) -> 4;
flip_lights(_, 2) -> 7;
flip_lights(_, _) -> 8.

