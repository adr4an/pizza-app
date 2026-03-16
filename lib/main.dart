import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:pizza_app/app.dart';
import 'package:pizza_app/core/di/di.dart';
import 'package:pizza_app/firebase_options.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // Firebase initialization
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );

  // DI initialization
  await setUpDi();

  runApp(const MyApp());

}
