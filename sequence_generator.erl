-module(sequence_generator).
-export([generate_and_save/0, generate_sequence/0]).

%% Generate a sequence using list comprehension
generate_sequence() ->
    % Example: Generate squares of numbers from 1 to 10
    [X*X || X <- lists:seq(1, 10)].

%% Generate sequence and save to a file with random name
generate_and_save() ->
    Sequence = generate_sequence(),
    % Create a random filename
    RandomSuffix = integer_to_list(rand:uniform(1000000)),
    Filename = "sequence_output_" ++ RandomSuffix ++ ".txt",
    
    % Convert sequence to string and write to file
    Content = io_lib:format("~p~n", [Sequence]),
    ok = file:write_file(Filename, Content),
    io:format("Generated sequence ~p and saved to ~s~n", [Sequence, Filename]),
    {Filename, Sequence}.