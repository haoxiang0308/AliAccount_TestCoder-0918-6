// 定义一个表示坐标点的样例类
case class Point(x: Double, y: Double) {
  override def toString: String = s"Point($x, $y)"
}

object PointApp extends App {
  // 创建一个坐标点实例
  val point = Point(3.5, 7.2)
  println(s"Created point: $point")
  
  // 将坐标点信息保存到随机命名的文件中
  import java.io.PrintWriter
  import java.io.File
  import scala.util.Random
  
  // 生成随机文件名
  val randomFileName = s"point_${Random.alphanumeric.take(10).mkString}.txt"
  val file = new File(randomFileName)
  
  // 将坐标点信息写入文件
  val writer = new PrintWriter(file)
  writer.write(s"Coordinate Point: $point\n")
  writer.write(s"X coordinate: ${point.x}\n")
  writer.write(s"Y coordinate: ${point.y}\n")
  writer.close()
  
  println(s"Point data saved to file: $randomFileName")
}