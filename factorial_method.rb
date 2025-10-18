def factorial(n)
  return 1 if n <= 1
  n * factorial(n - 1)
end

# Пример использования
puts factorial(5) # Выведет 120