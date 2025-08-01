import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:myapp/core/routes/route_name.dart';
import 'package:myapp/core/widgets/base_widgets.dart';

class EntryScreen extends StatefulWidget {
  const EntryScreen({super.key});

  @override
  State<EntryScreen> createState() => _EntryScreenState();
}

class _EntryScreenState extends State<EntryScreen> {
  @override
  void initState() {
    super.initState();
    _goToNextScreen();
  }

  Future<void> _goToNextScreen() async {
    await Future.delayed(const Duration(seconds: 1)); // Splash delay

    if (!mounted) return;

    final user = FirebaseAuth.instance.currentUser;

    if (user != null) {
      // User is logged in
      Navigator.pushReplacementNamed(context, RouteName.homepage);
    } else {
      // User not logged in
      Navigator.pushReplacementNamed(context, RouteName.login);
    }
  }

  @override
  Widget build(BuildContext context) {
    return BaseWidget(
      "Splash",
      false,
      false,
      const Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            CircularProgressIndicator(),
            SizedBox(height: 16),
            Text("Loading..."),
          ],
        ),
      ),
      context,
    ).baseScaffold();
  }
}
