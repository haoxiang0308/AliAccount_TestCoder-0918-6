// 定义一个表示坐标点的样例类
case class Point(x: Double, y: Double) {
  override def toString: String = s"Point($x, $y)"
}

object PointApp extends App {
  // 创建一个坐标点实例
  val point = Point(3.5, 4.2)
  
  // 生成随机文件名
  import java.io.PrintWriter
  import java.util.UUID
  
  val fileName = s"point_${UUID.randomUUID().toString.substring(0, 8)}.txt"
  val writer = new PrintWriter(fileName)
  writer.write(point.toString)
  writer.close()
  
  println(s"坐标点已保存到文件: $fileName")
  println(s"坐标点内容: $point")
}