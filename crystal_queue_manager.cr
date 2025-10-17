# Crystal class for managing a queue data structure
class CrystalQueueManager(T)
  def initialize
    @items = [] of T
  end

  # Adds an item to the end of the queue
  def push(item : T)
    @items << item
  end

  # Removes and returns the first item from the queue
  def pop : T?
    @items.shift
  end

  # Returns the first item without removing it
  def front : T?
    @items.first?
  end

  # Returns true if the queue is empty
  def empty? : Bool
    @items.empty?
  end

  # Returns the number of items in the queue
  def length : Int32
    @items.size
  end

  # Clears all items from the queue
  def clear : Nil
    @items.clear
  end

  # Checks if an item exists in the queue
  def includes?(item : T) : Bool
    @items.includes?(item)
  end
end

# Example usage:
# queue = CrystalQueueManager(String).new
# queue.push("first")
# queue.push("second")
# puts queue.pop        # => "first"
# puts queue.length     # => 1
# puts queue.includes?("second")  # => true