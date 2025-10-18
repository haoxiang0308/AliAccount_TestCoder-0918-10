# Процедура для вывода таблицы умножения
proc printMultiplicationTable() =
  let size = 10
  # Печатаем заголовок
  stdout.write "   "
  for i in 1..size:
    stdout.write align($i, 4)
  echo ""
  
  # Печатаем разделитель
  stdout.write "   "
  for i in 1..size:
    stdout.write "----"
  echo ""
  
  # Печатаем строки таблицы
  for i in 1..size:
    stdout.write align($i, 3) & "|"
    for j in 1..size:
      stdout.write align($(i * j), 4)
    echo ""

# Вызов процедуры
printMultiplicationTable()