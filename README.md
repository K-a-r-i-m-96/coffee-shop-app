# Coffee Shop App

A mobile coffee shopping app UI built with Flutter. The app includes authentication screens, a coffee catalog, shopping cart, and bottom navigation.

## Features

- Login and registration screens
- Coffee product catalog
- Add coffee items to the cart
- Display cart items and calculate the subtotal
- Bottom navigation for home, cart, favorites, and profile
- Custom icon support with SVG assets

## Built With

- [Flutter](https://flutter.dev/)
- [Dart](https://dart.dev/)
- [flutter_svg](https://pub.dev/packages/flutter_svg)

## Project Structure

```text
lib/
├── models/          # Data models
├── views/           # Application screens
├── widgets/         # Reusable UI components
└── main.dart        # Application entry point

assets/
├── icons/           # SVG interface icons
└── images/          # Coffee and UI images
```



## Screenshots

| Login | Register | Home |
| --- | --- | --- |
| <img src="screenshots/login.png" width="220" /> | <img src="screenshots/register.png" width="220" /> | <img src="screenshots/home.png" width="220" /> |

| Cart | Checkout |
| --- | --- |
| <img src="screenshots/cart.png" width="220" /> | <img src="screenshots/checkout.png" width="220" /> |

## Getting Started

### Prerequisites

- [Flutter SDK](https://docs.flutter.dev/get-started/install)
- A connected device or emulator

### Installation

1. Clone the repository:

```bash
git clone https://github.com/K-a-r-i-m-96/coffee-shop-app.git
cd coffee-shop-app
```

2. Install dependencies:

```bash
flutter pub get
```

3. Run the app:

```bash
flutter run
```

## Available Screens

- Login
- Registration
- Home and coffee catalog
- Shopping cart
- Bottom navigation

## Assets

The app uses local PNG and SVG assets stored in:

- `assets/images/`
- `assets/icons/`

## Development

Run the Flutter analyzer:

```bash
flutter analyze
```

Run widget tests:

```bash
flutter test
```

## Author

**Karim**

## License

No license has been added yet.
