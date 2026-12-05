# VURx-Redo v6 (Flutter — Windows & Android)

Standalone trilingual (**UZ / RU / EN**) Flutter application matching `VURx-Redo_v6.html`.

## Build & Run
1. Extract `vurx_redo_v6_flutter_app.zip` to a local folder without spaces (e.g., `C:\Projects\vurx_redo_v6_app`).
2. Open a terminal inside `vurx_redo_v6_app` and run:
   ```bash
   flutter create . --platforms=windows,android
   flutter pub get
   ```
3. **Run on Windows:**
   ```bash
   flutter run -d windows
   flutter build windows --release
   ```
4. **Build Android APK:**
   ```bash
   flutter build apk --release
   ```
   The APK will be generated at `build/app/outputs/flutter-apk/app-release.apk`.
