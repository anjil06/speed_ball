# 🏏 Speed Ball

**Speed Ball** is a Flutter-based cricket utility app that estimates a cricket ball's bowling speed using a stopwatch-style timer and the selected pitch distance. The app provides speed readings in **km/h** and **mph**, with a simple dark-themed interface designed for quick use while practicing or playing cricket.

## ✨ Features

* 🏏 Cricket-focused speed measurement
* ⏱️ High-resolution stopwatch timer
* 📏 Select between **22 yards** and **24 yards** pitch distances
* ⚡ Calculate ball speed in **km/h** and **mph**
* 🎨 Color-coded speed indicator based on the measured speed
* 📊 Stores the **last 5 speed readings** during the current session
* 🔄 Automatically resets the timer after a measurement
* 🌑 Clean dark UI
* 🚀 Splash screen with cricket-ball asset

## 🧮 How Speed Is Calculated

The app estimates bowling speed using the selected pitch distance and elapsed time.

```text
Speed (m/s) = Distance (meters) / Time (seconds)

Speed (km/h) = Speed (m/s) × 3.6

Speed (mph) = Speed (km/h) × 0.621371
```

### Supported Pitch Distances

| Pitch    | Distance |
| -------- | -------: |
| 22 yards |  20.12 m |
| 24 yards |  21.95 m |

> **Note:** This is a manual timing-based estimation tool. The accuracy depends on how precisely the timer is started and stopped.

## 🎨 Speed Indicator

The displayed speed is visually categorized as follows:

| Speed         | Indicator |
| ------------- | --------- |
| Below 90 km/h | 🟢 Green  |
| 90–119 km/h   | 🟡 Yellow |
| 120–139 km/h  | 🟠 Orange |
| 140+ km/h     | 🔴 Red    |

## 🛠️ Tech Stack

* **Flutter**
* **Dart**
* Material Design
* Dart `Timer` for stopwatch functionality
* Flutter asset management
* `flutter_launcher_icons`

## 📁 Project Structure

```text
speed_ball/
├── android/                 # Android platform files
├── assets/
│   └── ball.png             # Cricket ball asset
├── ios/                     # iOS platform files
├── lib/
│   └── main.dart            # Main Flutter application
├── linux/                   # Linux platform files
├── macos/                  # macOS platform files
├── test/                    # Flutter tests
├── web/                     # Web platform files
├── windows/                 # Windows platform files
├── analysis_options.yaml    # Dart/Flutter analysis configuration
├── pubspec.yaml             # Project configuration and dependencies
├── pubspec.lock             # Locked dependency versions
└── README.md                # Project documentation
```

## 🚀 Getting Started

### Prerequisites

Make sure you have the following installed:

* [Flutter](https://docs.flutter.dev/get-started/install)
* Dart SDK compatible with the project's Flutter SDK
* Android Studio or VS Code with Flutter support
* An Android/iOS device or emulator, or another supported Flutter platform

### Installation

#### 1. Clone the repository

```bash
git clone https://github.com/anjil06/speed_ball.git
```

#### 2. Navigate to the project directory

```bash
cd speed_ball
```

#### 3. Install Flutter dependencies

```bash
flutter pub get
```

#### 4. Run the application

```bash
flutter run
```

## ▶️ How to Use

1. Launch **Speed Ball**.
2. Wait for the splash screen to finish.
3. Select the pitch distance: **22 yards** or **24 yards**.
4. Tap **START** when the ball is delivered.
5. Tap **STOP** when the ball reaches the batsman/wicket area.
6. View the estimated ball speed in **km/h** and **mph**.
7. Review the most recent speed readings under **Last Speeds**.

## 📱 Application Flow

```text
Launch App
    │
    ▼
Splash Screen
    │
    ▼
Select Pitch Distance
    │
    ├── 22 Yards
    │
    └── 24 Yards
    │
    ▼
Press START
    │
    ▼
Timer Runs
    │
    ▼
Press STOP
    │
    ▼
Calculate Speed
    │
    ├── km/h
    │
    └── mph
    │
    ▼
Save Last Speed
```

## 📦 Dependencies

The project currently uses:

* `cupertino_icons`
* `flutter_lints`
* `flutter_launcher_icons`

The cricket-ball image is registered as a Flutter asset and is also used for the application launcher icon.

## 🔧 Development

To check the project for Flutter/Dart issues:

```bash
flutter analyze
```

To run the available tests:

```bash
flutter test
```

To see connected devices:

```bash
flutter devices
```

To build an Android APK:

```bash
flutter build apk
```

## 🔮 Future Improvements

Planned improvements for future versions may include:

* 📷 Automatic ball detection using the device camera
* 🤖 Motion tracking and computer-vision-based speed measurement
* 🎯 More accurate timing synchronization
* 💾 Persistent session history
* 📊 Average, maximum, and minimum speed statistics
* 📈 Bowling-speed charts and graphs
* 👤 Player profiles
* 🏏 Bowling session tracking
* 🔊 Sound and vibration feedback
* ✨ Improved animations and UI
* 📱 Better responsive layouts for different screen sizes

## 👨‍💻 Author

**M Anjil Reddy**

GitHub: [anjil06](https://github.com/anjil06)

## 📌 Project Status

🚧 **Currently under development**

Speed Ball is an educational and personal Flutter project focused on learning mobile application development, timers, state management, UI design, and basic sports-speed calculations.

## 📄 License

This project is currently intended for learning and personal development purposes.

No open-source license has been specified yet.
