proc printMultiplicationTable(n: int) =
  ## Выводит таблицу умножения размером n x n
  # Печатаем заголовок
  stdout.write("    ")
  for i in 1..n:
    stdout.write(i, "\t")
  echo()
  
  # Печатаем разделитель
  stdout.write("    ")
  for i in 1..n:
    stdout.write("---", "\t")
  echo()
  
  # Печатаем строки таблицы
  for i in 1..n:
    stdout.write(i, " | ")
    for j in 1..n:
      stdout.write(i * j, "\t")
    echo()

# Пример использования
printMultiplicationTable(10)