// ignore_for_file: sized_box_for_whitespace, camel_case_types, deprecated_member_use

import 'package:flutter/material.dart';
import 'package:fresh_track/screens/shopping_home.dart';
import 'package:lottie/lottie.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';

class welcome_Page extends StatefulWidget {
  const welcome_Page({super.key});

  @override
  State<welcome_Page> createState() => _welcome_PageState();
}

class _welcome_PageState extends State<welcome_Page> {
  final PageController _controller = PageController();
  int _currentValur = 0;

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _navigateToHome() {
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(
        builder: (context) => const HomeScreen(),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Column(
          children: [
            // 1. PageView with Exact Design Layout & Your Assets
            Expanded(
              child: PageView(
                controller: _controller,
                scrollDirection: Axis.horizontal,
                onPageChanged: (index) {
                  setState(() {
                    _currentValur = index;
                  });
                },
                children: [
                  // Onboarding Page 1
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 28),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        RichText(
                          textAlign: TextAlign.center,
                          text: const TextSpan(
                            style: TextStyle(
                              fontSize: 28,
                              fontWeight: FontWeight.w800,
                              height: 1.2,
                            ),
                            children: [
                              TextSpan(
                                text: 'Freshness at\n',
                                style: TextStyle(color: Color(0xFF1E1E1E)),
                              ),
                              TextSpan(
                                text: 'Your Fingertips',
                                style: TextStyle(color: Color(0xFFFF6B00)),
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(height: 14),
                        Text(
                          'Explore fresh vegetables and\neveryday essentials in one place.',
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            fontSize: 15,
                            color: Colors.grey.shade600,
                            height: 1.4,
                          ),
                        ),
                        const SizedBox(height: 36),
                        SizedBox(
                          height: 260,
                          child: Image.asset(
                            'assets/veggies_pageview.png',
                            fit: BoxFit.contain,
                          ),
                        ),
                      ],
                    ),
                  ),

                  // Onboarding Page 2
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 28),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        RichText(
                          textAlign: TextAlign.center,
                          text: const TextSpan(
                            style: TextStyle(
                              fontSize: 28,
                              fontWeight: FontWeight.w800,
                              height: 1.2,
                            ),
                            children: [
                              TextSpan(
                                text: 'Easy & Quick\n',
                                style: TextStyle(color: Color(0xFF1E1E1E)),
                              ),
                              TextSpan(
                                text: 'Ordering',
                                style: TextStyle(color: Color(0xFFFF6B00)),
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(height: 14),
                        Text(
                          'Choose your favourites\nand place your order\nin just a few taps.',
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            fontSize: 15,
                            color: Colors.grey.shade600,
                            height: 1.4,
                          ),
                        ),
                        const SizedBox(height: 36),
                        SizedBox(
                          height: 260,
                          child: Image.asset(
                            'assets/fav_pageview.png',
                            fit: BoxFit.contain,
                          ),
                        ),
                      ],
                    ),
                  ),

                  // Onboarding Page 3
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 28),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        RichText(
                          textAlign: TextAlign.center,
                          text: const TextSpan(
                            style: TextStyle(
                              fontSize: 28,
                              fontWeight: FontWeight.w800,
                              height: 1.2,
                            ),
                            children: [
                              TextSpan(
                                text: 'Fresh Picks,\n',
                                style: TextStyle(color: Color(0xFF1E1E1E)),
                              ),
                              TextSpan(
                                text: 'Delivered',
                                style: TextStyle(color: Color(0xFFFF6B00)),
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(height: 14),
                        Text(
                          'Get quality vegetables\ndelivered conveniently\nto your home.',
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            fontSize: 15,
                            color: Colors.grey.shade600,
                            height: 1.4,
                          ),
                        ),
                        const SizedBox(height: 30),
                        SizedBox(
                          width: 270,
                          height: 270,
                          child: Lottie.asset(
                            'res/Delivery guy.json',
                            fit: BoxFit.contain,
                            filterQuality: FilterQuality.high,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),

            // 2. Bottom Controls Row: Skip (Left) | Dots (Center) | Next / Get Started (Right)
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 24),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  // Skip Button
                  TextButton(
                    onPressed: _navigateToHome,
                    child: Text(
                      'Skip',
                      style: TextStyle(
                        color: Colors.grey.shade700,
                        fontSize: 15,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),

                  // Center Page Indicator Dots
                  SmoothPageIndicator(
                    controller: _controller,
                    count: 3,
                    effect: WormEffect(
                      dotColor: Colors.grey.shade300,
                      dotHeight: 9,
                      dotWidth: 9,
                      activeDotColor: const Color(0xFFFF6B00),
                      spacing: 6,
                    ),
                    onDotClicked: (index) {
                      _controller.animateToPage(
                        index,
                        duration: const Duration(milliseconds: 300),
                        curve: Curves.easeInOut,
                      );
                    },
                  ),

                  // Orange Next / Get Started Button
                  ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFFFF6B00),
                      foregroundColor: Colors.white,
                      elevation: 0,
                      padding: const EdgeInsets.symmetric(
                        horizontal: 22,
                        vertical: 12,
                      ),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(10),
                      ),
                    ),
                    onPressed: () {
                      if (_currentValur < 2) {
                        _controller.nextPage(
                          duration: const Duration(milliseconds: 300),
                          curve: Curves.easeInOut,
                        );
                      } else {
                        _navigateToHome();
                      }
                    },
                    child: Text(
                      _currentValur == 2 ? 'Get Started' : 'Next',
                      style: const TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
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