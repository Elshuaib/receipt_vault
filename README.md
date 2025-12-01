# 🧾 Receipt Vault

**An offline-first, AI-powered financial assistant built with Flutter.**

Receipt Vault helps users track expenses and manage warranties by scanning physical receipts. It uses on-device Machine Learning to automatically detect store names and prices, eliminating manual data entry.

![Flutter](https://img.shields.io/badge/Flutter-3.x-02569B?style=for-the-badge&logo=flutter)
![Drift](https://img.shields.io/badge/Drift-SQLite-blue?style=for-the-badge&logo=sqlite)
![Riverpod](https://img.shields.io/badge/State-Riverpod-purple?style=for-the-badge)

---

## 📱 App Screenshots
| Dashboard | AI Scanner | Swipe Actions | Notifications |
|:---:|:---:|:---:|:---:|
| <img src="assets/screenshots/dashboard.png" width="200" alt="Dashboard" /> | <img src="assets/screenshots/scanner.png" width="200" alt="Scanner" /> | <img src="assets/screenshots/scanner1.png" width="200" alt="Scanner1" | <img src="assets/screenshots/delete.png" width="200" alt="Swipe" /> | <img src="assets/screenshots/store_name.png" width="200" alt="StoreName" /> |

*(Note: Replace the paths above with actual screenshots of your app)*

---

## 🚀 Key Features

* **🧠 Smart Store Detection:** Uses Google ML Kit to scan receipts and intelligently filters out generic headers (e.g., "Welcome", "Tax Invoice") to auto-detect the Merchant Name.
* **💲 Auto-Price Extraction:** Utilizes strict Regex patterns to identify the total amount from messy OCR text data.
* **🔔 Warranty Reminders:** Users can attach a warranty expiry date to any receipt. The app schedules a local notification to alert the user 24 hours before expiration.
* **📂 Offline-First Architecture:** All data is persisted locally using **Drift (SQLite)**, ensuring the app works perfectly without an internet connection.
* **✨ Polished UI/UX:**
    * Custom Splash Screen & App Icon.
    * Sliver-based scrolling dashboard.
    * "Swipe-to-Delete" gestures with visual feedback.
    * Interactive editing dialogs.

---

## 🛠️ Tech Stack & Architecture

This project follows **Clean Architecture** principles, separating the code into three layers: `Data`, `Domain`, and `Presentation`.

* **Framework:** Flutter (Dart)
* **State Management:** [Riverpod](https://riverpod.dev/) (AsyncNotifier & StreamProviders)
* **Database:** [Drift](https://drift.simonbinder.eu/) (SQLite abstraction)
* **AI/ML:** [Google ML Kit](https://developers.google.com/ml-kit) (Text Recognition v2)
* **Notifications:** [Flutter Local Notifications](https://pub.dev/packages/flutter_local_notifications)
* **Native Integration:** `flutter_native_splash` & `flutter_launcher_icons`

### Folder Structure
lib/
├── core/ # Global utilities (Database, Notification Service)
├── features/
│   ├── dashboard/ # UI for listing receipts (Slivers, Dismissibles)
│   └── scanner/ # Logic for Camera, ML Kit, and Regex parsing 
│   ├── data/ # Repository Implementation 
│   └── presentation/ # Controllers & UI 
└── main.dart # Entry point & ProviderScope

## ⚙️ Setup & Installation

1.  **Clone the repo:**
    ```bash
    git clone [https://github.com/yourusername/receipt-vault.git](https://github.com/yourusername/receipt-vault.git)
    cd receipt-vault
    ```

2.  **Install Dependencies:**
    ```bash
    flutter pub get
    ```

3.  **Generate Database Code:**
    This project uses `build_runner` for Drift and Riverpod generation.
    ```bash
    dart run build_runner build --delete-conflicting-outputs
    ```

4.  **Run the App:**
    ```bash
    flutter run
    ```

---

## 🧪 Testing

To run the internal unit tests (if applicable):
```bash
flutter test

📄 License
This project is open-source and available under the MIT License.