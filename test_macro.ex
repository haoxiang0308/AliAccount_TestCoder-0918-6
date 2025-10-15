# 引入宏定义
defmodule TestModule do
  require CompileInfoMacro

  def test_function do
    # 使用宏打印编译时信息
    CompileInfoMacro.print_compile_info()
    IO.puts("This is the test function running at runtime.")
  end

  def another_function do
    # 再次使用宏以生成另一个随机命名的文件
    CompileInfoMacro.print_compile_info()
    IO.puts("This is another function.")
  end
end