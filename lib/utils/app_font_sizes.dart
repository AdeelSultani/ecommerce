import 'package:ecommerce/utils/screen_size.dart';

// ===========================================
// App Font Size Scale
// Industry standard naming (Material Design jaisa)
// Sabse bara → Sabse chhota, hierarchy ke hisaab se
// ===========================================

class AppFontSize {
  AppFontSize._(); // private constructor

  // 🔵 HEADINGS — Bare titles (jaise "Login", "Create Account")
  static double get heading1 => ScreenSize.width * 0.07;   // Sabse bara — splash/welcome titles
  static double get heading2 => ScreenSize.width * 0.06;   // Screen titles (Login, Signup)
  static double get heading3 => ScreenSize.width * 0.05;   // Section titles

  // 🟢 BODY TEXT — Normal readable text
  static double get bodyLarge => ScreenSize.width * 0.042;   // Important body text
  static double get bodyMedium => ScreenSize.width * 0.038;  // Default text, form labels
  static double get bodySmall => ScreenSize.width * 0.034;   // Secondary text, hints

  // 🟡 BUTTON TEXT
  static double get buttonLarge => ScreenSize.width * 0.042;  // Main CTA buttons (Login, Sign Up)
  static double get buttonSmall => ScreenSize.width * 0.036;  // Secondary buttons

  // 🔴 CAPTION / SMALL TEXT — Notes, helper text, links
  static double get caption => ScreenSize.width * 0.03;     // "Don't have account?" jaisa text
  static double get small => ScreenSize.width * 0.026;       // Sabse chhota — copyright, fine print
}