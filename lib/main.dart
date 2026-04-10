import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'providers/user_provider.dart';
import 'presentation/screens/user_profile_screen.dart';

void main() {
  runApp(const MyApp());
}

/// 🌙 Elysian User Constellation App
class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (_) => UserProvider()..fetchUsers(), // ✅ Auto-loads!
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        title: 'Users',
        theme: ThemeData(
          useMaterial3: true,
          brightness: Brightness.dark,

          // ✨ Elysian Color Scheme
          colorScheme: const ColorScheme.dark(
            primary: Color(0xFF4FC3F7),
            secondary: Color(0xFFE1BEE7),
            surface: Color(0xFF1A1A3E),
            background: Color(0xFF0F0F23),
          ),

          scaffoldBackgroundColor: const Color(0xFF0C0C1E),

          appBarTheme: const AppBarTheme(
            backgroundColor: Colors.transparent,
            elevation: 0,
            iconTheme: IconThemeData(color: Colors.white),
          ),

          // 💎 Custom typography
          textTheme: const TextTheme(
            headlineMedium: TextStyle(
              fontSize: 28,
              fontWeight: FontWeight.w800,
              color: Colors.white,
              letterSpacing: 1.2,
            ),
            titleLarge: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.w700,
              color: Colors.white,
            ),
          ),

          // 🔘 Button styling
          elevatedButtonTheme: ElevatedButtonThemeData(
            style: ElevatedButton.styleFrom(
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(25),
              ),
              padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 14),
            ),
          ),
        ),
        home: const UserProfileScreen(),
      ),
    );
  }
}
