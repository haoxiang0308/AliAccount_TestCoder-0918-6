# Programa en Crystal para crear un array, ordenarlo y guardarlo en un archivo con nombre aleatorio

# Crear un array con elementos aleatorios (números en este caso)
array = Array(Int32).new
10.times { array << rand(1..100) }

puts "Array original: #{array}"

# Ordenar el array
array_ordenado = array.sort

puts "Array ordenado: #{array_ordenado}"

# Generar un nombre de archivo aleatorio
nombre_archivo = "array_ordenado_#{Time.local.to_s("%Y%m%d_%H%M%S")}_#{rand(1000000)}.txt"

# Guardar el array ordenado en el archivo
File.write(nombre_archivo, array_ordenado.join(", "))

puts "Array ordenado guardado en: #{nombre_archivo}"