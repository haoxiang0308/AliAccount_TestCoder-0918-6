proc printMultiplicationTable(size: int) =
  ## Prints a multiplication table of the given size
  # Print header
  stdout.write("   |")
  for i in 1..size:
    stdout.write(" ")
    stdout.write($i)
    for _ in 0..2 - len($i):
      stdout.write(" ")
  stdout.write("\n")
  
  # Print separator
  stdout.write("---+")
  for i in 1..size:
    for _ in 0..3:
      stdout.write("-")
  stdout.write("\n")
  
  # Print rows
  for i in 1..size:
    stdout.write((i).align(2), " |")
    for j in 1..size:
      stdout.write(" ")
      stdout.write($(i * j))
      for _ in 0..2 - len($(i * j)):
        stdout.write(" ")
    stdout.write("\n")

# Example usage
printMultiplicationTable(10)