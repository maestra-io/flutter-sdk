# Maestra SDK example

## Initialization

```dart
import 'package:flutter/material.dart';
import 'package:maestra/maestra.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();

  Maestra.instance.init(
    configuration: Configuration(
      domain: 'api.maestra.io',
      endpointIos: 'your-ios-endpoint',
      endpointAndroid: 'your-android-endpoint',
      subscribeCustomerIfCreated: true,
    ),
  );
  Maestra.instance.setLogLevel(logLevel: LogLevel.debug);

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) => const MaterialApp(home: Scaffold());
}
```

## Device UUID and push tokens

```dart
Maestra.instance.getDeviceUUID((uuid) => print('Device UUID: $uuid'));
Maestra.instance.getTokens((tokens) => print('Push tokens: $tokens'));
```

## Operations

```dart
Maestra.instance.executeAsyncOperation(
  operationSystemName: 'ViewProduct',
  operationBody: {
    'viewProduct': {
      'product': {
        'ids': {'website': '1'},
      },
    },
  },
);

Maestra.instance.executeSyncOperation(
  operationSystemName: 'GetRecommendations',
  operationBody: {},
  onSuccess: (response) => print(response),
  onError: (error) => print(error.message),
);
```

## Push notifications

```dart
Maestra.instance.onPushClickReceived((link, payload) {
  print('Push clicked: $link, $payload');
});

Maestra.instance.refreshNotificationPermissionStatus();
```

## In-app messages

```dart
Maestra.instance.registerInAppCallback(callbacks: [
  CustomInAppCallback(
    (id, redirectUrl, payload) => print('In-app clicked: $id'),
    (id) => print('In-app dismissed: $id'),
  ),
]);
```

## Full example

A complete app with push notifications (Firebase, APNs), notification center and in-app callbacks is in [example/flutter_example](https://github.com/maestra-io/flutter-sdk/tree/main/example/flutter_example).

See the [Flutter SDK documentation](https://developers.maestra.io/docs/flutter-sdk) for setup details.
