defmodule CompileTimeLogger do
  @moduledoc """
  A module that provides a macro to print and log compile-time information
  to a randomly named .ex file.
  """

  defmacro log_compile_time_info(message) do
    # Generate a random filename with .ex extension
    random_filename = 
      :crypto.strong_rand_bytes(16)
      |> Base.encode16(case: :lower)
      |> Kernel.<>(".ex")
    
    # Get current timestamp
    timestamp = DateTime.utc_now() |> DateTime.to_string()
    
    # Format the compile-time information
    compile_info = %{
      message: unquote(message),
      timestamp: timestamp,
      file: __CALLER__.file,
      line: __CALLER__.line,
      random_filename: random_filename
    }
    
    # Print the information at compile time
    IO.puts("Compile-time info: #{inspect(compile_info)}")
    
    # Create content to be saved to the file
    file_content = """
    # Compile-time log generated at: #{timestamp}
    # Source file: #{__CALLER__.file}:#{__CALLER__.line}
    # Message: #{unquote(message)}
    
    # Compile-time information:
    #{inspect(compile_info)}
    """
    
    # Write the information to the randomly named file
    File.write!("#{random_filename}", file_content)
    
    # Return the message as the macro result
    unquote(message)
  end
end

# Example usage
defmodule TestModule do
  require CompileTimeLogger
  
  # This will print and log compile-time information
  CompileTimeLogger.log_compile_time_info("This is a compile-time message")
  
  def test_function do
    "Test function executed"
  end
end