# 🧾 Receipt Vault

**An offline-first, AI-powered financial assistant built with Flutter.**

Receipt Vault helps users track expenses and manage warranties by scanning physical receipts. It uses on-device Machine Learning to automatically detect store names and prices, eliminating manual data entry.

![Flutter](https://img.shields.io/badge/Flutter-3.x-02569B?style=for-the-badge&logo=flutter)
![Drift](https://img.shields.io/badge/Drift-SQLite-blue?style=for-the-badge&logo=sqlite)
![Riverpod](https://img.shields.io/badge/State-Riverpod-purple?style=for-the-badge)

---

## 📱 App Screenshots

### Scanning & Dashboard
| Splash Screen | Dashboard | AI Scanner |
|:---:|:---:|:---:|
| <img src="assets/screenshots/splash_screen.png" width="200" alt="Splashscreen" /> | <img src="assets/screenshots/dashboard.png" width="200" alt="Dashboard" /> | <img src="assets/screenshots/scanner.png" width="200" alt="Scanner" /> |

### Analysis & Actions
| Smart Analysis | Store & Warranty | Swipe Actions |
|:---:|:---:|:---:|
| <img src="assets/screenshots/scanner1.png" width="200" alt="Scanner Analysis" /> | <img src="assets/screenshots/warranty.png" width="200" alt="Warranty Dialog" /> | <img src="assets/screenshots/delete.png" width="200" alt="Swipe to Delete" /> |

---

## 🚀 Key Features

* **🧠 Smart Store Detection:** Analyzes the bounding box geometry of scanned text to identify the Merchant Name based on font size and position. It prioritizes the largest text in the header region while filtering out generic labels.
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

### 📂 Folder Structure
The project adopts a **Feature-First** structure to ensure scalability.

```text
lib/
├── core/
│   ├── database/          # Drift (SQLite) schema & connection logic
│   └── services/          # NotificationService (Local Notifications)
│
├── features/
│   ├── dashboard/         # Feature: The Main List View
│   │   └── presentation/
│   │       └── screens/   # Sliver Dashboard & Receipt Cards
│   │
│   └── scanner/           # Feature: The Camera & AI Logic
│       ├── data/          # Repository (Links ML Kit to Database)
│       └── presentation/
│           ├── providers/ # Riverpod Controllers (Logic Layer)
│           └── screens/   # Scanner Screen & Dialogs
│
└── main.dart              # Entry point, Theme, & ProviderScope
⚙️ Setup & Installation
Clone the repo:

Bash

git clone [https://github.com/Elshuaib/receipt_vault.git](https://github.com/Elshuaib/receipt_vault.git)
cd receipt_vault
Install Dependencies:

Bash

flutter pub get
Generate Database Code: This project uses build_runner for Drift and Riverpod generation.

Bash

dart run build_runner build --delete-conflicting-outputs
Run the App:

Bash

flutter run
🧪 Testing
To run the internal unit tests (if applicable):

Bash

flutter test
📄 License
This project is open-source and available under the MIT License.