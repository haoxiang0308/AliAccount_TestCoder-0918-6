#!/usr/bin/env ruby

# Crear un array con elementos aleatorios
array = Array.new(10) { rand(1..100) }

puts "Array original: #{array}"

# Ordenar el array
array_ordenado = array.sort

puts "Array ordenado: #{array_ordenado}"

# Generar un nombre de archivo aleatorio
nombre_archivo = "array_ordenado_#{Time.now.strftime('%Y%m%d_%H%M%S')}_#{rand(1000000)}.txt"

# Guardar el array ordenado en el archivo
File.write(nombre_archivo, array_ordenado.join(", "))

puts "Array ordenado guardado en: #{nombre_archivo}"