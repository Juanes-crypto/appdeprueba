import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:login_app/services/theme_notifier.dart';
import 'package:login_app/pages/login_page.dart';

class AppDrawer extends StatelessWidget {
  const AppDrawer({super.key});

  @override
  Widget build(BuildContext context) {
    final themeNotifier = Provider.of<ThemeNotifier>(context);

    return Drawer(
      child: ListView(
        padding: EdgeInsets.zero,
        children: [
          const UserAccountsDrawerHeader(
            accountName: Text("Usuario"),
            accountEmail: Text("correo@ejemplo.com"),
            currentAccountPicture: CircleAvatar(
              backgroundImage: AssetImage("assets/avatar.png"),
            ),
          ),
          ListTile(
            leading: const Icon(Icons.person),
            title: const Text("Perfil"),
            onTap: () {
              Navigator.pop(context);
            },
          ),
          ListTile(
            leading: const Icon(Icons.task),
            title: const Text("Tareas"),
            onTap: () {
              Navigator.pop(context);
            },
          ),
          const Divider(),
          SwitchListTile(
            title: const Text("Modo oscuro"),
            secondary: const Icon(Icons.brightness_6),
            value: themeNotifier.isDarkMode,
            onChanged: (value) {
              themeNotifier.toggleTheme();
            },
          ),
          ListTile(
            leading: const Icon(Icons.logout),
            title: const Text("Cerrar sesión"),
            onTap: () {
              Navigator.pushAndRemoveUntil(
                context,
                MaterialPageRoute(builder: (context) => const LoginPage()),
                (route) => false,
              );
            },
          ),
        ],
      ),
    );
  }
}