import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'core/theme/app_theme.dart';
import 'core/theme/theme_notifier.dart';
import 'providers/food_provider.dart'; // Import FoodProvider yang baru
import 'features/auth/login_screen.dart';
import 'features/foods/foods_screen.dart'; // Import FoodScreen yang baru

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        // FoodProvider akan menyimpan token yang didapat dari LoginScreen
        ChangeNotifierProvider(create: (_) => FoodProvider()),
        ChangeNotifierProvider(create: (_) => ThemeNotifier()),
      ],
      child: Consumer<ThemeNotifier>(
        builder: (context, theme, _) {
          return MaterialApp(
            debugShowCheckedModeBanner: false,
            title: 'Delcom Food Chatbot',
            theme: AppTheme.light,
            darkTheme: AppTheme.dark,
            themeMode: theme.themeMode,

            // Set LoginScreen sebagai halaman awal (root)
            home: const LoginScreen(),
          );
        },
      ),
    );
  }
}