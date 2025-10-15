// 定义一个表示坐标点的样例类
case class Point(x: Double, y: Double) {
  override def toString: String = s"Point($x, $y)"
}

object PointExample extends App {
  // 创建一个示例点
  val point = Point(3.5, 7.2)
  println(point)
  
  // 保存到随机命名的文件中
  import java.io.PrintWriter
  import java.io.File
  import scala.util.Random
  
  val randomFileName = s"Point_${Random.alphanumeric.take(10).mkString}.txt"
  val file = new File(randomFileName)
  
  val writer = new PrintWriter(file)
  writer.write(point.toString)
  writer.close()
  
  println(s"坐标点已保存到文件: $randomFileName")
}