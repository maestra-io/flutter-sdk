## 4.1.0

* Upgrade native iOS SDK dependency to the `https://github.com/maestra-io/ios-sdk` Swift package 4.1.0 or later (up to next major).
* Implement `setAdvertisingIdentifier`: an empty value clears the IDFA, a value that is not a UUID is logged and ignored.

## 4.0.0

* Upgrade native iOS SDK dependency to the `https://github.com/maestra-io/ios-sdk` Swift package 4.x (up to next major from 4.0.0).
* Breaking: Swift Package Manager only. The podspec and the `Maestra`/`MaestraNotifications` pods are removed, together with the CocoaPods-only Objective-C `MaestraFlutterAppDelegateObjc`. Requires Flutter 3.41 or later with Swift Package Manager enabled (on by default since Flutter 3.44).
* iOS 15.0 or later is required.

## 3.0.0

* The package is published as `maestra_ios`; the iOS plugin is `MaestraIosPlugin` and the app delegate base class is `MaestraFlutterAppDelegate`.
* Upgrade native iOS SDK dependency to v3.0.0: the `https://github.com/maestra-io/ios-sdk` Swift package or the `Maestra` and `MaestraNotifications` pods.
* iOS 15.0 or later is required.
* Dart 3.0 (Flutter 3.10) or later is required.

## 2.16.0

* Initial release of the Maestra SDK, based on version 2.16.0.
