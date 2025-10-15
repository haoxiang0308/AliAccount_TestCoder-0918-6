# Crystal class to manage a queue
class QueueManager
  @queue : Array(String | Int32 | Float64 | Bool)

  def initialize
    @queue = [] of String | Int32 | Float64 | Bool
  end

  # Add an element to the back of the queue
  def enqueue(element)
    @queue << element
  end

  # Remove and return the front element of the queue
  def dequeue
    if @queue.empty?
      raise "Queue is empty"
    else
      @queue.shift
    end
  end

  # Return the front element without removing it
  def front
    if @queue.empty?
      raise "Queue is empty"
    else
      @queue.first
    end
  end

  # Check if the queue is empty
  def empty?
    @queue.empty?
  end

  # Get the size of the queue
  def size
    @queue.size
  end

  # Display all elements in the queue
  def display
    puts @queue
  end

  # Clear the queue
  def clear
    @queue.clear
  end
end

# Example usage:
# queue = QueueManager.new
# queue.enqueue(1)
# queue.enqueue("hello")
# queue.enqueue(3.14)
# queue.display
# puts queue.dequeue
# puts queue.size