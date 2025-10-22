// Scala样例类定义坐标点
// 这是Scala中定义样例类的正确语法
case class Point(x: Double, y: Double)

// 示例使用
object PointExample extends App {
  // 创建坐标点实例
  val point1 = Point(3.5, 7.2)
  val point2 = Point(-2.0, 4.1)
  
  // 样例类自动生成toString方法
  println(point1) // 输出: Point(3.5, 7.2)
  
  // 样例类支持模式匹配
  point1 match {
    case Point(x, y) => println(s"X坐标: $x, Y坐标: $y")
  }
  
  // 样例类具有相等性比较
  val point3 = Point(3.5, 7.2)
  println(s"point1 == point3: ${point1 == point3}") // 输出: true
  
  // 样例类支持copy方法创建修改后的副本
  val point4 = point1.copy(y = 10.5)
  println(s"修改Y坐标后的点: $point4") // 输出: Point(3.5, 10.5)
}