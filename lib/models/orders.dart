import 'package:final_project/screens/borrow_items.dart';

enum OrderStatus { preparing, shipped, delivered, all }

class OrderData {
  final String orderId;
  final DateTime orderDate;
  final Map<String, DateTime> booksWithOrderDate;
  final DateTime returnDate;
  final bool isPaid;
  final String orderDetails;
  final String status;
  final double totalOrderPrice;
  final String orderCity;
  final String orderStreet;

  const OrderData({
    required this.orderId,
    required this.orderDate,
    required this.booksWithOrderDate,
    required this.isPaid,
    required this.orderDetails,
    required this.status,
    required this.returnDate,
    required this.totalOrderPrice,
    required this.orderCity,
    required this.orderStreet,
  });
}

List<OrderData> orders = [];

void createMyOrders() {
  orders.clear();
  for (final item in getAllOrders()) {
    orders.add(
      OrderData(
        orderId: item[0],
        orderDate: item[1],
        booksWithOrderDate: item[2],
        returnDate: item[3],
        isPaid: item[4],
        orderDetails: item[5],
        status: item[6],
        totalOrderPrice: item[7],
        orderCity: item[8],
        orderStreet: item[9],
      ),
    );
  }
}
