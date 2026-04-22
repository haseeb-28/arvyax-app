# 🌿 ArvyaX Immersive Session App

![Flutter](https://img.shields.io/badge/Flutter-3.x-blue)
![State Management](https://img.shields.io/badge/State-Riverpod-green)
![Database](https://img.shields.io/badge/Storage-Hive-yellow)
![Audio](https://img.shields.io/badge/Audio-just__audio-orange)
![Platform](https://img.shields.io/badge/Platform-Android-lightgrey)

A minimal, calm, and immersive Flutter application designed to help users relax, focus, and reflect through guided ambience sessions.

---

## 📖 Overview

ArvyaX is a session-based mobile app where users can explore different ambiences, start a timed audio session, and reflect on their experience through journaling.

---

## ✨ Features

- 🎧 Ambience Library (JSON-based)
- ▶️ Session Player (audio + timer + seek)
- 📱 Mini Player (persistent session control)
- ✍️ Reflection Journal (mood + text)
- 📚 Journal History (stored locally)
- 💾 Hive Persistence (session + journal)

---

## 📱 Screenshots

### 🏠 All Ambiences
![All Ambiences](assets/screenshots/all_ambiences.jpeg)

### 🎯 Aurora Focus
![Aurora Focus](assets/screenshots/aurora_focus.jpeg)

### 🌊 Calm Ambience
![Calm](assets/screenshots/calm_ambience.jpeg)

### 🧠 Focus Category
![Focus](assets/screenshots/focus_ambience.jpeg)

### 🌙 Sleep Ambience
![Sleep](assets/screenshots/sleep_ambience.jpeg)

### 🌲 Reset Ambience
![Reset](assets/screenshots/reset_ambience.jpeg)

### 🎧 Session Player
![Session](assets/screenshots/session.jpeg)

### ✍️ Writing Reflection
![Reflection](assets/screenshots/writing_reflection.jpeg)

### 📚 Reflection History
![History](assets/screenshots/reflection_history.jpeg)

---

## 🔄 App Flow

Home → Details → Session → Reflection → History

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

### Install dependencies

```bash
flutter pub get
```

### Run app

```bash
flutter run
```

---

## 📁 Assets Setup

```bash
assets/
├── audio/
├── images/
├── screenshots/
├── data/ambiences.json
```

### pubspec.yaml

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

* Each ambience uses its own audio file
* Loaded from assets
* Looping playback
* Supports play, pause, and seek

---

## 💾 Persistence

* Hive is used for:

  * Journal entries
  * Session state

* Session restores after app restart

* Journal history persists

---

## ⚖️ Tradeoffs & Improvements

* Add smoother animations
* Improve background lifecycle handling
* Cloud sync for journals
* Analytics tracking
* Accessibility enhancements

---

## 📦 Build APK

```bash
flutter build apk --release
```

Output:

```bash
build/app/outputs/flutter-apk/app-release.apk
```

---

## 🎯 Final Notes

This project demonstrates:

* Clean architecture
* Real-time state management
* Persistent mobile experience
* Production-level Flutter development

---

## 👨‍💻 Developer

**Haseeb Ur Rehman**

```
