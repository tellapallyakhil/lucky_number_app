<div align="center">

# ✨ DOB-Driven Lucky Numbers ✨
### *Align Your Vehicle & Mobile Numbers with the Wisdom of Your Birth Date*

[![Flutter](https://img.shields.io/badge/Flutter-Cross--Platform-02569B?style=for-the-badge&logo=flutter&logoColor=white)](https://flutter.dev)
[![Dart](https://img.shields.io/badge/Dart-%5E3.9.2-0175C2?style=for-the-badge&logo=dart&logoColor=white)](https://dart.dev)
[![Offline](https://img.shields.io/badge/100%25%20Offline-No%20Login%20Required-FFB703?style=for-the-badge)](#)

*Every number carries a vibration. Your Date of Birth holds the key to the digits that resonate with your path.*

</div>

---

## 🔮 Why This App?

In numerology and astrological traditions, your **Date of Birth (DOB)** reveals your **Life Path / Lucky Digit**—a guiding frequency linked to planetary rulers, colours, elements, and auspicious days.

**DOB-Driven Lucky Numbers** brings that timeless guidance right to your pocket:
- 🌙 **100% Offline & Private** — No sign-ups, no cloud tracking, no internet needed.
- ⚡ **Instant Cosmic Alignment** — Pick your DOB once and unlock tailored number suggestions.
- 🎯 **Practical & Personalised** — Built specifically for choosing **4-digit vehicle plates** and **10-digit mobile numbers**.

---

## 🌟 Sacred Features

### 🪐 1. DOB Numerology Profile (`NumerologyScreen`)
Uncover the planetary signature behind your birth date. Enter your DOB to reveal:
- **Life Path / Lucky Digit** & **Lucky Number Series**
- **Ruling Planet** *(Sun, Moon, Jupiter, Rahu, and more)*
- **Auspicious Colours, Days, Metals & Directions**
- **Core Personality Traits**
- **Tailored Guidance** for selecting harmonious vehicle and mobile numbers

### 🚗 2. Vehicle Lucky Number Generator (`VehicleLuckyScreen`)
Finding the right registration number for a new car or bike?
- Generates **4-digit vehicle number** combinations aligned with your DOB's lucky digit.
- Supports **custom prefixes** and optional **start/end range filtering** to match available RTO/dealer series.

### 📱 3. Mobile Lucky Number Generator (`MobileLuckyScreen`)
Your phone number is one of the numbers you use every single day.
- Generates **10-digit mobile number** suggestions tuned to your DOB's lucky digit.
- Supports **custom starting prefixes** and optional **start/end range filtering** to match carrier number pools.

---

## 🧭 App Architecture

```text
lib/
├── main.dart                     # App entry point & Material theme setup
├── theme/
│   └── app_theme.dart            # Dark celestial palette & Google Fonts styling
├── ui/
│   ├── dashboard_screen.dart     # Central sanctum with quick navigation
│   ├── numerology_screen.dart    # Life Path numerology breakdown & planetary hints
│   ├── vehicle_lucky_screen.dart # 4-digit vehicle number generator
│   ├── mobile_lucky_screen.dart  # 10-digit mobile number generator
│   ├── lucky_home_screen.dart
│   └── root_screen.dart
└── widgets/
    ├── expectation_selector.dart
    ├── generate_button.dart
    ├── number_type_toggle.dart
    ├── prefix_input_field.dart
    └── result_card.dart
```

---

## 🛠️ Built With

| Layer | Technology |
| :--- | :--- |
| **Framework** | Flutter (Android, iOS, Web, Desktop) |
| **Language** | Dart `^3.9.2` |
| **Typography** | `google_fonts` |
| **Icons** | `cupertino_icons`, `flutter_launcher_icons` |

---

## 🚀 Begin Your Journey

### Prerequisites
- [Flutter SDK](https://docs.flutter.dev/get-started/install) (`flutter doctor` passing)
- Dart SDK `^3.9.2`

### Run Locally

```bash
# 1. Clone the repository
git clone https://github.com/tellapallyakhil/lucky_number_app.git
cd lucky_number_app

# 2. Fetch dependencies
flutter pub get

# 3. Launch the app
flutter run
```

### Run Tests

```bash
flutter test
```

---

<div align="center">

✨ *Crafted for seekers of harmony, clarity, and auspicious numbers.* ✨

</div>
