defmodule ListFlipper do
  @doc """
  Reverses a list using recursion.
  """
  def flip_list([]), do: []
  def flip_list([head | tail]), do: flip_list(tail) ++ [head]

  # Alternative implementation using an accumulator for better performance
  def flip_list_acc(list), do: flip_list_acc(list, [])
  
  defp flip_list_acc([], acc), do: acc
  defp flip_list_acc([head | tail], acc), do: flip_list_acc(tail, [head | acc])
end

# Example usage:
# IO.inspect ListFlipper.flip_list([1, 2, 3, 4, 5])
# IO.inspect ListFlipper.flip_list_acc([1, 2, 3, 4, 5])