import 'package:flutter/material.dart';
import 'screens/home.dart';
import 'screens/identifier.dart';
import 'screens/library.dart';
import 'screens/layout.dart';
import 'screens/simple_screens.dart';

void main() {
  runApp(const ComponentIdentifierApp());
}

class ComponentIdentifierApp extends StatelessWidget {
  const ComponentIdentifierApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'AI Component Identifier',
      themeMode: ThemeMode.dark,
      darkTheme: ThemeData(
        brightness: Brightness.dark,
        scaffoldBackgroundColor: const Color(0xFF0F172A),
        colorScheme: const ColorScheme.dark(
          primary: Colors.cyanAccent,
          secondary: Colors.blueAccent,
          surface: Color(0xFF1E293B),
          background: Color(0xFF0F172A),
        ),
        appBarTheme: const AppBarTheme(
          backgroundColor: Color(0xFF1E293B),
          elevation: 0,
        ),
        elevatedButtonTheme: ElevatedButtonThemeData(
          style: ElevatedButton.styleFrom(
            backgroundColor: Colors.cyan,
            foregroundColor: Colors.black,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(8),
            ),
          ),
        ),
        fontFamily: 'Roboto',
      ),
      initialRoute: '/',
      routes: {
        '/': (context) => const MainLayout(child: HomeScreen()),
        '/home': (context) => const MainLayout(child: HomeScreen()),
        '/identifier': (context) => const MainLayout(child: IdentifierScreen()),
        '/library': (context) => const MainLayout(child: LibraryScreen()),
        '/learning': (context) => const MainLayout(child: SimpleTextScreen(title: 'Learning Center')),
        '/circuits': (context) => const MainLayout(child: SimpleTextScreen(title: 'Circuit Applications')),
        '/about': (context) => const MainLayout(child: SimpleTextScreen(title: 'About Project')),
        '/contact': (context) => const MainLayout(child: SimpleTextScreen(title: 'Contact')),
      },
    );
  }
}
