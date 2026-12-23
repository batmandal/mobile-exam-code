import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';

import 'app.dart';
import 'data/local/app_database.dart';
import 'data/local/user_dao.dart';
import 'data/remote/firebase_auth_repository.dart';
import 'firebase_options.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
  FirebaseFirestore.instance.settings = const Settings(
    persistenceEnabled: false,
  );
  final database = await openAppDatabase();

  runApp(
    CargoApp(
      authRepository: FirebaseAuthRepository(
        FirebaseAuth.instance,
        FirebaseFirestore.instance,
        UserDao(database),
      ),
    ),
  );
}
