import 'package:ecommerce/pages/home_page.dart';
import 'package:flutter/material.dart';

class Intropages extends StatelessWidget {
  const Intropages({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF1A1A1A),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 32.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 60),

              // Logo
              Image.asset(
                "assets/images/nike.png",
                height: 48,
                color: Colors.white,
                errorBuilder: (ctx, err, _) => const Text(
                  "NIKE",
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 36,
                    fontWeight: FontWeight.bold,
                    letterSpacing: 8,
                  ),
                ),
              ),

              const SizedBox(height: 40),

              // Tagline
              const Text(
                "Just\nDo It.",
                style: TextStyle(
                  fontSize: 56,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                  height: 1.1,
                  letterSpacing: -1,
                ),
              ),

              const SizedBox(height: 20),

              Text(
                "Brand new sneakers and custom kicks\nmade with premium quality.",
                style: TextStyle(
                  fontSize: 15,
                  color: Colors.grey[400],
                  height: 1.6,
                ),
              ),

              const Spacer(),

              // Hero image area
              Center(
                child: Container(
                  width: double.infinity,
                  height: 280,
                  decoration: BoxDecoration(
                    color: const Color(0xFF2A2A2A),
                    borderRadius: BorderRadius.circular(28),
                  ),
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(28),
                    child: Image.asset(
                      "assets/images/niketwo.jpg",
                      fit: BoxFit.cover,
                      errorBuilder: (ctx, err, _) => Center(
                        child: Icon(Icons.sports_basketball_outlined,
                            size: 80, color: Colors.grey[700]),
                      ),
                    ),
                  ),
                ),
              ),

              const Spacer(),

              // CTA Button
              GestureDetector(
                onTap: () => Navigator.pushReplacement(
                  context,
                  MaterialPageRoute(builder: (context) => const HomePage()),
                ),
                child: Container(
                  width: double.infinity,
                  padding: const EdgeInsets.symmetric(vertical: 20),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: const Center(
                    child: Text(
                      "Shop Now",
                      style: TextStyle(
                        color: Color(0xFF1A1A1A),
                        fontWeight: FontWeight.bold,
                        fontSize: 17,
                        letterSpacing: 0.5,
                      ),
                    ),
                  ),
                ),
              ),

              const SizedBox(height: 16),

              // Subtle sub-text
              Center(
                child: Text(
                  "Free shipping on orders over \$150",
                  style: TextStyle(
                    color: Colors.grey[600],
                    fontSize: 12,
                  ),
                ),
              ),

              const SizedBox(height: 32),
            ],
          ),
        ),
      ),
    );
  }
}
