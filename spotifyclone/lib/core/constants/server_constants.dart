// 1. Import kIsWeb
import 'package:flutter/foundation.dart' show kIsWeb;

// 2. Keep the dart:io import, but we will guard its use
import 'dart:io';

class ServerConstants {
  // 3. Change serverUrl to a getter
  static String get serverUrl {
    if (kIsWeb) {
      // 4. If we are on web, always return localhost
      return "http://127.0.0.1:8000";
    }

    // 5. If we are NOT on web, it is now safe to use Platform
    if (Platform.isAndroid) {
      // For Android emulators
      return "http://10.5.8.47:8000";
    }

    // For iOS simulators, Desktop, etc.
    return "http://127.0.0.1:8000";
  }
}
