import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/foundation.dart';

Future initFirebase() async {
  if (kIsWeb) {
    await Firebase.initializeApp(
        options: FirebaseOptions(
            apiKey: "AIzaSyAeYw4_PhZSpYTvi3rfIWq5p8dJzML0JZc",
            authDomain: "meeting-connectio.firebaseapp.com",
            projectId: "meeting-connectio",
            storageBucket: "meeting-connectio.appspot.com",
            messagingSenderId: "789237583086",
            appId: "1:789237583086:web:b3d8a741b424ce35f337ff"));
  } else {
    await Firebase.initializeApp();
  }
}
