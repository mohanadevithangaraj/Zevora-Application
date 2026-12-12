
// ignore_for_file: camel_case_types
// ignore_for_file: deprecated_member_use
// ignore_for_file: avoid_unnecessary_containers

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:fresh_track/screens/login_Signin_Screen.dart';
import 'package:fresh_track/screens/order_Screen.dart';
import 'package:fresh_track/screens/cart_shopping.dart';
import 'package:fresh_track/screens/save_favorite.dart';
import 'package:fresh_track/services/cart_services.dart';
import 'package:fresh_track/widgets/bottom_navigation.dart';

class profile_Screen extends StatefulWidget {
  const profile_Screen({super.key});

  @override
  State<profile_Screen> createState() => _profile_ScreenState();
}

class _profile_ScreenState extends State<profile_Screen> {
  final FirebaseFirestore firestore = FirebaseFirestore.instance;

  Future<void> _confirmLogout() async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Logout?'),
        content: const Text(
          'Are you sure you want to sign out of FreshTrack?',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx, false),
            child: const Text('Cancel'),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(ctx, true),
            child: const Text('Logout'),
          ),
        ],
      ),
    );

    if (confirmed != true || !mounted) return;

    try {
      await FirebaseAuth.instance.signOut();

      if (!mounted) return;

      Navigator.pushAndRemoveUntil(
        context,
        MaterialPageRoute(
          builder: (context) => login_Screen(),
        ),
            (route) => false,
      );
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Logout failed: $e')),
      );
    }
  }

  // Dynamic Firestore Count
  Widget _profileCount(String collection, String title) {
    if (collection == 'carts') {
      return FutureBuilder(
        future: CartDataBase().CartGetdata(),
        builder: (context, snapshot) {
          if (!snapshot.hasData) {
            return const Center(
              child: CircularProgressIndicator(),
            );
          }

          final count = snapshot.data!.length;

          return Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                count.toString(),
                style: const TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                ),
              ),
              Text(title, style: const TextStyle(fontSize: 16)),
            ],
          );
        },
      );
    }

    return StreamBuilder<QuerySnapshot>(
      stream: firestore.collection(collection).snapshots(),
      builder: (context, snapshot) {
        if (snapshot.hasError) {
          return Column(
            children: [
              const Text('--'),
              Text(title),
            ],
          );
        }

        if (!snapshot.hasData) {
          return const Center(
            child: CircularProgressIndicator(),
          );
        }

        final count = snapshot.data!.docs.length;

        return Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              count.toString(),
              style: const TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
              ),
            ),
            Text(title, style: const TextStyle(fontSize: 16)),
          ],
        );
      },
    );
  }

  // Navigation
  void _openOrders() {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => const OrderScreen(),
      ),
    );
  }

  void _openWishlist() {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => const favorite_Screen(),
      ),
    );
  }

  void _openCart() {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => const CartScreen(),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final user = FirebaseAuth.instance.currentUser;

    return Scaffold(
      bottomNavigationBar: bottom_navigation(index: 4),
      appBar: AppBar(
        title: const Text('Profile'),
      ),
      body: Center(
        child: Container(
          child: Padding(
            padding: const EdgeInsets.all(20),
            child: Center(
              child: Column(
                children: [
                  Container(
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.start,
                      children: [
                        const Icon(
                          Icons.person,
                          color: Colors.pink,
                          size: 100,
                        ),
                        const SizedBox(width: 40),
                        Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              user?.displayName ?? 'User',
                              style: const TextStyle(
                                fontSize: 20,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            Text(
                              user?.email ?? '',
                              style: const TextStyle(
                                fontWeight: FontWeight.bold,
                                fontSize: 16,
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(height: 80),

                  Center(
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        InkWell(
                          onTap: _openOrders,
                          child: Container(
                            height: 100,
                            width: 100,
                            color: Colors.white,
                            child: _profileCount('orders', 'Orders'),
                          ),
                        ),

                        const SizedBox(width: 20),

                        InkWell(
                          onTap: _openWishlist,
                          child: Container(
                            height: 100,
                            width: 100,
                            color: Colors.white,
                            child: _profileCount('wishlist', 'Wishlist'),
                          ),
                        ),

                        const SizedBox(width: 20),

                        InkWell(
                          onTap: _openCart,
                          child: Container(
                            height: 100,
                            width: 100,
                            color: Colors.white,
                            child: _profileCount('carts', 'In Cart'),
                          ),
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(height: 80),

                  Container(
                    child: Column(
                      children: [
                        const Divider(),

                        TextButton(
                          onPressed: _openOrders,
                          style: ButtonStyle(
                            minimumSize: MaterialStateProperty.all(
                              const Size(200, 50),
                            ),
                            shape: MaterialStateProperty.all(
                              RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(80),
                              ),
                            ),
                          ),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.start,
                            children: const [
                              Icon(
                                Icons.calendar_month,
                                color: Colors.black,
                                size: 30,
                              ),
                              SizedBox(width: 20),
                              Text(
                                'My Orders',
                                style: TextStyle(
                                  color: Colors.black,
                                  fontSize: 20,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                              Spacer(),
                              Icon(
                                Icons.arrow_back,
                                size: 30,
                                color: Colors.black,
                              ),
                            ],
                          ),
                        ),

                        const Divider(),

                        TextButton(
                          onPressed: _openWishlist,
                          style: ButtonStyle(
                            minimumSize: MaterialStateProperty.all(
                              const Size(200, 50),
                            ),
                            shape: MaterialStateProperty.all(
                              RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(80),
                              ),
                            ),
                          ),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.start,
                            children: const [
                              Icon(
                                Icons.favorite,
                                color: Colors.black,
                                size: 30,
                              ),
                              SizedBox(width: 20),
                              Text(
                                'My Wishlist',
                                style: TextStyle(
                                  color: Colors.black,
                                  fontSize: 20,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                              Spacer(),
                              Icon(
                                Icons.arrow_back,
                                size: 30,
                                color: Colors.black,
                              ),
                            ],
                          ),
                        ),

                        const Divider(),

                        TextButton(
                          onPressed: () {},
                          style: ButtonStyle(
                            minimumSize: MaterialStateProperty.all(
                              const Size(200, 50),
                            ),
                            shape: MaterialStateProperty.all(
                              RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(80),
                              ),
                            ),
                          ),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.start,
                            children: const [
                              Icon(
                                Icons.help,
                                color: Colors.black,
                                size: 30,
                              ),
                              SizedBox(width: 20),
                              Text(
                                'About Zevora',
                                style: TextStyle(
                                  color: Colors.black,
                                  fontSize: 20,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                              Spacer(),
                              Icon(
                                Icons.arrow_back,
                                size: 30,
                                color: Colors.black,
                              ),
                            ],
                          ),
                        ),

                        const Divider(),

                        TextButton(
                          onPressed: _confirmLogout,
                          style: ButtonStyle(
                            minimumSize: MaterialStateProperty.all(
                              const Size(200, 50),
                            ),
                            shape: MaterialStateProperty.all(
                              RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(80),
                              ),
                            ),
                          ),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.start,
                            children: const [
                              Icon(
                                Icons.logout,
                                size: 30,
                                color: Colors.red,
                              ),
                              SizedBox(width: 20),
                              Text(
                                'Logout',
                                style: TextStyle(
                                  color: Colors.red,
                                  fontSize: 20,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                              Spacer(),
                              Icon(
                                Icons.arrow_back,
                                size: 30,
                                color: Colors.red,
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
