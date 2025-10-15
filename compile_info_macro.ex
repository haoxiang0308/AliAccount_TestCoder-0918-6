defmodule CompileInfoMacro do
  @moduledoc """
  定义一个宏来打印编译时信息并保存到随机命名的.ex文件中
  """

  defmacro print_compile_info(module_name \\ nil) do
    # 获取当前时间戳用于生成唯一文件名
    timestamp = System.system_time(:second)
    random_suffix = :rand.uniform(10000)
    
    # 生成随机文件名
    filename = "compile_info_#{timestamp}_#{random_suffix}.ex"
    
    # 获取编译时上下文信息
    env = __ENV__
    file = env.file
    line = env.line
    module = env.module || module_name || :unnamed_module
    
    # 构建要写入文件的信息
    info = %{
      module: module,
      file: file,
      line: line,
      compile_time: DateTime.utc_now() |> DateTime.to_string(),
      node: Node.self(),
      elixir_version: System.version(),
      otp_version: System.otp_release()
    }
    
    # 打印编译时信息到控制台
    IO.puts("=== 编译时信息 ===")
    IO.puts("模块: #{inspect(info.module)}")
    IO.puts("文件: #{info.file}")
    IO.puts("行号: #{info.line}")
    IO.puts("编译时间: #{info.compile_time}")
    IO.puts("节点: #{info.node}")
    IO.puts("Elixir版本: #{info.elixir_version}")
    IO.puts("OTP版本: #{info.otp_version}")
    IO.puts("==================")
    
    # 将信息保存到随机命名的.ex文件中
    content = """
    # 编译时信息 - #{info.compile_time}
    %{
      module: #{inspect(info.module)},
      file: #{inspect(info.file)},
      line: #{info.line},
      compile_time: #{inspect(info.compile_time)},
      node: #{inspect(info.node)},
      elixir_version: #{inspect(info.elixir_version)},
      otp_version: #{inspect(info.otp_version)}
    }
    """
    
    File.write!(filename, content)
    IO.puts("编译信息已保存到文件: #{filename}")
    
    # 宏的返回值 - 这里返回一个简单的表达式
    quote do
      unquote("Compile info saved for module: #{inspect(info.module)}")
    end
  end
end

# 使用示例
defmodule ExampleModule do
  require CompileInfoMacro
  
  # 使用宏打印编译时信息
  CompileInfoMacro.print_compile_info(__MODULE__)
  
  def hello do
    "Hello from ExampleModule"
  end
end