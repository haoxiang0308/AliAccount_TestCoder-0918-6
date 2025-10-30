-module(power_calc_12345).
-export([power/2]).

%% Recursive function to calculate Base raised to the Power
power(_, 0) ->
    1;
power(Base, Power) when Power > 0 ->
    Base * power(Base, Power - 1);
power(Base, Power) when Power < 0 ->
    1 / power(Base, -Power).