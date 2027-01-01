
import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class OrderHistoryPage extends StatelessWidget {
  const OrderHistoryPage({super.key});

  @override
  Widget build(BuildContext context) {
    final user = FirebaseAuth.instance.currentUser;

    return Scaffold(
      backgroundColor: const Color(0xFFF5F8FA),
      appBar: AppBar(
        title: const Text(
          'My Orders',
          style: TextStyle(
            color: Color(0xFF087E8B),
            fontWeight: FontWeight.bold,
          ),
        ),
        backgroundColor: Colors.white,
        foregroundColor: const Color(0xFF087E8B),
        elevation: 0,
      ),
      body: user == null
          ? const Center(
              child: Text('Please login to view your orders'),
            )
          : StreamBuilder<QuerySnapshot<Map<String, dynamic>>>(
              stream: FirebaseFirestore.instance
                  .collection('orders')
                  .where('customerId', isEqualTo: user.uid)
                  .snapshots(),
              builder: (context, snapshot) {
                if (snapshot.hasError) {
                  return const Center(
                    child: Text(
                      'Unable to load orders. Please try again.',
                    ),
                  );
                }

                if (snapshot.connectionState ==
                    ConnectionState.waiting) {
                  return const Center(
                    child: CircularProgressIndicator(
                      color: Color(0xFF087E8B),
                    ),
                  );
                }

                final orders = snapshot.data?.docs ?? [];

                if (orders.isEmpty) {
                  return const Center(
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(
                          Icons.shopping_bag_outlined,
                          size: 65,
                          color: Colors.grey,
                        ),
                        SizedBox(height: 12),
                        Text(
                          'No orders found',
                          style: TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        SizedBox(height: 6),
                        Text(
                          'Your orders will appear here.',
                          style: TextStyle(color: Colors.grey),
                        ),
                      ],
                    ),
                  );
                }

                return ListView.builder(
                  padding: const EdgeInsets.all(16),
                  itemCount: orders.length,
                  itemBuilder: (context, index) {
                    final order = orders[index].data();
                    final orderId = orders[index].id;

                    final items =
                        order['items'] as List<dynamic>? ?? [];

                    final status =
                        order['status']?.toString() ?? 'Pending';

                    final total =
                        (order['total'] as num?)?.toDouble() ?? 0;

                    return InkWell(
                      borderRadius: BorderRadius.circular(12),
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => OrderDetailsPage(
                              orderId: orderId,
                              order: order,
                            ),
                          ),
                        );
                      },
                      child: Card(
                        color: Colors.white,
                        margin: const EdgeInsets.only(bottom: 16),
                        elevation: 2,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Padding(
                          padding: const EdgeInsets.all(16),
                          child: Column(
                            crossAxisAlignment:
                                CrossAxisAlignment.start,
                            children: [
                              Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  const Text(
                                    'Order Details',
                                    style: TextStyle(
                                      fontSize: 17,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                  Container(
                                    padding: const EdgeInsets.symmetric(
                                      horizontal: 12,
                                      vertical: 6,
                                    ),
                                    decoration: BoxDecoration(
                                      color: status == 'Delivered'
                                    ? Colors.green.shade100
                                    : status == 'Cancelled'
                                        ? Colors.red.shade100
                                        : status == 'Shipped'
                                            ? Colors.blue.shade100
                                            : status == 'Confirmed'
                                                ? Colors.teal.shade100
                                                : Colors.orange.shade100,
                                      borderRadius:
                                          BorderRadius.circular(20),
                                    ),
                                    child: Text(
                                      status,
                                      style: TextStyle(
                                        color: status == 'Delivered'
                                    ? Colors.green.shade800
                                    : status == 'Cancelled'
                                        ? Colors.red.shade800
                                        : status == 'Shipped'
                                            ? Colors.blue.shade800
                                            : status == 'Confirmed'
                                                ? Colors.teal.shade800
                                                : Colors.orange.shade800,
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                              const Divider(height: 24),
                              Text(
                                'Customer: ${order['customerName'] ?? 'N/A'}',
                              ),
                              const SizedBox(height: 8),
                              Text(
                                'Phone: ${order['phone'] ?? 'N/A'}',
                              ),
                              const SizedBox(height: 8),
                              Text(
                                'Address: ${order['address'] ?? 'N/A'}',
                              ),
                              const SizedBox(height: 12),
                              const Text(
                                'Products',
                                style: TextStyle(
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                              const SizedBox(height: 8),
                              ...items.map((item) {
                                final product =
                                    Map<String, dynamic>.from(
                                  item as Map,
                                );

                                final price =
                                    (product['price'] as num?)
                                            ?.toDouble() ??
                                        0;

                                return Padding(
                                  padding:
                                      const EdgeInsets.only(bottom: 6),
                                  child: Row(
                                    mainAxisAlignment:
                                        MainAxisAlignment.spaceBetween,
                                    children: [
                                      Expanded(
                                        child: Text(
                                          product['productName']
                                                  ?.toString() ??
                                              'Product',
                                        ),
                                      ),
                                      Text(
                                        '₹${price.toStringAsFixed(0)}',
                                        style: const TextStyle(
                                          fontWeight: FontWeight.w500,
                                        ),
                                      ),
                                    ],
                                  ),
                                );
                              }),
                              const Divider(height: 24),
                              Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  const Text(
                                    'Total Amount',
                                    style: TextStyle(
                                      fontSize: 16,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                  Text(
                                    '₹${total.toStringAsFixed(0)}',
                                    style: const TextStyle(
                                      fontSize: 18,
                                      color: Color(0xFF087E8B),
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                ],
                              ),
                              const SizedBox(height: 8),
                              const Align(
                                alignment: Alignment.centerRight,
                                child: Text(
                                  'Tap to view full details →',
                                  style: TextStyle(
                                    color: Color(0xFF087E8B),
                                    fontSize: 12,
                                  ),
                                ),
                              ),
                            ],
                          ),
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

class OrderDetailsPage extends StatelessWidget {
  final String orderId;
  final Map<String, dynamic> order;

  const OrderDetailsPage({
    super.key,
    required this.orderId,
    required this.order,
  });

  @override
  Widget build(BuildContext context) {
    final items = order['items'] as List<dynamic>? ?? [];

    final status = order['status']?.toString() ?? 'Pending';

    final total =
        (order['total'] as num?)?.toDouble() ?? 0;

    final createdAt = order['createdAt'];

    final orderDate =
        createdAt is Timestamp ? createdAt.toDate() : null;

    return Scaffold(
      backgroundColor: const Color(0xFFF5F8FA),
      appBar: AppBar(
        title: const Text('Order Details'),
        backgroundColor: Colors.white,
        foregroundColor: const Color(0xFF087E8B),
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Card(
            color: Colors.white,
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Order Information',
                    style: TextStyle(
                      fontSize: 19,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const Divider(height: 24),
                  SelectableText('Order ID: $orderId'),
                  const SizedBox(height: 12),
                  Text(
                    'Order Date: ${orderDate != null ? '${orderDate.day}/${orderDate.month}/${orderDate.year}' : 'Not available'}',
                  ),
                  const SizedBox(height: 12),
                  Row(
                    children: [
                      const Text('Status: '),
                      Text(
                        status,
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          color: status == 'Delivered'
    ? Colors.green.shade800
    : status == 'Cancelled'
        ? Colors.red.shade800
        : status == 'Shipped'
            ? Colors.blue.shade800
            : status == 'Confirmed'
                ? Colors.teal.shade800
                : Colors.orange.shade800,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 12),
          Card(
            color: Colors.white,
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Customer Information',
                    style: TextStyle(
                      fontSize: 19,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const Divider(height: 24),
                  Text(
                    'Name: ${order['customerName'] ?? 'N/A'}',
                  ),
                  const SizedBox(height: 10),
                  Text(
                    'Email: ${order['customerEmail'] ?? 'N/A'}',
                  ),
                  const SizedBox(height: 10),
                  Text(
                    'Phone: ${order['phone'] ?? 'N/A'}',
                  ),
                  const SizedBox(height: 10),
                  Text(
                    'Address: ${order['address'] ?? 'N/A'}',
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 12),
          Card(
            color: Colors.white,
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Ordered Products',
                    style: TextStyle(
                      fontSize: 19,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const Divider(height: 24),
                  ...items.map((item) {
                    final product =
                        Map<String, dynamic>.from(item as Map);

                    final price =
                        (product['price'] as num?)?.toDouble() ?? 0;

                    return Padding(
                      padding:
                          const EdgeInsets.only(bottom: 12),
                      child: Row(
                        mainAxisAlignment:
                            MainAxisAlignment.spaceBetween,
                        children: [
                          Expanded(
                            child: Text(
                              product['productName']
                                      ?.toString() ??
                                  'Product',
                            ),
                          ),
                          Text(
                            '₹${price.toStringAsFixed(0)}',
                          ),
                        ],
                      ),
                    );
                  }),
                  const Divider(height: 24),
                  Row(
                    mainAxisAlignment:
                        MainAxisAlignment.spaceBetween,
                    children: [
                      const Text(
                        'Total Amount',
                        style: TextStyle(
                          fontSize: 17,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      Text(
                        '₹${total.toStringAsFixed(0)}',
                        style: const TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                          color: Color(0xFF087E8B),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
