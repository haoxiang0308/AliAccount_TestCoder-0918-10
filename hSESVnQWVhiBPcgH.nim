# Процедура для вывода таблицы умножения
proc printMultiplicationTable() =
  echo "Таблица умножения:"
  echo ""
  for i in 1..9:
    for j in 1..9:
      let result = $ (i * j)
      stdout.write result
      # Add spaces to align the output
      for k in 0..<(4 - result.len()):
        stdout.write " "
    echo ""

# Вызов процедуры
printMultiplicationTable()