# Programa mínimo en Crystal para crear un array, ordenarlo y guardarlo en un archivo con nombre aleatorio

# Crear un array con elementos (números en este caso)
array = [64, 32, 15, 87, 23, 91, 4, 59, 77, 12]

puts "Array original: #{array}"

# Ordenar el array
array_ordenado = array.sort

puts "Array ordenado: #{array_ordenado}"

# Generar un nombre de archivo aleatorio usando solo rand
nombre_archivo = "array_ordenado_#{rand(1000000)}.txt"

# Guardar el array ordenado en el archivo
File.write(nombre_archivo, array_ordenado.join(", "))

puts "Array ordenado guardado en: #{nombre_archivo}"