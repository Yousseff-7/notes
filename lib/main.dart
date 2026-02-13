import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:notes_app/firebase_options.dart';
import 'package:notes_app/presentation/screens/home_screen.dart';
import 'package:notes_app/presentation/screens/log_in.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() async {
  WidgetsFlutterBinding();
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
  final x = await SharedPreferences.getInstance();
  bool y = x.getBool('isLogged') ?? false;
  runApp(MainApp(z: y,));
}

class MainApp extends StatelessWidget {
  final bool z;
  const MainApp({super.key,required this.z});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(debugShowCheckedModeBanner: false, home:z? HomeScreen() : LogIn());
  }
}
