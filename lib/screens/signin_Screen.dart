import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_first_app/utils/snack_bar_message.dart';
import 'package:flutter/material.dart';

class SignInScreen extends StatefulWidget {
  const SignInScreen({super.key});

  @override
  State<SignInScreen> createState() => _SignInScreenState();
}

class _SignInScreenState extends State<SignInScreen> {
  final TextEditingController _emailTEController = TextEditingController();
  final TextEditingController _passwordTEController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Sign In')),
      body: Padding(
        padding: const EdgeInsets.all(10.0),
        child: Column(
          spacing: 8,
          children: [
            TextFormField(
              controller: _emailTEController,
              decoration: InputDecoration(
                labelText: 'Email',
                hintText: 'Email',
              ),
            ),
            TextFormField(
              controller: _passwordTEController,
              decoration: InputDecoration(
                labelText: 'Password',
                hintText: 'Password',
              ),
            ),
            FilledButton(
              onPressed: () {
                _onTapSignInButton();
              },
              child: const Text('Sign-In'),
            ),
            TextButton(
              onPressed: () {
                _onTapSignUpButton();
              },
              child: const Text('Dont\' have an account?   Sign-Up'),
            ),
          ],
        ),
      ),
    );
  }

  Future<void> _onTapSignInButton() async {
    try {
      //sign in existing user
      await FirebaseAuth.instance.signInWithEmailAndPassword(
        email: _emailTEController.text,
        password: _passwordTEController.text,
      );
      Navigator.pushNamed(context, '/home');
    } on FirebaseException catch (e) {
      showSnackBarMessage(context, e.message ?? 'Something went wrong!');
    } on Exception catch (e) {
      debugPrint(e.toString());
    }
    ;
  }

  void _onTapSignUpButton() {
    Navigator.pushNamed(context, '/sign-up');
  }

  @override
  void dispose() {
    // TODO: implement dispose
    _emailTEController.dispose();
    _passwordTEController.dispose();

    super.dispose();
  }
}
