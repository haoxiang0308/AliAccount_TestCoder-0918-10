defmodule Greeting do
  @doc "Greets a person by name"
  def hello(name) do
    "Hello, #{name}!"
  end

  @doc "Simple greeting"
  def hello do
    "Hello, World!"
  end
end