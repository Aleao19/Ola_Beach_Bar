import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/foundation.dart';

Future initFirebase() async {
  if (kIsWeb) {
    await Firebase.initializeApp(
        options: FirebaseOptions(
            apiKey: "AIzaSyBFeSsD7KF-gVaHqs3UMRvpdF5hpI1_kP4",
            authDomain: "olasbeach-e9e07.firebaseapp.com",
            projectId: "olasbeach-e9e07",
            storageBucket: "olasbeach-e9e07.firebasestorage.app",
            messagingSenderId: "394613399988",
            appId: "1:394613399988:web:e80f6cfe25b83a5caed2e1",
            measurementId: "G-GMBQGCK7QT"));
  } else {
    await Firebase.initializeApp();
  }
}
