defmodule CompileInfoMacro do
  @moduledoc """
  定义一个宏来打印编译时信息并保存到随机命名的.ex文件中
  """

  defmacro print_compile_info() do
    # 获取编译时信息
    file = __CALLER__.file
    module = __CALLER__.module
    function = __CALLER__.function
    line = __CALLER__.line

    # 生成随机文件名
    random_name = generate_random_filename()
    
    # 编译时信息
    compile_info = %{
      file: file,
      module: module,
      function: function,
      line: line,
      timestamp: DateTime.utc_now(),
      node: Node.self()
    }

    # 打印信息到控制台
    IO.puts("Compile-time information:")
    IO.puts("File: #{file}")
    IO.puts("Module: #{module}")
    IO.puts("Function: #{inspect(function)}")
    IO.puts("Line: #{line}")
    IO.puts("Timestamp: #{DateTime.to_string(compile_info.timestamp)}")
    IO.puts("Node: #{compile_info.node}")

    # 保存信息到随机命名的文件
    content = """
    # Compile-time information
    # Generated at: #{DateTime.to_string(compile_info.timestamp)}
    # File: #{file}
    # Module: #{module}
    # Function: #{inspect(function)}
    # Line: #{line}
    # Node: #{compile_info.node}

    compile_info = unquote(Macro.escape(compile_info))
    """

    File.write(random_name, content)
    IO.puts("Compile-time information saved to: #{random_name}")

    # 返回一个简单的值（宏必须返回有效的Elixir表达式）
    quote do
      :compile_info_recorded
    end
  end

  defp generate_random_filename() do
    # 生成随机字符串
    random_string = 
      1..8
      |> Enum.map(fn _ -> Enum.random(?a..?z) end)
      |> List.to_string()
    
    # 创建随机文件名
    "compile_info_#{random_string}.ex"
  end
end