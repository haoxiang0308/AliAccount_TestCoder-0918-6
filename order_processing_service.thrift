namespace java com.example.order
namespace py order_service
namespace go order

// Enum for order status
enum OrderStatus {
  PENDING = 0,
  CONFIRMED = 1,
  PROCESSING = 2,
  SHIPPED = 3,
  DELIVERED = 4,
  CANCELLED = 5
}

// Struct for order items
struct OrderItem {
  1: i32 productId,
  2: string productName,
  3: i32 quantity,
  4: double price
}

// Struct for order
struct Order {
  1: i64 orderId,
  2: string customerId,
  3: list<OrderItem> items,
  4: double totalAmount,
  5: OrderStatus status,
  6: i64 createdAt,
  7: i64 updatedAt
}

// Exception for order-related errors
exception OrderException {
  1: string message,
  2: i32 errorCode
}

// Main service for order processing
service OrderService {
  // Create a new order
  i64 createOrder(1: Order order) throws (1: OrderException ex),
  
  // Get order by ID
  Order getOrder(1: i64 orderId) throws (1: OrderException ex),
  
  // Update order status
  bool updateOrderStatus(1: i64 orderId, 2: OrderStatus status) throws (1: OrderException ex),
  
  // Cancel order
  bool cancelOrder(1: i64 orderId) throws (1: OrderException ex),
  
  // Get all orders for a customer
  list<Order> getCustomerOrders(1: string customerId) throws (1: OrderException ex),
  
  // Process payment for order
  bool processPayment(1: i64 orderId) throws (1: OrderException ex)
}