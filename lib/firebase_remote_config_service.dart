import 'dart:developer' as developer;

import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_remote_config/firebase_remote_config.dart';
import 'package:flutter/foundation.dart';
import 'firebase_remote_config_defaults.dart';

class FirebaseRemoteConfigService {
  static const _logName = 'FirebaseRemoteConfigService';

  FirebaseRemoteConfigService()
    : firebaseRemoteConfig = FirebaseRemoteConfig.instance;

  final FirebaseRemoteConfig firebaseRemoteConfig;

  Future<void> init() async {
    Duration minFetchInterval = const Duration(hours: 6);
    if (kDebugMode) {
      minFetchInterval = const Duration(seconds: 2);
    }

    try {
      await firebaseRemoteConfig.ensureInitialized();
      await firebaseRemoteConfig.setConfigSettings(
        RemoteConfigSettings(
          fetchTimeout: const Duration(seconds: 10),
          minimumFetchInterval: minFetchInterval,
        ),
      );
      firebaseRemoteConfig.onConfigUpdated.listen((event) async {
        await firebaseRemoteConfig.fetchAndActivate();
      });
      await firebaseRemoteConfig.setDefaults({
        ...FirebaseRemoteConfigDefaults.defaults,
      });
      await firebaseRemoteConfig.fetchAndActivate();
    } on FirebaseException catch (e, st) {
      developer.log(
        'Unable to initialize Firebase Remote Config',
        name: _logName,
        error: e,
        stackTrace: st,
      );
    }
  }

  String get enUSTranslation => firebaseRemoteConfig.getString('en_US');
  String get idIDTranslation => firebaseRemoteConfig.getString('id_ID');
}
