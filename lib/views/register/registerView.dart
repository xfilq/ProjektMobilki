import 'package:flutter/material.dart';
import 'package:untitled4/utils/myColors.dart';
import 'package:untitled4/utils/myImages.dart';
import 'package:untitled4/utils/myTexts.dart';
import 'package:untitled4/views/login/loginView.dart';

class RegisterView extends StatefulWidget {
  const RegisterView({super.key});

  @override
  State<RegisterView> createState() => _RegisterViewState();
}

class _RegisterViewState extends State<RegisterView> {
  bool _obscurePassword = true;
  bool _obscureConfirmPassword = true;

  OutlineInputBorder get _roundedBorder => OutlineInputBorder(
    borderRadius: BorderRadius.circular(15),
    borderSide: const BorderSide(
      color: MyColors.borderPurple,
      width: 2,
    ),
  );

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        backgroundColor: Colors.white,
        body: Stack(
          children: [
            Positioned(
              top: 0,
              right: 0,
              child: Image.asset(
                MyImages.ellipses,
                width: 120,
                height: 95,
                fit: BoxFit.contain,
              ),
            ),

            SingleChildScrollView(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const SizedBox(height: 30),
                    InkWell(
                      onTap: () => Navigator.of(context).maybePop(),
                      borderRadius: BorderRadius.circular(10),
                      child: const Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Icon(Icons.chevron_left, color: MyColors.primaryText, size: 22),
                          SizedBox(width: 2),
                          Text(
                            MyTexts.back,
                            style: TextStyle(
                              color: MyColors.primaryText,
                              fontFamily: 'Inter',
                              fontWeight: FontWeight.w400,
                              fontSize: 12,
                              height: 1.25,
                            ),
                          ),
                        ],
                      ),
                    ),

                    const SizedBox(height: 50),

                    const Text(
                      MyTexts.signUp,
                      style: TextStyle(
                        color: MyColors.primaryText,
                        fontFamily: 'Inter',
                        fontWeight: FontWeight.w700,
                        fontSize: 30,
                        height: 36 / 30,
                      ),
                    ),

                    const SizedBox(height: 46),

                    SizedBox(
                      width: 390,
                      height: 50,
                      child: TextField(
                        decoration: InputDecoration(
                          prefixIcon: const Icon(Icons.person_outline, color: MyColors.primaryText),
                          hintText: MyTexts.fullNameInputHint,
                          hintStyle: TextStyle(
                            color: Colors.black.withOpacity(0.3),
                            fontFamily: 'Inter',
                            fontWeight: FontWeight.w400,
                            fontSize: 15,
                            height: 18 / 15,
                          ),
                          isDense: true,
                          contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                          enabledBorder: _roundedBorder,
                          focusedBorder: _roundedBorder,
                        ),
                      ),
                    ),

                    const SizedBox(height: 40),

                    SizedBox(
                      width: 390,
                      height: 50,
                      child: TextField(
                        keyboardType: TextInputType.emailAddress,
                        decoration: InputDecoration(
                          prefixIcon: const Icon(Icons.email_outlined, color: MyColors.primaryText),
                          hintText: MyTexts.emailInputHint,
                          hintStyle: TextStyle(
                            color: Colors.black.withOpacity(0.3),
                            fontFamily: 'Inter',
                            fontWeight: FontWeight.w400,
                            fontSize: 15,
                            height: 18 / 15,
                          ),
                          isDense: true,
                          contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                          enabledBorder: _roundedBorder,
                          focusedBorder: _roundedBorder,
                        ),
                      ),
                    ),

                    const SizedBox(height: 40),

                    SizedBox(
                      width: 390,
                      height: 50,
                      child: TextField(
                        obscureText: _obscurePassword,
                        decoration: InputDecoration(
                          prefixIcon: const Icon(Icons.lock_outline, color: MyColors.primaryText),
                          suffixIcon: IconButton(
                            icon: Icon(
                              _obscurePassword
                                  ? Icons.visibility_off_outlined
                                  : Icons.visibility_outlined,
                              color: Colors.black.withOpacity(0.7),
                            ),
                            onPressed: () => setState(() => _obscurePassword = !_obscurePassword),
                          ),
                          hintText: MyTexts.passwordInputHint,
                          hintStyle: TextStyle(
                            color: Colors.black.withOpacity(0.3),
                            fontFamily: 'Inter',
                            fontWeight: FontWeight.w400,
                            fontSize: 15,
                            height: 18 / 15,
                          ),
                          isDense: true,
                          contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                          enabledBorder: _roundedBorder,
                          focusedBorder: _roundedBorder,
                        ),
                      ),
                    ),

                    const SizedBox(height: 40),

                    SizedBox(
                      width: 390,
                      height: 50,
                      child: TextField(
                        obscureText: _obscureConfirmPassword,
                        decoration: InputDecoration(
                          prefixIcon: const Icon(Icons.lock_outline, color: MyColors.primaryText),
                          suffixIcon: IconButton(
                            icon: Icon(
                              _obscureConfirmPassword
                                  ? Icons.visibility_off_outlined
                                  : Icons.visibility_outlined,
                              color: Colors.black.withOpacity(0.7),
                            ),
                            onPressed: () => setState(
                                  () => _obscureConfirmPassword = !_obscureConfirmPassword,
                            ),
                          ),
                          hintText: MyTexts.confirmPasswordInputHint,
                          hintStyle: TextStyle(
                            color: Colors.black.withOpacity(0.3),
                            fontFamily: 'Inter',
                            fontWeight: FontWeight.w400,
                            fontSize: 15,
                            height: 18 / 15,
                          ),
                          isDense: true,
                          contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                          enabledBorder: _roundedBorder,
                          focusedBorder: _roundedBorder,
                        ),
                      ),
                    ),

                    const SizedBox(height: 80),

                    SizedBox(
                      width: 390,
                      height: 50,
                      child: ElevatedButton(
                        onPressed: () {},
                        style: ElevatedButton.styleFrom(
                          backgroundColor: MyColors.buttonPurple,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(15),
                          ),
                          elevation: 0,
                        ),
                        child: const Text(
                          MyTexts.signUp,
                          style: TextStyle(
                            color: Colors.white,
                            fontFamily: 'Inter',
                            fontWeight: FontWeight.w700,
                            fontSize: 15,
                            height: 18 / 15,
                          ),
                        ),
                      ),
                    ),

                    const SizedBox(height: 140),

                    Center(
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text(
                            MyTexts.alreadyHaveAccount,
                            style: TextStyle(
                              color: MyColors.primaryText,
                              fontFamily: 'Inter',
                              fontWeight: FontWeight.w400,
                              fontSize: 15,
                              height: 18 / 15,
                            ),
                          ),
                          SizedBox(width: 8),
                          InkWell(
                            onTap: () {
                              FocusManager.instance.primaryFocus?.unfocus();

                              Navigator.of(context).push(PageRouteBuilder(
                                pageBuilder: (_, __, ___) => const LoginView(),
                                transitionDuration: const Duration(milliseconds: 320),
                                reverseTransitionDuration: const Duration(milliseconds: 260),
                                transitionsBuilder: (_, animation, secondaryAnimation, child) {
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
                              ));
                            },
                            borderRadius: BorderRadius.circular(10),
                            child: Text(
                              MyTexts.signIn,
                              style: TextStyle(
                                color: MyColors.primaryText,
                                fontFamily: 'Inter',
                                fontWeight: FontWeight.w700,
                                fontSize: 15,
                                height: 18 / 15,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),

                    const SizedBox(height: 40),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
