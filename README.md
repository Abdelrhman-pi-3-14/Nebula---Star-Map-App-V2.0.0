# 🌌 Nebula — Real-Time Night Sky Simulation

Nebula is an immersive real-time night sky simulation built with **Flutter, Kotlin, and Unity**.

The application combines mobile sensors, astronomical datasets, and 3D rendering to simulate the sky around the user in real time. By using device orientation, location, and current time, Nebula allows users to explore stars and constellations through an interactive 3D environment.

The project was built to explore the intersection of **mobile development, native Android, real-time simulation, 3D rendering, and astronomy**.

---

## ✨ Highlights

* 🌠 Real-time 3D night sky simulation
* ⭐ Approximately **9,910 stars**
* ♈ All **88 official constellations**
* 📱 Native Android sensor integration using Kotlin
* 🧭 Real-time device orientation tracking
* 📍 Location-aware sky positioning
* 🎮 Unity-based 3D rendering
* 🦋 Flutter application and UI layer
* 🗃️ Hive local caching
* 🔄 Flutter ↔ Kotlin ↔ Unity communication
* 🛰️ NASA APOD integration
* 🔭 Hubble astronomy content
* ⚡ Cubit-based state management

---

# 📸 Screenshots

### 🌌 Application Preview

<p align="center">
  <img src="assets/screenShots/SS1.jpeg" width="30%"/>
  <img src="assets/screenShots/SS2.jpeg" width="30%"/>
  <img src="assets/screenShots/SS3.jpeg" width="30%"/>
</p>

<p align="center">
  <img src="assets/screenShots/SS4.jpeg" width="30%"/>
  <img src="assets/screenShots/SS5.jpeg" width="30%"/>
  <img src="assets/screenShots/SS6.jpeg" width="30%"/>
</p>

<p align="center">
  <img src="assets/screenShots/SS7.jpeg" width="30%"/>
  <img src="assets/screenShots/SS8.jpeg" width="30%"/>
  <img src="assets/screenShots/SS9.jpeg" width="30%"/>
</p>

<p align="center">
  <img src="assets/screenShots/SS10.jpeg" width="30%"/>
  <img src="assets/screenShots/SS11.jpeg" width="30%"/>
  <img src="assets/screenShots/SS12.jpeg" width="30%"/>
</p>

<p align="center">
  <img src="assets/screenShots/SS13.jpeg" width="45%"/>
  <img src="assets/screenShots/SS14.jpeg" width="45%"/>
</p>

> 🎬 A cinematic project showcase video is planned for a future release.

---

# 🌠 What Nebula Does

Nebula continuously determines how the night sky should appear based on the user's environment and device state.

The application uses:

**Device orientation + location + current time + astronomical data**

to determine the sky view and synchronize it with the 3D environment.

This creates an interactive experience where moving the phone changes the simulated sky accordingly.

---

# 🧩 Hybrid Architecture

One of the main technical goals of Nebula was combining three different technologies into a single mobile application.

```text
┌─────────────────────────────┐
│       Native Android        │
│           Kotlin            │
│                             │
│  Sensors • GPS • Orientation│
└──────────────┬──────────────┘
               │
               │ Platform Channels
               ▼
┌─────────────────────────────┐
│           Flutter           │
│                             │
│ UI • State • APIs • Hive    │
│ Business Logic • Navigation │
└──────────────┬──────────────┘
               │
               │ Unity Communication
               ▼
┌─────────────────────────────┐
│            Unity            │
│                             │
│ Stars • Constellations      │
│ 3D Rendering • Camera       │
└─────────────────────────────┘
```

### Why this architecture?

Each technology is responsible for the area where it is most effective:

* **Flutter** handles the application layer, UI, navigation, state management, and API integration.
* **Kotlin** provides access to Android hardware and sensor APIs.
* **Unity** handles the real-time 3D astronomical environment and rendering.

This separation allows Nebula to combine modern mobile development with native hardware access and real-time 3D graphics.

---

# 📱 Native Android — Kotlin

Nebula uses native Kotlin code to access Android hardware and environmental data.

### Sensor & Device Data

* Gyroscope
* Device orientation
* Sensor fusion
* Latitude and longitude
* Current time
* Real-time motion updates

The resulting data is communicated to Flutter and synchronized with the Unity environment.

---

# 🎮 Unity 3D Rendering

Unity is responsible for the real-time astronomical environment.

### Unity handles

* Star rendering
* Star positioning
* Constellation visualization
* Constellation line rendering
* Camera orientation
* Real-time sky movement
* Interactive 3D simulation

Approximately **9,910 stars** are rendered as part of the astronomical dataset.

Nebula also supports visualization of all **88 official constellations**.

---

# 🦋 Flutter Application Layer

Flutter acts as the central application layer.

### Flutter handles

* UI / UX
* Navigation
* Cubit state management
* Business logic
* API communication
* Local caching
* Communication with native Android
* Communication with Unity

---

# 🛰️ Astronomy Data & APIs

Nebula integrates several astronomy-related data sources.

### NASA Astronomy Picture of the Day

NASA APOD provides:

* Daily astronomy images
* Astronomy explanations
* Metadata and image information

### Hubble Archive

The application also integrates astronomy imagery and content from the Hubble Space Telescope archive.

### Astronomical Datasets

Nebula uses astronomical datasets for:

* Star coordinates
* Star positions
* Constellation definitions
* Constellation line mappings

---

# 💾 Local Storage & Caching

Nebula uses **Hive** for lightweight local storage and caching.

Hive is used for:

* API response caching
* Reducing unnecessary network requests
* Faster loading
* User preferences
* Improving responsiveness

---

# 🔄 Data Flow

### 1. Native Android Layer

Kotlin retrieves:

* Sensor information
* Device orientation
* GPS location
* Current time

↓

### 2. Flutter Layer

Flutter:

* Processes application data
* Manages state using Cubit
* Retrieves astronomy APIs
* Caches data using Hive
* Communicates with Unity

↓

### 3. Unity Layer

Unity:

* Receives the relevant state
* Updates the camera orientation
* Positions the astronomical environment
* Renders stars
* Renders constellations
* Updates the simulation in real time

---

# 🏗️ Project Structure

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
└── Native Kotlin
    ├── Sensor integration
    ├── Location
    └── Platform channels

unity/
├── Star rendering
├── Constellation systems
└── Real-time simulation
```

---

# 🛠️ Tech Stack

| Area             | Technologies                               |
| ---------------- | ------------------------------------------ |
| Mobile UI        | Flutter / Dart                             |
| Android          | Kotlin                                     |
| State Management | flutter_bloc / Cubit                       |
| Local Storage    | Hive                                       |
| Native Sensors   | Android Sensors API                        |
| Location         | Android Location Services                  |
| 3D Rendering     | Unity                                      |
| Flutter ↔ Unity  | flutter_embed_unity / flutter_unity_widget |
| APIs             | NASA APIs / Hubble Archive                 |
| Data             | Astronomical star & constellation datasets |

---

# ✅ Current Features

* [x] Real-time orientation tracking
* [x] Native Kotlin sensor integration
* [x] Flutter ↔ Kotlin communication
* [x] Flutter ↔ Unity integration
* [x] 3D star rendering
* [x] Approximately 9,910 stars
* [x] 88 constellation rendering
* [x] Real-time constellation lines
* [x] NASA APOD integration
* [x] Hubble archive integration
* [x] Cubit state management
* [x] Hive caching
* [x] Real-time device synchronization

---

# 🚧 Planned Features

* [ ] Planet rendering
* [ ] Deep-sky object visualization
* [ ] Telescope mode
* [ ] Augmented Reality mode
* [ ] Star search
* [ ] Time-travel simulation
* [ ] Offline astronomy database
* [ ] AI astronomy assistant
* [ ] Multi-platform support

---

# 🧠 Engineering Challenges

Building Nebula required solving several integration and performance challenges.

### Flutter ↔ Native Android

Passing real-time sensor information between Flutter and native Kotlin while maintaining responsive application behavior.

### Flutter ↔ Unity

Synchronizing application state and device orientation with a real-time Unity scene.

### Real-Time Rendering

Managing a large astronomical dataset while maintaining responsive 3D rendering on a mobile device.

### Sensor Synchronization

Combining orientation and location information to keep the simulated sky aligned with the user's device.

### Android / Unity Compatibility

Resolving Android build, Gradle, JVM, and Unity integration issues during development.

### Memory & Performance

Optimizing the application's handling of astronomical data and real-time rendering for mobile hardware.

---

# 🚀 Getting Started

## Prerequisites

Before running Nebula, install:

* Flutter SDK
* Android Studio
* Android SDK
* Unity Hub
* Unity Editor
* Visual Studio Code
* A physical Android device with gyroscope support

> A physical device is recommended because the application relies on real device sensors.

---

## Installation

### 1. Clone the repository

```bash
git clone https://github.com/Abdelrhman-pi-3-14/Nebula---Star-Map-App-V2.0.0.git

cd Nebula---Star-Map-App-V2.0.0
```

### 2. Install Flutter dependencies

```bash
flutter pub get
```

### 3. Open the Unity project

Open the `unity/` directory using Unity Hub and ensure the required Unity version and project dependencies are installed.

### 4. Connect an Android device

Connect a physical Android device with a gyroscope and required location permissions.

### 5. Run the application

```bash
flutter run
```

---

# 🎯 Project Goals

Nebula was created as both an astronomy application and an engineering learning project.

The project explores:

* Real-time simulation
* Native mobile development
* Sensor fusion
* Flutter architecture
* Cross-engine communication
* 3D rendering
* Astronomy visualization
* Mobile performance optimization
* Hybrid application architectures

---

# 🌌 Vision

The long-term vision for Nebula is to evolve into an immersive astronomy platform combining:

* Real-time astronomical simulation
* Scientific visualization
* 3D rendering
* Mobile technologies
* AI-assisted astronomy
* Educational tools
* Interactive exploration

---

# 🤝 Contributing

Contributions, suggestions, and astronomy discussions are welcome.

You can:

* Open an issue
* Suggest improvements
* Submit a pull request
* Share useful astronomy datasets

---

# 📜 License

This project is currently under development.

License information will be added in a future release.

---

# 👨‍💻 Author

## Abdelrhman Ahmed

**Mobile Developer | Flutter & Android**

Interested in:

* Mobile Development
* Real-Time Simulation
* Astronomy & Scientific Applications
* Robotics
* AI
* 3D Technologies

---

<p align="center">

### 🌠 Explore the sky. Build the future.

Nebula is an ongoing project built around a simple idea:

**use technology to make exploring the universe more interactive.**

</p>
