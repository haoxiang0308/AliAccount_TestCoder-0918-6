% Prolog predicate to check if a number is even
% Usage: is_even(Number)
% Returns true if the number is even, false otherwise

is_even(Number) :-
    % Check if the number is an integer
    integer(Number),
    % Check if the remainder when divided by 2 is 0
    0 is Number mod 2.

% Example usage:
% ?- is_even(4).    % returns true
% ?- is_even(5).    % returns false
% ?- is_even(0).    % returns true
% ?- is_even(-2).   % returns true
% ?- is_even(-3).   % returns false
