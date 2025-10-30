-module(power_calculator_9a2b3c).
-export([power/2]).

%% Función recursiva para calcular la potencia de un número
%% power(Base, Exponent)
power(_, 0) -> 1;
power(Base, 1) -> Base;
power(Base, Exp) when Exp > 1 -> Base * power(Base, Exp - 1);
power(Base, Exp) when Exp < 0 -> 1 / power(Base, -Exp).