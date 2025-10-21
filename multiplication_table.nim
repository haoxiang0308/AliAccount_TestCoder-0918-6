proc printMultiplicationTable(n: int) =
  ## Выводит таблицу умножения для чисел от 1 до n
  for i in 1..n:
    for j in 1..n:
      stdout.write((i * j).align(4))
    echo ""

# Пример использования
printMultiplicationTable(10)