defmodule CompileTimeMacro do
  defmacro print_and_save_compile_info do
    # 获取当前时间戳用于生成随机文件名
    timestamp = System.system_time(:second)
    random_suffix = :rand.uniform(10000)
    filename = "/workspace/compile_info_#{timestamp}_#{random_suffix}.ex"

    # 收集编译时信息
    compile_info = %{
      file: __CALLER__.file,
      line: __CALLER__.line,
      module: __CALLER__.module,
      function: __CALLER__.function,
      node: Node.self(),
      system_time: System.system_time(:second),
      monotonic_time: System.monotonic_time(:millisecond)
    }

    # 打印信息到控制台
    IO.puts("=== Compile Time Information ===")
    IO.puts("File: #{inspect(compile_info.file)}")
    IO.puts("Line: #{compile_info.line}")
    IO.puts("Module: #{inspect(compile_info.module)}")
    IO.puts("Function: #{inspect(compile_info.function)}")
    IO.puts("Node: #{inspect(compile_info.node)}")
    IO.puts("System Time: #{compile_info.system_time}")
    IO.puts("Monotonic Time: #{compile_info.monotonic_time}")
    IO.puts("==============================")

    # 将信息保存到随机命名的文件中
    content = """
    # Compile Time Information
    # Generated at: #{DateTime.utc_now() |> DateTime.to_string()}

    %{
      file: #{inspect(compile_info.file)},
      line: #{compile_info.line},
      module: #{inspect(compile_info.module)},
      function: #{inspect(compile_info.function)},
      node: #{inspect(compile_info.node)},
      system_time: #{compile_info.system_time},
      monotonic_time: #{compile_info.monotonic_time}
    }
    """

    File.write!(filename, content)
    IO.puts("Compile time information saved to: #{filename}")

    # 返回一个简单的值，这样宏在使用时不会影响代码逻辑
    quote do
      unquote(Macro.escape(compile_info))
    end
  end
end

# 使用示例
defmodule Example do
  require CompileTimeMacro

  def example_function do
    CompileTimeMacro.print_and_save_compile_info()
    IO.puts("This is an example function")
  end
end