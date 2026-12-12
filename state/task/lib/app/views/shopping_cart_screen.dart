
import "package:flutter/material.dart";
import "../models/product_model.dart";

class ShoppingCartScreen extends StatefulWidget {
  const ShoppingCartScreen({super.key});

  @override
  State<ShoppingCartScreen> createState() => _ShoppingCartScreenState();
}

class _ShoppingCartScreenState extends State<ShoppingCartScreen> {
  // Product List
  final List<Product> products = [
    Product(name: "T-Shirt", price: 20),
    Product(name: "Headphone", price: 30),
    Product(name: "Watch", price: 10),
  ];

  // Product Quantities
  final List<int> quantities = [1, 1, 1];

  // Cart List
  final List<Product> cartItems = [];

  // Cart Quantity List
  final List<int> cartQuantities = [];

  // Increase Quantity
  void increaseQuantity(int index) {
    setState(() {
      quantities[index]++;
    });
  }

  // Decrease Quantity
  void decreaseQuantity(int index) {
    setState(() {
      if (quantities[index] > 1) {
        quantities[index]--;
      }
    });
  }

  // Add Product to Cart
  void addToCart(int index) {
    setState(() {
      final existingIndex = cartItems.indexWhere(
            (item) => item.name == products[index].name,
      );

      if (existingIndex != -1) {
        cartQuantities[existingIndex] += quantities[index];
      } else {
        cartItems.add(products[index]);
        cartQuantities.add(quantities[index]);
      }
    });
  }

  // Calculate Total Cart Items
  int get totalCartItems {
    return cartQuantities.fold(
      0,
          (sum, quantity) => sum + quantity,
    );
  }

  // Calculate Total Price
  double get totalPrice {
    double total = 0;

    for (int i = 0; i < cartQuantities.length; i++) {
      total += cartItems[i].price * cartQuantities[i];
    }

    return total;
  }

  // Remove Product from Cart
  void removeFromCart(int index) {
    setState(() {
      if (index >= 0 && index < cartItems.length) {
        cartItems.removeAt(index);
        cartQuantities.removeAt(index);
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Shopping Cart"),
        centerTitle: true,
      ),

      body: Column(
        children: [
          // Cart Items Count
          Padding(
            padding: const EdgeInsets.all(16),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text(
                  "Cart Items:",
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                Text(
                  "$totalCartItems",
                  style: const TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
          ),

          // Product List
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.all(16),
              itemCount: products.length,
              itemBuilder: (context, index) {
                final product = products[index];

                return Card(
                  margin: const EdgeInsets.only(bottom: 12),
                  child: ListTile(
                    title: Text(
                      product.name,
                      style: const TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),

                    subtitle: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const SizedBox(height: 8),

                        Text(
                          "Price: \$${product.price.toStringAsFixed(2)}",
                        ),

                        const SizedBox(height: 10),

                        // Quantity Selector
                        Row(
                          children: [
                            IconButton(
                              onPressed: () {
                                decreaseQuantity(index);
                              },
                              icon: const Icon(Icons.remove),
                            ),

                            Text(
                              "${quantities[index]}",
                              style: const TextStyle(fontSize: 18),
                            ),

                            IconButton(
                              onPressed: () {
                                increaseQuantity(index);
                              },
                              icon: const Icon(Icons.add),
                            ),
                          ],
                        ),

                        const SizedBox(height: 8),

                        // Add to Cart Button
                        ElevatedButton(
                          onPressed: () {
                            addToCart(index);

                            ScaffoldMessenger.of(context).showSnackBar(
                              SnackBar(
                                content: Text(
                                  "${product.name} added to cart",
                                ),
                                duration: const Duration(seconds: 1),
                              ),
                            );
                          },
                          child: const Text("Add to Cart"),
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
          ),

          // Cart Summary
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              color: Colors.grey.shade200,
              borderRadius: const BorderRadius.only(
                topLeft: Radius.circular(20),
                topRight: Radius.circular(20),
              ),
            ),

            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                const Text(
                  "Cart Summary",
                  style: TextStyle(
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                  ),
                ),

                const SizedBox(height: 15),

                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Text(
                      "Items:",
                      style: TextStyle(fontSize: 18),
                    ),
                    Text(
                      "$totalCartItems",
                      style: const TextStyle(fontSize: 18),
                    ),
                  ],
                ),

                const SizedBox(height: 10),

                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Text(
                      "Total:",
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    Text(
                      "\$${totalPrice.toStringAsFixed(2)}",
                      style: const TextStyle(
                        fontSize: 22,
                        fontWeight: FontWeight.bold,
                        color: Colors.green,
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 10),

                // Cart Products
                if (cartItems.isEmpty)
                  const Padding(
                    padding: EdgeInsets.symmetric(vertical: 8),
                    child: Text("Your cart is empty"),
                  )
                else
                  ...List.generate(cartItems.length, (index) {
                    return ListTile(
                      contentPadding: EdgeInsets.zero,

                      title: Text(cartItems[index].name),

                      subtitle: Text(
                        "Quantity: ${cartQuantities[index]}",
                      ),

                      trailing: IconButton(
                        onPressed: () {
                          removeFromCart(index);
                        },
                        icon: const Icon(
                          Icons.delete,
                          color: Colors.red,
                        ),
                      ),
                    );
                  }),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
