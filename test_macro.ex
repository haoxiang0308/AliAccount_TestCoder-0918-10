defmodule TestModule do
  require CompileInfoMacro
  
  # Using the macro to print compile-time info and save it to a random file
  CompileInfoMacro.print_and_save_compile_info()
  
  def test_function do
    IO.puts("This is a test function in TestModule")
  end
end