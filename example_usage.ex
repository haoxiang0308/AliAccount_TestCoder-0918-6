# 引入宏定义模块
defmodule ExampleModule do
  require CompilerInfo

  def test_function do
    # 使用宏来打印和保存编译时信息
    CompilerInfo.print_and_save_compiler_info("这是来自 test_function 的消息")
    
    # 使用详细信息宏
    CompilerInfo.save_detailed_compiler_info("这是详细信息测试")
    
    IO.puts("函数执行完成")
  end

  def another_function do
    # 在另一个函数中使用宏
    CompilerInfo.print_and_save_compiler_info("来自 another_function 的消息")
    
    # 不带消息参数使用详细信息宏（使用默认参数）
    CompilerInfo.save_detailed_compiler_info()
    
    IO.puts("Another function 执行完成")
  end
end

# 编译模块以触发宏
ExampleModule.test_function()
ExampleModule.another_function()