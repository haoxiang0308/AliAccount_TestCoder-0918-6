# Elixir 宏 - 编译时信息收集器

## 项目概述

本项目定义了一个Elixir宏，用于在编译时收集和打印编译信息，并将这些信息保存到随机命名的.ex文件中。

## 文件结构

- `compile_info_macro.ex` - 包含宏定义和示例用法的主文件
- `elixir_macro_demo.exs` - 演示脚本（当无法运行Elixir时的模拟）
- `README.md` - 当前文档

## 宏功能说明

`CompileInfoMacro.print_compile_info/1` 宏在编译时执行，具有以下功能：

1. 收集编译时信息：
   - 模块名称
   - 文件路径
   - 行号
   - 编译时间
   - 节点信息
   - Elixir版本
   - OTP版本

2. 在控制台打印收集到的信息

3. 将信息保存到随机命名的.ex文件中（格式：`compile_info_{timestamp}_{random}.ex`）

## 使用方法

在安装了Elixir的环境中：

```bash
elixir compile_info_macro.ex
```

或者在其他Elixir文件中使用：

```elixir
defmodule MyModule do
  require CompileInfoMacro
  
  CompileInfoMacro.print_compile_info(__MODULE__)
  
  # 您的模块代码
end
```

## 实现细节

宏使用了Elixir的元编程特性，在编译时获取`__ENV__`信息，并利用`quote`和`unquote`生成代码。文件名使用时间戳和随机数生成，确保唯一性。

## 示例输出

宏会生成类似以下内容的.ex文件：

```elixir
# 编译时信息 - 2023-10-15 11:56:32.123456Z
%{
  module: ExampleModule,
  file: "/workspace/compile_info_macro.ex",
  line: 35,
  compile_time: "2023-10-15 11:56:32.123456Z",
  node: :"nonode@nohost",
  elixir_version: "1.15.0",
  otp_version: "26.0"
}
```

同时在控制台输出：

```
=== 编译时信息 ===
模块: ExampleModule
文件: /workspace/compile_info_macro.ex
行号: 35
编译时间: 2023-10-15 11:56:32.123456Z
节点: :"nonode@nohost"
Elixir版本: 1.15.0
OTP版本: 26.0
==================
编译信息已保存到文件: compile_info_1697371002_1234.ex
```