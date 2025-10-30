import std/[macros, random, os, times]

# 定义一个宏来生成重复代码
macro generateRepeatedCode(count: static[int], codeBlock: untyped): untyped =
  result = newStmtList()
  for i in 0..<count:
    # 为每个重复的代码块添加一些标识
    result.add(newCall("echo", newStrLitNode("Repetition " & $i)))
    # 添加重复的代码块
    result.add(codeBlock.copy())

# 生成随机文件名的函数
proc generateRandomNimFilename(): string =
  randomize()  # 初始化随机数生成器
  let randomPart = rand(100000..999999)
  return "generated_code_" & $randomPart & ".nim"

# 生成重复代码并保存到随机命名的.nim文件中
proc generateAndSaveRepeatedCode(count: int, code: string) =
  let filename = generateRandomNimFilename()
  var fileContent = "import std/strformat\n\n"
  fileContent.add "proc generatedCode*() =\n"
  
  for i in 0..<count:
    fileContent.add "  echo \"Repetition " & $i & "\"\n"
    fileContent.add "  " & code & "\n"
  
  writeFile(filename, fileContent)
  echo "Generated code saved to: ", filename

# 示例：使用宏生成重复代码
proc exampleUsage() =
  echo "Using macro to generate repeated code:"
  generateRepeatedCode(3):
    echo "This is repeated code"
    block:
      var x = 42
      echo "x = ", x

# 调用示例
exampleUsage()

# 生成并保存重复代码到随机命名的文件
generateAndSaveRepeatedCode(5, "var y = \"Hello from repeated code\"; echo y")