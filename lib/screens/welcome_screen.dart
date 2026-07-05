import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:uuid/uuid.dart';
import 'home_screen.dart';

class WelcomeScreen extends StatelessWidget {
  const WelcomeScreen({Key? key}) : super(key: key);

  Future<void> _login(BuildContext context, bool isNewUser) async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    String userKey;

    if (isNewUser) {
      // Generate a new random key
      userKey = const Uuid().v4();
      await prefs.setString('userKey', userKey);
    } else {
      // For simplicity in this assignment, we'll pretend old users already have their key in prefs.
      // In a real app, you'd have a text field here for them to type their old key.
      userKey = prefs.getString('userKey') ?? const Uuid().v4();
      await prefs.setString('userKey', userKey);
    }

    // Navigate to Home Screen and clear navigation history
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(builder: (context) => HomeScreen(userKey: userKey)),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(Icons.edit_note, size: 100, color: Colors.grey),
            const SizedBox(height: 20),
            const Text(
              'My Notes',
              style: TextStyle(fontSize: 32, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 60),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 40),
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.grey[700],
                  minimumSize: const Size(double.infinity, 50),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(25)),
                ),
                onPressed: () => _login(context, true),
                child: const Text('New User', style: TextStyle(color: Colors.white, fontSize: 16)),
              ),
            ),
            const SizedBox(height: 16),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 40),
              child: OutlinedButton(
                style: OutlinedButton.styleFrom(
                  minimumSize: const Size(double.infinity, 50),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(25)),
                ),
                onPressed: () => _login(context, false),
                child: const Text('Old User', style: TextStyle(color: Colors.black54, fontSize: 16)),
              ),
            ),
          ],
        ),
      ),
    );
  }
}