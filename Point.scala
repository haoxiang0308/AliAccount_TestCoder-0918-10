// 定义一个Scala样例类表示坐标点
case class Point(x: Double, y: Double) {
  override def toString: String = s"Point($x, $y)"
}

object PointExample extends App {
  // 创建一个示例点
  val point = Point(3.5, 4.2)
  
  // 生成随机文件名
  val randomFileName = s"point_${System.currentTimeMillis()}_${scala.util.Random.nextInt(10000)}.txt"
  
  // 将点信息写入文件
  import java.io.PrintWriter
  val writer = new PrintWriter(randomFileName)
  writer.write(point.toString)
  writer.close()
  
  println(s"坐标点已保存到文件: $randomFileName")
  println(s"点的坐标: $point")
}