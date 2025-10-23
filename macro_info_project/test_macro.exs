# Test file to demonstrate the InfoMacro
defmodule TestModule do
  require InfoMacro

  def test_function do
    InfoMacro.print_compile_info()
    IO.puts("Macro executed successfully!")
  end
end

# Call the function to trigger the macro
TestModule.test_function