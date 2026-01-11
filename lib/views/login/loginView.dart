import 'package:flutter/material.dart';
import 'package:untitled4/utils/myColors.dart';
import 'package:untitled4/utils/myImages.dart';
import 'package:untitled4/views/home/homeView.dart';
import '../register/registerView.dart';
import 'package:untitled4/utils/myTexts.dart';
import 'package:untitled4/utils/userTempData.dart';
import 'package:untitled4/utils/sessionStorage.dart';

class LoginView extends StatefulWidget {
  const LoginView({super.key});

  @override
  State<LoginView> createState() => _LoginViewState();
}

class _LoginViewState extends State<LoginView> {
  final _formKey = GlobalKey<FormState>();

  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();

  bool _obscurePassword = true;

  String? _authError;

  OutlineInputBorder get _roundedBorder => OutlineInputBorder(
    borderRadius: BorderRadius.circular(15),
    borderSide: const BorderSide(
      color: Color(0xFF9747FF),
      width: 2,
    ),
  );

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  bool _isValidEmail(String email) {
    final reg = RegExp(r'^[^\s@]+@[^\s@]+\.[^\s@]+$');
    return reg.hasMatch(email.trim());
  }

  void _handleSignIn() async {
    FocusManager.instance.primaryFocus?.unfocus();

    setState(() => _authError = null);

    final isFormOk = _formKey.currentState?.validate() ?? false;
    if (!isFormOk) return;

    final email = _emailController.text.trim();
    final pass = _passwordController.text;

    final ok = (email == userTempData.userEmail.trim() && pass == userTempData.userPassword);

    if (!ok) {
      setState(() => _authError = 'Invalid email or password.');
      return;
    }

    await SessionService.setLoggedIn(value: true, userName: 'testowy123', email: email); //todo zaimplementowac z bazki

    Navigator.of(context).pushReplacement(
      PageRouteBuilder(
        pageBuilder: (_, __, ___) => const HomeView(),
        transitionDuration: const Duration(milliseconds: 320),
        reverseTransitionDuration: const Duration(milliseconds: 260),
        transitionsBuilder: (_, animation, __, child) {
          final curved = CurvedAnimation(
            parent: animation,
            curve: Curves.easeOutCubic,
            reverseCurve: Curves.easeInCubic,
          );

          return SlideTransition(
            position: Tween<Offset>(
              begin: const Offset(0.08, 0),
              end: Offset.zero,
            ).animate(curved),
            child: FadeTransition(
              opacity: Tween<double>(begin: 0.0, end: 1.0).animate(curved),
              child: child,
            ),
          );
        },
      ),
    );
  }

  //builder
  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        backgroundColor: Colors.white,
        body: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 24.0),
            child: Form(
              key: _formKey,
              child: Column(
                mainAxisAlignment: MainAxisAlignment.start,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const SizedBox(height: 62),
                  Center(
                    child: Image.asset(
                      MyImages.logo,
                      width: 120,
                      height: 120,
                    ),
                  ),
                  const SizedBox(height: 30),
                  const Text(
                    MyTexts.signIn,
                    textAlign: TextAlign.left,
                    style: TextStyle(
                      color: Color(0xFF471AA0),
                      fontFamily: 'Inter',
                      fontWeight: FontWeight.w700,
                      fontSize: 30,
                      height: 1.0,
                    ),
                  ),
                  const SizedBox(height: 40),

                  SizedBox(
                    width: 390,
                    height: 60,
                    child: TextFormField(
                      controller: _emailController,
                      keyboardType: TextInputType.emailAddress,
                      autovalidateMode: AutovalidateMode.onUnfocus,
                      validator: (value) {
                        final v = (value ?? '').trim();
                        if (v.isEmpty) return 'Email is required.';
                        if (!_isValidEmail(v)) return 'Invalid email.';
                        return null;
                      },
                      decoration: InputDecoration(
                        prefixIcon: const Icon(Icons.email_outlined, color: Color(0xFF9747FF)),
                        hintText: MyTexts.emailInputHint,
                        hintStyle: const TextStyle(
                          color: Colors.grey,
                          fontFamily: 'Inter',
                        ),
                        isDense: true,
                        contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                        enabledBorder: _roundedBorder,
                        focusedBorder: _roundedBorder,

                        errorStyle: const TextStyle(
                          color: Colors.red,
                          fontSize: 11,
                          height: 1.0,
                          fontFamily: 'Inter',
                        ),
                      ),
                    ),
                  ),

                  const SizedBox(height: 12),

                  SizedBox(
                    width: 390,
                    height: 60,
                    child: TextFormField(
                      controller: _passwordController,
                      obscureText: _obscurePassword,
                      autovalidateMode: AutovalidateMode.onUserInteraction,
                      validator: (value) {
                        final v = value ?? '';
                        if (v.isEmpty) return 'Password is required.';
                        if (v.length < 4) return 'Password must be at least 4 characters.';
                        return null;
                      },
                      decoration: InputDecoration(
                        prefixIcon: const Icon(Icons.lock_outline, color: Color(0xFF9747FF)),
                        suffixIcon: IconButton(
                          icon: Icon(
                            _obscurePassword ? Icons.visibility_off_outlined : Icons.visibility_outlined,
                            color: const Color(0xFF9747FF),
                          ),
                          onPressed: () => setState(() => _obscurePassword = !_obscurePassword),
                        ),
                        hintText: MyTexts.passwordInputHint,
                        hintStyle: const TextStyle(
                          color: Colors.grey,
                          fontFamily: 'Inter',
                        ),
                        isDense: true,
                        contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                        enabledBorder: _roundedBorder,
                        focusedBorder: _roundedBorder,
                        errorStyle: const TextStyle(
                          color: Colors.red,
                          fontSize: 11,
                          height: 1.0,
                          fontFamily: 'Inter',
                        ),
                      ),
                    ),
                  ),

                  if (_authError != null) ...[
                    const SizedBox(height: 6),
                    Text(
                      _authError!,
                      style: const TextStyle(
                        color: Colors.red,
                        fontSize: 12,
                        fontFamily: 'Inter',
                        fontWeight: FontWeight.w400,
                        height: 1.0,
                      ),
                    ),
                  ],

                  const SizedBox(height: 14),

                  SizedBox(
                    width: 390,
                    height: 18,
                    child: Align(
                      alignment: Alignment.centerRight,
                      child: InkWell(
                        borderRadius: BorderRadius.circular(10),
                        onTap: () {},
                        child: const Text(
                          MyTexts.forgetPassword,
                          style: TextStyle(
                            color: Color(0xFF471AA0),
                            fontFamily: 'Inter',
                            fontWeight: FontWeight.w700,
                            fontSize: 15,
                            height: 1.0,
                          ),
                        ),
                      ),
                    ),
                  ),

                  const SizedBox(height: 30),

                  SizedBox(
                    width: 390,
                    height: 50,
                    child: ElevatedButton(
                      onPressed: _handleSignIn,
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(0xFFBB84E8),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(15),
                        ),
                        elevation: 0,
                      ),
                      child: const Text(
                        MyTexts.signIn,
                        style: TextStyle(
                          color: Colors.white,
                          fontFamily: 'Inter',
                          fontWeight: FontWeight.w700,
                          fontSize: 15,
                          height: 1.0,
                        ),
                      ),
                    ),
                  ),

                  const SizedBox(height: 70),
                  const Center(
                    child: Text(
                      MyTexts.orSignWith,
                      style: TextStyle(
                        color: Color(0xFF471AA0),
                        fontFamily: 'Inter',
                        fontWeight: FontWeight.w400,
                        fontSize: 15,
                        height: 1.0,
                        letterSpacing: 0,
                      ),
                    ),
                  ),
                  const SizedBox(height: 30),

                  Center(
                    child: Row(
                      spacing: 15,
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Container(
                          width: 50,
                          height: 50,
                          decoration: BoxDecoration(
                            color: MyColors.containerColor,
                            borderRadius: BorderRadius.circular(15),
                            boxShadow: [
                              BoxShadow(
                                color: Colors.black.withOpacity(0.15),
                                blurRadius: 12,
                                offset: const Offset(0, 6),
                              )
                            ],
                          ),
                          child: Image.asset(MyImages.googleLogo, width: 25, height: 26),
                        ),
                        Container(
                          width: 50,
                          height: 50,
                          decoration: BoxDecoration(
                            color: MyColors.containerColor,
                            borderRadius: BorderRadius.circular(15),
                            boxShadow: [
                              BoxShadow(
                                color: Colors.black.withOpacity(0.15),
                                blurRadius: 12,
                                offset: const Offset(0, 6),
                              )
                            ],
                          ),
                          child: Image.asset(MyImages.facebookLogo, width: 25, height: 26),
                        ),
                        Container(
                          width: 50,
                          height: 50,
                          decoration: BoxDecoration(
                            color: MyColors.containerColor,
                            borderRadius: BorderRadius.circular(15),
                            boxShadow: [
                              BoxShadow(
                                color: Colors.black.withOpacity(0.15),
                                blurRadius: 12,
                                offset: const Offset(0, 6),
                              )
                            ],
                          ),
                          child: Image.asset(MyImages.xLogo, width: 25, height: 26),
                        ),
                        Container(
                          width: 50,
                          height: 50,
                          decoration: BoxDecoration(
                            color: MyColors.containerColor,
                            borderRadius: BorderRadius.circular(15),
                            boxShadow: [
                              BoxShadow(
                                color: Colors.black.withOpacity(0.15),
                                blurRadius: 12,
                                offset: const Offset(0, 6),
                              )
                            ],
                          ),
                          child: Image.asset(MyImages.linkedinLogo, width: 25, height: 26),
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(height: 70),

                  Center(
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        const Text(
                          MyTexts.dontHaveAccount,
                          style: TextStyle(
                            color: Color(0xFF471AA0),
                            fontFamily: 'Inter',
                            fontWeight: FontWeight.w400,
                            fontSize: 15,
                            height: 1.0,
                            letterSpacing: 0,
                          ),
                        ),
                        const SizedBox(width: 20),
                        InkWell(
                          onTap: () {
                            FocusManager.instance.primaryFocus?.unfocus();
                            Navigator.of(context).push(
                              PageRouteBuilder(
                                pageBuilder: (_, __, ___) => const RegisterView(),
                                transitionDuration: const Duration(milliseconds: 320),
                                reverseTransitionDuration: const Duration(milliseconds: 260),
                                transitionsBuilder: (_, animation, __, child) {
                                  final curved = CurvedAnimation(
                                    parent: animation,
                                    curve: Curves.easeOutCubic,
                                    reverseCurve: Curves.easeInCubic,
                                  );

                                  return SlideTransition(
                                    position: Tween<Offset>(
                                      begin: const Offset(0.08, 0),
                                      end: Offset.zero,
                                    ).animate(curved),
                                    child: FadeTransition(
                                      opacity: Tween<double>(begin: 0.0, end: 1.0).animate(curved),
                                      child: child,
                                    ),
                                  );
                                },
                              ),
                            );
                          },
                          borderRadius: BorderRadius.circular(10),
                          child: const Text(
                            MyTexts.signUp,
                            style: TextStyle(
                              color: Color(0xFF471AA0),
                              fontFamily: 'Inter',
                              fontWeight: FontWeight.bold,
                              fontSize: 15,
                              height: 1.0,
                              letterSpacing: 0,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(height: 30),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
