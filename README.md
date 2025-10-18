# Elixir Compile-Time Info Macro

This project defines an Elixir macro that prints compile-time information and saves it to a randomly named `.ex` file.

## How the Macro Works

The `print_compile_info` macro does the following:

1. **Gathers compile-time information** using `__CALLER__`:
   - File path where the macro is called
   - Line number where the macro is called
   - Module where the macro is called
   - Current function (if applicable)
   - Optional description provided by the user
   - Timestamp

2. **Prints the information** to the console during compilation

3. **Saves the information** to a randomly named file with format: `compile_info_{timestamp}_{random_suffix}.ex`

## File Contents

The randomly named file will contain:
```elixir
# Compile-time Information
# Generated at: 2023-04-18 10:30:45.123456Z

%{
  file: "/path/to/your/file.ex",
  line: 15,
  module: Example,
  function: {:test_function, 0},
  description: "Testing compile info macro",
  timestamp: 1681812645
}
```

## Example Usage

```elixir
defmodule Example do
  use CompileInfoMacro
  
  def test_function do
    print_compile_info("Testing compile info macro")
    :ok
  end
end
```

When compiled, this would print:
```
Compile-time Info:
  File: "/workspace/compile_info_macro.ex"
  Line: 15
  Module: Example
  Function: {:test_function, 0}
  Description: "Testing compile info macro"
  Timestamp: 1681812645
  Saved to: compile_info_1681812645_1234.ex
```

And create a file with the compile-time information.

## Installation

To use this macro, you need to have Elixir installed on your system:

```bash
# On Ubuntu/Debian
curl -sSL https://packages.erlang-solutions.com/erlang-solutions_2.0_all.deb | sudo dpkg -i -
sudo apt update
sudo apt install elixir

# On macOS with Homebrew
brew install elixir

# On Windows
# Use the installer from https://elixir-lang.org/install.html
```

Then compile the file:
```bash
elixir compile_info_macro.ex
```