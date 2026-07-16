import 'package:firebase_first_app/utils/snack_bar_message.dart';
import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';

class SignUpScreen extends StatefulWidget {
  const SignUpScreen({super.key});

  @override
  State<SignUpScreen> createState() => _SignUpScreenState();
}

class _SignUpScreenState extends State<SignUpScreen> {
  final TextEditingController _emailTEController = TextEditingController();
  final TextEditingController _passwordTEController = TextEditingController();

  final FirebaseAuth _firebaseAuth = FirebaseAuth.instance;
  bool _signUpInProgess = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Sign Up')),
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
            Visibility(
              visible: _signUpInProgess == false,
              replacement: Center(child: CircularProgressIndicator()),
              child: FilledButton(
                onPressed: () {
                  _onTapSignUpButton();
                },
                child: const Text('Sign-Up'),
              ),
            ),
            TextButton(
              onPressed: () {
                _onTapSignInButton();
              },
              child: const Text('Already have an account?   Sign-In'),
            ),
          ],
        ),
      ),
    );
  }

  void _onTapSignInButton() {
    Navigator.pop(context);
  }

  Future<void> _onTapSignUpButton() async {
    //TODO Form validation
    //Create a new user with email and password
    try {
      _signUpInProgess = true;
      setState(() {});
      await _firebaseAuth.createUserWithEmailAndPassword(
        email: _emailTEController.text,
        password: _passwordTEController.text,
      );
      _clearTextFields();
      showSnackBarMessage(context, 'New user created');
    } on FirebaseAuthException catch (e) {
      if (e.code == 'email-already-in-use') {
        //TODO What ever you want
      }

      debugPrint(e.stackTrace.toString());
      debugPrint(e.code);
      showSnackBarMessage(context, e.message ?? 'Something went wrong!');
    } on Exception catch (e) {
      debugPrint(e.toString());
    } finally {
      _signUpInProgess = false;
      setState(() {});
    }
  }

  void _clearTextFields() {
    _emailTEController.clear();
    _passwordTEController.clear();
  }

  @override
  void dispose() {
    // TODO: implement dispose
    _emailTEController.dispose();
    _passwordTEController.dispose();

    super.dispose();
  }
}
