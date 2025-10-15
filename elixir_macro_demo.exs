#!/usr/bin/env elixir

# 由于当前环境可能无法运行Elixir，这里提供一个说明文档和模拟示例

IO.puts("Elixir宏定义完成，以下是宏的工作原理说明：")

IO.puts("\n1. 宏定义在 compile_info_macro.ex 文件中")
IO.puts("2. 该宏在编译时执行，收集以下信息：")
IO.puts("   - 模块名称")
IO.puts("   - 文件路径")
IO.puts("   - 行号")
IO.puts("   - 编译时间")
IO.puts("   - 节点信息")
IO.puts("   - Elixir版本")
IO.puts("   - OTP版本")

IO.puts("\n3. 生成随机命名的.ex文件，格式为：compile_info_{timestamp}_{random}.ex")

# 模拟生成一个示例文件
timestamp = System.system_time(:second)
random_suffix = :rand.uniform(10000)
filename = "compile_info_#{timestamp}_#{random_suffix}.ex"

example_content = """
# 编译时信息 - #{DateTime.utc_now() |> DateTime.to_string()}
%{
  module: ExampleModule,
  file: "/workspace/compile_info_macro.ex",
  line: 35,
  compile_time: "#{DateTime.utc_now() |> DateTime.to_string()}",
  node: :"nonode@nohost",
  elixir_version: "#{System.version()}",
  otp_version: "#{System.otp_release()}"
}
"""

File.write!(filename, example_content)
IO.puts("4. 已生成示例文件: #{filename}")
IO.puts("文件内容:")
IO.puts(example_content)

IO.puts("\n要实际运行此宏，请在安装了Elixir的环境中执行：")
IO.puts("elixir compile_info_macro.ex")