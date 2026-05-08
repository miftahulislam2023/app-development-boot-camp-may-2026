import 'package:flutter/material.dart';
import 'package:mexpense/page_navigator.dart';

class LandingPage extends StatelessWidget {
    const LandingPage({super.key});

    @override
    Widget build(BuildContext context) {
        return Scaffold(            
            body: Container(
                width: double.infinity,
                height: double.infinity,
                decoration: const BoxDecoration(
                    gradient: LinearGradient(
                        colors: [
                            Color(0xFF6A5AE0),
                            Color(0xFF8E7CFF),
                        ],
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight,
                    ),
                ),

                child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                        // Logo
                        Container(
                            padding: const EdgeInsets.all(20),
                            child: Image.asset(
                                'assets/images/logo/logo_no_bg.png',
                                width: 120,
                                height: 120,
                            ),
                        ),

                        // App Name
                        const Text(
                            "MExpense",
                            style: TextStyle(
                                fontFamily: 'IndieFlower',
                                fontSize: 48,
                                color: Colors.white,
                            ),
                        ),

                        const SizedBox(height: 10),

                        // Subtitle
                        const Text(
                            "Track Your Expenses Smartly!",
                            style: TextStyle(
                                fontSize: 16,
                                color: Colors.white70,
                            ),
                        ),

                        const SizedBox(height: 60),

                        // Get Started Button
                        Padding(
                            padding: const EdgeInsets.symmetric(horizontal: 40),
                            child: SizedBox(
                                width: double.infinity,
                                height: 55,
                                child: ElevatedButton(
                                    style: ElevatedButton.styleFrom(
                                        backgroundColor: Colors.white,
                                        shape: RoundedRectangleBorder(
                                            borderRadius: BorderRadius.circular(15),
                                        ),
                                    ),
                                    
                                    onPressed: () {
                                        // Navigate to Login → Home
                                        Navigator.pushReplacement(
                                            context,
                                            MaterialPageRoute(builder: (context) => const PageNavigator()),
                                        );
                                    },
                                    
                                    child: const Text(
                                        "Get Started",
                                        style: TextStyle(
                                            color: Color(0xFF6A5AE0),
                                            fontSize: 16,
                                            fontWeight: FontWeight.bold,
                                        ),
                                    ),
                                ),
                            ),
                        ),
                    ],
                ),
            ),
        );
    }
}
