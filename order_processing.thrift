namespace java com.example.order
namespace php OrderService
namespace py order_service

// Define an order item
struct OrderItem {
  1: i32 productId,
  2: string name,
  3: double price,
  4: i32 quantity
}

// Define an order
struct Order {
  1: i64 orderId,
  2: string customerId,
  3: list<OrderItem> items,
  4: double totalAmount,
  5: string status,
  6: i64 createdAt
}

// Define an exception
exception OrderException {
  1: i32 code,
  2: string message
}

// Define the service
service OrderService {
  // Create a new order
  i64 createOrder(1: Order order) throws (1: OrderException ex),
  
  // Get order by ID
  Order getOrder(1: i64 orderId) throws (1: OrderException ex),
  
  // Update order status
  bool updateOrderStatus(1: i64 orderId, 2: string status) throws (1: OrderException ex),
  
  // Cancel order
  bool cancelOrder(1: i64 orderId) throws (1: OrderException ex),
  
  // List orders for a customer
  list<Order> getCustomerOrders(1: string customerId) throws (1: OrderException ex)
}