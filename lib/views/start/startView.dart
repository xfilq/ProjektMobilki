import 'package:flutter/material.dart';
import 'package:untitled4/utils/sessionStorage.dart';
import 'package:untitled4/views/home/homeView.dart';
import 'package:untitled4/views/login/loginView.dart';

class StartView extends StatelessWidget {
  const StartView({super.key});

  @override
  Widget build(BuildContext context) {
    return FutureBuilder<bool>(
      future: SessionService.isLoggedIn(),
      builder: (context, snapshot) {
        if (snapshot.connectionState != ConnectionState.done) {
          return const Scaffold(
            body: Center(child: CircularProgressIndicator()),
          );
        }

        final logged = snapshot.data ?? false;
        return logged ? const HomeView() : const LoginView();
      },
    );
  }
}
