import 'dart:convert';
import 'dart:ui';

import 'package:easy_localization/easy_localization.dart';

import 'firebase_remote_config_service.dart';

class RemoteConfigAssetLoader extends AssetLoader {
  const RemoteConfigAssetLoader(this.translations);

  final Map<String, Map<String, dynamic>> translations;

  @override
  Future<Map<String, dynamic>> load(String path, Locale locale) async {
    final key = locale.toLanguageTag();
    return translations[key] ?? {};
  }

  static Map<String, Map<String, dynamic>> fromService(
    FirebaseRemoteConfigService service,
  ) {
    return {
      'en-US': _decodeJson(service.enUSTranslation),
      'id-ID': _decodeJson(service.idIDTranslation),
    };
  }

  static Map<String, dynamic> _decodeJson(String raw) {
    try {
      final decoded = json.decode(raw);
      if (decoded is Map<String, dynamic>) {
        return decoded;
      }
    } catch (_) {
      // Ignore parsing errors and fall back to an empty map.
    }
    return {};
  }
}
