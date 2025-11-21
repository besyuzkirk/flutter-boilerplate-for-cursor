# Flutter Boilerplate for Cursor

Modern Flutter projeleri için hazırlanmış, Clean Architecture prensiplerine uygun boilerplate proje.

## 🚀 Özellikler

- ✅ **Clean Architecture** - Katmanlı mimari yapısı
- ✅ **Riverpod** - State management
- ✅ **GoRouter** - Navigation ve routing
- ✅ **Hive** - Local storage
- ✅ **Firebase** - Backend servisleri (Auth, Firestore)
- ✅ **Easy Localization** - Çoklu dil desteği (TR/EN)
- ✅ **Material 3 Theme** - Light/Dark theme desteği
- ✅ **Cursor Rules** - Kod standartları ve kuralları

## 📁 Proje Yapısı

```
lib/
├── app/              # App seviyesi yapılandırmalar
│   ├── providers/    # Global providers
│   └── router/       # Route tanımlamaları
├── core/             # Core utilities ve servisler
│   ├── config/       # Uygulama yapılandırmaları
│   ├── constants/    # Sabit değerler
│   ├── exceptions/   # Custom exception'lar
│   ├── services/     # Servisler (Firebase, Hive, Localization)
│   ├── theme/        # Theme yapılandırmaları
│   ├── utils/        # Utility fonksiyonlar
│   └── widgets/      # Shared widget'lar
└── features/         # Feature bazlı modüller
    ├── splash/       # Splash ekranı
    └── home/         # Home ekranı
```

## 🛠️ Kurulum

1. Projeyi klonlayın:
```bash
git clone https://github.com/besyuzkirk/flutter-boilerplate-for-cursor.git
cd flutter-boilerplate-for-cursor
```

2. Bağımlılıkları yükleyin:
```bash
flutter pub get
```

3. Firebase yapılandırması (opsiyonel):
```bash
flutterfire configure
```

4. Uygulamayı çalıştırın:
```bash
flutter run
```

## 📝 Kod Standartları

Bu proje `.cursorrules` dosyası ile kod standartlarını belirler:

- **ASLA hardcoded string kullanma!** Tüm metinler lokalizasyon dosyalarında tutulmalıdır.
- **ASLA StatefulWidget/setState kullanma!** Tüm state yönetimi Riverpod ile yapılmalıdır.
- **ASLA direkt renk kullanma!** Tüm renkler theme'den alınmalıdır.
- **Clean Architecture** prensiplerine uyulmalıdır.
- **Constants** kullanılmalı, magic number'lar olmamalıdır.

Detaylar için `.cursorrules` dosyasına bakın.

## 🌍 Lokalizasyon

Lokalizasyon dosyaları `assets/translations/` klasöründe:
- `tr.json` - Türkçe
- `en.json` - İngilizce

Yeni string eklerken:
1. Önce `assets/translations/tr.json` ve `en.json` dosyalarına ekleyin
2. Kodda `.tr()` extension'ı ile kullanın: `'welcome'.tr()`

## 🎨 Theme

Theme yapılandırması `lib/core/theme/app_theme.dart` dosyasında tanımlıdır.

Renkleri kullanırken:
```dart
// ❌ YANLIŞ
Container(color: Colors.blue)

// ✅ DOĞRU
Container(color: Theme.of(context).colorScheme.primary)
```

## 📦 Kullanılan Paketler

- `flutter_riverpod` - State management
- `go_router` - Navigation
- `hive` & `hive_flutter` - Local storage
- `firebase_core`, `firebase_auth`, `cloud_firestore` - Firebase servisleri
- `easy_localization` - Lokalizasyon
- `riverpod_generator` - Code generation
- `hive_generator` - Hive code generation

## 🔧 Geliştirme

### Yeni Feature Ekleme

1. `lib/features/` altında yeni klasör oluşturun
2. Feature dosyalarını ekleyin
3. Router'a route ekleyin (`lib/app/router/app_router.dart`)
4. Gerekirse provider ekleyin

### Provider Oluşturma

```dart
@riverpod
class MyProvider extends _$MyProvider {
  @override
  String build() => 'initial value';
  
  void updateValue(String newValue) => state = newValue;
}
```

## 📄 Lisans

Bu proje MIT lisansı altında lisanslanmıştır.

## 🤝 Katkıda Bulunma

Bu bir boilerplate projedir. Kendi projelerinizde kullanmak için fork edebilir veya template olarak kullanabilirsiniz.
