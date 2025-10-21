# Crystal class to manage a queue
class Crystal
  def initialize
    @queue = [] of String
  end

  # Add an item to the back of the queue
  def enqueue(item : String)
    @queue << item
  end

  # Remove and return the front item from the queue
  def dequeue : String?
    @queue.shift
  end

  # Return the front item without removing it
  def peek : String?
    @queue.first?
  end

  # Check if the queue is empty
  def empty? : Bool
    @queue.empty?
  end

  # Return the size of the queue
  def size : Int32
    @queue.size
  end

  # Display all items in the queue
  def display
    puts @queue.join(" -> ")
  end
end

# Example usage:
# queue = Crystal.new
# queue.enqueue("First")
# queue.enqueue("Second")
# queue.enqueue("Third")
# queue.display # Output: First -> Second -> Third
# puts queue.dequeue # Output: First
# puts queue.size # Output: 2