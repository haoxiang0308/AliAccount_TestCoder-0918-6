# 测试Elixir宏 - 打印编译时信息并保存到随机命名的.ex文件中

defmodule TestModule do
  require CompileTimeMacro

  def test_function do
    IO.puts("正在调用宏...")
    result = CompileTimeMacro.print_and_save_compile_info()
    IO.inspect(result, label: "返回的编译时信息")
    IO.puts("宏调用完成")
  end

  def another_test do
    IO.puts("另一个测试函数...")
    CompileTimeMacro.print_and_save_compile_info()
  end
end

# 调用测试函数
TestModule.test_function()
TestModule.another_test()