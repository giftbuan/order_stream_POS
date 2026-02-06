class OrderModel {
  //this says that these variables are required and the values should not change accidentally
  final String id;
  final String tableNumber;
  final String status;
  final double totalAmount;
  final DateTime createdAt;

  OrderModel({
    required this.id,
    required this.tableNumber,
    required this.status,
    required this.totalAmount,
    required this.createdAt,
  });
  //Factory constructor
  factory OrderModel.fromMap(Map<String, dynamic>map){
    return OrderModel(
      id: map['id'],
      tableNumber: map['table_number'],
      status: map['status']
      totalAmount: (map['total_amount'] as num).toDouble(),
      createdAt: DateTime.parse(map['created_at']),
    );
  }
}