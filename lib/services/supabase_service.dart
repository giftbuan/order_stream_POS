import 'package:supabase_flutter/supabase_flutter.dart';
import '..models/order_model.dart';

class SupabaseService{
  final _supabase = Supabase.instance.client;
  //real time stream
  Stream<List<OrderModel>> streamPendingOrders(){ //this listens to new orders
    return _supabase
      .from('orders')
      .stream(primaryKey: ['id'])
      .eq('status', 'pending')
      .order('created_at')
      .map((data => data.map(item) => OrderModel.fromMap(item)).toList());
  }
  Future<void> approveOrder(String orderId) async { //triggers the Gatekeeper RLS policy. Sends a command to change the status from pending to approved
    await _supabase
      .from('orders')
      .update({'status', 'approved'})
      .eq('id', orderId);
  }
}