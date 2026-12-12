//
// import "package:flutter/material.dart";
// import 'app/views/counter_screen.dart';
//
// void main() {
//   runApp(const MyApp());
// }
//
// class MyApp extends StatelessWidget {
//   const MyApp({super.key});
//
//   @override
//   Widget build(BuildContext context) {
//     return MaterialApp(
//       debugShowCheckedModeBanner: false,
//       home: const Counterscreen(),
//     );
//   }
// }
//

import "package:flutter/material.dart";
import "app/views/shopping_cart_screen.dart";

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: "Shopping Cart",
      theme: ThemeData(
        primarySwatch: Colors.blue,
      ),
      home: const ShoppingCartScreen(),
    );
  }
}
