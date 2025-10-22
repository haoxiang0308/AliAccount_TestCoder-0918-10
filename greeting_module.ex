defmodule Greeting do
  @doc """
  Функция приветствия, которая возвращает строку приветствия
  """
  def hello(name) do
    "Привет, #{name}!"
  end

  @doc """
  Функция приветствия без параметров
  """
  def hello do
    "Привет, мир!"
  end
end