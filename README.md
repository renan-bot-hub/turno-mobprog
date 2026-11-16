# turno_mobprogay2627

A new Flutter project.

## Lab Activity 0: Discussion

The main challenge in setting up Flutter was configuring the PATH environment variable. Until the Flutter SDK's `bin` folder was added to PATH and the terminal was restarted, commands like `flutter doctor` and `flutter run` were not recognized.

Running `flutter doctor` also showed missing Android SDK components and unaccepted licenses. I resolved these by installing the missing components through the Android SDK Manager and running `flutter doctor --android-licenses`. Launching the emulator and getting the device detected through ADB also required checking that virtualization was enabled and that USB debugging was turned on.

The output of `flutter doctor` was the most useful troubleshooting tool because it listed exactly what was missing. The official Flutter documentation confirmed the correct steps. Fixing these issues helped me understand how the Flutter SDK, Android SDK, Java, and the emulator work together.

In future projects, I will check the PATH setup early, run `flutter doctor` right after installation, accept the Android licenses first, and keep notes of my setup steps for each machine.

## Lab Activity 1: Discussion

I integrated the image into `newsfeed_card.dart` by adding an optional `imagePath` parameter and a `_buildImage()` method that returns an `Image.asset` widget. The card uses the `hasImage` flag to decide whether to show it: `hasImage == true ? _buildImage() : SizedBox(height: 1)`.

This makes the card dynamic. A post with `hasImage: false` shows no image area and takes almost no space, while a post with `hasImage: true` displays the image. If the image path is missing or the file cannot be loaded, `_buildImage()` falls back to a `Placeholder` widget, so the app does not crash. The same approach is used for the profile avatar, which shows a `CircleAvatar` with the profile image or a default person icon.

## Getting Started

This project is a starting point for a Flutter application.

A few resources to get you started if this is your first Flutter project:

- [Learn Flutter](https://docs.flutter.dev/get-started/learn-flutter)
- [Write your first Flutter app](https://docs.flutter.dev/get-started/codelab)
- [Flutter learning resources](https://docs.flutter.dev/reference/learning-resources)

For help getting started with Flutter development, view the
[online documentation](https://docs.flutter.dev/), which offers tutorials,
samples, guidance on mobile development, and a full API reference.