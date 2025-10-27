# 导入宏定义
defmodule TestModule do
  require CompileInfoMacro
  
  # 使用宏来保存编译时信息
  CompileInfoMacro.save_compile_info()
  
  def test_function do
    "This is a test function"
  end
end