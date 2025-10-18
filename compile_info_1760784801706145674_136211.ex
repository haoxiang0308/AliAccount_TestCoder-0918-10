# Compile-time Information
# Generated at: 2025-10-18 10:53:21.709209Z
# Node: nonode@nohost
# Source file: /workspace/test_macro.ex
# Module: Elixir.TestModule
# Function: 
# Line: 5

compile_time_info = unquote(Macro.to_string(compile_info))
IO.puts("Compile-time information captured for module: #{unquote(Macro.to_string(module))}")
