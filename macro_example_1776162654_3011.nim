# Nim 宏示例：生成重复代码

# 定义一个宏，用于生成重复的代码块
macro repeatCode*(count: static[int], body: untyped): untyped =
  ## 该宏接收一个静态整数 count 和一个代码块 body
  ## 会将 body 重复生成 count 次
  
  result = newStmtList()
  for i in 0..<count:
    result.add(body)

# 使用示例
when isMainModule:
  echo "=== 示例 1: 重复打印语句 ==="
  repeatCode(5):
    echo "这是一行重复的代码"
  
  echo "\n=== 示例 2: 生成变量声明 ==="
  repeatCode(3):
    var x: int = 0
  
  echo "\n=== 示例 3: 带索引的重复 (使用模板) ==="
  template repeatWithIndex(count: static[int], body: untyped): untyped =
    block:
      for idx in 0..<count:
        body
  
  repeatWithIndex(4):
    echo "索引: ", idx
