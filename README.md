# 🛡️ SafeShell

**SafeShell** is a modern, privacy-focused vault application built with **Flutter**.  
It allows users to securely store sensitive files, media, and data using encryption,
with a premium **glassmorphism UI** and smooth animations.

> 🔐 Private vault • Stealth mode • Modern security UX

---

## ✨ Features

- 🔒 **Encrypted Vault**
  - Images, videos, documents, ZIPs, APKs
- 🕵️ **Stealth Experience**
  - Ghost mode (planned)
  - Calculator-style disguise (planned)
- 🧬 **Key-Based Security**
  - Auto-generated private key
  - Manual key support (advanced users)
- ⚡ **Ultra UI / UX**
  - Glassmorphism design
  - Smooth animations & micro-interactions
  - Material 3 styling
- 🧾 **Subscription (Pro)**
  - Unlimited storage
  - USB protection
  - No ads
- 🔐 **Biometric Unlock** (after setup)
- 🧠 **Optimized Performance**
  - Background control
  - Battery saver mode

---

## 📱 Screens

- Splash
- Login / Register
- Key Setup
- Dashboard
- Vault
- Subscription (Go Pro)
- Settings
- Profile
- Support

All screens use a **unified ultra design system** with consistent motion and visuals.

---

## 🧰 Tech Stack

- **Flutter** (Material 3)
- **Dart**
- Android-first (iOS ready)
- Secure local storage (KeyManager)
- Google Play Billing (planned)

---

## 📦 Dependencies

```yaml
dependencies:
  flutter:
    sdk: flutter

  animations: ^2.0.11
  lottie: ^3.1.2
Versions are kept stable and production-safe.
```

🚀 Getting Started
1️⃣ Clone the repository
```
git clone https://github.com/your-username/safeshell.git

cd safeshell
```
2️⃣ Install dependencies
```
flutter pub get
```
3️⃣ Run the app
```
flutter run
```
🔄 Updating Dependencies
```
flutter pub outdated
flutter pub upgrade
flutter clean
flutter run
```
🛠️ Project Structure (Simplified)
```
lib/
├── app/
│   └── routes.dart
├── screens/
│   ├── splash_screen.dart
│   ├── login_screen.dart
│   ├── register_screen.dart
│   ├── key_setup_screen.dart
│   ├── dashboard_screen.dart
│   ├── vault_screen.dart
│   ├── subscription_screen.dart
│   ├── settings_screen.dart
│   ├── profile_screen.dart
│   └── support_screen.dart
├── widgets/
│   ├── primary_button.dart
│   ├── text_field_m3.dart
│   ├── section_card.dart
│   └── stat_chip.dart
└── security/
    └── key_manager.dart
```
🔐 Security Notes

Private keys are never shared

Manual keys are stored locally only

Encryption layer can be extended for:

Fragmented storage

Emergency lock

USB protection

🧪 Planned Features
🔢 Calculator stealth launcher

🧩 Fragment-based encrypted storage

🚨 Emergency lock / wipe

🖥️ Desktop companion app

☁️ Secure encrypted backup

🤝 Contributing
Pull requests are welcome.
For major changes, please open an issue first to discuss what you would like to change.

📄 License
This project is currently private / proprietary.
License will be defined before public release.

