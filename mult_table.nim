proc printMultiplicationTable(n: int) =
  ## Prints an n x n multiplication table
  # Print header row
  stdout.write("    ")
  for i in 1..n:
    stdout.write($i & " ")
  echo ""
  
  # Print separator line
  stdout.write("   ")
  for i in 1..n:
    stdout.write("--")
  echo ""
  
  # Print each row
  for i in 1..n:
    stdout.write($i & " | ")
    for j in 1..n:
      stdout.write($(i*j) & " ")
    echo ""

# Example usage
printMultiplicationTable(10)