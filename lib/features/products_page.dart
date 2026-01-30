// ignore_for_file: deprecated_member_use

import 'package:flutter/material.dart';

/* ================= COLOR THEME ================= */
const Color kumkumRed = Color(0xFFC21807);
const Color creamBackground = Color(0xFFFFFDD0);
const Color creamBackgroundLight = Color(0xFFFEF9E7);
const Color textDark = Color(0xFF333333);
const Color textLight = Color(0xFF666666);
const Color accentGreen = Color(0xFF27AE60);

/* ================= PRODUCT MODEL ================= */

class Product {
  final String name;
  final String description;
  final double price;
  final String image;

  Product({
    required this.name,
    required this.description,
    required this.price,
    required this.image,
  });
}

/* ================= ALL 10 PRODUCTS ================= */

final List<Product> products = [
  Product(
    name: 'Samsung Smart TV',
    description: '55-inch 4K UHD Smart LED TV',
    price: 45999,
    image: 'https://via.placeholder.com/300',
  ),
  Product(
    name: 'iPhone 15',
    description: 'Apple iPhone 15 with A16 chip',
    price: 79999,
    image: 'https://via.placeholder.com/300',
  ),
  Product(
    name: 'Washing Machine',
    description: 'Fully Automatic Front Load',
    price: 28999,
    image: 'https://via.placeholder.com/300',
  ),
  Product(
    name: 'Microwave Oven',
    description: 'Convection Microwave 28L',
    price: 13999,
    image: 'https://via.placeholder.com/300',
  ),
  Product(
    name: 'Refrigerator',
    description: 'Double Door 350L',
    price: 32999,
    image: 'https://via.placeholder.com/300',
  ),
  Product(
    name: 'Laptop',
    description: 'Intel i7, 16GB RAM, 512GB SSD',
    price: 68999,
    image: 'https://via.placeholder.com/300',
  ),
  Product(
    name: 'Air Conditioner',
    description: '1.5 Ton Inverter AC',
    price: 37999,
    image: 'https://via.placeholder.com/300',
  ),
  Product(
    name: 'Bluetooth Speaker',
    description: 'Portable wireless speaker',
    price: 3999,
    image: 'https://via.placeholder.com/300',
  ),
  Product(
    name: 'Smart Watch',
    description: 'AMOLED display, fitness tracking',
    price: 6999,
    image: 'https://via.placeholder.com/300',
  ),
  Product(
    name: 'Mixer Grinder',
    description: '750W powerful motor',
    price: 4999,
    image: 'https://via.placeholder.com/300',
  ),
];

/* ================= CART ================= */

List<Product> cartItems = [];
ValueNotifier<int> cartCount = ValueNotifier<int>(0);

/* ================= CART BADGE ICON ================= */

Widget cartBadgeIcon(BuildContext context) {
  return ValueListenableBuilder<int>(
    valueListenable: cartCount,
    builder: (context, value, _) {
      return Stack(
        children: [
          IconButton(
            icon: Icon(Icons.shopping_cart, color: kumkumRed),
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => const CartPage()),
              );
            },
          ),
          if (value > 0)
            Positioned(
              right: 6,
              top: 6,
              child: Container(
                padding: const EdgeInsets.all(4),
                decoration: BoxDecoration(
                  color: kumkumRed,
                  shape: BoxShape.circle,
                ),
                child: Text(
                  value.toString(),
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 10,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),
        ],
      );
    },
  );
}

/* ================= PRODUCTS PAGE ================= */

class ProductsPage extends StatelessWidget {
  const ProductsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: creamBackground,
      appBar: AppBar(
        title: const Text('Products', style: TextStyle(color: Colors.white)),
        backgroundColor: kumkumRed,
        iconTheme: const IconThemeData(color: Colors.white),
      ),
      body: ListView.builder(
        itemCount: products.length,
        itemBuilder: (context, index) {
          final product = products[index];
          return Card(
            margin: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
            color: Colors.white,
            elevation: 2,
            child: ListTile(
              leading: Image.network(
                product.image,
                width: 60,
                height: 60,
                fit: BoxFit.cover,
                errorBuilder: (context, error, stackTrace) {
                  return Container(
                    width: 60,
                    height: 60,
                    color: creamBackgroundLight,
                    child: Icon(Icons.image, color: kumkumRed),
                  );
                },
              ),
              title: Text(product.name, style: TextStyle(color: textDark)),
              subtitle: Text('₹${product.price}', 
                  style: TextStyle(color: kumkumRed, fontWeight: FontWeight.bold)),
              trailing: Icon(Icons.arrow_forward_ios, size: 16, color: kumkumRed),
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => ProductDetailPage(product: product),
                  ),
                );
              },
            ),
          );
        },
      ),
    );
  }
}

/* ================= PRODUCT DETAIL PAGE ================= */

class ProductDetailPage extends StatelessWidget {
  final Product product;

  const ProductDetailPage({super.key, required this.product});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: creamBackground,
      appBar: AppBar(
        title: Text(product.name, style: const TextStyle(color: Colors.white)),
        backgroundColor: kumkumRed,
        iconTheme: const IconThemeData(color: Colors.white),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              height: 200,
              width: double.infinity,
              decoration: BoxDecoration(
                color: creamBackgroundLight,
                borderRadius: BorderRadius.circular(8),
                boxShadow: [
                  BoxShadow(
                    color: Colors.grey.withOpacity(0.3),
                    blurRadius: 5,
                    offset: const Offset(0, 2),
                  ),
                ],
              ),
              child: Image.network(
                product.image,
                fit: BoxFit.cover,
                errorBuilder: (context, error, stackTrace) {
                  return Center(
                    child: Icon(Icons.image, size: 60, color: kumkumRed),
                  );
                },
              ),
            ),
            const SizedBox(height: 20),
            Text(
              product.name,
              style: TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
                color: textDark,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              product.description,
              style: TextStyle(
                fontSize: 16,
                color: textLight,
              ),
            ),
            const SizedBox(height: 16),
            Text(
              '₹${product.price}',
              style: TextStyle(
                fontSize: 20,
                color: accentGreen,
                fontWeight: FontWeight.bold,
              ),
            ),
            const Spacer(),
            Row(
              children: [
                Expanded(
                  child: ElevatedButton.icon(
                    icon: Icon(Icons.add_shopping_cart, color: Colors.white),
                    label: Text('Add to Cart', style: TextStyle(color: Colors.white)),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: kumkumRed,
                      padding: const EdgeInsets.symmetric(vertical: 15),
                    ),
                    onPressed: () {
                      cartItems.add(product);
                      cartCount.value++;
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(
                          backgroundColor: kumkumRed,
                          content: Text('${product.name} added to cart'),
                          duration: const Duration(seconds: 2),
                        ),
                      );
                    },
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: ElevatedButton.icon(
                    icon: Icon(Icons.shopping_bag, color: Colors.white),
                    label: Text('Buy Now', style: TextStyle(color: Colors.white)),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: accentGreen,
                      padding: const EdgeInsets.symmetric(vertical: 15),
                    ),
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => CheckoutPage(product: product),
                        ),
                      );
                    },
                  ),
                ),
              ],
            ),
            const SizedBox(height: 10),
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: kumkumRed.withOpacity(0.9),
                minimumSize: const Size(double.infinity, 50),
              ),
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => const CartPage(),
                  ),
                );
              },
              child: Text('View Cart', style: TextStyle(color: Colors.white)),
            ),
          ],
        ),
      ),
    );
  }
}

/* ================= CART PAGE ================= */

class CartPage extends StatefulWidget {
  const CartPage({super.key});

  @override
  State<CartPage> createState() => _CartPageState();
}

class _CartPageState extends State<CartPage> {
  double getTotal() {
    return cartItems.fold(0.0, (sum, item) => sum + item.price);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: creamBackground,
      appBar: AppBar(
        title: const Text('Shopping Cart', style: TextStyle(color: Colors.white)),
        backgroundColor: kumkumRed,
        iconTheme: const IconThemeData(color: Colors.white),
      ),
      body: cartItems.isEmpty
          ? Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.shopping_cart_outlined,
                      size: 80, color: textLight),
                  const SizedBox(height: 16),
                  Text(
                    'Your cart is empty',
                    style: TextStyle(fontSize: 18, color: textLight),
                  ),
                ],
              ),
            )
          : Column(
              children: [
                Expanded(
                  child: ListView.builder(
                    itemCount: cartItems.length,
                    itemBuilder: (context, index) {
                      final item = cartItems[index];
                      return Card(
                        margin: const EdgeInsets.symmetric(
                            horizontal: 10, vertical: 5),
                        color: Colors.white,
                        child: ListTile(
                          leading: Image.network(
                            item.image,
                            width: 50,
                            height: 50,
                            fit: BoxFit.cover,
                            errorBuilder: (context, error, stackTrace) {
                              return Container(
                                width: 50,
                                height: 50,
                                color: creamBackgroundLight,
                                child: Icon(Icons.image, color: kumkumRed),
                              );
                            },
                          ),
                          title: Text(item.name, style: TextStyle(color: textDark)),
                          subtitle: Text('₹${item.price}', 
                              style: TextStyle(color: kumkumRed, fontWeight: FontWeight.bold)),
                          trailing: IconButton(
                            icon: Icon(Icons.delete, color: kumkumRed),
                            onPressed: () {
                              setState(() {
                                cartItems.removeAt(index);
                                cartCount.value--;
                              });
                            },
                          ),
                        ),
                      );
                    },
                  ),
                ),
                Container(
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    border: Border(top: BorderSide(color: creamBackgroundLight)),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.grey.withOpacity(0.2),
                        blurRadius: 10,
                        offset: const Offset(0, -3),
                      ),
                    ],
                  ),
                  child: Column(
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            'Total:',
                            style: TextStyle(
                                fontSize: 18, 
                                fontWeight: FontWeight.bold,
                                color: textDark),
                          ),
                          Text(
                            '₹${getTotal()}',
                            style: TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                              color: accentGreen,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 16),
                      ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: kumkumRed,
                          minimumSize: const Size(double.infinity, 50),
                        ),
                        onPressed: cartItems.isEmpty
                            ? null
                            : () {
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                    builder: (_) => const CheckoutPage(),
                                  ),
                                );
                              },
                        child: Text('Proceed to Checkout', 
                            style: TextStyle(color: Colors.white)),
                      ),
                    ],
                  ),
                ),
              ],
            ),
    );
  }
}

/* ================= CHECKOUT PAGE ================= */

class CheckoutPage extends StatelessWidget {
  final Product? product;

  const CheckoutPage({super.key, this.product});

  @override
  Widget build(BuildContext context) {
    final double total = product != null
        ? product!.price
        : cartItems.fold(0.0, (sum, item) => sum + item.price);
    final List<Product> orderItems = product != null ? [product!] : cartItems;

    return Scaffold(
      backgroundColor: creamBackground,
      appBar: AppBar(
        title: const Text('Order Summary', style: TextStyle(color: Colors.white)),
        backgroundColor: kumkumRed,
        iconTheme: const IconThemeData(color: Colors.white),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Order Items:',
              style: TextStyle(
                fontSize: 18, 
                fontWeight: FontWeight.bold,
                color: textDark
              ),
            ),
            const SizedBox(height: 10),
            Expanded(
              child: ListView.builder(
                itemCount: orderItems.length,
                itemBuilder: (context, index) {
                  final item = orderItems[index];
                  return Card(
                    color: Colors.white,
                    margin: const EdgeInsets.symmetric(vertical: 4),
                    child: ListTile(
                      leading: Image.network(
                        item.image,
                        width: 40,
                        height: 40,
                        fit: BoxFit.cover,
                        errorBuilder: (context, error, stackTrace) {
                          return Container(
                            width: 40,
                            height: 40,
                            color: creamBackgroundLight,
                            child: Icon(Icons.image, color: kumkumRed),
                          );
                        },
                      ),
                      title: Text(item.name, style: TextStyle(color: textDark)),
                      trailing: Text('₹${item.price}', 
                          style: TextStyle(color: kumkumRed, fontWeight: FontWeight.bold)),
                    ),
                  );
                },
              ),
            ),
            const SizedBox(height: 20),
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(8),
                boxShadow: [
                  BoxShadow(
                    color: Colors.grey.withOpacity(0.2),
                    blurRadius: 5,
                    offset: const Offset(0, 2),
                  ),
                ],
              ),
              child: Column(
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text('Total Amount:',
                          style: TextStyle(fontSize: 16, color: textDark)),
                      Text(
                        '₹$total',
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                          color: accentGreen,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 20),
                  ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: kumkumRed,
                      minimumSize: const Size(double.infinity, 50),
                    ),
                    onPressed: () {
                      showDialog(
                        context: context,
                        builder: (_) => AlertDialog(
                          backgroundColor: Colors.white,
                          title: Text('Order Placed!', 
                              style: TextStyle(color: kumkumRed)),
                          content: Text(
                              'Your order has been placed successfully.\nThank you for shopping with us!',
                              style: TextStyle(color: textDark)),
                          actions: [
                            TextButton(
                              onPressed: () {
                                // Clear cart only if it's a full cart checkout
                                if (product == null) {
                                  cartItems.clear();
                                }
                                Navigator.popUntil(
                                    context, (route) => route.isFirst);
                              },
                              child: Text('Continue Shopping', 
                                  style: TextStyle(color: kumkumRed)),
                            ),
                          ],
                        ),
                      );
                    },
                    child: Text('Place Order', 
                        style: TextStyle(color: Colors.white)),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}