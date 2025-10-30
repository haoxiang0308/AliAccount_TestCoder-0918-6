# Elixir宏：编译时信息记录器

## 概述

本项目定义了一个Elixir宏，用于在编译时打印信息并将其保存到随机命名的.ex文件中。

## 宏定义

```elixir
defmodule CompileTimeLogger do
  @moduledoc """
  一个提供宏来打印和记录编译时信息到随机命名.ex文件的模块。
  """

  defmacro log_compile_time_info(message) do
    # 生成随机文件名
    random_filename = 
      :crypto.strong_rand_bytes(16)
      |> Base.encode16(case: :lower)
      |> Kernel.<>(".ex")
    
    # 获取当前时间戳
    timestamp = DateTime.utc_now() |> DateTime.to_string()
    
    # 格式化编译时信息
    compile_info = %{
      message: unquote(message),
      timestamp: timestamp,
      file: __CALLER__.file,
      line: __CALLER__.line,
      random_filename: random_filename
    }
    
    # 在编译时打印信息
    IO.puts("Compile-time info: #{inspect(compile_info)}")
    
    # 创建要保存到文件的内容
    file_content = """
    # Compile-time log generated at: #{timestamp}
    # Source file: #{__CALLER__.file}:#{__CALLER__.line}
    # Message: #{unquote(message)}
    
    # Compile-time information:
    #{inspect(compile_info)}
    """
    
    # 将信息写入随机命名的文件
    File.write!("#{random_filename}", file_content)
    
    # 返回消息作为宏结果
    unquote(message)
  end
end

# 使用示例
defmodule TestModule do
  require CompileTimeLogger
  
  # 这将打印和记录编译时信息
  CompileTimeLogger.log_compile_time_info("This is a compile-time message")
  
  def test_function do
    "Test function executed"
  end
end
```

## 功能说明

1. **宏定义**：`log_compile_time_info/1` 宏在编译时执行
2. **随机文件名生成**：使用 `:crypto.strong_rand_bytes/1` 生成安全的随机字节，然后用 `Base.encode16/1` 编码
3. **编译时信息收集**：
   - 消息内容
   - 时间戳
   - 源文件位置
   - 行号
4. **信息输出**：在编译时通过 `IO.puts/1` 打印信息
5. **文件保存**：将信息写入随机命名的.ex文件

## 编译时行为

当编译包含此宏的代码时，将发生以下步骤：

1. 宏展开时生成随机文件名
2. 收集编译时上下文信息
3. 将信息打印到控制台
4. 将信息写入随机命名的.ex文件
5. 宏返回原始消息值

## 用法示例

```elixir
defmodule MyModule do
  require CompileTimeLogger
  
  CompileTimeLogger.log_compile_time_info("Module initialization")
  
  def hello do
    "world"
  end
end
```

当编译 `MyModule` 时，会在当前目录创建一个随机命名的.ex文件，其中包含编译时信息。