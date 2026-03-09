import 'package:ecommerce/components/bottom_nav_bar.dart';
import 'package:ecommerce/models/cart.dart';
import 'package:ecommerce/pages/cartpage.dart';
import 'package:ecommerce/pages/shopepage.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  int _selectedIndex = 0;

  void navigateBottomBar(int index) {
    setState(() => _selectedIndex = index);
  }

  final List<Widget> _pages = [
    const Shopepage(),
    const Cartpage(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF7F7F7),
      appBar: AppBar(
        backgroundColor: const Color(0xFFF7F7F7),
        elevation: 0,
        leading: Builder(
          builder: (context) => GestureDetector(
            onTap: () => Scaffold.of(context).openDrawer(),
            child: Padding(
              padding: const EdgeInsets.all(12),
              child: Container(
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(10),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.06),
                      blurRadius: 8,
                      offset: const Offset(0, 2),
                    ),
                  ],
                ),
                child: const Icon(Icons.menu, color: Color(0xFF1A1A1A), size: 20),
              ),
            ),
          ),
        ),
        title: Image.asset(
          "assets/images/nike.png",
          height: 28,
          color: const Color(0xFF1A1A1A),
          errorBuilder: (ctx, err, _) => const Text(
            "NIKE",
            style: TextStyle(
              fontWeight: FontWeight.bold,
              fontSize: 20,
              letterSpacing: 4,
              color: Color(0xFF1A1A1A),
            ),
          ),
        ),
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 12),
            child: Consumer<Cart>(
              builder: (context, cart, child) => Stack(
                clipBehavior: Clip.none,
                children: [
                  GestureDetector(
                    onTap: () => setState(() => _selectedIndex = 1),
                    child: Container(
                      padding: const EdgeInsets.all(10),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(10),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withOpacity(0.06),
                            blurRadius: 8,
                            offset: const Offset(0, 2),
                          ),
                        ],
                      ),
                      child: const Icon(Icons.shopping_bag_outlined,
                          color: Color(0xFF1A1A1A), size: 20),
                    ),
                  ),
                  if (cart.cartItemCount > 0)
                    Positioned(
                      right: -4,
                      top: -4,
                      child: Container(
                        width: 18,
                        height: 18,
                        decoration: const BoxDecoration(
                          color: Color(0xFFE53935),
                          shape: BoxShape.circle,
                        ),
                        child: Center(
                          child: Text(
                            "${cart.cartItemCount}",
                            style: const TextStyle(
                              color: Colors.white,
                              fontSize: 10,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                      ),
                    ),
                ],
              ),
            ),
          ),
        ],
      ),
      drawer: _buildDrawer(context),
      bottomNavigationBar: BottomNavBar(
        onTabChange: navigateBottomBar,
      ),
      body: _pages[_selectedIndex],
    );
  }

  Widget _buildDrawer(BuildContext context) {
    return Drawer(
      backgroundColor: const Color(0xFF1A1A1A),
      child: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Logo header
            Padding(
              padding: const EdgeInsets.all(24),
              child: Image.asset(
                "assets/images/nike.png",
                height: 40,
                color: Colors.white,
                errorBuilder: (ctx, err, _) => const Text(
                  "NIKE",
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 28,
                    fontWeight: FontWeight.bold,
                    letterSpacing: 6,
                  ),
                ),
              ),
            ),

            const Divider(color: Color(0xFF333333), thickness: 1),
            const SizedBox(height: 16),

            // Nav items
            _DrawerItem(icon: Icons.home_outlined, label: "Home", onTap: () => Navigator.pop(context)),
            _DrawerItem(icon: Icons.storefront_outlined, label: "Shop", onTap: () => Navigator.pop(context)),
            _DrawerItem(icon: Icons.favorite_outline, label: "Wishlist", onTap: () => Navigator.pop(context)),
            _DrawerItem(icon: Icons.local_shipping_outlined, label: "Orders", onTap: () => Navigator.pop(context)),
            _DrawerItem(icon: Icons.info_outline, label: "About", onTap: () => Navigator.pop(context)),

            const Spacer(),
            const Divider(color: Color(0xFF333333), thickness: 1),

            // Logout
            _DrawerItem(
              icon: Icons.logout,
              label: "Logout",
              color: const Color(0xFFE53935),
              onTap: () => Navigator.pop(context),
            ),
            const SizedBox(height: 16),
          ],
        ),
      ),
    );
  }
}

class _DrawerItem extends StatelessWidget {
  final IconData icon;
  final String label;
  final Color color;
  final VoidCallback? onTap;

  const _DrawerItem({
    required this.icon,
    required this.label,
    this.color = Colors.white,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return ListTile(
      contentPadding: const EdgeInsets.symmetric(horizontal: 24, vertical: 2),
      leading: Icon(icon, color: color, size: 22),
      title: Text(
        label,
        style: TextStyle(
          color: color,
          fontSize: 15,
          fontWeight: FontWeight.w500,
        ),
      ),
      onTap: onTap,
    );
  }
}
