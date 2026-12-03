import 'package:flutter/material.dart';
import 'package:pookie_chat/component/btnStyle.dart';
import 'package:pookie_chat/services/auth_service.dart';
import 'package:pookie_chat/utils/Color.dart';
import 'package:pookie_chat/utils/Typography.dart';
import 'package:pookie_chat/views/login/signUp.dart';

class SignIn extends StatefulWidget {
  const SignIn({super.key});

  @override
  State<SignIn> createState() => _SignInState();
}

class _SignInState extends State<SignIn> {
  final _formKey = GlobalKey<FormState>();
  final _authService = AuthService();

  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();

  bool _obscurePassword = true;
  bool isLoading = false;
  String? errorMessage;

  Future<void> _login() async {
    if (!_formKey.currentState!.validate()) return;

    setState(() {
      isLoading = true;
      errorMessage = null;
    });

    try {
      final response = await _authService.signIn(
        email: _emailController.text.trim(),
        password: _passwordController.text,
      );

      if (!mounted) return;

      if (response.session != null) {
        // TODO: Vibrasi eh Naviagsi ke halaman utama setelah login suckses
        // Navigator.pushReplacementNamed(context, '/home');
      }
    } catch (e) {
      if (!mounted) return;
      setState(() {
        errorMessage = "Email atau password salah, coba lagi";
      });
    } finally {
      if (mounted) {
        setState(() => isLoading = false);
      }
    }
  }

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        backgroundColor: ColorUtils.backgroundColor,
        body: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.symmetric(
              horizontal: 20.0,
              vertical: 24.0,
            ),
            child: Form(
              key: _formKey,
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  //kartu_utomo
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.fromLTRB(20.0, 32.0, 20.0, 24.0),
                    decoration: BoxDecoration(
                      color: ColorUtils.primaryColor,
                      borderRadius: BorderRadius.circular(12.0),
                    ),
                    child: Column(
                      children: [
                        //Iki jwudul e cik "Pookie Chat"
                        Text(
                          "Pookie Chat",
                          style: TypographyUtils.heading1.copyWith(
                            color: ColorUtils.tertiaryColor,
                          ),
                        ),
                        const SizedBox(height: 28),

                        //Nginput Email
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
                            prefixIcon: const Icon(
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
                              return "Format email tidak valid";
                            }
                            return null;
                          },
                        ),
                        const SizedBox(height: 16),

                        //Nginput Password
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
                            if (value == null || value.isEmpty) {
                              return "Password wajib diisi";
                            }
                            if (value.length < 8) {
                              return "Password minimal 8 karakter";
                            }
                            return null;
                          },
                        ),
                        const SizedBox(height: 16),

                        // Pesan error
                        if (errorMessage != null)
                          Padding(
                            padding: const EdgeInsets.only(bottom: 8.0),
                            child: Text(
                              errorMessage!,
                              style: TypographyUtils.textL_Medium.copyWith(
                                color: Colors.redAccent,
                              ),
                            ),
                          ),

                        const SizedBox(height: 8),

                        //Perkedel Log In
                        ElevatedButton(
                          onPressed: isLoading ? null : _login,
                          style: btnStyle.copyWith(
                            minimumSize: const WidgetStatePropertyAll(
                              Size(double.infinity, 52),
                            ),
                            shape: WidgetStatePropertyAll(
                              RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(12.0),
                              ),
                            ),
                          ),
                            child: isLoading
                              ? const CircularProgressIndicator()
                              : Text(
                                  "Log In",
                                  style: TypographyUtils.subHeading1.copyWith(
                                    color: ColorUtils.primaryColor,
                                  ),
                                ),
                        ),
                        const SizedBox(height: 24),

                      //divider "OR"
                      Row(
                        children: [
                          Expanded(
                            child: Divider(
                              color: ColorUtils.tertiaryColor.withValues(
                                alpha: 0.25,
                              ),
                              thickness: 1,
                            ),
                          ),
                          Padding(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 14.0,
                            ),
                            child: Text(
                              "OR",
                              style: TypographyUtils.textL_Medium.copyWith(
                                color: ColorUtils.tertiaryColor.withValues(
                                  alpha: 0.7,
                                ),
                              ),
                            ),
                          ),
                          Expanded(
                            child: Divider(
                              color: ColorUtils.tertiaryColor.withValues(
                                alpha: 0.25,
                              ),
                              thickness: 1,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 24),

                      //Perkedel Login with Google
                      ElevatedButton(
                        onPressed: () {
                          // Handle Google Login
                        },
                        style: ElevatedButton.styleFrom(
                          backgroundColor: ColorUtils.secondaryColor,
                          elevation: 0,
                          minimumSize: const Size(double.infinity, 52),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12.0),
                          ),
                        ),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            _buildGoogleIcon(),
                            const SizedBox(width: 10),
                            Text(
                              "Login with Google",
                              style: TypographyUtils.textL_Bold.copyWith(
                                color: ColorUtils.tertiaryColor,
                              ),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: 24),

                      //Lali password
                      TextButton(
                        onPressed: () {
                          // Handle forgot password
                        },
                        style: TextButton.styleFrom(
                          padding: EdgeInsets.zero,
                          minimumSize: Size.zero,
                          tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                        ),
                        child: Text(
                          "Forgot password ?",
                          style: TypographyUtils.textL_Medium.copyWith(
                            color: ColorUtils.tertiaryColor,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 16),

                //Kwartu Sign Up
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 12.0,
                    vertical: 12.0,
                  ),
                  width: double.infinity,
                  decoration: BoxDecoration(
                    color: ColorUtils.secondaryColor,
                    borderRadius: BorderRadius.circular(12.0),
                  ),
                  child: Wrap(
                    alignment: WrapAlignment.center,
                    crossAxisAlignment: WrapCrossAlignment.center,
                    spacing: 4.0,
                    children: [
                      Text(
                        "Don’t have an account?",
                        textAlign: TextAlign.center,
                        style: TypographyUtils.textL_Regular.copyWith(
                          color: ColorUtils.backgroundColor,
                        ),
                      ),
                      TextButton(
                        onPressed: () {
                          Navigator.pushReplacement(
                            context,
                            MaterialPageRoute(
                              builder: (context) => const SignUp(),
                            ),
                          );
                        },
                        style: TextButton.styleFrom(
                          padding: EdgeInsets.zero,
                          minimumSize: Size.zero,
                          tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                        ),
                        child: Text(
                          "Sign Up",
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
      ),
    ),
  );
  }

  Widget _buildGoogleIcon() {
    return Image.asset(
      'Assets/img/google_icon.png',
      width: 22,
      height: 22,
      fit: BoxFit.contain,
    );
  }
}
