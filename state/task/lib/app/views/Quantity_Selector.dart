import 'package:flutter/material.dart';

class QuantitySelector extends StatefulWidget {
  const QuantitySelector({super.key});

  @override
  State<QuantitySelector> createState() => _QuantitySelectorState();
}

class _QuantitySelectorState extends State<QuantitySelector> {
  int quantity = 1;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Quantity"),
        centerTitle: true,
      ),
      body: Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            ElevatedButton(
              onPressed: () {
                setState(() {
                  if (quantity > 1) {
                    quantity--;
                  }
                });
              },
              child: Text("-"),
            ),

            SizedBox(width: 20),

            Text(
              "$quantity",
              style: TextStyle(fontSize: 24),
            ),

            SizedBox(width: 20),

            ElevatedButton(
              onPressed: () {
                setState(() {
                  quantity++;
                });
              },
              child: Text("+"),
            ),
          ],
        ),

        SizedBox(height: 20),

        Text(
          "Total Items: $quantity",
          style: TextStyle(fontSize: 22),
        ),
      ],
    ),
    );
  }
}
