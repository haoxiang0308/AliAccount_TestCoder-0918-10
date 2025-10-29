namespace java com.example.orderservice
namespace cpp order.service
namespace py order_service

// Enum for order status
enum OrderStatus {
    PENDING = 0,
    CONFIRMED = 1,
    SHIPPED = 2,
    DELIVERED = 3,
    CANCELLED = 4
}

// Struct for order items
struct OrderItem {
    1: i32 id,
    2: string name,
    3: i32 quantity,
    4: double price
}

// Struct for order
struct Order {
    1: i64 id,
    2: string customer_id,
    3: list<OrderItem> items,
    4: double total_amount,
    5: OrderStatus status,
    6: i64 created_at,
    7: i64 updated_at
}

// Exception for order not found
exception OrderNotFoundException {
    1: string message
}

// Exception for invalid order
exception InvalidOrderException {
    1: string message
}

// Service definition
service OrderService {
    // Create a new order
    i64 createOrder(1: Order order) throws (1: InvalidOrderException e),
    
    // Get order by ID
    Order getOrder(1: i64 orderId) throws (1: OrderNotFoundException e),
    
    // Update order status
    bool updateOrderStatus(1: i64 orderId, 2: OrderStatus status) throws (1: OrderNotFoundException e),
    
    // Cancel order
    bool cancelOrder(1: i64 orderId) throws (1: OrderNotFoundException e),
    
    // Get all orders for a customer
    list<Order> getOrdersByCustomer(1: string customerId) throws (1: InvalidOrderException e),
    
    // Get all orders with specific status
    list<Order> getOrdersByStatus(1: OrderStatus status)
}