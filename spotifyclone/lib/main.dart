// Import kIsWeb for the check
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

// Import hive_flutter for web initialization
import 'package:hive/hive.dart';
import 'package:hive_flutter/hive_flutter.dart';
// Keep path_provider for mobile
import 'package:path_provider/path_provider.dart';

import 'package:shared_preferences/shared_preferences.dart';
import 'package:spotifyclone/core/providers/current_user_notifier.dart';
import 'package:spotifyclone/core/theme/theme.dart';
import 'package:spotifyclone/features/auth/view/pages/signup_page.dart';
import 'package:spotifyclone/features/auth/viewmodel/auth_viewmodel.dart';
import 'package:spotifyclone/features/home/view/pages/home_page.dart';
import 'package:just_audio_background/just_audio_background.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // This is fine, just_audio_background supports web
  await JustAudioBackground.init(
    androidNotificationChannelId: 'com.ryanheise.bg_demo.channel.audio',
    androidNotificationChannelName: 'Audio playback',
    androidNotificationOngoing: true,
  );

  // --- 🚀 THE FIX ---
  if (kIsWeb) {
    print("🌐 [Main] Running on Web platform");
    // 1. Use Hive.initFlutter() for web
    await Hive.initFlutter();
  } else {
    // 2. Only use path_provider on mobile
    print("📱 [Main] Running on Mobile platform");
    final dir = await getApplicationDocumentsDirectory();
    Hive.init(dir.path);
  }
  // --- END FIX ---

  // This is common and can be run after the platform-specific init
  await Hive.openBox('songsdb');

  // SharedPreferences also works on all platforms,
  // so it doesn't need to be in the kIsWeb block.
  await SharedPreferences.getInstance();

  final container = ProviderContainer();
  final notifier = await container.read(authViewModelProvider.notifier);
  debugPrint("🔹 [Main] Initializing SharedPreferences...");

  await notifier.initSharedPreferences();

  print("🔹 [Main] Fetching stored user data...");
  final userModel = await notifier.getData();
  print("✅ [Main] User model fetched: $userModel");
  runApp(UncontrolledProviderScope(container: container, child: const MyApp()));
}

class MyApp extends ConsumerWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final currentUser = ref.watch(currentUserProvider);
    return MaterialApp(
      title: 'Music App',
      theme: AppTheme.darkThemeMode,
      home: currentUser == null ? const SignupPage() : const HomePage(),
    );
  }
}
