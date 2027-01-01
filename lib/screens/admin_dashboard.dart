
import 'package:firebase_auth/firebase_auth.dart';
import 'login_screen.dart';
import 'customer_dashboard.dart';
import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class AdminDashboard extends StatelessWidget {
  const AdminDashboard({super.key});

  final List<String> orderStatuses = const [
    'Pending',
    'Confirmed',
    'Shipped',
    'Delivered',
    'Cancelled',
  ];

  final List<String> serviceStatuses = const [
    'Pending',
    'Confirmed',
    'Completed',
    'Cancelled',
  ];

  Future<void> logout(BuildContext context) async {
    await FirebaseAuth.instance.signOut();

    if (!context.mounted) return;

    Navigator.of(context).pushAndRemoveUntil(
      MaterialPageRoute(
        builder: (_) => LoginScreen(
          dashboardBuilder: () => const CustomerDashboard(),
        ),
      ),
      (route) => false,
    );
  }

  Future<void> updateOrderStatus(
    BuildContext context,
    DocumentReference orderRef,
    String newStatus,
  ) async {
    try {
      await orderRef.update({'status': newStatus});

      if (!context.mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Order status updated to $newStatus')),
      );
    } catch (e) {
      if (!context.mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Update failed: $e')),
      );
    }
  }

  Future<void> updateServiceStatus(
    BuildContext context,
    DocumentReference serviceRef,
    String newStatus,
  ) async {
    try {
      await serviceRef.update({'status': newStatus});

      if (!context.mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Service status updated to $newStatus'),
          backgroundColor: Colors.green,
        ),
      );
    } catch (e) {
      if (!context.mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Service update failed: $e'),
          backgroundColor: Colors.red,
        ),
      );
    }
  }

  Color statusColor(String status) {
    switch (status) {
      case 'Delivered':
      case 'Completed':
        return Colors.green;
      case 'Cancelled':
        return Colors.red;
      case 'Shipped':
        return Colors.blue;
      case 'Confirmed':
        return Colors.teal;
      default:
        return Colors.orange;
    }
  }

  Widget summaryCard(
    String title,
    int count,
    Color color,
    IconData icon,
  ) {
    return Expanded(
      child: Card(
        elevation: 3,
        child: Padding(
          padding: const EdgeInsets.all(12),
          child: Column(
            children: [
              Icon(icon, color: color, size: 28),
              const SizedBox(height: 8),
              Text(
                '$count',
                style: TextStyle(
                  fontSize: 23,
                  fontWeight: FontWeight.bold,
                  color: color,
                ),
              ),
              Text(
                title,
                textAlign: TextAlign.center,
                style: const TextStyle(fontSize: 12),
              ),
            ],
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('AquaPure Admin Panel'),
        backgroundColor: Colors.deepPurple,
        foregroundColor: Colors.white,
        actions: [
          IconButton(
            icon: const Icon(Icons.logout),
            tooltip: 'Logout',
            onPressed: () => logout(context),
          ),
        ],
      ),
      body: StreamBuilder<QuerySnapshot>(
        stream: FirebaseFirestore.instance
            .collection('orders')
            .snapshots(),
        builder: (context, snapshot) {
          if (snapshot.hasError) {
            return Center(child: Text('Error: ${snapshot.error}'));
          }

          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }

          final orders = snapshot.data?.docs ?? [];

          int countStatus(String value) {
            return orders.where((order) {
              final data = order.data() as Map<String, dynamic>;
              return (data['status'] ?? 'Pending') == value;
            }).length;
          }

          return ListView(
            padding: const EdgeInsets.all(12),
            children: [
              const Text(
                'Dashboard Overview',
                style: TextStyle(
                  fontSize: 21,
                  fontWeight: FontWeight.bold,
                ),
              ),

              const SizedBox(height: 10),

              Row(
                children: [
                  summaryCard(
                    'Total Orders',
                    orders.length,
                    Colors.deepPurple,
                    Icons.shopping_bag,
                  ),
                  summaryCard(
                    'Pending',
                    countStatus('Pending'),
                    Colors.orange,
                    Icons.pending_actions,
                  ),
                  summaryCard(
                    'Delivered',
                    countStatus('Delivered'),
                    Colors.green,
                    Icons.check_circle,
                  ),
                ],
              ),

              const SizedBox(height: 15),

              const Text(
                'All Customer Orders',
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                ),
              ),

              const SizedBox(height: 10),

              if (orders.isEmpty)
                const Center(
                  child: Padding(
                    padding: EdgeInsets.all(20),
                    child: Text('No orders available'),
                  ),
                ),

              ...orders.map((orderDoc) {
                final data =
                    orderDoc.data() as Map<String, dynamic>;

                final status = data['status'] ?? 'Pending';

                final items = data['items'] is List
                    ? data['items'] as List
                    : [];

                final total = data['total'] ?? 0;

                return Card(
                  elevation: 3,
                  margin: const EdgeInsets.only(bottom: 15),
                  child: Padding(
                    padding: const EdgeInsets.all(15),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Order ID: ${orderDoc.id}',
                          style: const TextStyle(
                            fontWeight: FontWeight.bold,
                          ),
                        ),

                        const Divider(),

                        Text(
                          'Customer: ${data['customerName'] ?? 'N/A'}',
                        ),
                        Text(
                          'Email: ${data['customerEmail'] ?? 'N/A'}',
                        ),
                        Text('Phone: ${data['phone'] ?? 'N/A'}'),
                        Text('Address: ${data['address'] ?? 'N/A'}'),

                        const SizedBox(height: 12),

                        const Text(
                          'Ordered Products:',
                          style: TextStyle(fontWeight: FontWeight.bold),
                        ),

                        ...items.map((item) {
                          if (item is! Map) {
                            return const SizedBox.shrink();
                          }

                          return Padding(
                            padding: const EdgeInsets.symmetric(
                              vertical: 3,
                            ),
                            child: Text(
                              '${item['name'] ?? item['productName'] ?? 'Product'}'
                              ' | Qty: ${item['quantity'] ?? 1}'
                              ' | ${item['price'] ?? ''}',
                            ),
                          );
                        }),

                        const Divider(),

                        Text(
                          'Total: ₹$total',
                          style: const TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 17,
                            color: Colors.green,
                          ),
                        ),

                        const SizedBox(height: 12),

                        const Text(
                          'Update Order Status:',
                          style: TextStyle(fontWeight: FontWeight.bold),
                        ),

                        DropdownButton<String>(
                          isExpanded: true,
                          value: orderStatuses.contains(status)
                              ? status
                              : 'Pending',
                          items: orderStatuses.map((value) {
                            return DropdownMenuItem<String>(
                              value: value,
                              child: Text(
                                value,
                                style: TextStyle(
                                  color: statusColor(value),
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            );
                          }).toList(),
                          onChanged: (newStatus) {
                            if (newStatus == null) return;

                            updateOrderStatus(
                              context,
                              orderDoc.reference,
                              newStatus,
                            );
                          },
                        ),
                      ],
                    ),
                  ),
                );
              }),

              const Divider(height: 35, thickness: 2),

              const Text(
                'Customer Service Requests',
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                ),
              ),

              const SizedBox(height: 10),

              StreamBuilder<QuerySnapshot>(
                stream: FirebaseFirestore.instance
                    .collection('service_requests')
                    .snapshots(),
                builder: (context, serviceSnapshot) {
                  if (serviceSnapshot.hasError) {
                    return Padding(
                      padding: const EdgeInsets.all(12),
                      child: Text(
                        'Service loading error: ${serviceSnapshot.error}',
                      ),
                    );
                  }

                  if (serviceSnapshot.connectionState ==
                      ConnectionState.waiting) {
                    return const Padding(
                      padding: EdgeInsets.all(20),
                      child: Center(
                        child: CircularProgressIndicator(),
                      ),
                    );
                  }

                  final requests = serviceSnapshot.data?.docs ?? [];

                  if (requests.isEmpty) {
                    return const Padding(
                      padding: EdgeInsets.all(20),
                      child: Center(
                        child: Text('No service requests available'),
                      ),
                    );
                  }

                  return Column(
                    children: requests.map((requestDoc) {
                      final data =
                          requestDoc.data() as Map<String, dynamic>;

                      final status = data['status'] ?? 'Pending';

                      final preferredDate =
                          data['preferredDate'] as Timestamp?;

                      final dateText = preferredDate == null
                          ? 'Not selected'
                          : '${preferredDate.toDate().day}/'
                            '${preferredDate.toDate().month}/'
                            '${preferredDate.toDate().year}';

                      return Card(
                        elevation: 3,
                        margin: const EdgeInsets.only(bottom: 15),
                        child: Padding(
                          padding: const EdgeInsets.all(15),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                'Service ID: ${requestDoc.id}',
                                style: const TextStyle(
                                  fontWeight: FontWeight.bold,
                                ),
                              ),

                              const Divider(),

                              Text(
                                'Customer: ${data['customerName'] ?? 'N/A'}',
                              ),
                              Text(
                                'Email: ${data['customerEmail'] ?? 'N/A'}',
                              ),
                              Text('Phone: ${data['phone'] ?? 'N/A'}'),
                              Text('Address: ${data['address'] ?? 'N/A'}'),

                              const SizedBox(height: 8),

                              Text(
                                'Service Type: ${data['serviceType'] ?? 'N/A'}',
                                style: const TextStyle(
                                  fontWeight: FontWeight.bold,
                                ),
                              ),

                              Text('Preferred Date: $dateText'),

                              Text(
                                'Details: ${data['description'] ?? 'No additional details'}',
                              ),

                              const Divider(),

                              const Text(
                                'Update Service Status:',
                                style: TextStyle(
                                  fontWeight: FontWeight.bold,
                                ),
                              ),

                              DropdownButton<String>(
                                isExpanded: true,
                                value: serviceStatuses.contains(status)
                                    ? status
                                    : 'Pending',
                                items: serviceStatuses.map((value) {
                                  return DropdownMenuItem<String>(
                                    value: value,
                                    child: Text(
                                      value,
                                      style: TextStyle(
                                        color: statusColor(value),
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                  );
                                }).toList(),
                                onChanged: (newStatus) {
                                  if (newStatus == null) return;

                                  updateServiceStatus(
                                    context,
                                    requestDoc.reference,
                                    newStatus,
                                  );
                                },
                              ),
                            ],
                          ),
                        ),
                      );
                    }).toList(),
                  );
                },
              ),
            ],
          );
        },
      ),
    );
  }
}
