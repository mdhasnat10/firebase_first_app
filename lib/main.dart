import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_first_app/firebase_options.dart';
import 'package:firebase_first_app/screens/home.dart';
import 'package:firebase_first_app/screens/signin_Screen.dart';
import 'package:firebase_first_app/screens/signup_screen.dart';
import 'package:flutter/material.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return StreamBuilder(
      stream: FirebaseAuth.instance.authStateChanges(),
      builder: (context, asyncSnapshot) {
        print(asyncSnapshot.data);
        return MaterialApp(
          debugShowCheckedModeBanner: false,
          initialRoute: asyncSnapshot.data != null ? '/home' : '/sign-in',
          onGenerateRoute: (settings) {
            Widget widget = SizedBox();
            switch (settings.name) {
              case '/sign-in':
                widget = SignInScreen();
              case '/sign-up':
                widget = SignUpScreen();
              case '/home':
                widget = HomeScreen();
            }
            return MaterialPageRoute(builder: (context) => widget);
          },
        );
      },
    );
  }
}
