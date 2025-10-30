# Elixir 编译时信息宏

这个项目包含一个Elixir宏，用于在编译时收集和保存信息。

## 功能

- 定义了一个名为 `print_and_save_compile_info/0` 的宏
- 在编译时收集以下信息：
  - 当前文件名
  - 当前行号
  - 当前模块
  - 当前函数
  - 节点信息
  - 系统时间
  - 单调时间
- 将信息打印到控制台
- 将信息保存到随机命名的 `.ex` 文件中

## 文件说明

- `compile_time_macro.ex`: 包含宏定义和示例用法
- 生成的 `compile_info_*.ex` 文件: 随机命名的保存编译时信息的文件

## 使用方法

1. 首先需要引入宏定义的模块：
   ```elixir
   require CompileTimeMacro
   ```

2. 在需要的地方调用宏：
   ```elixir
   CompileTimeMacro.print_and_save_compile_info()
   ```

## 示例

```elixir
defmodule Example do
  require CompileTimeMacro

  def example_function do
    CompileTimeMacro.print_and_save_compile_info()
    IO.puts("This is an example function")
  end
end
```

每次调用宏时，都会在编译时生成一个随机命名的 `.ex` 文件，其中包含当前的编译环境信息。