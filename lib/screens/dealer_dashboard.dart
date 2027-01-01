
import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

import '../main.dart';
import 'login_screen.dart';
import 'customer_dashboard.dart';

class DealerDashboard extends StatefulWidget {
  const DealerDashboard({super.key});

  @override
  State<DealerDashboard> createState() => _DealerDashboardState();
}

class _DealerDashboardState extends State<DealerDashboard> {
  final TextEditingController searchController = TextEditingController();

  static const double dealerDiscount = 0.10;

  final Map<int, int> cart = {};

  @override
  void dispose() {
    searchController.dispose();
    super.dispose();
  }

  double getPrice(String price) {
    final cleaned = price.replaceAll(RegExp(r'[^0-9.]'), '');
    return double.tryParse(cleaned) ?? 0;
  }

  double wholesalePrice(Product product) {
    return getPrice(product.price) * (1 - dealerDiscount);
  }

  String formatPrice(double price) {
    return '₹${price.toStringAsFixed(0)}';
  }

  int get cartCount {
    return cart.values.fold(0, (sum, quantity) => sum + quantity);
  }

  void addToCart(Product product) {
    setState(() {
      cart[product.id] = (cart[product.id] ?? 0) + 1;
    });

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('${product.name} added to cart'),
        duration: const Duration(seconds: 1),
      ),
    );
  }

  void showProductDetails(Product product) {
    final originalPrice = getPrice(product.price);
    final dealerPrice = wholesalePrice(product);

    showDialog(
      context: context,
      builder: (dialogContext) {
        return AlertDialog(
          title: Text(product.name),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Icon(
                product.icon,
                size: 55,
                color: const Color(0xFF087E8B),
              ),
              const SizedBox(height: 12),
              Text(product.description),
              const SizedBox(height: 10),
              Text(
                'Retail Price: ${formatPrice(originalPrice)}',
                style: const TextStyle(
                  decoration: TextDecoration.lineThrough,
                  color: Colors.grey,
                ),
              ),
              Text(
                'Dealer Price: ${formatPrice(dealerPrice)}',
                style: const TextStyle(
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF087E8B),
                  fontSize: 18,
                ),
              ),
              const SizedBox(height: 8),
              Text(product.details),
            ],
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(dialogContext),
              child: const Text('Close'),
            ),
            ElevatedButton.icon(
              onPressed: () {
                Navigator.pop(dialogContext);
                addToCart(product);
              },
              icon: const Icon(Icons.add_shopping_cart),
              label: const Text('Add to Cart'),
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFF087E8B),
                foregroundColor: Colors.white,
              ),
            ),
          ],
        );
      },
    );
  }

  Future<void> logout() async {
    await FirebaseAuth.instance.signOut();

    if (!mounted) return;

    Navigator.of(context).pushAndRemoveUntil(
      MaterialPageRoute(
        builder: (_) => LoginScreen(
          dashboardBuilder: () => const CustomerDashboard(),
        ),
      ),
      (route) => false,
    );
  }

  @override
  Widget build(BuildContext context) {
    final filteredProducts = products.where((product) {
      return product.name.toLowerCase().contains(
            searchController.text.toLowerCase(),
          );
    }).toList();

    return Scaffold(
      backgroundColor: const Color(0xFFF5F8FA),
      appBar: AppBar(
        title: const Text('Dealer Wholesale Store'),
        backgroundColor: const Color(0xFF087E8B),
        foregroundColor: Colors.white,
        actions: [
          // MY ORDERS BUTTON
          IconButton(
            tooltip: 'My Orders',
            icon: const Icon(Icons.receipt_long),
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => const DealerOrderHistoryPage(),
                ),
              );
            },
          ),

          // CART BUTTON
          Stack(
            alignment: Alignment.center,
            children: [
              IconButton(
                icon: const Icon(Icons.shopping_cart),
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => DealerCartPage(
                        cart: cart,
                        getWholesalePrice: wholesalePrice,
                        formatPrice: formatPrice,
                        onCartChanged: () => setState(() {}),
                        onOrderPlaced: () {
                          setState(() => cart.clear());
                        },
                      ),
                    ),
                  );
                },
              ),
              if (cartCount > 0)
                Positioned(
                  right: 5,
                  top: 5,
                  child: CircleAvatar(
                    radius: 9,
                    backgroundColor: Colors.red,
                    child: Text(
                      '$cartCount',
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 11,
                      ),
                    ),
                  ),
                ),
            ],
          ),

          // LOGOUT BUTTON
          IconButton(
            icon: const Icon(Icons.logout),
            onPressed: logout,
          ),
        ],
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(16),
            child: TextField(
              controller: searchController,
              onChanged: (_) => setState(() {}),
              decoration: InputDecoration(
                hintText: 'Search wholesale products',
                prefixIcon: const Icon(Icons.search),
                filled: true,
                fillColor: Colors.white,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
            ),
          ),
          Container(
            margin: const EdgeInsets.symmetric(horizontal: 16),
            padding: const EdgeInsets.all(16),
            width: double.infinity,
            decoration: BoxDecoration(
              color: const Color(0xFF087E8B),
              borderRadius: BorderRadius.circular(12),
            ),
            child: const Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Dealer Special Pricing',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                SizedBox(height: 5),
                Text(
                  'Enjoy 10% demo discount on listed products',
                  style: TextStyle(color: Colors.white),
                ),
              ],
            ),
          ),
          const Padding(
            padding: EdgeInsets.all(16),
            child: Align(
              alignment: Alignment.centerLeft,
              child: Text(
                'Wholesale Product Catalogue',
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ),
          Expanded(
            child: filteredProducts.isEmpty
                ? const Center(child: Text('No products found'))
                : ListView.builder(
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    itemCount: filteredProducts.length,
                    itemBuilder: (context, index) {
                      final product = filteredProducts[index];
                      final originalPrice = getPrice(product.price);
                      final dealerPrice = wholesalePrice(product);

                      return Card(
                        margin: const EdgeInsets.only(bottom: 12),
                        child: ListTile(
                          contentPadding: const EdgeInsets.all(12),
                          leading: CircleAvatar(
                            backgroundColor: const Color(0xFFE0F2F1),
                            child: Icon(
                              product.icon,
                              color: const Color(0xFF087E8B),
                            ),
                          ),
                          title: Text(
                            product.name,
                            style: const TextStyle(
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          subtitle: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              const SizedBox(height: 5),
                              Text(
                                productCategories[product.id] ?? 'General',
                              ),
                              Text(
                                'Retail: ${formatPrice(originalPrice)}',
                                style: const TextStyle(
                                  decoration: TextDecoration.lineThrough,
                                  color: Colors.grey,
                                ),
                              ),
                              Text(
                                'Wholesale: ${formatPrice(dealerPrice)}',
                                style: const TextStyle(
                                  color: Color(0xFF087E8B),
                                  fontWeight: FontWeight.bold,
                                  fontSize: 16,
                                ),
                              ),
                              const Text(
                                '10% Dealer Discount',
                                style: TextStyle(
                                  color: Colors.green,
                                  fontSize: 12,
                                ),
                              ),
                              const SizedBox(height: 8),
                              Row(
                                children: [
                                  OutlinedButton(
                                    onPressed: () =>
                                        showProductDetails(product),
                                    child: const Text('View Details'),
                                  ),
                                  const SizedBox(width: 8),
                                  ElevatedButton.icon(
                                    onPressed: () => addToCart(product),
                                    icon: const Icon(
                                      Icons.add_shopping_cart,
                                      size: 18,
                                    ),
                                    label: const Text('Add'),
                                    style: ElevatedButton.styleFrom(
                                      backgroundColor:
                                          const Color(0xFF087E8B),
                                      foregroundColor: Colors.white,
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ),
                      );
                    },
                  ),
          ),
        ],
      ),
    );
  }
}

// ==================================================
// DEALER CART PAGE
// ==================================================

class DealerCartPage extends StatefulWidget {
  final Map<int, int> cart;
  final double Function(Product) getWholesalePrice;
  final String Function(double) formatPrice;
  final VoidCallback onCartChanged;
  final VoidCallback onOrderPlaced;

  const DealerCartPage({
    super.key,
    required this.cart,
    required this.getWholesalePrice,
    required this.formatPrice,
    required this.onCartChanged,
    required this.onOrderPlaced,
  });

  @override
  State<DealerCartPage> createState() => _DealerCartPageState();
}

class _DealerCartPageState extends State<DealerCartPage> {
  List<Product> get cartProducts {
    return products
        .where((product) => widget.cart.containsKey(product.id))
        .toList();
  }

  double get total {
    double amount = 0;

    for (final product in cartProducts) {
      amount += widget.getWholesalePrice(product) *
          (widget.cart[product.id] ?? 0);
    }

    return amount;
  }

  void changeQuantity(Product product, int change) {
    setState(() {
      final quantity = (widget.cart[product.id] ?? 0) + change;

      if (quantity <= 0) {
        widget.cart.remove(product.id);
      } else {
        widget.cart[product.id] = quantity;
      }
    });

    widget.onCartChanged();
  }

  @override
  Widget build(BuildContext context) {
    final items = cartProducts;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Dealer Cart'),
        backgroundColor: const Color(0xFF087E8B),
        foregroundColor: Colors.white,
      ),
      body: items.isEmpty
          ? const Center(
              child: Text(
                'Your cart is empty',
                style: TextStyle(fontSize: 18),
              ),
            )
          : Column(
              children: [
                Expanded(
                  child: ListView.builder(
                    padding: const EdgeInsets.all(12),
                    itemCount: items.length,
                    itemBuilder: (context, index) {
                      final product = items[index];
                      final quantity = widget.cart[product.id] ?? 0;
                      final price = widget.getWholesalePrice(product);

                      return Card(
                        child: Padding(
                          padding: const EdgeInsets.all(12),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                product.name,
                                style: const TextStyle(
                                  fontWeight: FontWeight.bold,
                                  fontSize: 16,
                                ),
                              ),
                              const SizedBox(height: 6),
                              Text(
                                'Dealer price: ${widget.formatPrice(price)}',
                              ),
                              const SizedBox(height: 8),
                              Row(
                                children: [
                                  IconButton(
                                    onPressed: () =>
                                        changeQuantity(product, -1),
                                    icon: const Icon(Icons.remove_circle),
                                  ),
                                  Text(
                                    '$quantity',
                                    style: const TextStyle(fontSize: 16),
                                  ),
                                  IconButton(
                                    onPressed: () =>
                                        changeQuantity(product, 1),
                                    icon: const Icon(Icons.add_circle),
                                  ),
                                  const Spacer(),
                                  Text(
                                    widget.formatPrice(price * quantity),
                                    style: const TextStyle(
                                      fontWeight: FontWeight.bold,
                                      color: Color(0xFF087E8B),
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ),
                      );
                    },
                  ),
                ),
                Container(
                  padding: const EdgeInsets.all(16),
                  decoration: const BoxDecoration(
                    color: Colors.white,
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black12,
                        blurRadius: 5,
                      ),
                    ],
                  ),
                  child: Column(
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          const Text(
                            'Wholesale Total',
                            style: TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          Text(
                            widget.formatPrice(total),
                            style: const TextStyle(
                              fontSize: 20,
                              fontWeight: FontWeight.bold,
                              color: Color(0xFF087E8B),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 12),
                      SizedBox(
                        width: double.infinity,
                        child: ElevatedButton(
                          onPressed: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (_) => DealerCheckoutPage(
                                  cart: widget.cart,
                                  getWholesalePrice:
                                      widget.getWholesalePrice,
                                  formatPrice: widget.formatPrice,
                                  onOrderPlaced: widget.onOrderPlaced,
                                ),
                              ),
                            );
                          },
                          style: ElevatedButton.styleFrom(
                            backgroundColor: const Color(0xFF087E8B),
                            foregroundColor: Colors.white,
                            padding: const EdgeInsets.all(14),
                          ),
                          child: const Text('Proceed to Checkout'),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
    );
  }
}

// ==================================================
// DEALER CHECKOUT PAGE
// ==================================================

class DealerCheckoutPage extends StatefulWidget {
  final Map<int, int> cart;
  final double Function(Product) getWholesalePrice;
  final String Function(double) formatPrice;
  final VoidCallback onOrderPlaced;

  const DealerCheckoutPage({
    super.key,
    required this.cart,
    required this.getWholesalePrice,
    required this.formatPrice,
    required this.onOrderPlaced,
  });

  @override
  State<DealerCheckoutPage> createState() =>
      _DealerCheckoutPageState();
}

class _DealerCheckoutPageState extends State<DealerCheckoutPage> {
  final phoneController = TextEditingController();
  final addressController = TextEditingController();

  bool isLoading = false;

  double get total {
    double amount = 0;

    for (final product in products) {
      final quantity = widget.cart[product.id] ?? 0;
      amount += widget.getWholesalePrice(product) * quantity;
    }

    return amount;
  }

  Future<void> placeDealerOrder() async {
    if (phoneController.text.trim().isEmpty ||
        addressController.text.trim().isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Please enter phone number and address'),
        ),
      );
      return;
    }

    final user = FirebaseAuth.instance.currentUser;

    if (user == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Please login again')),
      );
      return;
    }

    setState(() => isLoading = true);

    try {
      final orderItems = products
          .where((product) => widget.cart.containsKey(product.id))
          .map((product) {
        final quantity = widget.cart[product.id] ?? 0;
        final price = widget.getWholesalePrice(product);

        return {
          'productId': product.id,
          'productName': product.name,
          'price': price,
          'quantity': quantity,
          'subtotal': price * quantity,
          'description': product.description,
        };
      }).toList();

      await FirebaseFirestore.instance.collection('orders').add({
        'dealerId': user.uid,
        'dealerEmail': user.email,
        'dealerName': user.displayName ?? 'AquaPure Dealer',
        'customerId': user.uid,
        'customerEmail': user.email,
        'customerName': 'Dealer Order - ${user.displayName ?? 'Dealer'}',
        'phone': phoneController.text.trim(),
        'address': addressController.text.trim(),
        'items': orderItems,
        'total': total,
        'status': 'Pending',
        'createdAt': FieldValue.serverTimestamp(),
      });

      widget.onOrderPlaced();

      if (!mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Dealer order placed successfully!'),
          backgroundColor: Colors.green,
        ),
      );

      Navigator.of(context).popUntil((route) => route.isFirst);
    } catch (e) {
      if (!mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Order failed: $e'),
          backgroundColor: Colors.red,
        ),
      );
    } finally {
      if (mounted) {
        setState(() => isLoading = false);
      }
    }
  }

  @override
  void dispose() {
    phoneController.dispose();
    addressController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Dealer Checkout'),
        backgroundColor: const Color(0xFF087E8B),
        foregroundColor: Colors.white,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Delivery Details',
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 18),
            TextField(
              controller: phoneController,
              keyboardType: TextInputType.phone,
              decoration: const InputDecoration(
                labelText: 'Phone Number',
                border: OutlineInputBorder(),
                prefixIcon: Icon(Icons.phone),
              ),
            ),
            const SizedBox(height: 16),
            TextField(
              controller: addressController,
              maxLines: 3,
              decoration: const InputDecoration(
                labelText: 'Delivery Address',
                border: OutlineInputBorder(),
                prefixIcon: Icon(Icons.location_on),
              ),
            ),
            const SizedBox(height: 25),
            const Text(
              'Order Summary',
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 10),
            ...products
                .where((product) => widget.cart.containsKey(product.id))
                .map((product) {
              final quantity = widget.cart[product.id] ?? 0;
              final subtotal =
                  widget.getWholesalePrice(product) * quantity;

              return ListTile(
                contentPadding: EdgeInsets.zero,
                title: Text(product.name),
                subtitle: Text('Quantity: $quantity'),
                trailing: Text(widget.formatPrice(subtotal)),
              );
            }),
            const Divider(),
            ListTile(
              contentPadding: EdgeInsets.zero,
              title: const Text(
                'Total Amount',
                style: TextStyle(fontWeight: FontWeight.bold),
              ),
              trailing: Text(
                widget.formatPrice(total),
                style: const TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 18,
                  color: Color(0xFF087E8B),
                ),
              ),
            ),
            const SizedBox(height: 20),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: isLoading ? null : placeDealerOrder,
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF087E8B),
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.all(15),
                ),
                child: isLoading
                    ? const CircularProgressIndicator(
                        color: Colors.white,
                      )
                    : const Text(
                        'Place Dealer Order',
                        style: TextStyle(fontSize: 16),
                      ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// ==================================================
// DEALER ORDER HISTORY PAGE
// ==================================================

class DealerOrderHistoryPage extends StatelessWidget {
  const DealerOrderHistoryPage({super.key});

  Color statusColor(String status) {
    switch (status) {
      case 'Confirmed':
        return Colors.blue;
      case 'Shipped':
        return Colors.deepPurple;
      case 'Delivered':
        return Colors.green;
      case 'Cancelled':
        return Colors.red;
      default:
        return Colors.orange;
    }
  }

  String formatDate(dynamic value) {
    if (value is Timestamp) {
      final date = value.toDate();

      return '${date.day.toString().padLeft(2, '0')}/'
          '${date.month.toString().padLeft(2, '0')}/'
          '${date.year}';
    }

    return 'Date unavailable';
  }

  @override
  Widget build(BuildContext context) {
    final user = FirebaseAuth.instance.currentUser;

    if (user == null) {
      return const Scaffold(
        body: Center(
          child: Text('Please login again'),
        ),
      );
    }

    return Scaffold(
      backgroundColor: const Color(0xFFF5F8FA),
      appBar: AppBar(
        title: const Text('My Dealer Orders'),
        backgroundColor: const Color(0xFF087E8B),
        foregroundColor: Colors.white,
      ),
      body: StreamBuilder<QuerySnapshot>(
        stream: FirebaseFirestore.instance
            .collection('orders')
            .where('dealerId', isEqualTo: user.uid)
            .snapshots(),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(
              child: CircularProgressIndicator(),
            );
          }

          if (snapshot.hasError) {
            return Center(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Text('Error loading orders: ${snapshot.error}'),
              ),
            );
          }

          if (!snapshot.hasData || snapshot.data!.docs.isEmpty) {
            return const Center(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(
                    Icons.receipt_long,
                    size: 65,
                    color: Colors.grey,
                  ),
                  SizedBox(height: 12),
                  Text(
                    'No orders found',
                    style: TextStyle(fontSize: 18),
                  ),
                ],
              ),
            );
          }

          final orders = snapshot.data!.docs.toList();

          orders.sort((a, b) {
            final aData = a.data() as Map<String, dynamic>;
            final bData = b.data() as Map<String, dynamic>;

            final aDate = aData['createdAt'];
            final bDate = bData['createdAt'];

            final aTime = aDate is Timestamp
                ? aDate.millisecondsSinceEpoch
                : 0;

            final bTime = bDate is Timestamp
                ? bDate.millisecondsSinceEpoch
                : 0;

            return bTime.compareTo(aTime);
          });

          return ListView.builder(
            padding: const EdgeInsets.all(12),
            itemCount: orders.length,
            itemBuilder: (context, index) {
              final order = orders[index];
              final data = order.data() as Map<String, dynamic>;

              final status = data['status'] ?? 'Pending';
              final items = data['items'] as List<dynamic>? ?? [];
              final total =
                  (data['total'] as num?)?.toDouble() ?? 0;

              return Card(
                margin: const EdgeInsets.only(bottom: 14),
                child: Padding(
                  padding: const EdgeInsets.all(15),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        mainAxisAlignment:
                            MainAxisAlignment.spaceBetween,
                        children: [
                          const Text(
                            'Order Details',
                            style: TextStyle(
                              fontWeight: FontWeight.bold,
                              fontSize: 17,
                            ),
                          ),
                          Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 10,
                              vertical: 6,
                            ),
                            decoration: BoxDecoration(
                              color: statusColor(status).withAlpha(25),
                              borderRadius: BorderRadius.circular(20),
                            ),
                            child: Text(
                              status,
                              style: TextStyle(
                                color: statusColor(status),
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 8),
                      Text('Order ID: ${order.id}'),
                      Text('Date: ${formatDate(data['createdAt'])}'),
                      const Divider(height: 22),
                      const Text(
                        'Products',
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      ...items.map((item) {
                        final itemData =
                            item as Map<String, dynamic>;

                        final name = itemData['productName'] ??
                            itemData['name'] ??
                            'Product';

                        final quantity =
                            (itemData['quantity'] as num?)?.toInt() ?? 1;

                        final price =
                            (itemData['price'] as num?)?.toDouble() ?? 0;

                        return Padding(
                          padding: const EdgeInsets.symmetric(
                            vertical: 5,
                          ),
                          child: Row(
                            children: [
                              Expanded(
                                child: Text('$name × $quantity'),
                              ),
                              Text(
                                '₹${(price * quantity).toStringAsFixed(0)}',
                              ),
                            ],
                          ),
                        );
                      }),
                      const Divider(height: 22),
                      Row(
                        mainAxisAlignment:
                            MainAxisAlignment.spaceBetween,
                        children: [
                          const Text(
                            'Total Amount',
                            style: TextStyle(
                              fontWeight: FontWeight.bold,
                              fontSize: 16,
                            ),
                          ),
                          Text(
                            '₹${total.toStringAsFixed(0)}',
                            style: const TextStyle(
                              fontWeight: FontWeight.bold,
                              fontSize: 18,
                              color: Color(0xFF087E8B),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 8),
                      Text(
                        'Delivery Address: ${data['address'] ?? 'Not available'}',
                      ),
                    ],
                  ),
                ),
              );
            },
          );
        },
      ),
    );
  }
}
