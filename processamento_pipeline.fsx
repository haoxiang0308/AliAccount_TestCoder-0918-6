open System
open System.IO

// Função F# com pipeline para processar dados
let processarDados dados =
    dados
    |> List.map (fun x -> x * 2)           // Dobra cada valor
    |> List.filter (fun x -> x > 10)       // Filtra valores maiores que 10
    |> List.sort                           // Ordena os valores
    |> List.rev                            // Inverte a ordem
    |> List.truncate 5                     // Pega apenas os 5 primeiros elementos

// Função para gerar nome de arquivo aleatório
let gerarNomeArquivoAleatorio () =
    let random = Random()
    let numeroAleatorio = random.Next(10000, 99999)
    sprintf "/workspace/dados_processados_%d.fsx" numeroAleatorio

// Dados de exemplo para processar
let dadosExemplo = [1; 3; 5; 7; 9; 11; 13; 15; 17; 19; 20; 25]

// Processa os dados
let resultado = processarDados dadosExemplo

// Gera nome de arquivo aleatório
let nomeArquivo = gerarNomeArquivoAleatorio()

// Converte resultado para string e salva no arquivo
let conteudoArquivo = 
    resultado 
    |> List.map string 
    |> String.concat "\n"

// Escreve no arquivo
File.WriteAllText(nomeArquivo, conteudoArquivo)

printfn "Dados originais: %A" dadosExemplo
printfn "Dados processados: %A" resultado
printfn "Resultado salvo no arquivo: %s" nomeArquivo