defmodule CompilerInfo do
  @moduledoc """
  定义一个宏用于在编译时打印信息并保存到随机命名的.ex文件中
  """

  defmacro print_and_save_compiler_info(message) do
    # 获取当前时间戳用于生成随机文件名
    timestamp = System.system_time(:second)
    random_suffix = :rand.uniform(10000)
    filename = "/workspace/compiler_info_#{timestamp}_#{random_suffix}.ex"

    # 编译时信息
    compile_info = %{
      file: __CALLER__.file,
      line: __CALLER__.line,
      module: __CALLER__.module,
      function: __CALLER__.function,
      message: message,
      timestamp: timestamp
    }

    # 将信息转换为Elixir代码格式并保存到文件
    info_content = """
    # 编译时信息
    # 生成时间: #{timestamp}
    # 文件: #{inspect(compile_info.file)}
    # 行号: #{compile_info.line}
    # 模块: #{inspect(compile_info.module)}
    # 函数: #{inspect(compile_info.function)}
    # 自定义消息: #{inspect(compile_info.message)}

    # 编译信息映射
    unquote(Macro.to_string(compile_info))
    """

    File.write!(filename, info_content)

    quote do
      IO.puts("编译时信息已保存到: #{unquote(filename)}")
      IO.inspect(unquote(Macro.escape(compile_info)), label: "编译时信息")
    end
  end

  # 另一个版本的宏，提供更多编译信息
  defmacro save_detailed_compiler_info(message \\ "") do
    timestamp = System.system_time(:second)
    random_suffix = :rand.uniform(10000)
    filename = "/workspace/detailed_compiler_info_#{timestamp}_#{random_suffix}.ex"

    # 获取更多编译时环境信息
    compile_env = %{
      file: __CALLER__.file,
      line: __CALLER__.line,
      module: __CALLER__.module,
      function: __CALLER__.function,
      message: message,
      node: Node.self(),
      system_time: System.system_time(),
      monotonic_time: System.monotonic_time(),
      os_info: :os.type(),
      wordsize: :erlang.system_info(:wordsize),
      otp_release: System.otp_release(),
      elixir_version: System.version(),
      timestamp: timestamp
    }

    # 生成文件内容
    info_content = """
    # 详细编译时信息
    # 生成时间: #{timestamp}
    
    # 源码信息:
    # - 文件: #{inspect(compile_env.file)}
    # - 行号: #{compile_env.line}
    # - 模块: #{inspect(compile_env.module)}
    # - 函数: #{inspect(compile_env.function)}
    
    # 系统信息:
    # - 节点: #{inspect(compile_env.node)}
    # - OS类型: #{inspect(compile_env.os_info)}
    # - 字长: #{compile_env.wordsize}
    # - OTP版本: #{compile_env.otp_release}
    # - Elixir版本: #{compile_env.elixir_version}
    
    # 自定义消息: #{inspect(compile_env.message)}
    
    # 详细信息映射:
    #{inspect(compile_env, pretty: true)}
    """

    File.write!(filename, info_content)

    quote do
      IO.puts("详细编译时信息已保存到: #{unquote(filename)}")
      IO.inspect(unquote(Macro.escape(compile_env)), label: "详细编译时信息")
    end
  end
end