# Maestra Platform SDK for Flutter

The Maestra SDK allows you to integrate mobile push-notifications, in-app messages and client events into your Flutter projects.

## Getting Started

These instructions will help you integrate the Maestra SDK into your Flutter app.

### Requirements

- Flutter 3.41 or later.
- iOS 15.0 or later, with Swift Package Manager enabled in Flutter (the
  default since Flutter 3.44). The Maestra Platform iOS SDK is distributed
  through Swift Package Manager only; see [iOS setup](IOS_SETUP.md).
- Android `minSdkVersion` 23 or later.

### Installation

Add the `maestra` package to your `pubspec.yaml`:

```yaml
dependencies:
  maestra: ^4.1.0
```

iOS: the plugin pulls the [Maestra Platform iOS SDK](https://github.com/maestra-io/ios-sdk)
4.x into `Runner` through Swift Package Manager; there are no Maestra pods to
add. Notification extensions link the `MaestraNotificationsService` and
`MaestraNotificationsContent` products of the same package. Follow
[iOS setup](IOS_SETUP.md) for the extensions, moving off the Maestra pods and
keeping data from the SDK before the rename (`MaestraLegacyAppGroup`).

Android: the native SDK (`io.maestra:mobile-sdk` 4.0.0) is resolved from Maven
Central. If your app shipped the SDK from before the rename, declare the
database name it used inside `<application>` of your `AndroidManifest.xml`, so
the SDK moves the stored data over on the first launch (without the key no
legacy data is looked up):

```xml
<meta-data
    android:name="io.maestra.sdk.LEGACY_DATABASE_NAME"
    android:value="YOUR_PREVIOUS_DATABASE_NAME" />
```

### Initialization

Initialize the Maestra SDK in your Activity or Application class. Check documentation [here](https://developers.maestra.io/docs/initializing-the-sdk) for more details.

### Operations

Learn how to send events to Maestra. Create a new Operation class object and set the respective parameters. Check the [documentation](https://developers.maestra.io/docs/flutter-sdk-methods) for more details.

### Push Notifications

Maestra SDK helps handle push notifications. Configuration and usage instructions can be found in the SDK documentation [here](https://developers.maestra.io/docs/android-push-notification-setup-firebase) and [here](https://developers.maestra.io/docs/copy-of-initializing-the-sdk).

On Android the SDK delivers push notifications through Firebase Cloud Messaging only.

### iOS UISceneDelegate migration

If your iOS app declares `UIApplicationSceneManifest` in `Info.plist`
(Flutter's [recommended iOS lifecycle][flutter-uiscene] since 3.41), follow
[UISCENE_MIGRATION.md](UISCENE_MIGRATION.md) to update your `AppDelegate`
and add a `SceneDelegate`. Apps that keep the legacy `AppDelegate`-only
flow don't need any code changes.

[flutter-uiscene]: https://docs.flutter.dev/release/breaking-changes/uiscenedelegate

## Troubleshooting

Refer to the [example app](example/flutter_example) in case of any issues.

## Further Help

Reach out to us for further help and we'll be glad to assist.

For a better understanding of this content, please familiarize yourself with the Maestra [Flutter SDK](https://developers.maestra.io/docs/flutter-sdk) documentation.
