defmodule CompileInfoMacro do
  @moduledoc """
  定义一个宏用于收集编译时信息并保存到随机命名的.ex文件中
  """

  defmacro save_compile_info do
    # 获取当前编译上下文信息
    file = __CALLER__.file
    line = __CALLER__.line
    module = __CALLER__.module
    
    # 获取当前时间戳
    timestamp = DateTime.utc_now() |> DateTime.to_string()
    
    # 创建包含编译信息的结构
    compile_info = %{
      file: file,
      line: line,
      module: module,
      timestamp: timestamp,
      node: Node.self(),
      erlang_version: System.otp_release(),
      elixir_version: System.version()
    }
    
    # 生成随机文件名
    random_name = :crypto.strong_rand_bytes(16) |> Base.encode16(case: :lower)
    filename = Path.join(File.cwd!(), "#{random_name}.ex")
    
    # 打印编译时信息
    IO.puts("Compile-time info:")
    IO.puts("File: #{file}")
    IO.puts("Line: #{line}")
    IO.puts("Module: #{module}")
    IO.puts("Timestamp: #{timestamp}")
    IO.puts("Random file name: #{filename}")
    
    # 将编译信息写入随机命名的文件
    File.write!(filename, """
    # Compile-time information generated at #{timestamp}
    # Source file: #{file}
    # Source line: #{line}
    # Module: #{inspect(module)}
    
    defmodule CompileInfo do
      def info do
        unquote(Macro.escape(compile_info))
      end
    end
    """)
    
    # 返回一个简单的表达式
    quote do
      unquote("Compile info saved to #{filename}")
    end
  end
end