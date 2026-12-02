## 3.0.0

* The plugin is published as `maestra` and every name follows: `Maestra`, `MaestraError` and its subclasses, `MaestraEmbeddedBlock`, `MaestraEmbeddedBlockFailReason`, `MaestraEmbeddedBlockLoadingStrategy`; platform packages `maestra_android`, `maestra_ios` and `maestra_platform_interface`.
* Built on the Maestra native SDKs: `io.maestra:mobile-sdk` 3.0.1 on Android; the `https://github.com/maestra-io/ios-sdk` Swift package 3.0.0 (or the `Maestra` and `MaestraNotifications` pods 3.0.0) on iOS.
* iOS 15.0 or later is required.
* Dart 3.0 (Flutter 3.10) or later is required.
* `executeSyncOperation` reports backend errors as `MaestraError` subclasses.
* Android push is Firebase only: `getTokens` returns only the `FCM` token.

## 2.16.0

* Initial release of the Maestra SDK, based on version 2.16.0.
