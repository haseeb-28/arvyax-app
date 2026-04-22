# arvyax

A new Flutter project.

## Getting Started

This project is a starting point for a Flutter application.

A few resources to get you started if this is your first Flutter project:

- [Lab: Write your first Flutter app](https://docs.flutter.dev/get-started/codelab)
- [Cookbook: Useful Flutter samples](https://docs.flutter.dev/cookbook)

For help getting started with Flutter development, view the
[online documentation](https://docs.flutter.dev/), which offers tutorials,
samples, guidance on mobile development, and a full API reference.






Yeh lo tumhara **fully updated, polished README.md** — screenshots + badges ke sath, ready for GitHub 👇

---

```markdown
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

### 🎯 Focus Ambience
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

```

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
|    ├── player/
│
├── shared/
│   ├── widgets/
│   ├── providers/
|   ├── routing/
|   ├── theme/
|   ├── utils/

```

### Data Flow
```

Repository → Riverpod (State) → UI

```

---

## 🚀 Getting Started

### Install dependencies
```

flutter pub get

```

### Run app
```

flutter run

```

---

## 📁 Assets Setup

```

assets/
├── audio/
├── images/
├── screenshots/
├── data/ambiences.json

```

### pubspec.yaml
```

flutter:
assets:
- assets/audio/
- assets/images/
- assets/screenshots/
- assets/data/ambiences.json

```

---

## 🎧 Audio System

- Each ambience uses its own audio file  
- Loaded from assets  
- Looping playback  
- Supports play, pause, seek  

---

## 💾 Persistence

- Hive used for:
  - Journal entries  
  - Session state  

- Session restores after app restart  
- Journal history persists  

---

## ⚖️ Tradeoffs & Improvements

- Add smoother animations  
- Improve background lifecycle handling  
- Cloud sync for journals  
- Analytics tracking  
- Accessibility enhancements  

---

## 📦 Build APK

```

flutter build apk --release

```

Output:
```

build/app/outputs/flutter-apk/app-release.apk

```

---

## 🎯 Final Notes

This project demonstrates:
- clean architecture  
- real-time state management  
- persistent mobile experience  
- production-level Flutter development  

---

## Developer
- Haseeb Ur Rehman

