# Menghubungkan easy_localization dengan Firebase Remote Config

Pingin ganti copy tanpa rilis baru? Ini cara santai pakai `easy_localization` + Firebase Remote Config. Intinya: teks disimpan di server, app ambil otomatis, tim konten tinggal update di Firebase Console.

## Sekilas alur (versi ngobrol)
- Teks per bahasa disimpan sebagai JSON string di Firebase Remote Config.
- Ada “ban serep” JSON lokal di app kalau fetch gagal.
- Loader khusus (`RemoteConfigAssetLoader`) ngubah string tadi jadi map yang dimakan `easy_localization`.
- `EasyLocalization` bungkus `MaterialApp`, widget cukup panggil `.tr()`.

## Persiapan cepat
- Pastikan dependency di `pubspec.yaml`:
  ```yaml
  firebase_core: ^4.2.1
  firebase_remote_config: ^6.1.2
  easy_localization: ^3.0.5
  ```
- Project Firebase sudah terhubung (ada `firebase_options.dart`).
- Remote Config aktif di project yang sama.

## 1) Fallback JSON lokal (ban serep)
File: `lib/firebase_remote_config_defaults.dart`

- Simpan teks default per bahasa, format map -> string JSON:
  ```dart
  static const Map<String, dynamic> defaults = {
    "en-US": r'''{ ... }''',
    "id-ID": r'''{ ... }''',
  };
  ```
- Key dalam JSON samakan dengan yang dipakai di UI, contoh:
  ```json
  {
    "header": { "title": "Plan for today" },
    "quick_actions": { "focus": "Start focus" }
  }
  ```

## 2) Service Remote Config
File: `lib/firebase_remote_config_service.dart`

- Inisialisasi, set default, fetch, dan activate:
  ```dart
  await firebaseRemoteConfig.setConfigSettings(
    RemoteConfigSettings(
      fetchTimeout: const Duration(seconds: 10),
      minimumFetchInterval: kDebugMode
          ? const Duration(seconds: 2)   // biar cepet pas dev
          : const Duration(hours: 6),    // lebih hemat di produksi
    ),
  );

  firebaseRemoteConfig.onConfigUpdated.listen((event) async {
    await firebaseRemoteConfig.fetchAndActivate();
  });

  await firebaseRemoteConfig.setDefaults({...FirebaseRemoteConfigDefaults.defaults});
  await firebaseRemoteConfig.fetchAndActivate();
  ```
- Getter `enUSTranslation` dan `idIDTranslation` baca key `en_US` dan `id_ID` dari Remote Config (isinya string JSON).

## 3) Loader khusus untuk easy_localization
File: `lib/remote_config_asset_loader.dart`

- Convert string JSON jadi map berdasarkan locale tag (`en-US`, `id-ID`):
  ```dart
  class RemoteConfigAssetLoader extends AssetLoader {
    const RemoteConfigAssetLoader(this.translations);

    @override
    Future<Map<String, dynamic>> load(String path, Locale locale) async {
      final key = locale.toLanguageTag(); // contoh: en-US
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
  }
  ```
- Kalau JSON-nya rusak, loader kasih map kosong supaya app tetap aman.

## 4) Rangkai di `main.dart`
File: `lib/main.dart`

Urutan singkat:
1. Init Flutter + EasyLocalization.
2. Init Firebase.
3. Init Remote Config (ambil data).
4. Jalankan app dengan `EasyLocalization`.

```dart
await EasyLocalization.ensureInitialized();
await Firebase.initializeApp(
  options: DefaultFirebaseOptions.currentPlatform,
);

final firebaseRemoteConfigService = FirebaseRemoteConfigService();
await firebaseRemoteConfigService.init();

runApp(
  EasyLocalization(
    supportedLocales: const [Locale('en', 'US'), Locale('id', 'ID')],
    path: 'remote-config', // wajib ada, tapi tidak dipakai
    fallbackLocale: const Locale('en', 'US'),
    assetLoader: RemoteConfigAssetLoader(
      RemoteConfigAssetLoader.fromService(firebaseRemoteConfigService),
    ),
    child: const MainApp(),
  ),
);
```

## 5) Pakai `.tr()` di widget
File: `lib/home_screen.dart`

- Contoh:
  ```dart
  Text('header.title'.tr());              // judul header
  Text('quick_actions.focus'.tr());       // label tombol
  Text('highlight.progress'.tr(args: ['68']));
  ```
- Switch bahasa pakai `context.setLocale(Locale('id', 'ID'))`; teks langsung pakai data dari Remote Config.

## 6) Update copy di Firebase Console
1. Buka **Remote Config**.
2. Tambah/ubah parameter:
   - Key: `en_US` (Inggris), `id_ID` (Indonesia).
   - Tipe: **String**.
   - Value: JSON valid, contoh:
     ```json
     {
       "header": { "title": "Plan for today" },
       "quick_actions": { "focus": "Start focus" },
       "schedule": { "add": "Add" }
     }
     ```
3. Klik **Publish Changes**.
4. Di app:
   - Debug: interval fetch 2 detik (perubahan hampir instan).
   - Rilis: interval 6 jam. Mau paksa refresh? Tambah tombol yang memanggil `fetchAndActivate()`.

## 7) Tips santai
- Konsisten key: Remote Config pakai underscore (`en_US`), loader pakai dash (`en-US`). Sudah dijembatani di `RemoteConfigAssetLoader.fromService`.
- Simpan JSON apa adanya, jangan double-escape.
- Cek validitas JSON sebelum publish (lint di editor cukup).
- Butuh jejak error? Tambah log atau kirim ke Crashlytics saat fetch/parse gagal.

## 8) Coba sendiri
- Jalankan: `flutter run`.
- Ganti bahasa lewat switcher di kanan atas.
- Mau simulasi tanpa backend? Ubah default di `firebase_remote_config_defaults.dart`.
- Tambah log di `FirebaseRemoteConfigService.init()` buat lihat proses fetch.

## Penutup
Pola ini bikin teks UI fleksibel tanpa nunggu review store. Konten di server, fallback di app, dan UI tinggal `.tr()`. Copy saja tulisan ini ke Medium, beri sedikit visual, dan siap tayang.
