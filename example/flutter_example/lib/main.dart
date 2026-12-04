import 'package:flutter/material.dart';
import 'package:flutter_example/view/Example.dart';
import 'package:flutter_example/view_model/view_model.dart';
import 'package:maestra/maestra.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();

  //https://developers.maestra.io/docs/initializing-the-sdk
  // Pass your project's values with --dart-define (see README.md) instead of editing them here.
  final config = Configuration(
      domain: const String.fromEnvironment('MAESTRA_DOMAIN',
          defaultValue: 'api.maestra.io'),
      endpointIos: const String.fromEnvironment('MAESTRA_ENDPOINT_IOS',
          defaultValue: 'YourProject.FlutterExample.IosApp'),
      endpointAndroid: const String.fromEnvironment('MAESTRA_ENDPOINT_ANDROID',
          defaultValue: 'YourProject.FlutterExample.AndroidApp'),
      shouldCreateCustomer: true,
      subscribeCustomerIfCreated: true);

  Maestra.instance.init(configuration: config);

  //https://developers.maestra.io/docs/flutter-sdk-methods
  Maestra.instance.setLogLevel(logLevel: LogLevel.debug);

  ViewModel.requestPermissions();

  ViewModel.chooseInAppCallback(ChooseInappCallback.defaultInAppCallback);

  runApp(const Example());

}
