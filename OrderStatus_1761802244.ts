/**
 * 订单状态枚举
 */
export enum OrderStatus {
  /**
   * 待支付 - 订单已创建但尚未支付
   */
  PENDING_PAYMENT = 'PENDING_PAYMENT',
  
  /**
   * 已支付 - 订单已支付但尚未发货
   */
  PAID = 'PAID',
  
  /**
   * 已发货 - 订单已发货但尚未确认收货
   */
  SHIPPED = 'SHIPPED',
  
  /**
   * 已完成 - 订单已完成
   */
  COMPLETED = 'COMPLETED',
  
  /**
   * 已取消 - 订单已被取消
   */
  CANCELLED = 'CANCELLED',
  
  /**
   * 退款中 - 订单正在处理退款
   */
  REFUNDING = 'REFUNDING',
  
  /**
   * 已退款 - 订单已退款
   */
  REFUNDED = 'REFUNDED'
}

// 示例用法
/*
const orderStatus: OrderStatus = OrderStatus.PAID;
console.log(orderStatus); // 输出: PAID

// 使用示例
function getOrderStatusDescription(status: OrderStatus): string {
  switch (status) {
    case OrderStatus.PENDING_PAYMENT:
      return '待支付';
    case OrderStatus.PAID:
      return '已支付';
    case OrderStatus.SHIPPED:
      return '已发货';
    case OrderStatus.COMPLETED:
      return '已完成';
    case OrderStatus.CANCELLED:
      return '已取消';
    case OrderStatus.REFUNDING:
      return '退款中';
    case OrderStatus.REFUNDED:
      return '已退款';
    default:
      return '未知状态';
  }
}
*/