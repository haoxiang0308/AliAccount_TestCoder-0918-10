object SumList {
  // Функция для суммирования списка чисел
  def sumList(numbers: List[Int]): Int = {
    numbers.sum
  }

  // Альтернативная реализация с использованием рекурсии
  def sumListRecursive(numbers: List[Int]): Int = numbers match {
    case Nil => 0
    case head :: tail => head + sumListRecursive(tail)
  }

  def main(args: Array[String]): Unit = {
    val exampleList = List(1, 2, 3, 4, 5)
    println(s"Сумма списка $exampleList: ${sumList(exampleList)}")
    println(s"Сумма списка $exampleList (рекурсивно): ${sumListRecursive(exampleList)}")
  }
}