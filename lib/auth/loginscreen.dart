import 'package:ecommerce/app_theme.dart';
import 'package:ecommerce/provider/authprovider.dart';
import 'package:ecommerce/utils/app_font_sizes.dart'; // ✅ naya import
import 'package:ecommerce/utils/screen_size.dart';
import 'package:ecommerce/widgets/custombutton.dart';
import 'package:ecommerce/widgets/customtext.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final _formKey = GlobalKey<FormState>();
  TextEditingController _emailController = TextEditingController();
  TextEditingController _passwordController = TextEditingController();
  bool isObscure = true;

  void _handleLogin() async {
    if (!_formKey.currentState!.validate()) return;

    final authProvider = Provider.of<AuthProvider>(context, listen: false);

    bool success = await authProvider.login(
      _emailController.text.trim(),
      _passwordController.text.trim(),
    );

    if (success) {
      final role = authProvider.user?.role;

      if (role == 'admin') {
        Navigator.pushReplacementNamed(context, '/admin');
      } else {
        Navigator.pushReplacementNamed(context, '/home');
      }
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(authProvider.errorMessage ?? 'Login failed')),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final authProvider = Provider.of<AuthProvider>(context);

    return Scaffold(
      backgroundColor: AppColors.primary,
      body: LayoutBuilder(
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
                        SizedBox(height: 10),

                        // ✅ Screen title
                        CustomText(
                          text: 'Login',
                          fontSize: AppFontSize.heading2,
                          fontWeight: FontWeight.bold,
                        ),

                        SizedBox(height: 20),
                        Form(
                          key: _formKey,
                          child: Column(
                            children: [
                              TextFormField(
                                controller: _emailController,
                                style: TextStyle(fontSize: AppFontSize.bodyMedium), // ✅ input text
                                decoration: InputDecoration(
                                  filled: true,
                                  fillColor: Colors.white,
                                  labelText: 'Email',
                                  labelStyle: TextStyle(fontSize: AppFontSize.bodyMedium), // ✅
                                  hintText: 'abc@gmail.com',
                                  prefixIcon: Icon(Icons.email, color: AppColors.primary),
                                  border: OutlineInputBorder(
                                    borderRadius: BorderRadius.circular(15),
                                  ),
                                ),
                                validator: (value) {
                                  if (value == null || !value.contains('@')) {
                                    return 'Enter valid email';
                                  }
                                  return null;
                                },
                              ),
                              SizedBox(height: 15),
                              TextFormField(
                                controller: _passwordController,
                                obscureText: isObscure,
                                style: TextStyle(fontSize: AppFontSize.bodyMedium),
                                decoration: InputDecoration(
                                  filled: true,
                                  fillColor: Colors.white,
                                  labelText: 'Password',
                                  labelStyle: TextStyle(fontSize: AppFontSize.bodyMedium),
                                  hintText: '********',
                                  suffixIcon: IconButton(
                                    onPressed: () {
                                      setState(() {
                                        isObscure = !isObscure;
                                      });
                                    },
                                    icon: Icon(
                                      isObscure ? Icons.visibility_off : Icons.visibility,
                                    ),
                                  ),
                                  prefixIcon: Icon(Icons.lock, color: AppColors.primary),
                                  border: OutlineInputBorder(
                                    borderRadius: BorderRadius.circular(15),
                                  ),
                                ),
                                validator: (value) {
                                  if (value == null || value.isEmpty) {
                                    return 'Enter password';
                                  }
                                  return null;
                                },
                              ),
                              SizedBox(height: 25),

                              authProvider.isLoading
                                  ? const CircularProgressIndicator()
                                  : CustomButton(
                                      title: 'Login',
                                      fontsize: AppFontSize.buttonLarge, // ✅
                                      onPressed: _handleLogin,
                                      width: double.infinity,
                                      height: ScreenSize.height * 0.06,
                                      borderRadius: 10,
                                    ),
                            ],
                          ),
                        ),
                        SizedBox(height: ScreenSize.height * 0.05),

                        Center(
                          child: Wrap(
                            alignment: WrapAlignment.center,
                            crossAxisAlignment: WrapCrossAlignment.center,
                            children: [
                              Text(
                                "Don't have an Account ?",
                                style: TextStyle(fontSize: AppFontSize.caption,color: AppColors.dark), // ✅
                              ),
                              SizedBox(width: ScreenSize.width * 0.014),
                              InkWell(
                                onTap: () {
                                  Navigator.pushReplacementNamed(context, '/signup');
                                },
                                child: Text(
                                  'Sign up',
                                  style: TextStyle(
                                    fontSize: AppFontSize.caption, // ✅
                                    color: AppColors.primary,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        )
                      ],
                    ),
                  ),
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}