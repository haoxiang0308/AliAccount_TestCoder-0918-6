-module(power_calc_random).
-export([power/2]).

% Recursive function to calculate Base^Exponent
power(_, 0) ->
    1;
power(Base, Exponent) when Exponent > 0 ->
    Base * power(Base, Exponent - 1);
power(Base, Exponent) when Exponent < 0 ->
    1 / power(Base, -Exponent).