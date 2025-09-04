import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:project_lab_rat/firebase_msg.dart';
import 'package:project_lab_rat/firebase_options.dart';

import 'app.dart';

void main() async {

  WidgetsFlutterBinding.ensureInitialized();

  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform
  );

  await FirebaseMsg().initFCM();

  runApp(const MyApp());
}