defmodule CompileInfoMacro do
  @moduledoc """
  Defines a macro that prints compile-time information and saves it to a randomly named .ex file.
  """

  defmacro print_compile_info(description \\ "") do
    # 获取当前时间戳作为随机标识的一部分
    timestamp = System.system_time(:second)
    random_suffix = :rand.uniform(10000)
    
    # 创建随机文件名
    filename = "compile_info_#{timestamp}_#{random_suffix}.ex"
    
    # 获取编译时信息
    compile_info = %{
      file: __CALLER__.file,
      line: __CALLER__.line,
      module: __CALLER__.module,
      function: __CALLER__.function,
      description: description,
      timestamp: timestamp
    }
    
    # 打印编译时信息
    IO.puts("Compile-time Info:")
    IO.puts("  File: #{inspect(compile_info.file)}")
    IO.puts("  Line: #{compile_info.line}")
    IO.puts("  Module: #{inspect(compile_info.module)}")
    IO.puts("  Function: #{inspect(compile_info.function)}")
    IO.puts("  Description: #{compile_info.description}")
    IO.puts("  Timestamp: #{compile_info.timestamp}")
    IO.puts("  Saved to: #{filename}")
    
    # 将信息保存到随机命名的文件中
    file_content = """
    # Compile-time Information
    # Generated at: #{DateTime.utc_now() |> DateTime.to_string()}
    
    %{
      file: #{inspect(compile_info.file)},
      line: #{compile_info.line},
      module: #{inspect(compile_info.module)},
      function: #{inspect(compile_info.function)},
      description: #{inspect(compile_info.description)},
      timestamp: #{compile_info.timestamp}
    }
    """
    
    File.write(filename, file_content)
    
    # 返回一个简单的值，因为宏必须返回有效的Elixir语法
    quote do
      unquote("Compile info saved to #{filename}")
    end
  end
end

# 示例使用
defmodule Example do
  use CompileInfoMacro
  
  def test_function do
    print_compile_info("Testing compile info macro")
    :ok
  end
end