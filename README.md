# 🌿 ArvyaX Immersive Session App

<p align="center">
  <img src="https://img.shields.io/badge/Flutter-3.x-blue"/>
  <img src="https://img.shields.io/badge/State-Riverpod-green"/>
  <img src="https://img.shields.io/badge/Storage-Hive-yellow"/>
  <img src="https://img.shields.io/badge/Audio-just__audio-orange"/>
  <img src="https://img.shields.io/badge/Platform-Android-lightgrey"/>
</p>

<p align="center">
A minimal, calm, and immersive Flutter app for ambience-based sessions, audio playback, and reflection journaling.
</p>

---

## 📖 Overview

ArvyaX allows users to:
- explore calming ambiences  
- run timed audio sessions  
- reflect through journaling  

Designed with a focus on **clean UX + real-time responsiveness + persistence**.

---

## ✨ Features

- 🎧 Ambience Library (search + filter)
- ▶️ Session Player (audio, timer, seek)
- 📱 Mini Player (persistent control)
- ✍️ Reflection Journal (mood + text)
- 📚 Journal History (saved locally)
- 💾 Hive Persistence (session + journal)

---

## 📱 Screenshots

### 🏠 Explore Ambiences
<p align="center">
  <img src="assets/screenshots/all_ambiences.jpeg" width="280"/>
</p>

---

### 🎯 Focus & Calm
<p align="center">
  <img src="assets/screenshots/aurora_focus.jpeg" width="250"/>
  <img src="assets/screenshots/calm_ambience.jpeg" width="250"/>
</p>

---

### 🌙 Sleep & Reset
<p align="center">
  <img src="assets/screenshots/sleep_ambience.jpeg" width="250"/>
  <img src="assets/screenshots/reset_ambience.jpeg" width="250"/>
</p>

---

### 🎧 Session Player
<p align="center">
  <img src="assets/screenshots/session.jpeg" width="280"/>
</p>

---

### ✍️ Reflection Flow
<p align="center">
  <img src="assets/screenshots/writing_reflection.jpeg" width="250"/>
  <img src="assets/screenshots/reflection_history.jpeg" width="250"/>
</p>

---

## 🔄 App Flow

<p align="center">
Home → Details → Session → Reflection → History
</p>

---

## 🛠 Tech Stack

- Flutter  
- Riverpod  
- Hive  
- just_audio  

---

## 🧠 Architecture

```bash
lib/
├── data/
│   ├── models/
│   ├── repositories/
│   ├── datasources/
│
├── features/
│   ├── ambience/
│   ├── presentation/
│   ├── journal/
│   ├── player/
│
├── shared/
│   ├── widgets/
│   ├── providers/
│   ├── routing/
│   ├── theme/
│   ├── utils/
````

### Data Flow

```bash
Repository → Riverpod (State) → UI
```

---

## 🚀 Getting Started

```bash
flutter pub get
flutter run
```

---

## 📁 Assets

```bash
assets/
├── audio/
├── images/
├── screenshots/
├── data/ambiences.json
```

```yaml
flutter:
  assets:
    - assets/audio/
    - assets/images/
    - assets/screenshots/
    - assets/data/ambiences.json
```

---

## 🎧 Audio System

* Per-ambience audio files
* Asset-based loading
* Loop playback
* Play / Pause / Seek support

---

## 💾 Persistence

* Hive for local storage
* Session auto-restore
* Journal history persistence

---

## ⚖️ Improvements

* Advanced animations
* Background lifecycle handling
* Cloud sync
* Analytics
* Accessibility

---

## 📦 Build APK

```bash
flutter build apk --release
```

---

## 👨‍💻 Developer

**Haseeb Ur Rehman**

```

