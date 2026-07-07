import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class DriverDrawer extends StatelessWidget {
  const DriverDrawer({
    super.key,
    required this.onLogout,
    this.driverName = '',
    this.driverEmail = '',
  });

  final VoidCallback onLogout;
  final String driverName;
  final String driverEmail;

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;

    return Drawer(
      child: SafeArea(
        child: Column(
          children: [
            UserAccountsDrawerHeader(
              decoration: BoxDecoration(color: cs.primary),
              margin: EdgeInsets.zero,
              accountName: Text(
                driverName,
                style: const TextStyle(fontWeight: FontWeight.bold),
              ),
              accountEmail: Text(driverEmail),
              currentAccountPicture: CircleAvatar(
                backgroundColor: cs.onPrimary.withOpacity(0.2),
                child: Text(
                  driverName.isNotEmpty ? driverName[0].toUpperCase() : '?',
                  style: TextStyle(fontSize: 28, color: cs.onPrimary),
                ),
              ),
            ),

            Expanded(
              child: ListView(
                padding: EdgeInsets.zero,
                children: [
                  _tile(context, icon: Icons.dashboard_outlined,              label: 'Dashboard',          route: '/dashboard'),
                  _tile(context, icon: Icons.local_shipping_outlined,         label: 'My Deliveries',      route: '/deliveries'),
                  _tile(context, icon: Icons.history_outlined,                label: 'Delivery History',   route: '/delivery-history'),
                  _tile(context, icon: Icons.account_balance_wallet_outlined, label: 'Earnings & Payouts', route: '/earnings'),
                  _tile(context, icon: Icons.settings_outlined,               label: 'Settings',           route: '/settings'),
                  _tile(context, icon: Icons.help_outline,                    label: 'Help & Support',     route: '/support'),
                  const Divider(),
                  _tile(context, icon: Icons.description_outlined,            label: 'Terms & Conditions', route: '/terms'),
                ],
              ),
            ),

            // Logout pinned at the bottom — distinct from the list items
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 8, 16, 16),
              child: SizedBox(
                width: double.infinity,
                child: FloatingActionButton.extended(
                  heroTag: 'drawerLogoutBtn',
                  backgroundColor: cs.errorContainer,
                  foregroundColor: cs.onErrorContainer,
                  icon: const Icon(Icons.logout),
                  label: const Text('Log Out'),
                  onPressed: onLogout,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _tile(
    BuildContext context, {
    required IconData icon,
    required String label,
    required String route,
  }) {
    final current = GoRouterState.of(context).matchedLocation;
    final selected = current == route;

    return ListTile(
      leading: Icon(icon),
      title: Text(label),
      selected: selected,
      onTap: () {
        Navigator.pop(context); // close drawer first
        if (!selected) context.go(route);
      },
    );
  }
}