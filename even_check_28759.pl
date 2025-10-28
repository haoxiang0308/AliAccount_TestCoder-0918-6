% Prolog predicate to check if a number is even
is_even(N) :-
    N mod 2 =:= 0.

% Example usage:
% ?- is_even(4).    % succeeds
% ?- is_even(5).    % fails
% ?- is_even(0).    % succeeds
% ?- is_even(-2).   % succeeds
% ?- is_even(-3).   % fails