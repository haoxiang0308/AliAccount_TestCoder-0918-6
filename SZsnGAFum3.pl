% Prolog predicate to check if a number is even
% Usage: is_even(Number) will succeed if Number is even, fail otherwise

is_even(Number) :-
    integer(Number),          % Ensure the input is an integer
    Number mod 2 =:= 0.       % Check if the remainder when divided by 2 is 0

% Alternative implementation using recursion (for educational purposes)
% is_even(0).
% is_even(N) :- N > 0, N1 is N - 2, is_even(N1).
% is_even(N) :- N < 0, N1 is N + 2, is_even(N1).