defmodule CompileInfoMacro do
  @moduledoc """
  A module that defines a macro to print compile-time information
  and save it to a randomly named .ex file.
  """

  defmacro print_and_save_compile_info do
    # Get compile-time information
    file = __CALLER__.file
    module = __CALLER__.module
    function = __CALLER__.function
    line = __CALLER__.line
    
    # Create a timestamp for uniqueness
    timestamp = System.system_time(:nanosecond)
    random_suffix = :rand.uniform(999999)
    
    # Generate a random filename with .ex extension
    filename = "compile_info_#{timestamp}_#{random_suffix}.ex"
    
    # Gather compile-time information
    compile_info = %{
      file: file,
      module: module,
      function: function,
      line: line,
      timestamp: DateTime.utc_now(),
      node: Node.self()
    }
    
    # Convert the information to a string representation
    info_string = """
    # Compile-time Information
    # Generated at: #{compile_info.timestamp}
    # Node: #{compile_info.node}
    # Source file: #{file}
    # Module: #{module}
    # Function: #{function}
    # Line: #{line}
    
    compile_time_info = unquote(Macro.to_string(compile_info))
    IO.puts("Compile-time information captured for module: \#{unquote(Macro.to_string(module))}")
    """
    
    # Write the information to the randomly named file
    File.write(filename, info_string)
    IO.puts("Compile-time information saved to: #{filename}")
    
    # Print the information at compile time
    IO.puts("Compiling module: #{module}")
    IO.puts("Source file: #{file}")
    IO.puts("Function: #{function}")
    IO.puts("Line: #{line}")
    IO.puts("Current node: #{Node.self()}")
    
    quote do
      # This code will be executed at runtime
      IO.puts("Runtime: Module #{unquote(Macro.to_string(module))} has been loaded")
    end
  end
end