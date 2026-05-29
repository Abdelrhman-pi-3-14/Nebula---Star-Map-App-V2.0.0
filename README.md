# 🌌 Nebula – Real-Time Night Sky Simulation

Nebula is a real-time night sky simulation application built using Flutter, Kotlin, and Unity.

The application combines mobile sensors, astronomy datasets, and 3D rendering to simulate the sky above the user in real time. By using device orientation, location, and current time, Nebula allows users to explore stars and constellations interactively through an immersive 3D environment.

---

# ✨ Features

## 🌠 Real-Time Sky Simulation
- Real-time night sky rendering
- Approximately **9,910 stars** rendered in 3D space
- Displays all **88 official constellations**
- Real-time constellation line rendering
- Sky updates dynamically based on:
  - User orientation
  - Device movement
  - Location
  - Current time

---

## 📱 Native Android Sensor Integration

Nebula uses native Android development with Kotlin to access device hardware and sensors.

### Sensor Features
- Gyroscope support
- Device orientation tracking
- Sensor fusion
- Real-time motion updates
- Latitude and longitude retrieval
- Time synchronization

The sensor data is passed from Kotlin to Flutter and then synchronized with Unity for rendering.

---

## 🎮 Unity 3D Rendering

Unity is responsible for rendering the astronomical environment.

### Unity Handles
- 3D star rendering
- Constellation visualization
- Real-time sky movement
- Star positioning
- Camera rotation and orientation
- Interactive sky simulation

---

## ⚡ Flutter Application Layer

Flutter acts as the central application layer.

### Flutter Handles
- UI/UX
- State management
- Business logic
- API integration
- Navigation
- Communication between Kotlin and Unity

---

## 🛰 Astronomy APIs & Data

Nebula integrates astronomy-related APIs and datasets including:

### NASA Astronomy Picture of the Day (APOD)
- Daily astronomy images
- Astronomy explanations and metadata

### Hubble Archive
- Space telescope imagery
- Astronomy content integration

### Astronomical Datasets
- Star coordinate data
- Constellation datasets
- Constellation line mappings

---

# 🧩 Hybrid Architecture

Nebula uses a hybrid architecture combining:

- Flutter
- Unity
- Native Android (Kotlin)

This architecture allows the app to:
- Render complex 3D graphics efficiently
- Access native sensors directly
- Maintain modern cross-platform UI development
- Separate rendering and application logic cleanly

---

# 💾 Local Storage & Caching

Nebula uses Hive for local caching and lightweight storage.

## Hive is used for:
- API response caching
- Reducing unnecessary network requests
- Faster loading times
- User preference storage
- Improving performance and responsiveness

---

# 🏗 Architecture Overview

```text
Kotlin (Native Android)
│
├── Gyroscope
├── Orientation Sensors
├── GPS / Location
└── Time Data
        │
        ▼
Flutter Layer
│
├── Cubit State Management
├── API Services
├── Hive Caching
├── UI & Navigation
└── Unity Communication
        │
        ▼
Unity Engine
│
├── Star Rendering
├── Constellation Rendering
└── Real-Time Sky Simulation
```

---

# 🛠 Tech Stack

## Frontend
- Flutter
- Dart

## Native Android
- Kotlin
- Android Sensors API
- Location Services

## State Management
- flutter_bloc
- Cubit

## Local Storage
- Hive

## 3D Rendering
- Unity
- flutter_embed_unity
- flutter_unity_widget

## APIs & Astronomy Data
- NASA APIs
- Hubble Archive
- Astronomical star datasets

---

# 📂 Project Structure

```text
lib/
├── core/
├── data/
│   ├── api/
│   ├── models/
│   ├── repositories/
│   └── local/
├── presentation/
│   ├── cubit/
│   ├── screens/
│   └── widgets/
├── services/
└── main.dart

android/
├── Kotlin sensor integration
└── Native platform channels

unity/
├── Star rendering
├── Constellation systems
└── Real-time simulation
```

---

# 🔄 Data Flow

## 1. Native Android Layer (Kotlin)
Kotlin reads:
- Gyroscope data
- Orientation sensors
- GPS location
- Current time

---

## 2. Flutter Layer
Flutter:
- Processes application logic
- Handles state management using Cubit
- Fetches astronomy APIs
- Caches responses using Hive
- Sends processed data to Unity

---

## 3. Unity Layer
Unity:
- Renders stars
- Draws constellations
- Updates camera orientation
- Simulates the real-time sky

---

# 🚀 Getting Started

## Prerequisites

Before running the project, install:

- Flutter SDK
- Android Studio
- Unity Hub
- Unity Editor
- Visual Studio Code
- Android SDK
- A physical Android device with gyroscope support

---

# ⚙ Installation

## Clone the Repository

```bash
git clone https://github.com/your-username/nebula.git
cd nebula
```

---

## Install Dependencies

```bash
flutter pub get
```

---

## Open Unity Project

Open the `unity/` folder using Unity Hub.

---

## Run the Application

```bash
flutter run
```

---

# 📸 Screenshots

## 🌌 Application Preview

<p align="center">
  <img src="assets/scrrenShots/SS1.jpeg" width="30%"/>
  <img src="assets/scrrenShots/SS2.jpeg" width="30%"/>
  <img src="assets/scrrenShots/SS3.jpeg" width="30%"/>
</p>

<p align="center">
  <img src="assets/scrrenShots/SS4.jpeg" width="30%"/>
  <img src="assets/scrrenShots/SS5.jpeg" width="30%"/>
  <img src="assets/scrrenShots/SS6.jpeg" width="30%"/>
</p>

<p align="center">
  <img src="assets/scrrenShots/SS7.jpeg" width="30%"/>
  <img src="assets/scrrenShots/SS8.jpeg" width="30%"/>
  <img src="assets/scrrenShots/SS9.jpeg" width="30%"/>
</p>

<p align="center">
  <img src="assets/scrrenShots/SS10.jpeg" width="30%"/>
  <img src="assets/scrrenShots/SS11.jpeg" width="30%"/>
  <img src="assets/scrrenShots/SS12.jpeg" width="30%"/>
</p>

<p align="center">
  <img src="assets/scrrenShots/SS13.jpeg" width="45%"/>
  <img src="assets/scrrenShots/SS14.jpeg" width="45%"/>
</p>

---

# 📈 Current Features

- [x] Real-time orientation tracking
- [x] Native Kotlin sensor integration
- [x] Unity + Flutter integration
- [x] 3D star rendering
- [x] 88 constellation rendering
- [x] NASA APOD integration
- [x] Hubble archive integration
- [x] Cubit state management
- [x] Hive caching
- [x] Real-time device synchronization

---

# 🚧 Planned Features

- [ ] Planet rendering
- [ ] Deep sky object visualization
- [ ] Telescope mode
- [ ] Augmented Reality mode
- [ ] Star search system
- [ ] Time travel simulation
- [ ] Offline astronomy database
- [ ] AI astronomy assistant
- [ ] Multi-platform support

---

# 🧠 Technical Challenges Solved

This project involved solving several advanced engineering challenges including:

- Flutter ↔ Unity communication
- Native Kotlin ↔ Flutter platform channels
- Sensor synchronization
- Real-time rendering optimization
- Large-scale star rendering
- Mobile memory optimization
- Unity Android compatibility
- Gradle and JVM compatibility issues
- Real-time orientation synchronization

---

# 🎯 Goals of the Project

Nebula is designed as both:
- A real astronomy experience
- A technical learning platform

The project explores:
- Real-time simulation systems
- Sensor fusion
- Cross-engine communication
- Mobile graphics rendering
- Astronomy visualization
- Native mobile development
- Hybrid application architectures

---

# 🌌 Vision

The long-term vision of Nebula is to become an immersive astronomy platform combining:
- Real-time simulation
- Scientific visualization
- Mobile technologies
- AI
- 3D rendering
- Educational astronomy tools

---

# 🤝 Contributing

Contributions, suggestions, and astronomy discussions are welcome.

Feel free to:
- Open issues
- Submit pull requests
- Suggest improvements
- Share astronomy datasets

---

# 📜 License

This project is currently under development.

License information will be added soon.

---

# 👨‍💻 Author

## Abdelrhman Ahmed

Mobile developer passionate about:
- Flutter
- Android Development
- Astronomy
- Robotics
- AI
- Real-Time Simulation
- Scientific Applications

---

# 🌠 Final Note

Nebula represents the intersection of software engineering, astronomy, real-time rendering, and scientific curiosity.

This project is built with passion for science, exploration, and immersive technology.