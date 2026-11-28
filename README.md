<div align="center">

# 🛍️ Flux Store

[![Flutter](https://img.shields.io/badge/Flutter-%2302569B.svg?style=for-the-badge&logo=Flutter&logoColor=white)](https://flutter.dev)
[![Dart](https://img.shields.io/badge/Dart-%230175C2.svg?style=for-the-badge&logo=dart&logoColor=white)](https://dart.dev)
[![License](https://img.shields.io/badge/License-MIT-green.svg?style=for-the-badge)](LICENSE)
[![Platform](https://img.shields.io/badge/Platform-Android%20%7C%20iOS-blue.svg?style=for-the-badge)](https://flutter.dev)

**A modern, high-performance e-commerce mobile solution with beautiful UI, real-time API integration, state management (Bloc), and a seamless shopping experience.**

[📱 Demo Video](#-demo-video) • [✨ Features](#-features) • [📸 Screenshots](#-screenshots) • [🏗️ Architecture](#%EF%B8%8F-architecture) • [🚀 Getting Started](#-getting-started) • [👤 Author](#-author)

</div>

---

## 📱 Demo Video

<div align="center">

### 🎬 Watch the App in Action

**[🔗 Watch on YouTube Shorts](https://youtube.com/shorts/PIg1rYA0CkQ)**

*A complete walkthrough of Flux Store demonstrating all core features and functionality.*

</div>

---

## 🎯 Overview

**Flux Store** is a modern Flutter e-commerce application that fetches real-time product data from the [DummyJSON API](https://dummyjson.com/). It features a clean product grid, smart category search, detailed product pages with customer reviews, a fully integrated shopping cart with checkout, wishlist management, and authentication — built following modern Flutter best practices and BLoC pattern.

### 💡 Key Highlights
- 🎨 **Beautiful, Minimalist UI** — Clean Material 3 Design with smooth interactions
- ⚡ **Performance Optimized** — Fast product loading with responsive grid layouts & const constructors
- 🏗️ **Clean Architecture** — Well-organized layered code structure (`core`, `features/auth`, `features/cart`, `features/home`, etc.)
- 🌐 **Real API Integration** — Live product data from DummyJSON with Dio HTTP client & Retrofit
- 🔍 **Smart Search & Categories** — Search & browse products by category with real-time filtering
- 🛒 **Cart & Checkout** — Full cart management (add, remove, update quantity) with summary & checkout modal
- ❤️ **Wishlist System** — Favorites management backed by state management
- 📱 **Cross-Platform** — Works seamlessly on Android and iOS

---

## ✨ Features

### 🏠 Core Features
- **Home Screen** — Browse all products with a modern grid layout and category chips
- **Product Categories** — Interactive horizontal list for quick category filtering
- **Smart Search** — Real-time product search delegate with debounce and result grid
- **Product Details** — Comprehensive info with image gallery, price, stock, rating, and description
- **Customer Reviews** — Scrollable reviews with reviewer name, date, rating, and comment
- **Shopping Cart** — Full cart management with quantity adjustment, subtotal, shipping calculation, and checkout bottom sheet
- **Wishlist** — Save and manage favorite products
- **Authentication** — Login, Signup, Social Login, and Guest mode with session persistence
- **Persistent Navigation** — Modern bottom navigation bar with glassmorphism blur effect

---

## 📸 Screenshots

<div align="center">

| 🏠 Home | 🔍 Search | 📂 Category |
|:-------:|:---------:|:-----------:|
| <img src="screenshots/HomeView.png" width="200"> | <img src="screenshots/SearchView.png" width="200"> | <img src="screenshots/CategoryProducts.png" width="200"> |
| Browse all products | Search by category | Filtered products |

| 📦 Product Details | ⭐ Reviews |
|:------------------:|:----------:|
| <img src="screenshots/ProductViewP1.png" width="200"> | <img src="screenshots/ProductViewP2.png" width="200"> |
| Price, stock, description | Customer ratings & comments |

</div>

---

## 🛠️ Technical Stack

<div align="center">

| Component | Technology | Version | Purpose |
|:---------:|:----------:|:-------:|:-------:|
| **Framework** | Flutter | Latest Stable (3.29+) | Cross-platform UI |
| **Language** | Dart | 3.7+ | Core development |
| **State Management** | Flutter Bloc | ^9.0.0 | Reactive state management |
| **HTTP Client** | Dio / Retrofit | ^5.8.0+1 / ^4.4.2 | API communication |
| **Responsive UI** | flutter_screenutil | ^5.9.3 | Screen adaptation & scaling |
| **Image Loading** | cached_network_image | ^3.4.1 | Efficient image caching |
| **Storage** | shared_preferences | ^2.5.2 | Local session & cache |
| **Dependency Injection** | get_it | ^8.0.3 | Service location |
| **Design** | Material Design 3 | Latest | UI/UX guidelines |

</div>

---

## 🏗️ Architecture

### 📁 Project Structure

```
lib/
├── main.dart                          # App entry point with ScreenUtilInit, BlocProviders & MaterialApp
│
├── core/                              # 🔧 Core Utilities, Theming & Routing
│   ├── constants/
│   │   ├── api_constants.dart         # API endpoints & base URL
│   │   └── app_constants.dart         # App-wide constants
│   ├── helper/
│   │   ├── date_formater.dart         # Date formatting utility (intl)
│   │   ├── routing_extension.dart     # Context navigation extensions
│   │   ├── shared_prefs_helper.dart   # Local storage helper
│   │   └── validators.dart            # Form input validators
│   ├── networking/
│   │   └── dio_factory.dart           # Dio HTTP client setup & logging
│   ├── routing/
│   │   ├── app_router.dart            # Generated route dispatcher
│   │   └── route_names.dart           # Route name constants
│   ├── theming/
│   │   ├── app_colors.dart            # App color palette
│   │   └── app_text_styles.dart       # Typography styles
│   └── widgets/                       # Shared UI components (buttons, text fields, cards)
│
└── features/                          # 📦 Feature-based Modules (Clean Architecture)
    ├── auth/                          # Authentication (Login, Signup, Cubit, Models)
    ├── cart/                          # Shopping Cart (Cubit, UI, Checkout bottom sheet)
    ├── categories/                    # Categories & Filtered Products
    ├── details/                       # Product Details & Reviews
    ├── home/                          # Home Screen & Product Grid
    ├── main_layout/                   # Bottom navigation layout wrapper
    ├── profile/                       # User profile & authenticated/guest views
    ├── search/                        # Search delegate & results
    └── wishlist/                      # Wishlist management
```

---

## 📦 Dependencies

```yaml
dependencies:
  flutter:
    sdk: flutter
  cupertino_icons: ^1.0.9
  dio: ^5.8.0+1
  retrofit: ^4.4.2
  pretty_dio_logger: ^1.4.0
  font_awesome_flutter: ^10.8.0
  intl: ^0.20.2
  flutter_screenutil: ^5.9.3
  cached_network_image: ^3.4.1
  json_annotation: ^4.9.0
  flutter_native_splash: ^2.4.4
  flutter_launcher_icons: ^0.14.3
  rename: ^3.0.2
  flutter_dotenv: ^5.2.1
  shimmer: ^3.0.0
  get_it: ^8.0.3
  flutter_bloc: ^9.0.0
  shared_preferences: ^2.5.2

dev_dependencies:
  flutter_test:
    sdk: flutter
  flutter_lints: ^5.0.0
  retrofit_generator: ^9.1.9
  json_serializable: ^6.9.4
  build_runner: ^2.4.15
```

```bash
flutter pub get
```

---

## 🚀 Getting Started

### 📋 Prerequisites

| Requirement | Version | Purpose |
|:-----------:|:-------:|:-------:|
| Flutter SDK | >=3.7.0 | Framework |
| Dart SDK | >=3.7.0 | Language |
| Android Studio / Xcode | Latest | Emulators |

### 💻 Installation

```bash
# 1. Clone the repository
git clone https://github.com/ahmed-el-bialy/flux-store.git
cd flux-store

# 2. Install dependencies
flutter pub get

# 3. Run the app
flutter run
```

---

## 📄 License

This project is licensed under the **MIT License** — see the [LICENSE](LICENSE) file for details.

---

## 👤 Author

**Ahmed El-Bialy**  
*Flutter Developer | Mobile App Specialist*

<div align="center">

[![LinkedIn](https://img.shields.io/badge/LinkedIn-%230077B5.svg?style=for-the-badge&logo=linkedin&logoColor=white)](https://www.linkedin.com/in/ahmedel-bialy/)
[![Email](https://img.shields.io/badge/Email-D14836?style=for-the-badge&logo=gmail&logoColor=white)](mailto:ah.elbialy.dev@gmail.com)
[![GitHub](https://img.shields.io/badge/GitHub-181717?style=for-the-badge&logo=github&logoColor=white)](https://github.com/ahmed-el-bialy)

</div>
