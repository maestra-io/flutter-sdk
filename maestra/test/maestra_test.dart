import 'dart:async';

import 'package:flutter_test/flutter_test.dart';
import 'package:maestra/maestra.dart';
import 'package:maestra_ios/maestra_ios.dart';
import 'package:maestra_platform_interface/maestra_platform_interface.dart';

// ignore_for_file: unchecked_use_of_nullable_value
void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  setUp(() {
    MaestraIosPlatform.registerPlatform();
    TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
        .setMockMethodCallHandler(channel, maestraMockMethodCallHandler);
  });

  tearDown(() {
    TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
        .setMockMethodCallHandler(channel, null);
  });

  test('getPlatformVersion', () async {
    expect(await Maestra.instance.nativeSdkVersion, 'dummy-sdk-version');
  });

  test('init()', () async {
    final validConfig = Configuration(
        domain: 'domain',
        endpointIos: 'endpointIos',
        endpointAndroid: 'endpointAndroid',
        subscribeCustomerIfCreated: true);

    Maestra.instance.init(configuration: validConfig);
  });

  test('When SDK was initialized, getDeviceUUID() should return device uuid',
      () async {
    final completer = Completer<String>();

    Maestra.instance.getDeviceUUID((uuid) => completer.complete(uuid));

    final validConfig = Configuration(
        domain: 'domain',
        endpointIos: 'endpointIos',
        endpointAndroid: 'endpointAndroid',
        subscribeCustomerIfCreated: true);

    Maestra.instance.init(configuration: validConfig);

    expect(await completer.future, equals('dummy-device-uuid'));
  });

  test(
      'When SDK was not initialized, getDeviceUUID() should not return '
      'device uuid', () async {
    final completer = Completer<String>();

    Maestra.instance.getDeviceUUID((uuid) => completer.complete(uuid));

    expect(completer.isCompleted, isFalse);
  });

  test('When SDK was initialized, getToken() should return token', () async {
    final completer = Completer<String>();

    Maestra.instance.getToken((deviceToken) => completer.complete(deviceToken));

    final validConfig = Configuration(
        domain: 'domain',
        endpointIos: 'endpointIos',
        endpointAndroid: 'endpointAndroid',
        subscribeCustomerIfCreated: true);

    Maestra.instance.init(configuration: validConfig);

    expect(await completer.future, equals('dummy-token'));
  });

  test('When SDK was initialized, getTokens() should return tokens', () async {
    final completer = Completer<String>();

    Maestra.instance.getTokens((deviceToken) => completer.complete(deviceToken));

    final validConfig = Configuration(
        domain: 'domain',
        endpointIos: 'endpointIos',
        endpointAndroid: 'endpointAndroid',
        subscribeCustomerIfCreated: true);

    Maestra.instance.init(configuration: validConfig);

    expect(await completer.future, equals('dummy-tokens'));
  });

  test('When SDK was not initialized, getToken() should not return token',
      () async {
    final completer = Completer<String>();

    Maestra.instance.getTokens((deviceToken) => completer.complete(deviceToken));

    expect(completer.isCompleted, isFalse);
  });

  test('onPushClickReceived()', () async {
    StubMaestraPlatform.registerPlatform();
    final completer = Completer<List<String>>();

    Maestra.instance.onPushClickReceived(
        (url, payload) => completer.complete([url, payload]));

    expect(await completer.future, equals(['dummy-url', 'dummy-payload']));
  });
}

class StubMaestraPlatform extends MaestraPlatform {
  StubMaestraPlatform._();

  static void registerPlatform() {
    MaestraPlatform.instance = StubMaestraPlatform._();
  }

  @override
  void onPushClickReceived({
    required PushClickHandler handler,
  }) {
    handler('dummy-url', 'dummy-payload');
  }
}
