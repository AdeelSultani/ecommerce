import 'package:ecommerce/app_theme.dart';
import 'package:ecommerce/appstart.dart';
import 'package:ecommerce/auth/loginscreen.dart';
import 'package:ecommerce/auth/signupscreen.dart';
import 'package:ecommerce/provider/authprovider.dart';
import 'package:ecommerce/provider/product_provider.dart';

import 'package:ecommerce/screens/admin/admindashboard.dart';
import 'package:ecommerce/screens/product/add_product_screen.dart';
import 'package:ecommerce/screens/user/home.dart';
import 'package:ecommerce/utils/screen_size.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

void main() {
  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (context) => AuthProvider()),
        ChangeNotifierProvider(create: (context) => ProductProvider()),
      ],
      child: const MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
     ScreenSize.init(context); 
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Flutter Demo',
       theme: AppTheme.lightTheme, 
      initialRoute: '/splash',

      routes: {
        '/splash': (context) => const SplashScreen(),
        '/login': (context) => const LoginScreen(),
        '/signup': (context) => const SignupScreen(),
        '/home': (context) => const HomeScreen(),
        '/admin': (context) => const AdminDashboardScreen(),
        '/addproduct': (context) => const  AddProductScreen(),
      },

    
    );
  }
}