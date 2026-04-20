 import 'package:flutter/material.dart';
import 'package:janko_business_app/services/api_service.dart';

class OrdersScreen extends StatefulWidget {
  @override
  State<OrdersScreen> createState() => _OrdersScreenState();
}

class _OrdersScreenState extends State<OrdersScreen> {
  List orders = [];
  bool loading = true;
  String? error;

  @override
  void initState() {
    super.initState();
    loadOrders();
  }

   Future<void> loadOrders() async {
  try {
    final data = await ApiService.getBusinessOrders();

    setState(() {
      orders = data;
      loading = false;
    });
  } catch (e) {
    print("LOAD ORDERS ERROR: $e");

    setState(() {
      loading = false;
    });
  }
}

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Business Dashboard")),

      body: loading
          ? Center(child: CircularProgressIndicator())

          : error != null
              ? Center(child: Text("Error: $error"))

              : orders.isEmpty
                  ? Center(child: Text("No orders yet"))

                  : ListView.builder(
                      itemCount: orders.length,
                      itemBuilder: (context, index) {
                        final order = orders[index];

                        return Card(
                          child: ListTile(
                            title: Text("Order #${order['_id']}"),
                            subtitle: Text("Status: ${order['status']}"),
                             trailing: ElevatedButton(
  onPressed: () async {
    try {
      const riderId = "69dbc21302708f134337c5bb"; // your real rider ID

      await ApiService.acceptOrder(
        order['_id'],
        riderId,
      );

      loadOrders(); // refresh UI
    } catch (e) {
      print("ERROR ACCEPTING: $e");
    }
  },
  child: Text("Accept"),
),
                          ),
                        );
                      },
                    ),
    );
  }
}