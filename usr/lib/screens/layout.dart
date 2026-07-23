import 'package:flutter/material.dart';

class MainLayout extends StatelessWidget {
  final Widget child;

  const MainLayout({super.key, required this.child});

  @override
  Widget build(BuildContext context) {
    final isDesktop = MediaQuery.of(context).size.width > 800;

    return Scaffold(
      appBar: isDesktop
          ? AppBar(
              title: const Row(
                children: [
                  Icon(Icons.memory, color: Colors.cyanAccent),
                  SizedBox(width: 8),
                  Text('AI Component ID', style: TextStyle(fontWeight: FontWeight.bold)),
                ],
              ),
              actions: _buildNavActions(context),
            )
          : AppBar(
              title: const Text('AI Component ID'),
            ),
      drawer: isDesktop ? null : _buildDrawer(context),
      body: child,
    );
  }

  List<Widget> _buildNavActions(BuildContext context) {
    return [
      _NavButton(title: 'Home', route: '/home'),
      _NavButton(title: 'Identifier', route: '/identifier'),
      _NavButton(title: 'Library', route: '/library'),
      _NavButton(title: 'Learning Center', route: '/learning'),
      _NavButton(title: 'Circuits', route: '/circuits'),
      _NavButton(title: 'About', route: '/about'),
      _NavButton(title: 'Contact', route: '/contact'),
      const SizedBox(width: 16),
    ];
  }

  Widget _buildDrawer(BuildContext context) {
    return Drawer(
      backgroundColor: const Color(0xFF1E293B),
      child: ListView(
        padding: EdgeInsets.zero,
        children: [
          DrawerHeader(
            decoration: BoxDecoration(
              color: Colors.blue.shade900,
            ),
            child: const Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                Icon(Icons.memory, size: 48, color: Colors.cyanAccent),
                SizedBox(height: 16),
                Text('AI Component ID', style: TextStyle(color: Colors.white, fontSize: 20, fontWeight: FontWeight.bold)),
              ],
            ),
          ),
          _DrawerItem(title: 'Home', icon: Icons.home, route: '/home'),
          _DrawerItem(title: 'AI Identifier', icon: Icons.document_scanner, route: '/identifier'),
          _DrawerItem(title: 'Library', icon: Icons.library_books, route: '/library'),
          _DrawerItem(title: 'Learning Center', icon: Icons.school, route: '/learning'),
          _DrawerItem(title: 'Circuit Applications', icon: Icons.electrical_services, route: '/circuits'),
          _DrawerItem(title: 'About Project', icon: Icons.info, route: '/about'),
          _DrawerItem(title: 'Contact', icon: Icons.contact_mail, route: '/contact'),
        ],
      ),
    );
  }
}

class _NavButton extends StatelessWidget {
  final String title;
  final String route;

  const _NavButton({required this.title, required this.route});

  @override
  Widget build(BuildContext context) {
    return TextButton(
      onPressed: () {
        if (ModalRoute.of(context)?.settings.name != route) {
          Navigator.pushReplacementNamed(context, route);
        }
      },
      style: TextButton.styleFrom(
        foregroundColor: Colors.white,
      ),
      child: Text(title),
    );
  }
}

class _DrawerItem extends StatelessWidget {
  final String title;
  final IconData icon;
  final String route;

  const _DrawerItem({required this.title, required this.icon, required this.route});

  @override
  Widget build(BuildContext context) {
    return ListTile(
      leading: Icon(icon, color: Colors.cyanAccent),
      title: Text(title, style: const TextStyle(color: Colors.white)),
      onTap: () {
        Navigator.pop(context); // Close drawer
        if (ModalRoute.of(context)?.settings.name != route) {
          Navigator.pushReplacementNamed(context, route);
        }
      },
    );
  }
}
