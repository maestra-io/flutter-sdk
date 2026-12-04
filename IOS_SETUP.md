# Maestra Platform Flutter SDK on iOS

The plugin gets the [Maestra Platform iOS SDK](https://github.com/maestra-io/ios-sdk)
through **Swift Package Manager only**: the iOS SDK 4.x is not published to
CocoaPods, so the plugin ships no podspec.

## Requirements

- Flutter 3.27 or later with Swift Package Manager enabled. **Flutter 3.44+
  enables it by default** ([flutter#184495][spm-pr]); on older releases run
  `flutter config --enable-swift-package-manager` or set
  `enable-swift-package-manager: true` under `flutter: config:` in
  `pubspec.yaml` (Flutter 3.35+). With Swift Package Manager disabled,
  `flutter pub get` and the iOS build stop with an error that `maestra_ios`
  is only compatible with Swift Package Manager.
- iOS 15.0 or later.

The `Runner` target gets the `Maestra` library through the plugin
automatically. Other plugins that still need CocoaPods keep working: Flutter
uses both managers side by side.

## Notification extensions

`Runner` project → **Package Dependencies** → **+** →
`https://github.com/maestra-io/ios-sdk`, rule **Up to Next Major Version**
from `4.0.0` (a range, not "Exact"). Add the products:

| Product | Add to target |
|---|---|
| `MaestraNotificationsService` | Notification **Service** Extension |
| `MaestraNotificationsContent` | Notification **Content** Extension |
| `Maestra` | **None**: `Runner` already gets it through the plugin |

Then `import MaestraNotifications` in the extension code. The project-level
package and the plugin's dependency are the same package (same URL), so they
resolve to one version; don't pin a different "Exact" version.

## Moving from the Maestra pods

- Remove `pod 'Maestra'` and `pod 'MaestraNotifications'` from the `Podfile`
  (leaving them links `Maestra` twice and crashes at launch). If no plugin
  needs CocoaPods any more, delete the `Podfile` and run `pod deintegrate`.
- Link the extension products as above.
- The iOS SDK types your native code uses now carry the `Maestra` prefix:
  `MaestraConfiguration`, `MaestraDate`, `MaestraDatabaseError`,
  `MaestraPushNotification`, `MaestraAps`, `MaestraApsAlert`,
  `MaestraPushNotificationButton`, `MaestraSDKLogger`. Update the names in
  your code.
- The Objective-C `MaestraFlutterAppDelegateObjc` is removed; subclass the
  Swift `MaestraFlutterAppDelegate` instead.

## Keeping data from the SDK before the rename

The SDK stores its data in the App Group `group.io.maestra.<Runner bundle id>`.
If your app shipped the SDK from before the rename, add the
`MaestraLegacyAppGroup` key to the `Info.plist` of the app **and** both
extensions, set to the full id of the App Group the app used, and keep that
group in the targets' entitlements:

```xml
<key>MaestraLegacyAppGroup</key>
<string>group.your.previous.app.group</string>
```

On the first launch the SDK then copies the stored data into the new group.
Without the key no legacy data is looked up.

See [`example/flutter_example`][example] for a working setup.

[spm-pr]: https://github.com/flutter/flutter/pull/184495
[example]: example/flutter_example
