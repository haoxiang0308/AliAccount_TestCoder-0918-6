proc printMultiplicationTable(n: int) =
  ## Выводит таблицу умножения размером n x n
  # Печатаем заголовок
  stdout.write("    ")
  for i in 1..n:
    stdout.write($i)
    # Добавляем пробелы для выравнивания
    if i < 10:
      stdout.write("   ")
    else:
      stdout.write("  ")
  stdout.write("\n")
  
  # Печатаем разделитель
  stdout.write("    ")
  for i in 1..n:
    stdout.write("----")
  stdout.write("\n")
  
  # Печатаем строки таблицы
  for i in 1..n:
    stdout.write($i)
    if i < 10:
      stdout.write("   ")
    else:
      stdout.write("  ")
    for j in 1..n:
      let result = i * j
      stdout.write($result)
      # Добавляем пробелы для выравнивания
      if result < 10:
        stdout.write("   ")
      elif result < 100:
        stdout.write("  ")
      else:
        stdout.write(" ")
    stdout.write("\n")

# Пример использования
printMultiplicationTable(10)