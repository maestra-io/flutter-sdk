import 'package:flutter/foundation.dart';
import 'package:maestra_android/maestra_android.dart';
import 'package:maestra_ios/maestra_ios.dart';
import 'package:maestra_platform_interface/maestra_platform_interface.dart';
import 'src/advertising_identifier_gate.dart';
export 'package:maestra_platform_interface/maestra_platform_interface.dart'
    show
        Configuration,
        MaestraError,
        MaestraProtocolError,
        MaestraNetworkError,
        MaestraInternalError,
        MaestraValidationError,
        MaestraServerError,
        LogLevel,
        InAppCallback,
        UrlInAppCallback,
        EmptyInAppCallback,
        CopyPayloadInAppCallback,
        CustomInAppCallback,
        InAppClickHandler,
        InAppDismissedHandler;
export 'src/embedded_block.dart' show MaestraEmbeddedBlock;
export 'src/embedded_block_fail_reason.dart' show MaestraEmbeddedBlockFailReason;
export 'src/embedded_block_loading_strategy.dart' show MaestraEmbeddedBlockLoadingStrategy;

/// Basic Maestra SDK API.
class Maestra {
  Maestra._();

  static Maestra? _instance;

  final _advertisingIdentifierGate = AdvertisingIdentifierGate();

  /// The instance of the [Maestra] to use.
  static Maestra get instance => _getOrCreateInstance();

  static Maestra _getOrCreateInstance() {
    if (_instance != null) {
      return _instance!;
    }

    if (defaultTargetPlatform == TargetPlatform.android) {
      MaestraAndroidPlatform.registerPlatform();
    } else if (defaultTargetPlatform == TargetPlatform.iOS) {
      MaestraIosPlatform.registerPlatform();
    }

    _instance = Maestra._();
    return _instance!;
  }

  /// Returns SDK version.
  ///
  /// On error returns "Unknown" on iOS platform and empty string on Android.
  Future<String> get nativeSdkVersion async =>
      MaestraPlatform.instance.nativeSdkVersion;

  /// Initializes the SDK for further work.
  ///
  /// You can call this method multiple times to set new configuration params.
  /// Read more about [Configuration] parameter.
  void init({required Configuration configuration}) {
    _advertisingIdentifierGate.init(
        disableTrackingIds: configuration.disableTrackingIds ?? false);
    MaestraPlatform.instance.init(configuration: configuration);
  }

  /// Method to obtain device UUID.
  ///
  /// Callback returns UUID when Maestra SDK is initialized. See also [init].
  void getDeviceUUID(Function(String uuid) callback) {
    MaestraPlatform.instance.getDeviceUUID(callback: callback);
  }

  /// Method to obtain token.
  ///
  /// Callback returns token when Maestra SDK is initialized. See also [init].
  @Deprecated('Use method getTokens')
  void getToken(Function(String token) callback) {
    MaestraPlatform.instance.getToken(callback: callback);
  }

  /// Method to obtain the push token as a JSON string:
  /// `{"FCM":"token"}` on Android, `{"APNS":"token"}` on iOS.
  ///
  /// Callback returns tokens when Maestra SDK is initialized. See also [init].
  void getTokens(Function(String token) callback) {
    MaestraPlatform.instance.getTokens(callback: callback);
  }

  /// Method for managing sdk logging
  void setLogLevel({required LogLevel logLevel}) {
    MaestraPlatform.instance.setLogLevel(logLevel: logLevel);
  }

  /// Method for handling push-notification click.
  ///
  /// Returns link from push-notification to callback.
  void onPushClickReceived(PushClickHandler handler) {
    MaestraPlatform.instance.onPushClickReceived(handler: handler);
  }

  /// Method for handling In-app click.
  ///
  /// Returns id, redirectUrl and payload from In-app to callback.
  ///
  /// Deprecated - Use [registerInAppCallbacks] method instead
  @Deprecated('Use method registerInAppCallbacks')
  void onInAppClickRecieved(InAppClickHandler handler) {
    // ignore: deprecated_member_use
    MaestraPlatform.instance.onInAppClickRecieved(handler: handler);
  }

  /// Method for handling In-app dismiss.
  ///
  /// Returns id when In-app dismiss to callback.
  ///
  /// Deprecated - Use [registerInAppCallbacks] method instead
  @Deprecated('Use method registerInAppCallbacks')
  void onInAppDismissed(InAppDismissedHandler handler) {
    // ignore: deprecated_member_use
    MaestraPlatform.instance.onInAppismissed(handler: handler);
  }

  /// Method for register a custom event.
  void executeAsyncOperation({
    required String operationSystemName,
    required Map<String, dynamic> operationBody,
  }) async {
    MaestraPlatform.instance.executeAsyncOperation(
      operationSystemName: operationSystemName,
      operationBody: operationBody,
    );
  }

  /// Method for executing an operation synchronously.
  void executeSyncOperation({
    required String operationSystemName,
    required Map<String, dynamic> operationBody,
    required Function(String response) onSuccess,
    required Function(MaestraError error) onError,
  }) async {
    MaestraPlatform.instance.executeSyncOperation(
      operationSystemName: operationSystemName,
      operationBody: operationBody,
      onSuccess: onSuccess,
      onError: onError,
    );
  }

  /// Method for handling In-app click and dismiss. Returns id, payload and url
  /// to callback.
  void registerInAppCallback({required List<InAppCallback> callbacks}) {
    MaestraPlatform.instance.registerInAppCallbacks(inAppCallbacks: callbacks);
  }

  /// This method is kept for backward compatibility. The `granted` argument is ignored.
  ///
  /// The SDK reads the current system authorization status and, if it differs
  /// from the last known value, sends an update to the backend.
  @Deprecated('Use `refreshNotificationPermissionStatus` instead')
  void updateNotificationPermissionStatus({required bool granted}) {
    MaestraPlatform.instance.refreshNotificationPermissionStatus();
  }

  /// Checks the current system authorization status for push notifications
  /// and reports any changes to Maestra.
  ///
  /// Example usage:
  /// ```dart
  /// Maestra.instance.refreshNotificationPermissionStatus();
  /// ```
  void refreshNotificationPermissionStatus() {
    MaestraPlatform.instance.refreshNotificationPermissionStatus();
  }

  /// Passes the app's advertising identifier (IDFA) to Maestra Platform.
  /// iOS only, does nothing on Android.
  ///
  /// By default the iOS SDK reads the IDFA itself when App Tracking
  /// Transparency is authorized. Once this method has been called, the value
  /// passed here replaces that read and is kept across launches until the
  /// method is called again. `null`, an empty string or the all-zeros UUID
  /// mean there is no IDFA. A value that is not a UUID is ignored.
  ///
  /// The IDFA seeds the device UUID when the installation is registered for
  /// the first time, so call this method before [init] for the value to be
  /// used then. A value set before [init] is held and passed on by [init]
  /// once `disableTrackingIds` is known; with `disableTrackingIds` set to
  /// `true` no IDFA is passed.
  ///
  /// Example usage:
  /// ```dart
  /// Maestra.instance.setAdvertisingIdentifier(
  ///     await AppTrackingTransparency.getAdvertisingIdentifier());
  /// ```
  void setAdvertisingIdentifier(String? identifier) {
    _advertisingIdentifierGate.setAdvertisingIdentifier(identifier);
  }

  /// Writes a log message to the native Maestra SDK logging system.
  ///
  /// Usage example:
  ///
  /// ```dart
  /// Maestra.instance.writeNativeLog(
  ///   message: 'This is a debug message',
  ///   logLevel: LogLevel.debug,
  /// );
  /// ```
  ///
  /// [message]: The message to be logged.
  /// [logLevel]: The severity level of the log message [LogLevel].
  ///
  void writeNativeLog({required String message, required LogLevel logLevel}) {
    MaestraPlatform.instance
        .writeNativeLog(message: message, logLevel: logLevel);
  }
}
