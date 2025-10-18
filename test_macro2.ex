defmodule AnotherTestModule do
  require CompileInfoMacro
  
  # Using the macro again to print compile-time info and save it to another random file
  CompileInfoMacro.print_and_save_compile_info()
  
  def another_test_function do
    IO.puts("This is another test function in AnotherTestModule")
  end
end