import 'package:razorpay_flutter/razorpay_flutter.dart';
import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

import 'firebase_options.dart';
import 'profile_screen.dart';
import 'order_history_screen.dart';
import 'screens/login_screen.dart';
import 'screens/service_booking_screen.dart'; 

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'AquaPure',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF087E8B),
        ),
        useMaterial3: true,
      ),
      home: LoginScreen(
  dashboardBuilder: () => const HomePage(),
),
    );
  }
}

// PRODUCT MODEL

class Product {
  final int id;
  final String name;
  final String description;
  final String price;
  final String details;
  final IconData icon;

  const Product({
    required this.id,
    required this.name,
    required this.description,
    required this.price,
    required this.details,
    required this.icon,
  });
}

const Map<int, String> productCategories = {
  1: 'RO Purifier',
  2: 'UV Purifier',
  3: 'RO Purifier',
  4: 'Home Use',
  5: 'RO Purifier',
  6: 'RO Purifier',
  7: 'RO Purifier',
  8: 'RO Purifier',
  9: 'RO Purifier',
  10: 'RO Purifier',
  11: 'RO Purifier',
  12: 'Home Use',
  13: 'Home Use',
  14: 'Home Use',
  15: 'Home Use',
  16: 'Home Use',
  17: 'RO Purifier',
  18: 'RO Purifier',
  19: 'Home Use',
  20: 'RO Purifier',
  21: 'UV Purifier',
  22: 'RO Purifier',
  23: 'RO Purifier',
  24: 'RO Purifier',
  25: 'Home Use',
  26: 'Home Use',
  27: 'RO Purifier',
  28: 'RO Purifier',
  29: 'RO Purifier',
  30: 'Home Use',
  31: 'Home Use',
  32: 'RO Purifier',
  33: 'Home Use',
  34: 'Home Use',
  35: 'UV Purifier',
  36: 'Home Use',
  37: 'RO Purifier',
  38: 'UV Purifier',
  39: 'Home Use',
  40: 'Home Use',
  41: 'RO Purifier',
  42: 'Home Use',
  43: 'Home Use',
  44: 'Home Use',
  45: 'Home Use',
  46: 'RO Purifier',
  47: 'UV Purifier',
  48: 'Home Use',
  49: 'RO Purifier',
  50: 'RO Purifier',
};
// SAMPLE PRODUCTS


const List<Product> products = [
  Product(
    id: 1,
    name: 'RO Water Purifier',
    description: '7 Stage Advanced Purification',
    price: '₹12,999',
    details: 'Advanced RO purification system with multiple filtration stages. Designed to help provide clean and safe drinking water for your home.',
    icon: Icons.water_drop,
  ),
  Product(
    id: 2,
    name: 'UV Water Purifier',
    description: 'Advanced UV Technology',
    price: '₹8,999',
    details: 'UV-based water purification system designed for effective water treatment and convenient everyday use.',
    icon: Icons.water,
  ),
  Product(
    id: 3,
    name: 'Copper Water Purifier',
    description: 'RO + UV + Copper Technology',
    price: '₹15,499',
    details: 'Multi-stage purification system with copper-infused water technology for modern homes.',
    icon: Icons.opacity,
  ),
  Product(
    id: 4,
    name: 'Smart Water Purifier',
    description: 'Smart Monitoring Technology',
    price: '₹18,999',
    details: 'Smart water purifier concept with advanced purification and convenient monitoring features.',
    icon: Icons.electric_bolt,
  ),
  Product(
    id: 5,
    name: 'Kent RO Classic',
    description: 'Multi-stage RO Purification',
    price: '₹10,999',
    details: 'Home water purifier with multi-stage filtration for everyday drinking water needs.',
    icon: Icons.water_drop,
  ),
  Product(
    id: 6,
    name: 'Aquaguard RO Plus',
    description: 'RO Water Treatment',
    price: '₹13,499',
    details: 'Modern RO purifier designed for convenient household water purification.',
    icon: Icons.water,
  ),
  Product(
    id: 7,
    name: 'Pureit Advanced RO',
    description: 'Advanced Filtration',
    price: '₹11,499',
    details: 'Multi-stage filtration system for household drinking water.',
    icon: Icons.opacity,
  ),
  Product(
    id: 8,
    name: 'Livpure Smart RO',
    description: 'Smart Water Technology',
    price: '₹16,999',
    details: 'Smart-style purifier with advanced water treatment features.',
    icon: Icons.electric_bolt,
  ),
  Product(
    id: 9,
    name: 'Wall Mount RO Purifier',
    description: 'Space Saving Design',
    price: '₹9,499',
    details: 'Compact wall-mounted water purifier suitable for modern kitchens.',
    icon: Icons.water_drop,
  ),
  Product(
    id: 10,
    name: 'Under Sink RO Purifier',
    description: 'Hidden Installation',
    price: '₹17,499',
    details: 'Under-sink purifier design to save kitchen counter space.',
    icon: Icons.water,
  ),
  Product(
    id: 11,
    name: 'Mineral RO Purifier',
    description: 'Mineral Enhancement',
    price: '₹14,999',
    details: 'RO purifier concept with a mineral enhancement stage.',
    icon: Icons.opacity,
  ),
  Product(
    id: 12,
    name: 'Alkaline Water Purifier',
    description: 'Alkaline Filtration',
    price: '₹19,499',
    details: 'Water purifier with an additional alkaline filtration stage.',
    icon: Icons.water_drop,
  ),
  Product(
    id: 13,
    name: 'Gravity Water Purifier',
    description: 'Non Electric Purification',
    price: '₹3,499',
    details: 'Non-electric gravity-based water purifier for everyday use.',
    icon: Icons.water,
  ),
  Product(
    id: 14,
    name: 'Stainless Steel Purifier',
    description: 'Durable Steel Body',
    price: '₹5,999',
    details: 'Durable stainless steel water purifier design.',
    icon: Icons.opacity,
  ),
  Product(
    id: 15,
    name: 'Portable Water Purifier',
    description: 'Travel Friendly',
    price: '₹2,999',
    details: 'Compact portable water purification solution for travel.',
    icon: Icons.water_drop,
  ),
  Product(
    id: 16,
    name: 'Hot and Cold Water Purifier',
    description: 'Hot and Cold Dispensing',
    price: '₹21,999',
    details: 'Water dispenser concept with hot and cold water options.',
    icon: Icons.thermostat,
  ),
  Product(
    id: 17,
    name: 'Commercial RO System',
    description: 'High Capacity Purification',
    price: '₹29,999',
    details: 'Higher-capacity RO system concept for commercial applications.',
    icon: Icons.business,
  ),
  Product(
    id: 18,
    name: 'Industrial RO System',
    description: 'Industrial Water Treatment',
    price: '₹49,999',
    details: 'Industrial water treatment system concept for larger requirements.',
    icon: Icons.factory,
  ),
  Product(
    id: 19,
    name: 'Table Top Water Purifier',
    description: 'Compact Table Design',
    price: '₹6,499',
    details: 'Compact tabletop purifier for convenient placement.',
    icon: Icons.water,
  ),
  Product(
    id: 20,
    name: 'Double RO Purifier',
    description: 'Dual RO Filtration',
    price: '₹18,499',
    details: 'Dual-stage RO purification system concept.',
    icon: Icons.water_drop,
  ),
  Product(
    id: 21,
    name: 'UV LED Water Purifier',
    description: 'UV LED Technology',
    price: '₹10,499',
    details: 'Water purifier concept using UV LED treatment technology.',
    icon: Icons.lightbulb,
  ),
  Product(
    id: 22,
    name: 'RO UV UF Purifier',
    description: 'Triple Purification',
    price: '₹16,499',
    details: 'Combined RO, UV and UF filtration system concept.',
    icon: Icons.opacity,
  ),
  Product(
    id: 23,
    name: 'Copper Alkaline Purifier',
    description: 'Copper and Alkaline',
    price: '₹20,499',
    details: 'Purifier concept combining copper and alkaline filtration stages.',
    icon: Icons.water_drop,
  ),
  Product(
    id: 24,
    name: 'Digital RO Purifier',
    description: 'Digital Display',
    price: '₹17,999',
    details: 'Digital display-based purifier concept for convenient monitoring.',
    icon: Icons.monitor,
  ),
  Product(
    id: 25,
    name: 'Touch Screen Purifier',
    description: 'Touch Control Panel',
    price: '₹22,499',
    details: 'Modern purifier concept featuring a touch control interface.',
    icon: Icons.touch_app,
  ),
  Product(
    id: 26,
    name: 'Family RO Purifier',
    description: 'Home Use Model',
    price: '₹13,999',
    details: 'Household purifier concept designed for family water requirements.',
    icon: Icons.family_restroom,
  ),
  Product(
    id: 27,
    name: 'Premium RO Purifier',
    description: 'Premium Filtration',
    price: '₹24,999',
    details: 'Premium water purifier concept with multiple filtration stages.',
    icon: Icons.workspace_premium,
  ),
  Product(
    id: 28,
    name: 'Mini RO Purifier',
    description: 'Compact Water Treatment',
    price: '₹7,499',
    details: 'Compact RO purifier concept for smaller spaces.',
    icon: Icons.water,
  ),
  Product(
    id: 29,
    name: 'Tankless RO Purifier',
    description: 'Tankless Design',
    price: '₹26,999',
    details: 'Tankless water purifier concept with a compact design.',
    icon: Icons.water_drop,
  ),
  Product(
    id: 30,
    name: 'Dual Outlet Purifier',
    description: 'Two Water Outlets',
    price: '₹19,999',
    details: 'Purifier concept featuring two separate water dispensing outlets.',
    icon: Icons.opacity,
  ),
  Product(
    id: 31,
    name: 'Office RO Purifier',
    description: 'Office Use Model',
    price: '₹23,999',
    details: 'Water purifier concept designed for office environments.',
    icon: Icons.work,
  ),
  Product(
    id: 32,
    name: 'Restaurant RO System',
    description: 'Commercial Kitchen Use',
    price: '₹32,999',
    details: 'Commercial water purification system concept for restaurant use.',
    icon: Icons.restaurant,
  ),
  Product(
    id: 33,
    name: 'School Water Purifier',
    description: 'Institutional Use',
    price: '₹27,999',
    details: 'Higher-capacity purifier concept for educational institutions.',
    icon: Icons.school,
  ),
  Product(
    id: 34,
    name: 'Copper Tank Purifier',
    description: 'Copper Storage Tank',
    price: '₹16,999',
    details: 'Water purifier concept featuring a copper storage tank.',
    icon: Icons.water,
  ),
  Product(
    id: 35,
    name: 'UV UF Water Purifier',
    description: 'UV and UF Technology',
    price: '₹9,999',
    details: 'Water treatment concept combining UV and UF filtration.',
    icon: Icons.opacity,
  ),
  Product(
    id: 36,
    name: 'Mineral Plus Purifier',
    description: 'Mineral Filter Technology',
    price: '₹14,499',
    details: 'Purifier concept with an additional mineral filter.',
    icon: Icons.water_drop,
  ),
  Product(
    id: 37,
    name: 'Digital Copper RO',
    description: 'Digital Copper Technology',
    price: '₹21,499',
    details: 'RO purifier concept with copper filtration and digital monitoring.',
    icon: Icons.electric_bolt,
  ),
  Product(
    id: 38,
    name: 'Premium UV Purifier',
    description: 'Premium UV Treatment',
    price: '₹12,499',
    details: 'Premium UV-based water treatment concept.',
    icon: Icons.water,
  ),
  Product(
    id: 39,
    name: 'Kitchen RO Purifier',
    description: 'Kitchen Friendly Design',
    price: '₹11,999',
    details: 'Compact purifier concept designed for kitchen installation.',
    icon: Icons.kitchen,
  ),
  Product(
    id: 40,
    name: 'Family Smart Purifier',
    description: 'Smart Home Water System',
    price: '₹25,499',
    details: 'Smart home water purifier concept for family use.',
    icon: Icons.home,
  ),
  Product(
    id: 41,
    name: 'Advanced RO Max',
    description: 'Advanced Multi Filtration',
    price: '₹18,999',
    details: 'Advanced multi-stage RO purifier concept.',
    icon: Icons.water_drop,
  ),
  Product(
    id: 42,
    name: 'Eco Water Purifier',
    description: 'Energy Efficient Design',
    price: '₹8,499',
    details: 'Compact water purifier concept with an energy-conscious design.',
    icon: Icons.eco,
  ),
  Product(
    id: 43,
    name: 'Crystal RO Purifier',
    description: 'Modern Transparent Design',
    price: '₹15,999',
    details: 'Modern purifier concept with a stylish exterior design.',
    icon: Icons.opacity,
  ),
  Product(
    id: 44,
    name: 'Aqua Fresh Purifier',
    description: 'Multi Layer Filtration',
    price: '₹10,999',
    details: 'Everyday household purifier concept with multi-layer filtration.',
    icon: Icons.water,
  ),
  Product(
    id: 45,
    name: 'Aqua Smart Plus',
    description: 'Smart Monitoring System',
    price: '₹19,499',
    details: 'Smart purifier concept with convenient monitoring features.',
    icon: Icons.electric_bolt,
  ),
  Product(
    id: 46,
    name: 'RO Maxx Purifier',
    description: 'High Performance RO',
    price: '₹17,499',
    details: 'High-performance RO purifier concept for household use.',
    icon: Icons.water_drop,
  ),
  Product(
    id: 47,
    name: 'UV Maxx Purifier',
    description: 'Enhanced UV Treatment',
    price: '₹11,499',
    details: 'UV water treatment concept for everyday purification.',
    icon: Icons.light_mode,
  ),
  Product(
    id: 48,
    name: 'Aqua Copper Plus',
    description: 'Copper Infusion Technology',
    price: '₹16,499',
    details: 'Purifier concept with copper-infused water technology.',
    icon: Icons.opacity,
  ),
  Product(
    id: 49,
    name: 'Aqua Premium RO',
    description: 'Premium Home Purifier',
    price: '₹22,999',
    details: 'Premium multi-stage water purifier concept for home use.',
    icon: Icons.workspace_premium,
  ),
  Product(
    id: 50,
    name: 'AquaPure Ultimate',
    description: 'Ultimate Multi Stage Purification',
    price: '₹27,999',
    details: 'AquaPure premium purifier concept with multiple water treatment stages.',
    icon: Icons.water_drop,
  ),
];
// PRODUCT IMAGE MAPPING

String getProductImage(Product product) {
  if ([2, 21, 35, 38, 47].contains(product.id)) {
    return 'assets/images/uv_purifier.png';
  }

  if ([3, 23, 34, 37, 48].contains(product.id)) {
    return 'assets/images/copper_purifier.png.avif';
  }

  return 'assets/images/ro_purifier.jpg';
}

// HOME PAGE

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final List<Product> cartItems = [];
final List<Product> wishlistItems = [];

String searchQuery = '';
String? selectedCategory;
String sortOrder = 'Default';

int get cartCount => cartItems.length;

  // ADD PRODUCT TO CART

  void addToCart(Product product) {
    setState(() {
      cartItems.add(product);
    });

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('${product.name} added to cart'),
        duration: const Duration(seconds: 2),
      ),
    );
  }
void toggleWishlist(Product product) {
  setState(() {
    if (wishlistItems.any((item) => item.id == product.id)) {
      wishlistItems.removeWhere((item) => item.id == product.id);
    } else {
      wishlistItems.add(product);
    }
  });
}
  // OPEN PRODUCT DETAILS

  void openProduct(Product product) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => ProductDetailsPage(
          product: product,
          onAddToCart: () => addToCart(product),
        ),
      ),
    );
  }

  // OPEN CART PAGE

  void openCart() {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => CartPage(
  cartItems: cartItems,
  onOrderPlaced: () {
    setState(() {
      cartItems.clear();
    });
  },
  onRemove: (product) {
    setState(() {
      cartItems.remove(product);
    });
  },
),
      ),
    );
  }
  void openWishlist() {
  Navigator.push(
    context,
    MaterialPageRoute(
      builder: (context) => WishlistPage(
  wishlistItems: wishlistItems,
  onRemove: toggleWishlist,
  onAddToCart: addToCart,
),
    ),
  );
}

  @override
Widget build(BuildContext context) {
  final filteredProducts = products.where((product) {
  final query = searchQuery.trim().toLowerCase();

  final matchesSearch =
      product.name.toLowerCase().contains(query) ||
      product.description.toLowerCase().contains(query);

  final matchesCategory = selectedCategory == null ||
      productCategories[product.id] == selectedCategory;

  return matchesSearch && matchesCategory;
}).toList();

int getPrice(Product product) {
  return int.parse(
    product.price.replaceAll(RegExp(r'[^0-9]'), ''),
  );
}

if (sortOrder == 'Low to High') {
  filteredProducts.sort((a, b) => getPrice(a).compareTo(getPrice(b)));
} else if (sortOrder == 'High to Low') {
  filteredProducts.sort((a, b) => getPrice(b).compareTo(getPrice(a)));
}

  return Scaffold(
      backgroundColor: const Color(0xFFF5F8FA),

      appBar: AppBar(
  backgroundColor: Colors.white,
  title: const Column(
  crossAxisAlignment: CrossAxisAlignment.start,
  mainAxisAlignment: MainAxisAlignment.center,
  children: [
    Text(
      "Nishark's AquaPure",
      style: TextStyle(
        color: Color(0xFF087E8B),
        fontSize: 18,
        fontWeight: FontWeight.bold,
      ),
    ),
    Text(
      'Pure Like a Soul',
      style: TextStyle(
        color: Colors.grey,
        fontSize: 11,
        fontWeight: FontWeight.w500,
      ),
    ),
  ],
),
  actions: [
    Stack(
      alignment: Alignment.center,
      children: [
        IconButton(
          onPressed: openWishlist,
          icon: const Icon(Icons.favorite_border),
        ),
        if (wishlistItems.isNotEmpty)
          Positioned(
            right: 5,
            top: 5,
            child: CircleAvatar(
              radius: 9,
              backgroundColor: Colors.red,
              child: Text(
                '${wishlistItems.length}',
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 10,
                ),
              ),
            ),
          ),
      ],
    ),
    Stack(
      alignment: Alignment.center,
      children: [
        IconButton(
          onPressed: openCart,
          icon: const Icon(Icons.shopping_cart_outlined),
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
                  fontSize: 10,
                ),
              ),
            ),
          ),
      ],
    ),
    IconButton(
      onPressed: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => ProfileScreen(),
          ),
        );
      },
      icon: const Icon(Icons.person_outline),
    ),
  ],
),


      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            StreamBuilder<DocumentSnapshot<Map<String, dynamic>>>(
  stream: FirebaseAuth.instance.currentUser == null
      ? null
      : FirebaseFirestore.instance
          .collection('users')
          .doc(FirebaseAuth.instance.currentUser!.uid)
          .snapshots(),
  builder: (context, snapshot) {
    String customerName = 'there';

    if (snapshot.hasData && snapshot.data!.exists) {
      final userData = snapshot.data!.data();
      final name = userData?['name']?.toString().trim();

      if (name != null && name.isNotEmpty) {
        customerName = name;
      }
    }

    return Text(
      'Welcome, $customerName!',
      style: const TextStyle(
        fontSize: 25,
        fontWeight: FontWeight.bold,
      ),
    );
  },
),
            const SizedBox(height: 5),

            const Text(
              'Find the perfect water purifier for your home.',
              style: TextStyle(color: Colors.grey),
            ),
            const SizedBox(height: 20),

            TextField(
  onChanged: (value) {
    setState(() {
      searchQuery = value;
    });
  },
  decoration: InputDecoration(
    hintText: 'Search water purifiers...',
    prefixIcon: const Icon(Icons.search),
    suffixIcon: searchQuery.isNotEmpty
        ? IconButton(
            icon: const Icon(Icons.close),
            onPressed: () {
              setState(() {
                searchQuery = '';
              });
            },
          )
        : null,
    filled: true,
    fillColor: Colors.white,
    border: OutlineInputBorder(
      borderRadius: BorderRadius.circular(12),
      borderSide: BorderSide.none,
    ),
  ),
),

            const SizedBox(height: 24),

            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: const Color(0xFF087E8B),
                borderRadius: BorderRadius.circular(16),
              ),
              child: const Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Pure Water, Healthy Life!',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  SizedBox(height: 8),
                  Text(
                    'Discover smart water purification solutions.',
                    style: TextStyle(color: Colors.white),
                  ),
                ],
              ),
            ),

                        const SizedBox(height: 25),

            // SERVICE BOOKING CARD
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(14),
                border: Border.all(
                  color: const Color(0xFF087E8B).withValues(alpha: 0.3),
                ),
              ),
              child: Row(
                children: [
                  const Icon(
                    Icons.build_circle,
                    color: Color(0xFF087E8B),
                    size: 42,
                  ),
                  const SizedBox(width: 12),
                  const Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Need Purifier Service?',
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 16,
                          ),
                        ),
                        SizedBox(height: 4),
                        Text(
                          'Book installation, repair or maintenance.',
                          style: TextStyle(
                            color: Colors.grey,
                            fontSize: 12,
                          ),
                        ),
                      ],
                    ),
                  ),
                  IconButton(
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => const ServiceBookingScreen(),
                        ),
                      );
                    },
                    icon: const Icon(
                      Icons.arrow_forward_ios,
                      color: Color(0xFF087E8B),
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 25),

            const Text(
              'Categories',
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 15),

            Row(
  mainAxisAlignment: MainAxisAlignment.spaceAround,
  children: [
    CategoryItem(
      icon: Icons.water_drop,
      name: 'RO Purifier',
      onTap: () {
        setState(() {
          selectedCategory =
              selectedCategory == 'RO Purifier' ? null : 'RO Purifier';
        });
      },
    ),
    CategoryItem(
      icon: Icons.filter_alt,
      name: 'UV Purifier',
      onTap: () {
        setState(() {
          selectedCategory =
              selectedCategory == 'UV Purifier' ? null : 'UV Purifier';
        });
      },
    ),
    CategoryItem(
      icon: Icons.home,
      name: 'Home Use',
      onTap: () {
        setState(() {
          selectedCategory =
              selectedCategory == 'Home Use' ? null : 'Home Use';
        });
      },
    ),
  ],
),

            const SizedBox(height: 25),

            Row(
  mainAxisAlignment: MainAxisAlignment.spaceBetween,
  children: [
    const Text(
      'Popular Products',
      style: TextStyle(
        fontSize: 20,
        fontWeight: FontWeight.bold,
      ),
    ),
    DropdownButton<String>(
      value: sortOrder,
      items: const [
        DropdownMenuItem(
          value: 'Default',
          child: Text('Default'),
        ),
        DropdownMenuItem(
          value: 'Low to High',
          child: Text('Price: Low to High'),
        ),
        DropdownMenuItem(
          value: 'High to Low',
          child: Text('Price: High to Low'),
        ),
      ],
      onChanged: (value) {
        setState(() {
          sortOrder = value!;
        });
      },
    ),
  ],
),

const SizedBox(height: 15),

            if (filteredProducts.isEmpty)
  const Center(
    child: Padding(
      padding: EdgeInsets.all(20),
      child: Text(
        'No products found!',
        style: TextStyle(
          color: Colors.grey,
          fontSize: 16,
        ),
      ),
    ),
  )
else
  ...filteredProducts.map(
  (product) => ProductCard(
    product: product,
    onViewDetails: () => openProduct(product),
    isWishlisted: wishlistItems.any(
      (item) => item.id == product.id,
    ),
    onToggleWishlist: () => toggleWishlist(product),
  ),
),
          ],
        ),
      ),
      
bottomNavigationBar: BottomNavigationBar(
  onTap: (index) {
    if (index == 1) {
      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (context) => const OrderHistoryPage(),
        ),
      );
    } else if (index == 2) {
      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (context) => ProfileScreen(),
        ),
      );
    }
  },
  selectedItemColor: const Color(0xFF087E8B),
  unselectedItemColor: Colors.grey,
  type: BottomNavigationBarType.fixed,
  items: const [
    BottomNavigationBarItem(
      icon: Icon(Icons.home),
      label: 'Home',
    ),
    BottomNavigationBarItem(
      icon: Icon(Icons.shopping_bag),
      label: 'Orders',
    ),
    BottomNavigationBarItem(
      icon: Icon(Icons.person),
      label: 'Profile',
    ),
  ],
      ),
    );
  }
}


// CATEGORY ITEM

// CATEGORY ITEM

class CategoryItem extends StatelessWidget {
  final IconData icon;
  final String name;
  final VoidCallback onTap;

  const CategoryItem({
    super.key,
    required this.icon,
    required this.name,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(12),
      child: Column(
        children: [
          CircleAvatar(
            radius: 28,
            backgroundColor: const Color(0xFFDDF3F3),
            child: Icon(
              icon,
              color: const Color(0xFF087E8B),
              size: 28,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            name,
            style: const TextStyle(fontSize: 12),
          ),
        ],
      ),
    );
  }
}

// PRODUCT CARD

class ProductCard extends StatelessWidget {
  final Product product;
  final VoidCallback onViewDetails;
  final bool isWishlisted;
  final VoidCallback onToggleWishlist;

  const ProductCard({
    super.key,
    required this.product,
    required this.onViewDetails,
    required this.isWishlisted,
    required this.onToggleWishlist,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      color: Colors.white,
      elevation: 1,
      margin: const EdgeInsets.only(bottom: 14),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(14),
      ),
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          children: [
            Row(
              children: [
                Container(
                  width: 90,
                  height: 100,
                  decoration: BoxDecoration(
                    color: const Color(0xFFDDF3F3),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Image.asset(
  getProductImage(product),
  fit: BoxFit.contain,
  errorBuilder: (context, error, stackTrace) {
    return Icon(
      product.icon,
      size: 48,
      color: const Color(0xFF087E8B),
    );
  },
),
                ),
                const SizedBox(width: 14),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Expanded(
                            child: Text(
                              product.name,
                              style: const TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                          IconButton(
                            onPressed: onToggleWishlist,
                            icon: Icon(
                              isWishlisted
                                  ? Icons.favorite
                                  : Icons.favorite_border,
                              color: isWishlisted
                                  ? Colors.red
                                  : Colors.grey,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 6),
                      Text(
                        product.description,
                        style: const TextStyle(
                          color: Colors.grey,
                          fontSize: 12,
                        ),
                      ),
                      const SizedBox(height: 8),
                      Text(
                        product.price,
                        style: const TextStyle(
                          fontSize: 17,
                          fontWeight: FontWeight.bold,
                          color: Color(0xFF087E8B),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
            const SizedBox(height: 10),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: onViewDetails,
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF087E8B),
                  foregroundColor: Colors.white,
                ),
                child: const Text('View Details'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
// PRODUCT DETAILS PAGE

class ProductDetailsPage extends StatelessWidget {
  final Product product;
  final VoidCallback onAddToCart;

  const ProductDetailsPage({
    super.key,
    required this.product,
    required this.onAddToCart,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F8FA),

      appBar: AppBar(
        title: const Text('Product Details'),
        backgroundColor: Colors.white,
      ),

      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              width: double.infinity,
              height: 230,
              decoration: BoxDecoration(
                color: const Color(0xFFDDF3F3),
                borderRadius: BorderRadius.circular(18),
              ),
              child: Image.asset(
  getProductImage(product),
  fit: BoxFit.contain,
  errorBuilder: (context, error, stackTrace) {
    return Icon(
      product.icon,
      size: 110,
      color: const Color(0xFF087E8B),
    );
  },
),
            ),

            const SizedBox(height: 24),

            Text(
              product.name,
              style: const TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 10),

            Text(
              product.price,
              style: const TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
                color: Color(0xFF087E8B),
              ),
            ),

            const SizedBox(height: 20),

            const Text(
              'Product Description',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 10),

            Text(
              product.details,
              style: const TextStyle(
                fontSize: 15,
                height: 1.5,
                color: Colors.black87,
              ),
            ),

            const SizedBox(height: 30),

            SizedBox(
              width: double.infinity,
              height: 50,
              child: ElevatedButton.icon(
                onPressed: () {
                  onAddToCart();
                  Navigator.pop(context);
                },
                icon: const Icon(Icons.shopping_cart),
                label: const Text('Add to Cart'),
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF087E8B),
                  foregroundColor: Colors.white,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}


// CART PAGE

class CartPage extends StatefulWidget {
  final List<Product> cartItems;
  final VoidCallback onOrderPlaced;
  final Function(Product) onRemove;

  const CartPage({
    super.key,
    required this.cartItems,
    required this.onOrderPlaced,
    required this.onRemove,
  });

  @override
  State<CartPage> createState() => _CartPageState();
}

class _CartPageState extends State<CartPage> {
  @override
  Widget build(BuildContext context) {
    final double total = widget.cartItems.fold(
      0.0,
      (sum, item) =>
          sum +
          double.parse(
            item.price.replaceAll('₹', '').replaceAll(',', ''),
          ),
    );

    return Scaffold(
      backgroundColor: const Color(0xFFF5F8FA),
      appBar: AppBar(
        title: const Text('My Cart'),
        backgroundColor: Colors.white,
      ),
      body: widget.cartItems.isEmpty
          ? const Center(
              child: Text(
                'Your cart is empty!',
                style: TextStyle(fontSize: 18),
              ),
            )
          : Column(
              children: [
                Expanded(
                  child: ListView.builder(
                    padding: const EdgeInsets.all(16),
                    itemCount: widget.cartItems.length,
                    itemBuilder: (context, index) {
                      final product = widget.cartItems[index];

                      return Card(
                        color: Colors.white,
                        margin: const EdgeInsets.only(bottom: 12),
                        child: ListTile(
                          leading: Icon(
                            product.icon,
                            color: const Color(0xFF087E8B),
                            size: 35,
                          ),
                          title: Text(
                            product.name,
                            style: const TextStyle(
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          subtitle: Text(product.price),
                          trailing: IconButton(
                            icon: const Icon(
                              Icons.delete_outline,
                              color: Colors.red,
                            ),
                            tooltip: 'Remove from Cart',
                            onPressed: () {
                              setState(() {
                                widget.onRemove(product);
                              });

                              ScaffoldMessenger.of(context).showSnackBar(
                                SnackBar(
                                  content: Text(
                                    '${product.name} removed from cart',
                                  ),
                                  duration: const Duration(seconds: 1),
                                ),
                              );
                            },
                          ),
                        ),
                      );
                    },
                  ),
                ),
                Container(
                  padding: const EdgeInsets.all(20),
                  color: Colors.white,
                  child: Column(
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          const Text(
                            'Total Amount',
                            style: TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          Text(
                            '₹${total.toStringAsFixed(0)}',
                            style: const TextStyle(
                              fontSize: 20,
                              color: Color(0xFF087E8B),
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 15),
                      SizedBox(
                        width: double.infinity,
                        height: 50,
                        child: ElevatedButton(
                          onPressed: widget.cartItems.isEmpty
                              ? null
                              : () {
                                  Navigator.push(
                                    context,
                                    MaterialPageRoute(
                                      builder: (context) => CheckoutPage(
                                        cartItems: widget.cartItems,
                                        onOrderPlaced:
                                            widget.onOrderPlaced,
                                      ),
                                    ),
                                  );
                                },
                          style: ElevatedButton.styleFrom(
                            backgroundColor:
                                const Color(0xFF087E8B),
                            foregroundColor: Colors.white,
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

class CheckoutPage extends StatefulWidget {
  final List<Product> cartItems;
  final VoidCallback onOrderPlaced;

  const CheckoutPage({
    super.key,
    required this.cartItems,
    required this.onOrderPlaced,
  });

  @override
  State<CheckoutPage> createState() => _CheckoutPageState();
}
class _CheckoutPageState extends State<CheckoutPage> {
  final _formKey = GlobalKey<FormState>();

  final TextEditingController nameController = TextEditingController();
  final TextEditingController phoneController = TextEditingController();
  final TextEditingController addressController = TextEditingController();

  late Razorpay razorpay;

  bool isProcessing = false;

  // Razorpay TEST Key ID
  static const String razorpayKey = 'rzp_test_UILa6gUdUzVULY';

  double get total {
    return widget.cartItems.fold(
      0.0,
      (sum, item) =>
          sum +
          double.parse(
            item.price.replaceAll('₹', '').replaceAll(',', ''),
          ),
    );
  }

  @override
  void initState() {
    super.initState();

    razorpay = Razorpay();

    razorpay.on(
      Razorpay.EVENT_PAYMENT_SUCCESS,
      _handlePaymentSuccess,
    );

    razorpay.on(
      Razorpay.EVENT_PAYMENT_ERROR,
      _handlePaymentError,
    );

    razorpay.on(
      Razorpay.EVENT_EXTERNAL_WALLET,
      _handleExternalWallet,
    );
  }

  void openPayment() {
    if (!_formKey.currentState!.validate()) {
      return;
    }

    final user = FirebaseAuth.instance.currentUser;

    if (user == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Please login before placing an order'),
        ),
      );
      return;
    }

    if (total <= 0) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Invalid order amount')),
      );
      return;
    }

    setState(() => isProcessing = true);

    final options = {
      'key': razorpayKey,
      'amount': (total * 100).round(),
      'currency': 'INR',
      'name': 'AquaPure',
      'description': 'Water Purifier Order',
      'prefill': {
        'contact': phoneController.text.trim(),
        'email': user.email ?? '',
      },
      'theme': {
        'color': '#087E8B',
      },
    };

    try {
      razorpay.open(options);
    } catch (e) {
      setState(() => isProcessing = false);

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Payment could not open: $e')),
      );
    }
  }

  Future<void> _handlePaymentSuccess(
    PaymentSuccessResponse response,
  ) async {
    final user = FirebaseAuth.instance.currentUser;

    if (user == null) {
      if (mounted) {
        setState(() => isProcessing = false);
      }
      return;
    }

    final customerName = nameController.text.trim();

    try {
      final orderItems = widget.cartItems.map((item) {
        return {
          'productId': item.id,
          'productName': item.name,
          'price': double.parse(
            item.price.replaceAll('₹', '').replaceAll(',', ''),
          ),
          'description': item.description,
        };
      }).toList();

      await FirebaseFirestore.instance.collection('orders').add({
        'customerId': user.uid,
        'customerEmail': user.email,
        'customerName': customerName,
        'phone': phoneController.text.trim(),
        'address': addressController.text.trim(),
        'items': orderItems,
        'total': total,
        'status': 'Pending',
        'paymentStatus': 'Test Payment Successful',
        'paymentId': response.paymentId ?? '',
        'createdAt': FieldValue.serverTimestamp(),
      });

      if (!mounted) return;

      widget.onOrderPlaced();

      Navigator.pushReplacement(
        context,
        MaterialPageRoute(
          builder: (context) => OrderSuccessPage(
            customerName: customerName,
          ),
        ),
      );
    } catch (e) {
      if (!mounted) return;

      setState(() => isProcessing = false);

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            'Payment succeeded but order saving failed: $e',
          ),
          backgroundColor: Colors.red,
        ),
      );
    }
  }

  void _handlePaymentError(PaymentFailureResponse response) {
    if (!mounted) return;

    setState(() => isProcessing = false);

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          'Payment failed: ${response.message ?? 'Please try again'}',
        ),
        backgroundColor: Colors.red,
      ),
    );
  }

  void _handleExternalWallet(ExternalWalletResponse response) {
    if (!mounted) return;

    setState(() => isProcessing = false);

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          'External wallet: ${response.walletName ?? 'Selected'}',
        ),
      ),
    );
  }

  @override
  void dispose() {
    razorpay.clear();
    nameController.dispose();
    phoneController.dispose();
    addressController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F8FA),
      appBar: AppBar(
        title: const Text('Checkout'),
        backgroundColor: Colors.white,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Form(
          key: _formKey,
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

              TextFormField(
                controller: nameController,
                decoration: InputDecoration(
                  labelText: 'Customer Name',
                  prefixIcon: const Icon(Icons.person),
                  filled: true,
                  fillColor: Colors.white,
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                validator: (value) {
                  if (value == null || value.trim().isEmpty) {
                    return 'Please enter your name';
                  }
                  return null;
                },
              ),

              const SizedBox(height: 16),

              TextFormField(
                controller: phoneController,
                keyboardType: TextInputType.phone,
                maxLength: 10,
                decoration: InputDecoration(
                  labelText: 'Mobile Number',
                  prefixIcon: const Icon(Icons.phone),
                  filled: true,
                  fillColor: Colors.white,
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                validator: (value) {
                  if (value == null ||
                      !RegExp(r'^[6-9][0-9]{9}$')
                          .hasMatch(value.trim())) {
                    return 'Enter a valid 10-digit mobile number';
                  }
                  return null;
                },
              ),

              const SizedBox(height: 8),

              TextFormField(
                controller: addressController,
                maxLines: 3,
                decoration: InputDecoration(
                  labelText: 'Delivery Address',
                  alignLabelWithHint: true,
                  prefixIcon: const Icon(Icons.location_on),
                  filled: true,
                  fillColor: Colors.white,
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                validator: (value) {
                  if (value == null || value.trim().isEmpty) {
                    return 'Please enter delivery address';
                  }
                  if (value.trim().length < 10) {
                    return 'Please enter a complete address';
                  }
                  return null;
                },
              ),

              const SizedBox(height: 28),

              const Text(
                'Order Summary',
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                ),
              ),

              const SizedBox(height: 12),

              ...widget.cartItems.map(
                (product) => Card(
                  color: Colors.white,
                  child: ListTile(
                    title: Text(product.name),
                    trailing: Text(
                      product.price,
                      style: const TextStyle(
                        fontWeight: FontWeight.bold,
                        color: Color(0xFF087E8B),
                      ),
                    ),
                  ),
                ),
              ),

              const SizedBox(height: 16),

              Container(
                padding: const EdgeInsets.all(18),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Text(
                      'Total Amount',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    Text(
                      '₹${total.toStringAsFixed(0)}',
                      style: const TextStyle(
                        fontSize: 20,
                        color: Color(0xFF087E8B),
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 24),

              SizedBox(
                width: double.infinity,
                height: 52,
                child: ElevatedButton(
                  onPressed: widget.cartItems.isEmpty || isProcessing
                      ? null
                      : openPayment,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF087E8B),
                    foregroundColor: Colors.white,
                  ),
                  child: isProcessing
                      ? const CircularProgressIndicator(
                          color: Colors.white,
                        )
                      : const Text(
                          'Pay Now',
                          style: TextStyle(fontSize: 16),
                        ),
                ),
              ),

              const SizedBox(height: 20),
            ],
          ),
        ),
      ),
    );
  }
}


// ORDER SUCCESS PAGE

class OrderSuccessPage extends StatelessWidget {
  final String customerName;

  const OrderSuccessPage({
    super.key,
    required this.customerName,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F8FA),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const CircleAvatar(
                radius: 55,
                backgroundColor: Color(0xFFDDF3F3),
                child: Icon(
                  Icons.check_circle,
                  color: Color(0xFF087E8B),
                  size: 75,
                ),
              ),

              const SizedBox(height: 25),

              const Text(
                'Order Placed Successfully!',
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 23,
                  fontWeight: FontWeight.bold,
                ),
              ),

              const SizedBox(height: 12),

              Text(
                'Thank you, $customerName!',
                style: const TextStyle(
                  fontSize: 17,
                  color: Colors.grey,
                ),
              ),

              const SizedBox(height: 10),

              const Text(
                'Your order has been received successfully.',
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 15),
              ),

              const SizedBox(height: 30),

              SizedBox(
                width: double.infinity,
                height: 50,
                child: ElevatedButton(
                  onPressed: () {
                    Navigator.popUntil(
                      context,
                          (route) => route.isFirst,
                    );
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF087E8B),
                    foregroundColor: Colors.white,
                  ),
                  child: const Text('Continue Shopping'),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// WISHLIST PAGE

class WishlistPage extends StatefulWidget {
  final List<Product> wishlistItems;
final Function(Product) onRemove;
final Function(Product) onAddToCart;

  const WishlistPage({
  super.key,
  required this.wishlistItems,
  required this.onRemove,
  required this.onAddToCart,
});

  @override
  State<WishlistPage> createState() => _WishlistPageState();
}

class _WishlistPageState extends State<WishlistPage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F8FA),
      appBar: AppBar(
        title: const Text(
          'My Wishlist',
          style: TextStyle(
            color: Color(0xFF087E8B),
            fontWeight: FontWeight.bold,
          ),
        ),
        backgroundColor: Colors.white,
        iconTheme: const IconThemeData(
          color: Color(0xFF087E8B),
        ),
      ),
      body: widget.wishlistItems.isEmpty
          ? const Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(
                    Icons.favorite_border,
                    size: 70,
                    color: Colors.grey,
                  ),
                  SizedBox(height: 12),
                  Text(
                    'Your Wishlist is Empty!',
                    style: TextStyle(
                      fontSize: 18,
                      color: Colors.grey,
                    ),
                  ),
                ],
              ),
            )
          : ListView.builder(
              padding: const EdgeInsets.all(16),
              itemCount: widget.wishlistItems.length,
              itemBuilder: (context, index) {
                final product = widget.wishlistItems[index];

                return Card(
                  color: Colors.white,
                  margin: const EdgeInsets.only(bottom: 12),
                  child: ListTile(
                    leading: Icon(
                      product.icon,
                      size: 35,
                      color: const Color(0xFF087E8B),
                    ),
                    title: Text(
                      product.name,
                      style: const TextStyle(
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    subtitle: Text(
                      product.price,
                      style: const TextStyle(
                        color: Color(0xFF087E8B),
                      ),
                    ),
                    trailing: Row(
  mainAxisSize: MainAxisSize.min,
  children: [
    IconButton(
      tooltip: 'Add to Cart',
      icon: const Icon(
        Icons.shopping_cart_outlined,
        color: Color(0xFF087E8B),
      ),
      onPressed: () {
        widget.onAddToCart(product);
      },
    ),
    IconButton(
      tooltip: 'Remove',
      icon: const Icon(
        Icons.delete_outline,
        color: Colors.red,
      ),
      onPressed: () {
        widget.onRemove(product);
        setState(() {});
      },
    ),
  ],
),
                  ),
                );
              },
            ),
    );
  }
}