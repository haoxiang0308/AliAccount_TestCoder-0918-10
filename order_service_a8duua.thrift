namespace java com.example.order

struct Customer {
  1: i32 id,
  2: string name,
  3: string email
}

struct Order {
  1: i32 id,
  2: Customer customer,
  3: list<string> items,
  4: double total_amount,
  5: string status
}

exception OrderException {
  1: string message
}

service OrderService {
  Order createOrder(1: Order order) throws (1: OrderException ex),
  Order getOrder(1: i32 id) throws (1: OrderException ex),
  void updateOrder(1: Order order) throws (1: OrderException ex),
  void deleteOrder(1: i32 id) throws (1: OrderException ex),
  list<Order> getAllOrders() throws (1: OrderException ex)
}