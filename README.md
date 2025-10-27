# Elixir 宏：编译时信息收集器

这个项目包含一个Elixir宏，用于在编译时收集信息并将其保存到随机命名的.ex文件中。

## 文件说明

- `compile_info_macro.ex`：定义了`CompileInfoMacro`模块，其中包含`save_compile_info/0`宏
- `test_macro.ex`：演示如何使用该宏的示例文件

## 宏功能说明

`CompileInfoMacro.save_compile_info/0` 宏具有以下功能：

1. 在编译时获取当前上下文信息：
   - 文件路径
   - 当前行号
   - 模块名
   - 时间戳
   - 节点信息
   - Erlang版本
   - Elixir版本

2. 生成一个随机文件名（使用加密安全的随机字节）

3. 将收集到的编译时信息打印到控制台

4. 将信息保存到随机命名的.ex文件中

## 使用方法

要使用此宏，请按以下步骤操作：

1. 编译宏定义文件：
   ```bash
   elixirc compile_info_macro.ex
   ```

2. 在你的模块中使用宏：
   ```elixir
   defmodule MyModule do
     require CompileInfoMacro
     CompileInfoMacro.save_compile_info()
     
     # 你的其他代码...
   end
   ```

3. 编译使用了宏的模块：
   ```bash
   elixirc test_macro.ex
   ```

4. 运行代码：
   ```bash
   elixir test_macro.ex
   ```

运行后，你会看到控制台输出编译时信息，并在当前目录中生成一个随机命名的.ex文件，其中包含编译时收集的所有信息。

## 实现细节

宏利用了Elixir的`__CALLER__`特殊形式来获取编译时上下文信息，并使用`:crypto.strong_rand_bytes/1`生成加密安全的随机名称。文件内容使用Elixir的`quote`和`unquote`机制来生成包含编译时数据的代码。

## 注意事项

- 生成的随机命名文件将保存在当前工作目录中
- 每次编译时都会生成一个新的随机文件名
- 该宏在编译时执行，因此信息反映的是编译时刻的状态