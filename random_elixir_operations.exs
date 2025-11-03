# Lista de ejemplo en Elixir
lista = [1, 2, 3, 4, 5, 6, 7, 8, 9, 10]

# Filtrar los números pares
filtrados = Enum.filter(lista, fn x -> rem(x, 2) == 0 end)

# Mapear los números filtrados al cuadrado
mapeados = Enum.map(filtrados, fn x -> x * x end)

# Imprimir resultados
IO.puts("Lista original: #{inspect(lista)}")
IO.puts("Números pares: #{inspect(filtrados)}")
IO.puts("Números pares al cuadrado: #{inspect(mapeados)}")