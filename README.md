# DOB-Driven Lucky Numbers (`lucky_number_app`)

A Flutter application that generates personalised **vehicle** and **mobile** number suggestions along with **numerology insights** derived from your Date of Birth (DOB). Works completely offline with no login required.

## Features

- **DOB-Based Numerology Insights** (`NumerologyScreen`)
  - Computes your Life Path / lucky digit from your Date of Birth.
  - Displays associated lucky numbers, colours, favourable days, metals, directions, ruling planet, personality traits, and tailored vehicle/mobile number hints.
- **Vehicle Lucky Number Generator** (`VehicleLuckyScreen`)
  - Generates 4-digit vehicle number suggestions aligned with your DOB's lucky digit.
  - Supports custom prefix inputs and optional start/end number range filtering.
- **Mobile Lucky Number Generator** (`MobileLuckyScreen`)
  - Generates 10-digit mobile number suggestions aligned with your DOB's lucky digit.
  - Supports custom prefix inputs and optional start/end number range filtering.
- **Offline & Private**
  - No account, login, or internet connection required—all calculations run locally on your device.

## Project Structure

```text
lib/
├── main.dart                     # App entry point and theme configuration
├── theme/
│   └── app_theme.dart            # Material theme and typography setup
├── ui/
│   ├── dashboard_screen.dart     # Home dashboard with feature navigation
│   ├── numerology_screen.dart    # Life Path numerology breakdown & hints
│   ├── vehicle_lucky_screen.dart # Vehicle number generator
│   ├── mobile_lucky_screen.dart  # Mobile number generator
│   ├── lucky_home_screen.dart
│   └── root_screen.dart
└── widgets/
    ├── expectation_selector.dart
    ├── generate_button.dart
    ├── number_type_toggle.dart
    ├── prefix_input_field.dart
    └── result_card.dart
```

## Tech Stack

- **Framework:** Flutter
- **Language:** Dart (`^3.9.2`)
- **Packages:**
  - `google_fonts`
  - `cupertino_icons`
  - `flutter_launcher_icons` (dev)

## Getting Started

### Prerequisites

- [Flutter SDK](https://docs.flutter.dev/get-started/install) installed and configured (`flutter doctor`)
- Dart SDK `^3.9.2`

### Installation & Running

1. **Clone the repository**
   ```bash
   git clone https://github.com/tellapallyakhil/lucky_number_app.git
   cd lucky_number_app
   ```

2. **Install dependencies**
   ```bash
   flutter pub get
   ```

3. **Run the app**
   ```bash
   flutter run
   ```

4. **Run tests**
   ```bash
   flutter test
   ```
