import 'package:firebase_core/firebase_core.dart';

class FirebaseConfig {
  static const String projectId = 'dwior-pos';
  static const String apiKey = 'YOUR_API_KEY_HERE';
  static const String appId = 'YOUR_APP_ID_HERE';
  static const String messagingSenderId = 'YOUR_SENDER_ID_HERE';

  static FirebaseOptions get options => const FirebaseOptions(
    apiKey: apiKey,
    appId: appId,
    messagingSenderId: messagingSenderId,
    projectId: projectId,
  );

  static Future<void> initialize() async {
    await Firebase.initializeApp(options: options);
  }
}
