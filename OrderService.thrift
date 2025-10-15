namespace java com.example.orderservice
namespace py order_service
namespace cpp order_service

// Enum for order status
enum OrderStatus {
    PENDING = 1,
    CONFIRMED = 2,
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
    2: string customerName,
    3: string customerEmail,
    4: list<OrderItem> items,
    5: double totalAmount,
    6: OrderStatus status,
    7: i64 createdAt,
    8: i64 updatedAt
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
    
    // List all orders for a customer
    list<Order> getOrdersByCustomer(1: string customerEmail) throws (1: OrderException ex),
    
    // Cancel an order
    bool cancelOrder(1: i64 orderId) throws (1: OrderException ex),
    
    // Get all orders
    list<Order> getAllOrders() throws (1: OrderException ex)
}