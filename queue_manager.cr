class QueueManager
  def initialize
    @queue = [] of String
  end

  def enqueue(item : String)
    @queue << item
    puts "Added #{item} to queue"
  end

  def dequeue : String?
    if @queue.empty?
      puts "Queue is empty"
      return nil
    else
      item = @queue.first
      @queue = @queue[1..-1]
      puts "Removed #{item} from queue"
      return item
    end
  end

  def peek : String?
    if @queue.empty?
      puts "Queue is empty"
      return nil
    else
      return @queue.first
    end
  end

  def size : Int32
    return @queue.size
  end

  def empty? : Bool
    return @queue.empty?
  end

  def display
    if @queue.empty?
      puts "Queue is empty"
    else
      puts "Queue contents: #{@queue.join(' -> ')}"
    end
  end
end

# Example usage
queue = QueueManager.new
queue.enqueue("First")
queue.enqueue("Second")
queue.enqueue("Third")
queue.display
queue.dequeue
queue.display