# Programa en Crystal para crear un array pequeño, ordenarlo y guardarlo en un archivo

# Crear un array con pocos elementos para evitar problemas de memoria
array = [5, 2, 8, 1, 9, 3]

puts "Array original: #{array}"

# Ordenar el array
array_ordenado = array.sort

puts "Array ordenado: #{array_ordenado}"

# Guardar el array ordenado en un archivo temporal
File.write("temp_array.txt", array_ordenado.join(", "))

puts "Array ordenado guardado en temp_array.txt"