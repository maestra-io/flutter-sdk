# Example app for Maestra SDK for Flutter

This is an example of SDK [integration](https://developers.maestra.io/docs/flutter-sdk)

## Getting Started

### Configuration

The app ships with placeholder endpoints (`YourProject.FlutterExample.IosApp`,
`YourProject.FlutterExample.AndroidApp`) and the `api.maestra.io` domain.
[Configure your endpoints](https://developers.maestra.io/docs/setting-up-integration-points)
and pass them at launch instead of editing `main.dart`:

```
flutter run \
  --dart-define=MAESTRA_ENDPOINT_IOS=YourProject.IosApp \
  --dart-define=MAESTRA_ENDPOINT_ANDROID=YourProject.AndroidApp \
  --dart-define=MAESTRA_DOMAIN=api.maestra.io
```

To build the example against the plugin sources in this repository rather than
the published packages, create a `pubspec_overrides.yaml` (git-ignored) next to
`pubspec.yaml`:

```yaml
dependency_overrides:
  maestra:
    path: ../../maestra
  maestra_android:
    path: ../../maestra_android
  maestra_ios:
    path: ../../maestra_ios
  maestra_platform_interface:
    path: ../../maestra_platform_interface
```

### iOS
1. Clone [flutter-sdk repository](https://github.com/maestra-io/flutter-sdk).
2. Go to `flutter-sdk/example/flutter_example`.
3. From the terminal:
 ```
 flutter pub get
 ```
4. The example gets the Maestra Platform iOS SDK through Swift Package Manager (see [IOS_SETUP.md](../../IOS_SETUP.md)); its notification extensions link the `MaestraNotificationsService` and `MaestraNotificationsContent` products. No CocoaPods setup is needed.
5. Open `ios/Runner.xcworkspace` and launch the app.

Now you can test in-apps on the simulator.
In-apps configured for your endpoints in Maestra will be shown there.
To run the application on a real device and try push notifications, follow the instructions below.

6. Set your [team](https://developers.maestra.io/docs/ios-get-keys) and change the bundle identifiers of these targets
   (for a development build use the `io.maestra.dev.example.flutter` pattern):
  - Runner
  - MaestraNotificationServiceExtension
  - MaestraNotificationContentExtension
7. The SDK finds its App Group as `group.io.maestra.<Runner bundle identifier>`. Set that group in the
   entitlements of all three targets, in `suiteName` of `MaestraNotificationServiceExtension/NotificationService.swift`
   and in `appGroupID` of `lib/view/managers/push_item_manager.dart`.

### Android
1. Clone [flutter-sdk repository](https://github.com/maestra-io/flutter-sdk).
2. Go to `flutter-sdk/example/flutter_example`.
3. From the terminal:
 ```
 flutter pub get
 ```
4. Open `android` folder in Android Studio.
5. Change `namespace` and `applicationId` in `app/build.gradle` to yours.
6. Add `google-services.json` to `android/app`.
- [Get google-services.json](https://developers.maestra.io/docs/firebase-key-setup)
7. Launch app.

### SDK functionality testing
1. To check innap when opening:
  - [Read this](https://help.maestra.io/mobile-app-personalization/creating-an-in-app-message).
  - Open app.
2. To check the inapp anywhere in the application:
  - [Read this](https://help.maestra.io/mobile-app-personalization/how-to-display-an-in-app-anywhere-in-the-app).
  - Replace `operationSystemName` in `syncOperation` and `asyncOperation` in `view_model.dart`.
  - Click to the button `Show in-app` opposite the selected operation.
3. To check push notifications:
  - Read [iOS](https://developers.maestra.io/docs/copy-of-initializing-the-sdk).
  - Read [android with Firebase](https://developers.maestra.io/docs/android-push-notification-setup-firebase).
  - Send a notification from your account.
4. To check rich-push notifications:
  - Read [iOS](https://developers.maestra.io/docs/ios-setting-up-rich-push-notifications).
  - Read [android with Firebase](https://developers.maestra.io/docs/android-push-notification-setup-firebase).
  - Send a notification from your account.

### Additionally
  - Currently the In-App only comes once per session.
  - There are comments and links in the flutter example code that can help you.
