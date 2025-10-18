// 随机生成的坐标点文件
case class Point(x: Double, y: Double) {
  override def toString: String = s"Point($x, $y)"
}

object PointData extends App {
  val point = Point(3.5, 7.2)
  println(s"创建的坐标点: $point")
}
