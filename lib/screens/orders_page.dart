import 'package:flutter/material.dart';
import '../models/order.dart';

class OrdersPage extends StatelessWidget {
  const OrdersPage({super.key});

  final List<Order> orders = const [
    Order(
        time: "08:14:31",
        client: "AAA001",
        ticker: "RELIANCE",
        side: "Buy",
        product: "CNC",
        qty: "50/100",
        price: "250.50"),
    Order(
        time: "08:14:31",
        client: "AAA003",
        ticker: "MRF",
        side: "Buy",
        product: "NRML",
        qty: "10/20",
        price: "2700.00"),
    Order(
        time: "08:14:31",
        client: "AAA002",
        ticker: "ASIANPAINT",
        side: "Buy",
        product: "NRML",
        qty: "10/30",
        price: "1500.60"),
    Order(
        time: "08:14:31",
        client: "AAA002",
        ticker: "TATAINVEST",
        side: "Sell",
        product: "INTRADAY",
        qty: "10/10",
        price: "2300.10"),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Open Orders"),
        actions: [
          IconButton(
            icon: const Icon(Icons.download),
            onPressed: () {},
          ),
          IconButton(
            icon: const Icon(Icons.cancel_outlined, color: Colors.red),
            onPressed: () {},
          ),
        ],
      ),
      body: ListView.builder(
        itemCount: orders.length,
        itemBuilder: (context, index) {
          final order = orders[index];
          return Card(
            margin: const EdgeInsets.all(8),
            shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12)),
            child: Padding(
              padding: const EdgeInsets.all(12.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(order.ticker,
                          style: const TextStyle(
                              fontWeight: FontWeight.bold, fontSize: 16)),
                      Text(order.side,
                          style: TextStyle(
                              color: order.side == "Buy"
                                  ? Colors.green
                                  : Colors.red,
                              fontWeight: FontWeight.bold)),
                    ],
                  ),
                  const SizedBox(height: 6),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text("Client: ${order.client}"),
                      Text("Product: ${order.product}"),
                      Text("Qty: ${order.qty}"),
                    ],
                  ),
                  const SizedBox(height: 6),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text("Price: ${order.price}"),
                      Text(order.time),
                      const Icon(Icons.more_vert),
                    ],
                  ),
                ],
              ),
            ),
          );
        },
      ),
      bottomNavigationBar: Padding(
        padding: const EdgeInsets.all(12.0),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            OutlinedButton(onPressed: () {}, child: const Text("Previous")),
            const Text("Page 1"),
            OutlinedButton(onPressed: () {}, child: const Text("Next")),
          ],
        ),
      ),
    );
  }
}
