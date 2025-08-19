import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/foundation.dart';

Future initFirebase() async {
  if (kIsWeb) {
    await Firebase.initializeApp(
        options: FirebaseOptions(
            apiKey: "AIzaSyAb4GR1n33ufZogvXlcbBTAGNOOUM3Tk8g",
            authDomain: "cruzroja-4b017.firebaseapp.com",
            projectId: "cruzroja-4b017",
            storageBucket: "cruzroja-4b017.firebasestorage.app",
            messagingSenderId: "16299446730",
            appId: "1:16299446730:web:5bd0abb20c551747b33f33"));
  } else {
    await Firebase.initializeApp();
  }
}
