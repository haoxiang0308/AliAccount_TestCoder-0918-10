# Compile-time Information
# Generated at: 2025-10-18 10:53:32.228953Z
# Node: nonode@nohost
# Source file: /workspace/test_macro2.ex
# Module: Elixir.AnotherTestModule
# Function: 
# Line: 5

compile_time_info = unquote(Macro.to_string(compile_info))
IO.puts("Compile-time information captured for module: #{unquote(Macro.to_string(module))}")
