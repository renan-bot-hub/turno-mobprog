# turno_mobprogay2627

A new Flutter project.

## Lab Activity 0: Discussion

The main challenge was adding the Flutter SDK `bin` folder to PATH, since `flutter doctor` was not recognized until I added it and restarted the terminal. `flutter doctor` also showed missing Android SDK components and licenses, which I fixed through the SDK Manager and `flutter doctor --android-licenses`. This helped me understand how Flutter, the Android SDK, and the emulator work together.

## Lab Activity 1: Discussion

I added an optional `imagePath` and a `_buildImage()` method to `newsfeed_card.dart` that returns an `Image.asset` widget. The card uses the `hasImage` flag to show or hide the image, and it falls back to a `Placeholder` if the path is missing. The profile avatar works the same way, with a default person icon.

## Lab Activity 2: Discussion

I stored the posts and notifications in lists and displayed them with `ListView.builder` and `ListView.separated`, so I only edit one list to add or change an item. Each post has its own likes, comments, date, and `hasImage` value, the AppBar title changes with the selected tab, and the app name and colors are in `constants.dart`. I also made the Like button count using a `StatefulWidget` and `setState()`.

## Getting Started

This project is a starting point for a Flutter application.

A few resources to get you started if this is your first Flutter project:

- [Learn Flutter](https://docs.flutter.dev/get-started/learn-flutter)
- [Write your first Flutter app](https://docs.flutter.dev/get-started/codelab)
- [Flutter learning resources](https://docs.flutter.dev/reference/learning-resources)

For help getting started with Flutter development, view the
[online documentation](https://docs.flutter.dev/), which offers tutorials,
samples, guidance on mobile development, and a full API reference.