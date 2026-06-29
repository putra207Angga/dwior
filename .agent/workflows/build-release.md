---
description: Panduan untuk mem-build aplikasi DWIOR ke file release siap pasang.
---

Gunakan langkah-langkah di bawah ini untuk menghasilkan file installer atau bundle untuk setiap platform. Pastikan koneksi internet stabil untuk proses download dependensi.

// turbo-all
### 1. Build Android (APK)
Gunakan perintah ini untuk menghasilkan file APK yang bisa install langsung di HP Android.
```powershell
flutter build apk --release
```
*Hasil file:* `build\app\outputs\flutter-apk\app-release.apk`

### 2. Build Web
Gunakan perintah ini untuk menghasilkan folder yang bisa di-upload ke hosting (Firebase Hosting/Netlify/Vercel).
```powershell
flutter build web --release
```
*Hasil folder:* `build\web`

### 3. Build Windows (Desktop)
Gunakan perintah ini untuk menghasilkan aplikasi Windows (.exe).
```powershell
flutter build windows --release
```
*Hasil folder:* `build\windows\runner\Release`

---
> [!TIP]
> **Untuk Android App Bundle (.aab):**
> Jika ingin upload ke Google Play Store, gunakan:
> `flutter build appbundle --release`
