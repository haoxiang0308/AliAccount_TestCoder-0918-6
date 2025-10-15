// Определение структуры заказа
struct Order {
  1: i32 id,
  2: string customerName,
  3: string customerEmail,
  4: list<string> items,
  5: double totalAmount,
  6: string status,
  7: string createdAt
}

// Исключение для обработки ошибок
exception OrderException {
  1: string message
}

// Сервис для обработки заказов
service OrderService {
  // Создать новый заказ
  Order createOrder(1: Order order) throws (1: OrderException ex),
  
  // Получить заказ по ID
  Order getOrderById(1: i32 orderId) throws (1: OrderException ex),
  
  // Обновить статус заказа
  bool updateOrderStatus(1: i32 orderId, 2: string newStatus) throws (1: OrderException ex),
  
  // Получить все заказы клиента
  list<Order> getOrdersByCustomer(1: string customerEmail) throws (1: OrderException ex),
  
  // Удалить заказ
  bool deleteOrder(1: i32 orderId) throws (1: OrderException ex)
}