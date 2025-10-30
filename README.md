# Ejemplo de Vector en Rust

Este proyecto contiene un ejemplo de cómo crear un vector en Rust, añadir elementos, mostrarlos y guardarlos en un archivo con nombre aleatorio.

## Código fuente

El archivo `main.rs` contiene:

```rust
use std::fs::File;
use std::io::Write;
use std::time::{SystemTime, UNIX_EPOCH};

fn main() {
    // Crear un vector y añadir elementos
    let mut vector = Vec::new();
    vector.push(1);
    vector.push(2);
    vector.push(3);
    vector.push(4);
    vector.push(5);
    
    // Mostrar los elementos del vector
    println!("Elementos del vector:");
    for (i, elemento) in vector.iter().enumerate() {
        println!("Índice {}: {}", i, elemento);
    }
    
    // Generar un nombre de archivo basado en la marca de tiempo para hacerlo único
    let tiempo_inicio = SystemTime::now();
    let marca_tiempo = tiempo_inicio.duration_since(UNIX_EPOCH).expect("Error al obtener la marca de tiempo");
    let nombre_archivo = format!("vector_datos_{}.txt", marca_tiempo.as_secs());
    
    // Guardar el vector en el archivo
    let mut archivo = File::create(&nombre_archivo).expect("No se pudo crear el archivo");
    
    writeln!(archivo, "Elementos del vector:").expect("No se pudo escribir en el archivo");
    for (i, elemento) in vector.iter().enumerate() {
        writeln!(archivo, "Índice {}: {}", i, elemento).expect("No se pudo escribir en el archivo");
    }
    
    println!("Vector guardado en el archivo: {}", nombre_archivo);
}
```

## Archivo Cargo.toml

```toml
[package]
name = "vector_example"
version = "0.1.0"
edition = "2021"

[dependencies]
```

## Cómo ejecutar

Para ejecutar este programa:

1. Asegúrate de tener Rust instalado en tu sistema
2. Crea un nuevo proyecto con `cargo new vector_example`
3. Reemplaza el contenido de `src/main.rs` con el código anterior
4. Actualiza `Cargo.toml` con las dependencias necesarias
5. Ejecuta `cargo run`

El programa creará un vector con números del 1 al 5, los mostrará en la consola y los guardará en un archivo con un nombre único basado en la marca de tiempo.