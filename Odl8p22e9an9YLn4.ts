/**
 * 订单状态枚举
 */
export enum OrderStatus {
  /**
   * 待付款
   */
  PENDING_PAYMENT = 'PENDING_PAYMENT',
  
  /**
   * 待发货
   */
  PENDING_SHIPMENT = 'PENDING_SHIPMENT',
  
  /**
   * 已发货
   */
  SHIPPED = 'SHIPPED',
  
  /**
   * 已完成
   */
  COMPLETED = 'COMPLETED',
  
  /**
   * 已取消
   */
  CANCELLED = 'CANCELLED',
  
  /**
   * 退款中
   */
  REFUND_IN_PROGRESS = 'REFUND_IN_PROGRESS',
  
  /**
   * 已退款
   */
  REFUNDED = 'REFUNDED'
}

// 示例用法
const orderStatus: OrderStatus = OrderStatus.PENDING_PAYMENT;
console.log(`当前订单状态: ${orderStatus}`);

// 检查订单状态的函数示例
function checkOrderStatus(status: OrderStatus): string {
  switch (status) {
    case OrderStatus.PENDING_PAYMENT:
      return '订单待付款';
    case OrderStatus.PENDING_SHIPMENT:
      return '订单待发货';
    case OrderStatus.SHIPPED:
      return '订单已发货';
    case OrderStatus.COMPLETED:
      return '订单已完成';
    case OrderStatus.CANCELLED:
      return '订单已取消';
    case OrderStatus.REFUND_IN_PROGRESS:
      return '订单退款中';
    case OrderStatus.REFUNDED:
      return '订单已退款';
    default:
      return '未知状态';
  }
}

// 测试示例
console.log(checkOrderStatus(OrderStatus.SHIPPED));