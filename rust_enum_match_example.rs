// Definindo um enum para demonstrar o uso de match
#[derive(Debug)]
enum Message {
    Quit,
    Move { x: i32, y: i32 },
    Write(String),
    ChangeColor(i32, i32, i32),
}

fn main() {
    // Vetor com diferentes tipos de mensagens
    let messages = vec![
        Message::Quit,
        Message::Move { x: 10, y: 20 },
        Message::Write(String::from("Hello, world!")),
        Message::ChangeColor(255, 128, 0),
    ];

    // Vetor para armazenar os resultados como strings
    let mut results = Vec::new();

    // Usando match para lidar com diferentes valores do enum
    for message in messages {
        let result = match message {
            Message::Quit => {
                println!("Recebido comando para sair");
                "Quit message".to_string()
            },
            Message::Move { x, y } => {
                println!("Movendo para posição x: {}, y: {}", x, y);
                format!("Move to ({}, {})", x, y)
            },
            Message::Write(text) => {
                println!("Escrevendo texto: {}", text);
                format!("Write: {}", text)
            },
            Message::ChangeColor(r, g, b) => {
                println!("Mudando cor para RGB({}, {}, {})", r, g, b);
                format!("Change color to RGB({}, {}, {})", r, g, b)
            },
        };
        results.push(result);
    }

    // Salvando os resultados em uma string
    let output = results.join("\n");

    // Exibindo o resultado
    println!("\nResultados do match:");
    println!("{}", output);

    // Simulando salvamento em arquivo com nome aleatório
    // (neste exemplo, apenas mostrando o que seria salvo)
    println!("\nSimulando salvamento em arquivo com nome aleatório:");
    println!("Conteúdo que seria salvo no arquivo:");
    println!("{}", output);
    
    // Em um ambiente real com Rust, você usaria:
    // use std::fs::write;
    // write("arquivo_aleatorio.txt", output).expect("Falha ao escrever arquivo");
}