defmodule CompilerInfo do
  defmacro print_and_save_compile_info do
    # 获取编译时信息
    module = __CALLER__.module
    file = __CALLER__.file
    line = __CALLER__.line
    function = __CALLER__.function
    context = __CALLER__.context
    
    # 创建随机文件名
    random_name = :crypto.strong_rand_bytes(10) |> Base.encode16(case: :lower)
    filename = Path.join(System.tmp_dir!(), "#{random_name}.ex")
    
    # 编译时信息
    compile_info = %{
      module: module,
      file: file,
      line: line,
      function: function,
      context: context,
      timestamp: DateTime.utc_now()
    }
    
    # 打印信息到控制台
    IO.puts("=== 编译时信息 ===")
    IO.puts("模块: #{inspect(compile_info.module)}")
    IO.puts("文件: #{compile_info.file}")
    IO.puts("行号: #{compile_info.line}")
    IO.puts("函数: #{inspect(compile_info.function)}")
    IO.puts("上下文: #{inspect(compile_info.context)}")
    IO.puts("时间戳: #{compile_info.timestamp}")
    IO.puts("==================")
    
    # 将信息保存到随机命名的.ex文件
    content = """
    # 编译时信息
    # 生成时间: #{compile_info.timestamp}
    
    %{
      module: #{inspect(compile_info.module)},
      file: #{inspect(compile_info.file)},
      line: #{compile_info.line},
      function: #{inspect(compile_info.function)},
      context: #{inspect(compile_info.context)},
      timestamp: ~U[#{DateTime.to_iso8601(compile_info.timestamp)}]
    }
    """
    
    File.write!(filename, content)
    IO.puts("编译时信息已保存到: #{filename}")
    
    # 返回一个简单的表达式，因为宏必须返回有效的Elixir代码
    quote do
      :compile_info_saved
    end
  end
end

# 使用示例
defmodule Example do
  require CompilerInfo
  
  def example_function do
    CompilerInfo.print_and_save_compile_info()
    "Hello from example function"
  end
  
  defmacro example_macro do
    CompilerInfo.print_and_save_compile_info()
    quote do
      "Hello from example macro"
    end
  end
  
  def another_function do
    CompilerInfo.print_and_save_compile_info()
    "Another function call"
  end
end

# 调用函数以演示宏的工作
IO.puts("\n--- 调用 example_function ---")
result1 = Example.example_function()
IO.puts("结果: #{result1}")

IO.puts("\n--- 调用 another_function ---")
result3 = Example.another_function()
IO.puts("结果: #{result3}")

IO.puts("\n--- 演示完成 ---")