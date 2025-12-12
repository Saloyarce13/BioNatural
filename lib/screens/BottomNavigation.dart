import 'package:flutter/material.dart';

enum ActiveTab { home, products, orders, profile }

class BottomNavigation extends StatelessWidget {
  final Function(String route) onNavigate;
  final ActiveTab activeTab;

  const BottomNavigation({
    super.key,
    required this.onNavigate,
    this.activeTab = ActiveTab.home,
  });

  Color _getColor(ActiveTab tab) {
    return activeTab == tab ? const Color(0xFF10B981) : Colors.grey;
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(
        color: Colors.white,
        border: Border(
          top: BorderSide(color: Color(0xFFE5E7EB)),
        ),
      ),
      padding: const EdgeInsets.symmetric(vertical: 12),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          _BottomNavItem(
            icon: Icons.home,
            label: 'Inicio',
            color: _getColor(ActiveTab.home),
            onTap: () => onNavigate('catalog'),
          ),
          _BottomNavItem(
            icon: Icons.inventory_2,
            label: 'Productos',
            color: _getColor(ActiveTab.products),
            onTap: () => onNavigate('catalog'),
          ),
          _BottomNavItem(
            icon: Icons.shopping_bag,
            label: 'Pedidos',
            color: _getColor(ActiveTab.orders),
            onTap: () => onNavigate('order-history'),
          ),
          _BottomNavItem(
            icon: Icons.person,
            label: 'Perfil',
            color: _getColor(ActiveTab.profile),
            onTap: () => onNavigate('client-profile'),
          ),
        ],
      ),
    );
  }
}

class _BottomNavItem extends StatelessWidget {
  final IconData icon;
  final String label;
  final Color color;
  final VoidCallback onTap;

  const _BottomNavItem({
    required this.icon,
    required this.label,
    required this.color,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 22, color: color),
          const SizedBox(height: 4),
          Text(
            label,
            style: TextStyle(
              fontSize: 12,
              color: color,
            ),
          ),
        ],
      ),
    );
  }
}
