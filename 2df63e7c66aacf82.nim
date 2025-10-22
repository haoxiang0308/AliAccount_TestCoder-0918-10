import strutils

proc printMultiplicationTable(size: int = 10) =
  ## Prints a multiplication table of the given size
  # Print the header
  stdout.write("   |")
  for i in 1..size:
    stdout.write align($i, 4)
  stdout.write("\n")
  
  # Print separator
  stdout.write("---+")
  for i in 1..size:
    stdout.write("----")
  stdout.write("\n")
  
  # Print the multiplication table
  for i in 1..size:
    stdout.write align($i, 3)
    stdout.write("|")
    for j in 1..size:
      stdout.write align($(i * j), 4)
    stdout.write("\n")

# Example usage
printMultiplicationTable(10)