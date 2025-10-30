class Crystal
  def initialize
    @queue = [] of Int32 | String | Float64 | Nil
  end

  def enqueue(item)
    @queue << item
    puts "Added #{item} to queue"
  end

  def dequeue
    if @queue.empty?
      puts "Queue is empty"
      return nil
    else
      item = @queue.shift
      puts "Removed #{item} from queue"
      return item
    end
  end

  def peek
    if @queue.empty?
      puts "Queue is empty"
      return nil
    else
      return @queue.first
    end
  end

  def size
    return @queue.size
  end

  def empty?
    return @queue.empty?
  end

  def display
    if @queue.empty?
      puts "Queue is empty"
    else
      puts "Queue: #{@queue.join(' -> ')}"
    end
  end
end

# Example usage:
queue_manager = Crystal.new
queue_manager.enqueue(1)
queue_manager.enqueue(2)
queue_manager.enqueue("hello")
queue_manager.display
queue_manager.dequeue
queue_manager.display