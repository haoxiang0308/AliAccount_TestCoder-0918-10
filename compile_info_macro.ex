defmodule CompileInfo do
  @moduledoc """
  A module that provides a macro to print compile-time information
  and save it to a randomly named .ex file.
  """

  defmacro print_compile_info(message) do
    # 获取当前时间戳用于生成随机文件名
    timestamp = System.system_time(:second)
    random_suffix = :rand.uniform(10000)
    filename = "compile_info_#{timestamp}_#{random_suffix}.ex"

    # 获取当前编译信息
    compile_info = %{
      file: __CALLER__.file,
      line: __CALLER__.line,
      module: __CALLER__.module,
      function: __CALLER__.function,
      message: unquote(message),
      compile_time: DateTime.utc_now()
    }

    # 将信息保存到文件
    File.write!(filename, """
    # Compile-time information
    # Generated at: #{DateTime.to_string(compile_info.compile_time)}
    
    %{
      file: #{inspect(compile_info.file)},
      line: #{inspect(compile_info.line)},
      module: #{inspect(compile_info.module)},
      function: #{inspect(compile_info.function)},
      message: #{inspect(compile_info.message)}
    }
    """)

    # 打印编译时信息
    IO.puts("Compile-time Info:")
    IO.puts("  File: #{inspect(compile_info.file)}")
    IO.puts("  Line: #{compile_info.line}")
    IO.puts("  Module: #{inspect(compile_info.module)}")
    IO.puts("  Function: #{inspect(compile_info.function)}")
    IO.puts("  Message: #{inspect(compile_info.message)}")
    IO.puts("  Compile Time: #{DateTime.to_string(compile_info.compile_time)}")
    IO.puts("  Saved to file: #{filename}")

    # 返回一个简单的值，因为宏需要返回有效的Elixir语法
    quote do
      unquote(message)
    end
  end
end

# 示例使用
defmodule Example do
  require CompileInfo

  def test_function do
    CompileInfo.print_compile_info("This is a test message during compilation")
    :ok
  end
end