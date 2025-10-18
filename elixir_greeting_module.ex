defmodule HelloModule do
  @doc """
  Простая функция приветствия
  """
  def hello(name) do
    "Привет, #{name}!"
  end

  def hello do
    "Привет, пользователь!"
  end

  @doc """
  Выводит приветствие в консоль
  """
  def greet(name) do
    IO.puts(hello(name))
  end

  def greet do
    IO.puts(hello())
  end
end