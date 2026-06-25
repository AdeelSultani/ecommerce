import 'dart:async';

import 'package:ecommerce/utils/screen_size.dart';
import 'package:flutter/material.dart';
import 'app_theme.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
   
   Timer(Duration(seconds: 5), (){
    Navigator.pushReplacementNamed(context, '/login');
   });
    super.initState();
  }
  @override
  Widget build(BuildContext context) {
   

    bool isSmallScreen = ScreenSize.width < 600;

    return Scaffold(
      backgroundColor: AppColors.primary,
      body: SafeArea(
        child: Center(
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: ScreenSize.width * 0.08),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
             
                Container(
                  width: isSmallScreen ? ScreenSize.width* 0.32 : ScreenSize.width * 0.18,
                  height: isSmallScreen ? ScreenSize.width * 0.32 : ScreenSize.width * 0.18,
                  decoration: BoxDecoration(
                    color: AppColors.white,
                    shape: BoxShape.circle,
                    boxShadow: [
                      BoxShadow(
                        color: AppColors.dark.withOpacity(0.15),
                        blurRadius: 12,
                        offset: const Offset(0, 4),
                      ),
                    ],
                  ),
                  child: Icon(
                    Icons.shopping_bag_outlined,
                    size: isSmallScreen ? ScreenSize.width * 0.16 : ScreenSize.width * 0.09,
                    color: AppColors.primary,
                  ),
                ),

                SizedBox(height:  ScreenSize.height * 0.03),

                Text(
                  "Ecommerce App",
                  style: TextStyle(
                    fontSize: isSmallScreen ?  ScreenSize.height * 0.04 :  ScreenSize.height * 0.05,
                    fontWeight: FontWeight.bold,
                    color: AppColors.white,
                    letterSpacing: 1.2,
                  ),
                ),

                SizedBox(height:  ScreenSize.height * 0.012),

                // ----- Tagline -----
                Text(
                  "Best deals, every single day",
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: isSmallScreen ?  ScreenSize.height * 0.018 :  ScreenSize.height * 0.022,
                    color: AppColors.white.withOpacity(0.9),
                  ),
                ),

                SizedBox(height: ScreenSize.height * 0.06),

              
                SizedBox(
                  width: ScreenSize.width * 0.06,
                  height: ScreenSize.width * 0.06,
                  child: CircularProgressIndicator(
                    strokeWidth: 3,
                    valueColor: AlwaysStoppedAnimation<Color>(AppColors.accent),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}