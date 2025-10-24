defmodule GreetingModule do
  @moduledoc """
  A module that provides greeting functions.
  """

  @doc """
  Returns a greeting message.
  """
  def greet(name) do
    "Hello, #{name}! Welcome to Elixir."
  end

  @doc """
  Returns a simple greeting.
  """
  def hello do
    "Hello, World!"
  end
end