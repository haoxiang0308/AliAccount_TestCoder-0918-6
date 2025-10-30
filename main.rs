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