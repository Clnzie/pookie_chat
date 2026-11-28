import 'package:flutter/material.dart';
import 'package:pookie_chat/component/btnStyle.dart';
import 'package:pookie_chat/component/custom_txtField.dart';
import 'package:pookie_chat/services/auth_service.dart';
import 'package:pookie_chat/utils/Color.dart';
import 'package:pookie_chat/utils/Typography.dart';
import 'package:pookie_chat/views/login/signIn.dart';

class SignUp extends StatefulWidget {
  const SignUp({super.key});

  @override
  State<SignUp> createState() => _SignUpState();
}

class _SignUpState extends State<SignUp> {
  final _formKey = GlobalKey<FormState>();
  final _authService = AuthService();

  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  final _confirmPasswordController = TextEditingController();

  bool _obscurePassword = true;
  bool isLoading = false;
  String? errorMessage;
  String? successMessage;

  Future<void> _register() async {
    if (!_formKey.currentState!.validate()) return;

    setState(() {
      isLoading = false;
      errorMessage = null;
      successMessage = null;
    });

    try {
      final response = await _authService.signUp(
        email: _emailController.text,
        password: _passwordController.text,
      );

      if (!mounted) return;

      if (response.session != null) {
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(builder: (context) => SignIn()),
        );
      } else {
        successMessage =
            "Register Berhasil. Silakan cek email untuk verifikasi";
      }
    } on AuthService catch (e) {
      if (!mounted) return;
      setState(() {
        errorMessage = e.toString();
      });
    } catch (e) {
      if (!mounted) return;
      setState(() {
        errorMessage = "Terjadi kesalahan coba lagi";
      });
    } finally {
      if (!mounted) {
        setState(() => isLoading = false);
      }
    }
  }

  @override
  void dispose() {
    // TODO: implement dispose
    _emailController.dispose();
    _passwordController.dispose();
    _confirmPasswordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        backgroundColor: ColorUtils.backgroundColor,
        body: Center(
          child: ListView(
            shrinkWrap: true,
            children: [
              Form(
                key: _formKey,
                child: Container(
                  margin: const EdgeInsets.symmetric(horizontal: 20),
                  padding: const EdgeInsets.symmetric(
                    horizontal: 12,
                    vertical: 16,
                  ),
                  width: double.infinity,
                  decoration: BoxDecoration(
                    color: ColorUtils.primaryColor,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Column(
                    children: [
                      // Title
                      Text("Pookie Chat", style: TypographyUtils.heading1),

                      SizedBox(height: 10),

                      // Subtitle
                      Text(
                        "Sign up to connection with your friends",
                        style: TypographyUtils.textL_Medium,
                      ),

                      SizedBox(height: 26),

                      // Email field
                      TextFormField(
                        controller: _emailController,
                        keyboardType: TextInputType.emailAddress,
                        style: TypographyUtils.subHeading2.copyWith(
                          color: ColorUtils.tertiaryColor,
                          fontWeight: FontWeight.w500,
                        ),
                        cursorColor: ColorUtils.btnColor,
                        decoration: InputDecoration(
                          hintText: "Email",
                          hintStyle: TypographyUtils.textL_Medium.copyWith(
                            color: ColorUtils.tertiaryColor.withValues(
                              alpha: 0.6,
                            ),
                          ),
                          prefixIcon: Icon(
                            Icons.person_outline_rounded,
                            color: ColorUtils.tertiaryColor,
                            size: 22,
                          ),
                          filled: true,
                          fillColor: ColorUtils.secondaryColor,
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(12.0),
                            borderSide: BorderSide.none,
                          ),
                          contentPadding: const EdgeInsets.symmetric(
                            vertical: 18.0,
                            horizontal: 16.0,
                          ),
                        ),
                        validator: (value) {
                          if (value == null || value.trim().isEmpty) {
                            return "Email wajib diisi";
                          }

                          if (!RegExp(
                            r'^[^@\s]+@[^@\s]+\.[^@\s]+$',
                          ).hasMatch(value.trim())) {
                            return "format email tidak valid";
                          }

                          return null;
                        },
                      ),

                      SizedBox(height: 16),

                      // Password field
                      TextFormField(
                        controller: _passwordController,
                        obscureText: _obscurePassword,
                        style: TypographyUtils.subHeading2.copyWith(
                          color: ColorUtils.tertiaryColor,
                          fontWeight: FontWeight.w500,
                        ),
                        cursorColor: ColorUtils.btnColor,
                        decoration: InputDecoration(
                          hintText: "Password",
                          hintStyle: TypographyUtils.textL_Medium.copyWith(
                            color: ColorUtils.tertiaryColor.withValues(
                              alpha: 0.6,
                            ),
                          ),
                          prefixIcon: IconButton(
                            icon: Icon(
                              _obscurePassword
                                  ? Icons.remove_red_eye_outlined
                                  : Icons.visibility_off_outlined,
                              color: ColorUtils.tertiaryColor,
                              size: 22,
                            ),
                            onPressed: () {
                              setState(() {
                                _obscurePassword = !_obscurePassword;
                              });
                            },
                          ),
                          filled: true,
                          fillColor: ColorUtils.secondaryColor,
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(12.0),
                            borderSide: BorderSide.none,
                          ),
                          contentPadding: const EdgeInsets.symmetric(
                            vertical: 18.0,
                            horizontal: 16.0,
                          ),
                        ),
                        validator: (value) {
                          if (value == null || value.length < 8) {
                            return "Password minimal 8 karakter";
                          }

                          return null;
                        },
                      ),

                      SizedBox(height: 16),

                      // Confirm password field
                      TextFormField(
                        controller: _confirmPasswordController,
                        obscureText: _obscurePassword,
                        style: TypographyUtils.subHeading2.copyWith(
                          color: ColorUtils.tertiaryColor,
                          fontWeight: FontWeight.w500,
                        ),
                        cursorColor: ColorUtils.btnColor,
                        decoration: InputDecoration(
                          hintText: "Confirm Password",
                          hintStyle: TypographyUtils.textL_Medium.copyWith(
                            color: ColorUtils.tertiaryColor.withValues(
                              alpha: 0.6,
                            ),
                          ),
                          prefixIcon: IconButton(
                            icon: Icon(
                              _obscurePassword
                                  ? Icons.remove_red_eye_outlined
                                  : Icons.visibility_off_outlined,
                              color: ColorUtils.tertiaryColor,
                              size: 22,
                            ),
                            onPressed: () {
                              setState(() {
                                _obscurePassword = !_obscurePassword;
                              });
                            },
                          ),
                          filled: true,
                          fillColor: ColorUtils.secondaryColor,
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(12.0),
                            borderSide: BorderSide.none,
                          ),
                          contentPadding: const EdgeInsets.symmetric(
                            vertical: 18.0,
                            horizontal: 16.0,
                          ),
                        ),
                        validator: (value) {
                          if (value != _passwordController.text) {
                            return "Password tidak sama";
                          }

                          return null;
                        },
                      ),

                      if (errorMessage != null)
                        Text(
                          errorMessage!,
                          style: TypographyUtils.textL_Medium,
                        ),

                      if (successMessage != null)
                        Text(
                          successMessage!,
                          style: TypographyUtils.textL_Medium,
                        ),

                      SizedBox(height: 26),

                      ElevatedButton(
                        onPressed: isLoading ? null : _register,
                        style: btnStyle.copyWith(
                          minimumSize: WidgetStatePropertyAll(
                            const Size(double.infinity, 34),
                          ),
                        ),
                        child: isLoading
                            ? CircularProgressIndicator()
                            : Text(
                                "Sign Up",
                                style: TypographyUtils.textL_Bold.copyWith(
                                  color: ColorUtils.backgroundColor,
                                ),
                              ),
                      ),

                      SizedBox(height: 26),

                      // Sign up with Google button
                      ElevatedButton(
                        onPressed: () {},
                        style: btnStyle.copyWith(
                          minimumSize: WidgetStatePropertyAll(
                            const Size(double.infinity, 44),
                          ),
                          backgroundColor: WidgetStatePropertyAll(
                            ColorUtils.secondaryColor,
                          ),
                        ),

                        // Sign up with Google button
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Container(
                              width: 24,
                              height: 24,
                              decoration: BoxDecoration(
                                image: DecorationImage(
                                  image: AssetImage(
                                    "Assets/img/google_icon.png",
                                  ),
                                ),
                              ),
                            ),
                            Text(
                              "Sign Up with Google",
                              style: TypographyUtils.textL_Medium,
                            ),
                          ],
                        ),
                      ),

                      // Decision line with "Or" text
                      Padding(
                        padding: const EdgeInsets.symmetric(vertical: 26.0),
                        child: Row(
                          children: [
                            Expanded(
                              child: Divider(
                                color: ColorUtils.tertiaryColor,
                                thickness: 1,
                              ),
                            ),
                            Padding(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 21.0,
                              ),
                              child: Text(
                                "Or",
                                style: TypographyUtils.subHeading2,
                              ),
                            ),
                            Expanded(
                              child: Divider(
                                color: ColorUtils.tertiaryColor,
                                thickness: 1,
                              ),
                            ),
                          ],
                        ),
                      ),

                      // If user already have an account, then show the sign in button
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 12.0,
                          vertical: 12.0,
                        ),
                        width: double.infinity,
                        height: 42,
                        decoration: BoxDecoration(
                          color: ColorUtils.secondaryColor,
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Text(
                              "Have an Account?",
                              textAlign: TextAlign.center,
                              style: TypographyUtils.textL_Medium.copyWith(
                                color: ColorUtils.backgroundColor,
                              ),
                            ),
                            TextButton(
                              onPressed: () {
                                Navigator.pushReplacement(
                                  context,
                                  MaterialPageRoute(
                                    builder: (context) => const SignIn(),
                                  ),
                                );
                              },
                              style: ButtonStyle(
                                padding: WidgetStatePropertyAll<EdgeInsets>(
                                  EdgeInsets.zero,
                                ),
                              ),
                              child: Text(
                                "Sign In",
                                style: TypographyUtils.textL_Bold.copyWith(
                                  color: ColorUtils.tertiaryColor,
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
            ],
          ),
        ),
      ),
    );
  }
}
