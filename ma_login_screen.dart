import 'package:flutter/material.dart';
import 'package:ls_application/ma_movie_app/ma_movie_screens/ma_login_screen/ma_login_viewmodel.dart';
import 'package:ls_application/ma_movie_app/ma_movie_screens/ma_signup_screen/ma_signup_screen.dart';
import 'package:ls_application/ma_movie_app/ma_screens/ma_home_screen/ma_home_screen.dart';
import 'package:ls_application/ma_movie_app/ma_utils/ma_colors.dart';
import 'package:ls_application/ma_movie_app/ma_utils/ma_dimensions.dart';
import 'package:ls_application/ma_movie_app/ma_utils/ma_string.dart';
import 'package:provider/provider.dart';

class MALoginScreen extends StatefulWidget {
  const MALoginScreen({super.key});

  @override
  State<MALoginScreen> createState() => _MALoginScreenState();
}

class _MALoginScreenState extends State<MALoginScreen> {
  final _formKey = GlobalKey<FormState>();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    final loginviewmodel = Provider.of<MALoginViewmodel>(context);

    return Scaffold(
      backgroundColor: MAColors.cvBlue,
      body: Padding(
        padding: EdgeInsets.all(MADimensions.spacing_16),
        child: ListView(
          children: [
            SizedBox(height: MADimensions.height_50),
            Image.asset(
              'assets/images/Movies.png',
              height: MADimensions.height_250,
              width: MADimensions.width_250,
            ),
            SizedBox(height: MADimensions.height_10),
            Form(
              key: _formKey,
              child: Column(
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.start,
                    children: [
                      Text(
                        MAString.tvEmail,
                        style: TextStyle(
                          color: MAColors.cvLiteGrey,
                          fontSize: MADimensions.font_18,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: MADimensions.height_5),
                  TextFormField(
                    controller: _emailController,
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return MAString.tvEnterEmail;
                      }
                      return null;
                    },
                    style: TextStyle(color: MAColors.cvWhite),
                    decoration: InputDecoration(
                      fillColor: MAColors.cvGreyBackground,
                      filled: true,
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(
                          MADimensions.radius_50,
                        ),
                      ),
                    ),
                  ),
                  SizedBox(height: MADimensions.height_10),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.start,
                    children: [
                      Text(
                        MAString.tvPassword,
                        style: TextStyle(
                          color: MAColors.cvLiteGrey,
                          fontSize: MADimensions.font_18,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: MADimensions.height_5),
                  TextFormField(
                    controller: _passwordController,
                    obscureText: true,
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return MAString.tvEnterPassword;
                      }
                      return null;
                    },
                    style: TextStyle(color: MAColors.cvWhite),
                    decoration: InputDecoration(
                      fillColor: MAColors.cvGreyBackground,
                      filled: true,
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(
                          MADimensions.radius_50,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),

            SizedBox(height: MADimensions.height_40),

            Column(
              children: [
                SizedBox(
                  height: MADimensions.height_40,
                  width: MADimensions.width_150,
                  child: ElevatedButton(
                    onPressed: loginviewmodel.isLoading
                        ? null
                        : () async {
                            if (!_formKey.currentState!.validate()) return;

                            final success = await loginviewmodel.login(
                              _emailController.text.trim(),
                              _passwordController.text.trim(),
                            );

                            if (success) {
                              Navigator.pushReplacement(
                                context,
                                MaterialPageRoute(
                                  builder: (_) => const MAHomeScreen(),
                                ),
                              );
                            } else {
                              ScaffoldMessenger.of(context).showSnackBar(
                                SnackBar(
                                  content: Text(
                                    loginviewmodel.errorMessage ??
                                        MAString.tvLoginFailed,
                                  ),
                                  backgroundColor: Colors.red,
                                ),
                              );
                            }
                          },
                    child: loginviewmodel.isLoading
                        ? SizedBox(
                            height: MADimensions.height_22,
                            width: MADimensions.width_22,
                            child: CircularProgressIndicator(
                              color: Colors.white,
                              strokeWidth: 2,
                            ),
                          )
                        : Text(
                            MAString.tvLogin,
                            style: TextStyle(
                              fontSize: MADimensions.font_20,
                              color: MAColors.cvWhite,
                            ),
                          ),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: MAColors.cvViolet,
                    ),
                  ),
                ),

                SizedBox(height: MADimensions.height_10),

                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      MAString.tvDontHaveAccount,
                      style: TextStyle(
                        color: MAColors.cvWhite,
                        fontSize: MADimensions.font_15,
                      ),
                    ),
                    TextButton(
                      onPressed: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) => const MASignupScreen(),
                          ),
                        );
                      },
                      child: Text(
                        MAString.tvSignUp,
                        style: TextStyle(
                          color: MAColors.cvViolet,
                          fontSize: MADimensions.font_15,
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
