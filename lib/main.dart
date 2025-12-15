import 'package:clean_architecture/firebase_options.dart';
import 'package:clean_architecture/firebase_remote_config_service.dart';
import 'package:clean_architecture/home_screen.dart';
import 'package:clean_architecture/remote_config_asset_loader.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await EasyLocalization.ensureInitialized();
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );

  final firebaseRemoteConfigService = FirebaseRemoteConfigService();
  await firebaseRemoteConfigService.init();

  runApp(
    EasyLocalization(
      supportedLocales: const [Locale('en', 'US'), Locale('id', 'ID')],
      path: 'remote-config',
      fallbackLocale: const Locale('en', 'US'),
      assetLoader: RemoteConfigAssetLoader(
        RemoteConfigAssetLoader.fromService(firebaseRemoteConfigService),
      ),
      child: const MainApp(),
    ),
  );
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      localizationsDelegates: context.localizationDelegates,
      supportedLocales: context.supportedLocales,
      locale: context.locale,
      home: const HomeScreen(),
    );
  }
}
