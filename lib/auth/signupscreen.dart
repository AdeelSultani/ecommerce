import 'package:ecommerce/app_theme.dart';
import 'package:ecommerce/provider/authprovider.dart';
import 'package:ecommerce/utils/app_font_sizes.dart'; // ✅ naya import
import 'package:ecommerce/utils/screen_size.dart';
import 'package:ecommerce/widgets/custombutton.dart';
import 'package:ecommerce/widgets/customtext.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class SignupScreen extends StatefulWidget {
  const SignupScreen({super.key});

  @override
  State<SignupScreen> createState() => _SignupScreenState();
}

class _SignupScreenState extends State<SignupScreen> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  final _confirmPasswordController = TextEditingController();
  String role = 'user';

  void _handleSignup() async {
    if (!_formKey.currentState!.validate()) return;

    final authProvider = Provider.of<AuthProvider>(context, listen: false);

    bool success = await authProvider.signup(
      _nameController.text.trim(),
      _emailController.text.trim(),
      _passwordController.text.trim(),
      role,
    );

    if (!mounted) return;

   if (success) {
      final role = authProvider.user?.role;

      if (role == 'admin') {
        Navigator.pushReplacementNamed(context, '/admin');
      } else {
        Navigator.pushReplacementNamed(context, '/home');
      }
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(authProvider.errorMessage ?? 'Signup failed')),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final authProvider = Provider.of<AuthProvider>(context);

    return Scaffold(
      body: SingleChildScrollView(
        child: LayoutBuilder(
          builder: (context, constraints) {
            double maxWidth;

            if (constraints.maxWidth < 600) {
              maxWidth = constraints.maxWidth * 0.9;
            } else if (constraints.maxWidth < 1000) {
              maxWidth = 500;
            } else {
              maxWidth = 450;
            }

            return Center(
              child: SingleChildScrollView(
                padding: const EdgeInsets.symmetric(vertical: 30),
                child: ConstrainedBox(
                  constraints: BoxConstraints(maxWidth: maxWidth),
                  child: Card(
                    elevation: 10,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Container(
                      padding: EdgeInsets.all(ScreenSize.width * 0.04),
                      decoration: BoxDecoration(
                        color: Colors.white.withOpacity(0.06),
                        borderRadius: BorderRadius.circular(20),
                        border: Border.all(color: Colors.white.withOpacity(0.1)),
                      ),
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Image.asset(
                            'assets/images/person.png',
                            width: ScreenSize.width * 0.2,
                            height: ScreenSize.height * 0.15,
                          ),
                          const SizedBox(height: 10),

                          // ✅ Screen title
                          CustomText(
                            text: 'Create Account',
                            fontSize: AppFontSize.heading2,
                            fontWeight: FontWeight.bold,
                          ),

                          const SizedBox(height: 20),

                          Form(
                            key: _formKey,
                            child: Column(
                              children: [
                                // NAME
                                TextFormField(
                                  controller: _nameController,
                                  style: TextStyle(fontSize: AppFontSize.bodyMedium),
                                  decoration: InputDecoration(
                                    filled: true,
                                    fillColor: Colors.white,
                                    labelText: 'Full Name',
                                    labelStyle: TextStyle(fontSize: AppFontSize.bodyMedium),
                                    hintText: 'John Doe',
                                    prefixIcon: Icon(Icons.person, color: AppColors.primary),
                                    border: OutlineInputBorder(
                                      borderRadius: BorderRadius.circular(15),
                                    ),
                                  ),
                                  validator: (value) {
                                    if (value == null || value.trim().isEmpty) {
                                      return 'enter full name';
                                    }
                                    return null;
                                  },
                                ),

                                const SizedBox(height: 15),

                                // EMAIL
                                TextFormField(
                                  controller: _emailController,
                                  style: TextStyle(fontSize: AppFontSize.bodyMedium),
                                  decoration: InputDecoration(
                                    filled: true,
                                    fillColor: Colors.white,
                                    labelText: 'Email',
                                    labelStyle: TextStyle(fontSize: AppFontSize.bodyMedium),
                                    hintText: 'abc@gmail.com',
                                    prefixIcon: Icon(Icons.email, color: AppColors.primary),
                                    border: OutlineInputBorder(
                                      borderRadius: BorderRadius.circular(15),
                                    ),
                                  ),
                                  validator: (value) {
                                    if (value == null || !value.contains('@')) {
                                      return 'enter valid email';
                                    }
                                    return null;
                                  },
                                ),

                                const SizedBox(height: 15),

                                // PASSWORD
                                TextFormField(
                                  controller: _passwordController,
                                  obscureText: true,
                                  style: TextStyle(fontSize: AppFontSize.bodyMedium),
                                  decoration: InputDecoration(
                                    filled: true,
                                    fillColor: Colors.white,
                                    labelText: 'Password',
                                    labelStyle: TextStyle(fontSize: AppFontSize.bodyMedium),
                                    hintText: '********',
                                    prefixIcon: Icon(Icons.lock, color: AppColors.primary),
                                    border: OutlineInputBorder(
                                      borderRadius: BorderRadius.circular(15),
                                    ),
                                  ),
                                  validator: (value) {
                                    if (value == null || value.length < 6) {
                                      return 'minimum 6 character';
                                    }
                                    return null;
                                  },
                                ),

                                const SizedBox(height: 15),

                                // CONFIRM PASSWORD
                                TextFormField(
                                  controller: _confirmPasswordController,
                                  obscureText: true,
                                  style: TextStyle(fontSize: AppFontSize.bodyMedium),
                                  decoration: InputDecoration(
                                    filled: true,
                                    fillColor: Colors.white,
                                    labelText: 'Confirm Password',
                                    labelStyle: TextStyle(fontSize: AppFontSize.bodyMedium),
                                    hintText: '********',
                                    prefixIcon: Icon(Icons.lock_outline, color: AppColors.primary),
                                    border: OutlineInputBorder(
                                      borderRadius: BorderRadius.circular(15),
                                    ),
                                  ),
                                  validator: (value) {
                                    if (value != _passwordController.text) {
                                      return 'Password mismatch';
                                    }
                                    return null;
                                  },
                                ),

                                const SizedBox(height: 25),

                                // RADIO BUTTONS
                                Row(
                                  children: [
                                    Expanded(
                                      child: InkWell(
                                        onTap: () {
                                          setState(() {
                                            role = 'user';
                                          });
                                        },
                                        child: Row(
                                          children: [
                                            Radio<String>(
                                              value: 'user',
                                              groupValue: role,
                                              activeColor: AppColors.primary,
                                              onChanged: (val) {
                                                setState(() {
                                                  role = val!;
                                                });
                                              },
                                            ),
                                            Flexible(
                                              child: CustomText(
                                                text: 'User',
                                                fontSize: AppFontSize.bodyMedium, // ✅
                                                fontWeight: FontWeight.bold,
                                              ),
                                            ),
                                          ],
                                        ),
                                      ),
                                    ),
                                    Expanded(
                                      child: InkWell(
                                        onTap: () {
                                          setState(() {
                                            role = 'admin';
                                          });
                                        },
                                        child: Row(
                                          children: [
                                            Radio<String>(
                                              value: 'admin',
                                              groupValue: role,
                                              activeColor: AppColors.primary,
                                              onChanged: (val) {
                                                setState(() {
                                                  role = val!;
                                                });
                                              },
                                            ),
                                            Flexible(
                                              child: CustomText(
                                                text: 'Admin',
                                                fontSize: AppFontSize.bodyMedium, // ✅
                                                fontWeight: FontWeight.bold,
                                              ),
                                            ),
                                          ],
                                        ),
                                      ),
                                    ),
                                  ],
                                ),

                                const SizedBox(height: 25),

                                authProvider.isLoading
                                    ? const CircularProgressIndicator()
                                    : CustomButton(
                                        title: 'Sign Up',
                                        fontsize: AppFontSize.buttonLarge, // ✅
                                        onPressed: _handleSignup,
                                        width: double.infinity,
                                        height: ScreenSize.height * 0.06,
                                        borderRadius: 10,
                                      ),

                                const SizedBox(height: 15),

                                TextButton(
                                  onPressed: () {
                                    Navigator.pushReplacementNamed(context, '/login');
                                  },
                                  child: RichText(
                                    text: TextSpan(
                                      text: 'Already have an account? ',
                                      style: TextStyle(
                                        color: AppColors.dark,
                                        fontSize: AppFontSize.caption, // ✅
                                      ),
                                      children: [
                                        TextSpan(
                                          text: 'Login',
                                          style: TextStyle(
                                            color: AppColors.primary,
                                            fontWeight: FontWeight.bold,
                                            fontSize: AppFontSize.caption, // ✅
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}