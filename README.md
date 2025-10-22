# Elixir Compile-Time Information Macro

This project demonstrates an Elixir macro that captures and prints compile-time information, then saves it to a randomly named `.ex` file.

## Files

- `compile_info_macro.ex`: Defines the `CompileInfoMacro` module with the `print_compile_info/0` macro
- `test_compile_macro.ex`: A test module that uses the macro
- Randomly named `.ex` files: Generated during compilation containing compile-time information

## How it works

The macro `print_compile_info/0`:

1. Captures compile-time information using `__CALLER__`:
   - Module name
   - File path
   - Line number
   - Function context
   - Current time and date

2. Generates a random filename in the format `compile_info_[random_number].ex`

3. Prints the information to the console

4. Saves the information to the randomly named file

5. Returns the captured information for use in the calling code

## Usage

```elixir
defmodule MyModule do
  require CompileInfoMacro
  
  def my_function do
    CompileInfoMacro.print_compile_info()
  end
end
```

Each time the macro is used, it will print information to the console and create a new file with the captured information.