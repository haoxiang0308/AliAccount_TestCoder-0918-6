-module(sequence_generator).
-export([main/0]).

main() ->
    % Gera uma sequência de 1 a 20 usando list comprehension
    Sequence = [X * X || X <- lists:seq(1, 20)],
    
    % Gera um nome aleatório para o arquivo
    RandomNum = rand:uniform(999999),
    FileName = io_lib:format("sequence_~6..0w.txt", [RandomNum]),
    
    % Converte a sequência para string
    Content = io_lib:format("~p~n", [Sequence]),
    
    % Escreve no arquivo
    ok = file:write_file(FileName, Content),
    
    io:format("Sequência gerada: ~p~n", [Sequence]),
    io:format("Arquivo salvo como: ~s~n", [FileName]).
