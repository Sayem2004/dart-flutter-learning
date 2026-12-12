import 'package:flutter/material.dart';
import 'SettingsScreen.dart';
import 'Quantity_Selector.dart';
import 'list.dart';
import 'shopping_cart_screen.dart';

class Counterscreen extends StatefulWidget {
  const Counterscreen({super.key});

  @override
  State<Counterscreen> createState() => _CounterscreenState();
}

class _CounterscreenState extends State<Counterscreen> {
  int counter = 0;

  void increaseCounter() {
    setState(() {
      counter++;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Counter"), centerTitle: true),
      body: Column(
        //  mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Text(
            "Current Counter",
            style: TextStyle(fontSize: 30, fontWeight: FontWeight.w700),
          ),
          SizedBox(height: 30),
          Text(
            "$counter",
            style: TextStyle(
              fontWeight: FontWeight.w800,
              fontSize: 30,
              color: Color.fromRGBO(101, 205, 155, 1),
            ),
          ),
          SizedBox(height: 30),
          Row(
            //crossAxisAlignment: CrossAxisAlignment.center,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              ElevatedButton(
                onPressed: increaseCounter,
                child: Icon(Icons.add),
              ),
              SizedBox(width: 15),
              ElevatedButton(
                onPressed: () {
                  setState(() {
                    if (counter > 0) {
                      counter--;
                    }
                  });
                },
                child: Icon(Icons.remove),
              ),
            ],
          ),
          SizedBox(height: 20),
          ElevatedButton(
            onPressed: () {
              setState(() {
                counter = 0;
              });
            },
            child: Text("Reset"),
          ),
          SizedBox(height: 20),
          ElevatedButton(
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => QuantitySelector()),
              );
            },
            child: Text("Task 4"),
          ),
          SizedBox(height: 20),
          ElevatedButton(
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => SettingsScreen()),
              );
            },
            child: Text("Task 3"),
          ),
          ElevatedButton(
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => TodoScreen()),
              );
            },
            child: Text("Task 5"),
          ),
          ElevatedButton(
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => ShoppingCartScreen()),
              );
            },
            child: Text("Project"),
          ),
        ],
      ),
    );
  }
}
