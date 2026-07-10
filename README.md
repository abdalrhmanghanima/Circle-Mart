<div align="center">

<img src="assets/images/app_icon.png" width="140"/>

# 🛒 Circle Mart

### Modern Flutter E-Commerce Application

A scalable and modern **Flutter E-Commerce App** built using **Clean Architecture**, **Riverpod**, **Firebase**, and **REST APIs**.

Users can browse products, explore categories, search items, manage favorites and cart, authenticate securely using Firebase Phone Authentication, choose delivery locations with Google Maps, and place orders through a smooth and responsive shopping experience.

<br>

![Flutter](https://img.shields.io/badge/Flutter-3.x-02569B?style=for-the-badge&logo=flutter&logoColor=white)
![Dart](https://img.shields.io/badge/Dart-3.x-0175C2?style=for-the-badge&logo=dart&logoColor=white)
![Firebase](https://img.shields.io/badge/Firebase-FFCA28?style=for-the-badge&logo=firebase&logoColor=black)
![Riverpod](https://img.shields.io/badge/Riverpod-State%20Management-6C63FF?style=for-the-badge)
![Clean Architecture](https://img.shields.io/badge/Clean%20Architecture-SOLID-success?style=for-the-badge)
![REST API](https://img.shields.io/badge/REST-API-orange?style=for-the-badge)
![Platform](https://img.shields.io/badge/Platform-Android-green?style=for-the-badge)

<br>

<a href="https://github.com/abdalrhmanghanima/Circle-Mart">
<img src="https://img.shields.io/badge/View%20Repository-GitHub-black?style=for-the-badge&logo=github"/>
</a>

</div>

---

# 📱 Application Screens

## 🚀 Splash

| Splash |
|--------|
| <img src="assets/screenshots/splash.jpg" width="220"> |

---

## 🔐 Authentication

| Login | OTP | Sign Up |
|-------|-----|---------|
| <img src="assets/screenshots/login.jpg" width="180"> | <img src="assets/screenshots/otp.jpg" width="180"> | <img src="assets/screenshots/signup.jpg" width="180"> |

---

## 🏠 Home

| Home | Home |
|------|------|
| <img src="assets/screenshots/home.jpg" width="180"> | <img src="assets/screenshots/home2.jpg" width="180"> |

---

## 📂 Categories

| Categories | Subcategories |
|------------|---------------|
| <img src="assets/screenshots/categories.jpg" width="180"> | <img src="assets/screenshots/subcategories.jpg" width="180"> |

---

## 🛍️ Product

| Product Details |
|-----------------|
| <img src="assets/screenshots/products_details.jpg" width="180"> |

---

## 🔍 Search & Favorites

| Search | Favorites |
|--------|-----------|
| <img src="assets/screenshots/search.jpg" width="180"> | <img src="assets/screenshots/favourites.jpg" width="180"> |

---

## 🛒 Shopping Cart

| Cart |
|------|
| <img src="assets/screenshots/cart.jpg" width="180"> |

---

## 📍 Delivery

| Google Maps | Payment | Receipt |
|-------------|----------|----------|
| <img src="assets/screenshots/map.jpg" width="180"> | <img src="assets/screenshots/payment_delivery.jpg" width="180"> | <img src="assets/screenshots/reciept.jpg" width="180"> |

---

## ✅ Order Success

| Success |
|---------|
| <img src="assets/screenshots/success_order.jpg" width="180"> |

---

## 📦 Orders

| Current Orders | Previous Orders | Order Details |
|---------------|-----------------|---------------|
| <img src="assets/screenshots/current_orders.jpg" width="180"> | <img src="assets/screenshots/previous_orders.jpg" width="180"> | <img src="assets/screenshots/order_details.jpg" width="180"> |

---

## 👤 Account

| Settings | Edit Profile | Language |
|----------|--------------|----------|
| <img src="assets/screenshots/settings.jpg" width="180"> | <img src="assets/screenshots/edit_account.jpg" width="180"> | <img src="assets/screenshots/language.jpg" width="180"> |

---

## ℹ️ More

| About Us | Contact Us | Delete Account | Logout |
|----------|------------|----------------|--------|
| <img src="assets/screenshots/about_us.jpg" width="180"> | <img src="assets/screenshots/contact_us.jpg" width="180"> | <img src="assets/screenshots/delete_account.jpg" width="180"> | <img src="assets/screenshots/logout.jpg" width="180"> |

---
# ✨ Features

### 🛍️ Shopping Experience

- Browse products with a clean and responsive interface.
- Explore categories and subcategories.
- Search products instantly.
- View detailed product information.
- Add and remove products from favorites.
- Manage shopping cart with quantity updates.
- Place orders through a seamless checkout flow.

---

### 🔐 Authentication

- Firebase Phone Authentication.
- OTP Verification.
- Secure user authentication.
- Persistent login session.

---

### 📦 Order Management

- Create and submit orders.
- View current orders.
- View previous orders.
- Display complete order details.
- Order success confirmation.

---

### 📍 Delivery & Location

- Select delivery location using Google Maps.
- Get current device location.
- Convert coordinates into readable addresses.

---

### 🔔 Notifications

- Firebase Cloud Messaging (FCM).
- Local Notifications support.

---

### 👤 User Profile

- Update profile information.
- Upload profile image.
- Change application language.
- Delete account.
- Logout securely.

---

### 🌍 Localization

- Arabic & English support.
- RTL & LTR layouts.
- Easy Localization integration.

---

### ⚡ Performance

- REST API Integration using Dio.
- Local caching with Hive & Shared Preferences.
- Optimized API requests.
- Responsive UI across different screen sizes.
- Loading & Error state handling.
- Reusable and modular widgets.

---

# 🏗️ Architecture

This project follows **Clean Architecture** to separate business logic from presentation and data layers, making the application scalable, maintainable, and easy to test.

```text
                    Presentation
      (Screens • Widgets • Riverpod Providers)
                           │
                           ▼
                        Domain
     (Entities • Repositories • Use Cases)
                           │
                           ▼
                          Data
(Remote Data Source • Local Data Source • Models)
                           │
                           ▼
             REST APIs • Firebase Services
```

### Layers

| Layer | Responsibility |
|-------|----------------|
| **Presentation** | UI, Screens, Widgets, Riverpod Providers |
| **Domain** | Business Logic, Entities, Repository Contracts, Use Cases |
| **Data** | API Calls, Local Storage, Models, Repository Implementations |
| **Core** | Helpers, Constants, Services, Dependency Injection, Shared Components |

---

# 🛠️ Tech Stack

## Framework

- Flutter
- Dart

## Architecture

- Clean Architecture
- SOLID Principles
- Repository Pattern

## State Management

- Riverpod
- Provider (Legacy Components)

## Dependency Injection

- GetIt

## Networking

- Dio
- REST APIs

## Firebase

- Firebase Core
- Firebase Authentication
- Firebase Cloud Messaging

## Maps & Location

- Google Maps Flutter
- Geolocator
- Geocoding

## Local Storage

- Hive
- Shared Preferences

## Localization

- Easy Localization

## Notifications

- Flutter Local Notifications

## Image Handling

- Image Picker

## UI Packages

- Flutter SVG
- Carousel Slider
- Dotted Border
- Cached Network Image
- Pinput
- Pin Code Fields

## Utilities

- Logger
- Synchronized

---

# 📦 Main Packages

```yaml
flutter_riverpod
provider
get_it
dio
firebase_core
firebase_auth
firebase_messaging
flutter_local_notifications
google_maps_flutter
geolocator
geocoding
easy_localization
shared_preferences
hive
cached_network_image
image_picker
carousel_slider
flutter_svg
logger
synchronized
```

---

# 📂 Project Structure

```text
lib
│
├── core
│   ├── constants
│   ├── dependency_injection
│   ├── helpers
│   ├── services
│   ├── widgets
│   └── utils
│
├── data
│   ├── datasource
│   │   ├── local
│   │   └── remote
│   ├── models
│   └── repositories
│
├── domain
│   ├── entities
│   ├── repositories
│   └── usecases
│
├── presentation
│   ├── providers
│   ├── screens
│   └── widgets
│
└── main.dart
```

---

# 📐 Design Principles

- ✅ Clean Architecture
- ✅ SOLID Principles
- ✅ Repository Pattern
- ✅ Dependency Injection (GetIt)
- ✅ Riverpod State Management
- ✅ Feature-Based Structure
- ✅ Reusable Components
- ✅ Separation of Concerns

---
# 🚀 Getting Started

## Prerequisites

Before running the project, make sure you have:

- Flutter SDK (3.0 or higher)
- Dart SDK
- Android Studio or VS Code
- Firebase Project
- Android Emulator or Physical Device

---

## Clone Repository

```bash
git clone https://github.com/abdalrhmanghanima/Circle-Mart.git
```

---

## Navigate to Project

```bash
cd Circle-Mart
```

---

## Install Dependencies

```bash
flutter pub get
```

---

## Configure Firebase

1. Create a Firebase project.
2. Add your Android application.
3. Download **google-services.json**.
4. Place it inside:

```text
android/app/
```

5. Enable:

- Firebase Authentication (Phone)
- Firebase Cloud Messaging (FCM)

---

## Run the Application

```bash
flutter run
```

---

# 🌐 API

The application communicates with REST APIs to provide:

- Authentication
- User Profile
- Categories
- Subcategories
- Products
- Product Details
- Product Search
- Favorites
- Shopping Cart
- Orders
- Settings

---

# 💾 Local Storage

The application stores local data using:

- Hive
- Shared Preferences

Used for:

- Authentication Session
- User Data
- Cart Caching
- Application Settings

---

# 🔥 Firebase Services

- Firebase Authentication
- Firebase Cloud Messaging (FCM)

---

# 📁 Assets Structure

```text
assets
│
├── fonts
├── gifs
├── icons
├── images
├── languages
└── screenshots
```

---

# 📸 Screenshots Location

```text
assets/screenshots/
```

---

# 📄 License

This project is intended for learning, portfolio, and demonstration purposes.

---

# 👨‍💻 Developer

<div align="center">

<img src="assets/images/app_icon.png" width="90"/>

## Abdelrahman Ghanima

**Flutter Developer**

Passionate about building scalable and high-performance Flutter applications using Clean Architecture and modern development practices.

</div>

---

## 📬 Connect with Me

<p align="center">

<a href="https://github.com/abdalrhmanghanima">
<img src="https://img.shields.io/badge/GitHub-abdalrhmanghanima-181717?style=for-the-badge&logo=github">
</a>

</p>