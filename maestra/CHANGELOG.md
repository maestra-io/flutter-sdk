## 4.1.0

* Add `Maestra.instance.setAdvertisingIdentifier` for passing the IDFA to the iOS SDK; it does nothing on Android. With `disableTrackingIds` set to `true`, no IDFA is passed and the one passed earlier is cleared.
* Upgrade native iOS SDK dependency to the `https://github.com/maestra-io/ios-sdk` Swift package 4.1.0 or later (up to next major).

## 4.0.0

* First public release on pub.dev. All Maestra Platform mobile SDKs share the 4.0.0 version line.
* Built on the Maestra Platform native SDKs 4.0.0: `io.maestra:mobile-sdk` 4.0.0 on Android; the `https://github.com/maestra-io/ios-sdk` Swift package 4.x on iOS.
* Breaking, iOS: the plugin is Swift Package Manager only. The `maestra_ios` podspec and the `Maestra`/`MaestraNotifications` pods are no longer used, and the Objective-C `MaestraFlutterAppDelegateObjc` is removed (use the Swift `MaestraFlutterAppDelegate`). Requires Flutter 3.41 or later with Swift Package Manager enabled (on by default since Flutter 3.44) and iOS 15.0 or later.
* Breaking, iOS: notification extensions link the Swift package products `MaestraNotificationsService` and `MaestraNotificationsContent` instead of `pod 'MaestraNotifications'`.
* Breaking, iOS: native SDK types carry the `Maestra` prefix (`MaestraConfiguration`, `MaestraPushNotification`, `MaestraSDKLogger` and the like). Update native code that uses them.
* Breaking, Android: `minSdkVersion` 23 or later is required.
* Apps upgrading from the SDK before the rename keep their stored data only when they opt in: the `MaestraLegacyAppGroup` Info.plist key (app and both extensions) on iOS and the `io.maestra.sdk.LEGACY_DATABASE_NAME` manifest meta-data on Android.
* The Dart API is unchanged from 3.0.0.

## 3.0.0

* The plugin is published as `maestra` and every name follows: `Maestra`, `MaestraError` and its subclasses, `MaestraEmbeddedBlock`, `MaestraEmbeddedBlockFailReason`, `MaestraEmbeddedBlockLoadingStrategy`; platform packages `maestra_android`, `maestra_ios` and `maestra_platform_interface`.
* Built on the Maestra native SDKs: `io.maestra:mobile-sdk` 3.0.1 on Android; the `https://github.com/maestra-io/ios-sdk` Swift package 3.0.0 (or the `Maestra` and `MaestraNotifications` pods 3.0.0) on iOS.
* iOS 15.0 or later is required.
* Dart 3.0 (Flutter 3.10) or later is required.
* `executeSyncOperation` reports backend errors as `MaestraError` subclasses.
* Android push is Firebase only: `getTokens` returns only the `FCM` token.

## 2.16.0

* Initial release of the Maestra SDK, based on version 2.16.0.
