% Prolog predicate to check if a number is even
is_even(Number) :-
    integer(Number),  % Ensure the input is an integer
    Number mod 2 =:= 0.  % Check if the number is divisible by 2

% Example usage:
% ?- is_even(4).  % Returns true
% ?- is_even(5).  % Returns false