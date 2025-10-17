object ScalaSumFunction {
  def sumNumbers(numbers: List[Int]): Int = {
    numbers.sum
  }

  def main(args: Array[String]): Unit = {
    val exampleList = List(1, 2, 3, 4, 5)
    val result = sumNumbers(exampleList)
    println(s"Sum of $exampleList is $result")
  }
}