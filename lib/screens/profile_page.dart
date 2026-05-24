import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';

class ProfilePage extends StatelessWidget {
  static const String id = 'profile_page';
  const ProfilePage({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    return Scaffold(
      backgroundColor: colorScheme.background,
      appBar: AppBar(
        title: Text('Profile',
            style: TextStyle(
                color: colorScheme.primary, fontWeight: FontWeight.bold)),
        backgroundColor: Colors.transparent,
        elevation: 0,
        centerTitle: true,
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        physics: const BouncingScrollPhysics(),
        children: [
          Center(
            child: Container(
              padding: const EdgeInsets.all(4),
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                border: Border.all(color: colorScheme.primary, width: 2),
              ),
              child: CircleAvatar(
                radius: 50,
                backgroundColor: colorScheme.primary.withOpacity(0.1),
                child: Icon(Icons.person, size: 50, color: colorScheme.primary),
              ),
            ).animate().scale(duration: 500.ms, curve: Curves.easeOutBack),
          ),
          const SizedBox(height: 16),
          Text(
            'Michael Nady',
            textAlign: TextAlign.center,
            style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
                color: colorScheme.onSurface),
          ).animate().fadeIn(delay: 200.ms).slideY(begin: 0.2),
          const SizedBox(height: 8),
          Text(
            'michaelnady@example.com',
            textAlign: TextAlign.center,
            style: TextStyle(
                fontSize: 16, color: colorScheme.onSurface.withOpacity(0.5)),
          ).animate().fadeIn(delay: 300.ms).slideY(begin: 0.2),
          const SizedBox(height: 32),
          Container(
            decoration: BoxDecoration(
              color: colorScheme.surface,
              borderRadius: BorderRadius.circular(24),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.04),
                  blurRadius: 20,
                  offset: const Offset(0, 10),
                ),
              ],
            ),
            child: Column(
              children: [
                _buildListTile(
                    context, Icons.shopping_bag_outlined, 'My Orders'),
                Divider(
                    height: 1, color: colorScheme.onSurface.withOpacity(0.05)),
                _buildListTile(context, Icons.favorite_border, 'Wishlist'),
                Divider(
                    height: 1, color: colorScheme.onSurface.withOpacity(0.05)),
                _buildListTile(
                    context, Icons.location_on_outlined, 'Shipping Addresses'),
                Divider(
                    height: 1, color: colorScheme.onSurface.withOpacity(0.05)),
                _buildListTile(context, Icons.settings_outlined, 'Settings'),
                Divider(
                    height: 1, color: colorScheme.onSurface.withOpacity(0.05)),
                ListTile(
                  leading: const Icon(Icons.logout, color: Colors.redAccent),
                  title: const Text('Log Out',
                      style: TextStyle(
                          color: Colors.redAccent,
                          fontSize: 16,
                          fontWeight: FontWeight.w600)),
                  trailing: const Icon(Icons.arrow_forward_ios,
                      size: 16, color: Colors.redAccent),
                  onTap: () {},
                ),
              ],
            ),
          ).animate().fadeIn(delay: 500.ms).slideY(begin: 0.1),
        ],
      ),
    );
  }

  Widget _buildListTile(BuildContext context, IconData icon, String title) {
    final colorScheme = Theme.of(context).colorScheme;
    return ListTile(
      leading: Container(
        padding: const EdgeInsets.all(8),
        decoration: BoxDecoration(
          color: colorScheme.primary.withOpacity(0.1),
          borderRadius: BorderRadius.circular(10),
        ),
        child: Icon(icon, color: colorScheme.primary, size: 22),
      ),
      title: Text(title,
          style: TextStyle(
              fontSize: 16,
              color: colorScheme.onSurface,
              fontWeight: FontWeight.w500)),
      trailing: Icon(Icons.arrow_forward_ios,
          size: 16, color: colorScheme.onSurface.withOpacity(0.3)),
      onTap: () {},
    );
  }
}
