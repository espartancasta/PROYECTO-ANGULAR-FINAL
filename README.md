# Flutter Final (UI + Firebase)
- UI como en la playlist + tweaks (círculos grandes, botón rosa, inputs underline)
- Auth: email/contraseña + Google
- Firestore: crea/actualiza doc de usuario

## Pasos (Web)
```
flutter clean
flutter pub get
flutter run -d chrome
```

## Conectar tu Firebase (1 archivo)
1) `dart pub global activate flutterfire_cli`
2) `firebase login`
3) `flutterfire configure` → genera `lib/firebase_options.dart` (reemplaza el placeholder)

### Firebase Console
- Auth → habilita Email/Password y Google
- Firestore → reglas de prueba:
```
rules_version = '2';
service cloud.firestore {
  match /databases/{database}/documents {
    match /{document=**} {
      allow read, write: if request.auth != null;
    }
  }
}
```
