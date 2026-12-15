# turno_mobprogAY2627

A new Flutter project.

## Lab Activity 0: Discussion

Setting up the Flutter environment involved several challenges. Commands such as `flutter doctor` and `flutter run` are not recognized if the PATH variable is not set correctly, so the SDK directory was verified, PATH was updated and the terminal was restarted.

`flutter doctor` also reported Android requirements such as an incomplete SDK installation, missing platform tools and unaccepted licenses. These were addressed by checking the SDK version and path, accepting the licenses and verifying the Java configuration.

Running the app raised issues with emulators and physical devices, including disabled virtualization and devices not detected by ADB. The emulator settings, Android tools, device connection and USB debugging were checked.

The `flutter doctor` output and official documentation were helpful in finding and fixing these problems. Overall, the activity showed the importance of preparing the environment before development. It is recommended to set up PATH early, run `flutter doctor` after installation, accept Android licenses, document setup steps and keep the environment updated.

## Getting Started

- [Learn Flutter](https://docs.flutter.dev/get-started/learn-flutter)
- [Write your first Flutter app](https://docs.flutter.dev/get-started/codelab)
- [Flutter learning resources](https://docs.flutter.dev/reference/learning-resources)
- [Online documentation](https://docs.flutter.dev/)
