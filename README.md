# Elixir 编译时信息宏

这个项目定义了一个Elixir宏，用于在编译时打印信息并将其保存到随机命名的.ex文件中。

## 文件说明

1. `compiler_info_macro.ex` - 定义了两个宏：
   - `print_and_save_compiler_info/1` - 基本版本，保存基本编译信息
   - `save_detailed_compiler_info/1` - 详细版本，保存完整的系统和编译环境信息

2. `example_usage.ex` - 演示如何使用这些宏

## 宏的功能

### `print_and_save_compiler_info/1`
- 在编译时捕获当前的文件、行号、模块和函数信息
- 生成带时间戳的随机文件名
- 将编译时信息保存到 `.ex` 文件中
- 在编译时打印信息到控制台

### `save_detailed_compiler_info/1`
- 包含基本版本的所有功能
- 额外收集系统信息（OS类型、OTP版本、Elixir版本等）
- 生成更详细的编译时报告

## 使用方法

```elixir
defmodule ExampleModule do
  require CompilerInfo

  def test_function do
    # 使用基本宏
    CompilerInfo.print_and_save_compiler_info("这是自定义消息")
    
    # 使用详细信息宏
    CompilerInfo.save_detailed_compiler_info("详细信息测试")
  end
end
```

## 输出文件

每次使用宏时，都会在 `/workspace` 目录下创建一个随机命名的 `.ex` 文件，文件名格式为：
- `compiler_info_{timestamp}_{random}.ex`
- `detailed_compiler_info_{timestamp}_{random}.ex`

这些文件包含编译时捕获的所有信息。

## 编译和运行

要运行示例，请确保系统已安装Elixir，然后执行：

```bash
elixir example_usage.ex
```

这将触发宏的执行，并在控制台输出信息，同时创建包含详细信息的文件。