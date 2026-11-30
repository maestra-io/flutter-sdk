import 'package:flutter_test/flutter_test.dart';
import 'package:maestra_platform_interface/maestra_platform_interface.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  group('$MaestraPlatform', () {
    test('Can be extended', () {
      MaestraPlatform.instance = ExtendsMaestraPlatform();
    });

    final MaestraPlatform maestraPlatform = ExtendsMaestraPlatform();

    test(
        'Default implementation of sdkVersion should throw unimplemented error',
        () {
      expect(
        () => maestraPlatform.nativeSdkVersion,
        throwsUnimplementedError,
      );
    });

    test('Default implementation of init() should throw unimplemented error',
        () {
      expect(
        () => maestraPlatform.init(
            configuration: Configuration(
          endpointAndroid: 'test',
          endpointIos: 'test',
          domain: 'test',
          subscribeCustomerIfCreated: true,
        )),
        throwsUnimplementedError,
      );
    });

    test(
        'Default implementation of getDeviceUUID() '
        'should throw unimplemented error', () {
      expect(
        () => maestraPlatform.getDeviceUUID(callback: (uuid) {}),
        throwsUnimplementedError,
      );
    });

    test(
        'Default implementation of getToken() should throw unimplemented error',
        () {
      expect(
        () => maestraPlatform.getToken(callback: (token) {}),
        throwsUnimplementedError,
      );
    });

    test(
        'Default implementation of onPushClickReceived() '
        'should throw unimplemented error', () {
      expect(
        () => maestraPlatform.onPushClickReceived(handler: (link, payload) {}),
        throwsUnimplementedError,
      );
    });

    test(
        'Default implementation of executeAsyncOperation() '
        'should throw unimplemented error', () {
      expect(
        () => maestraPlatform.executeAsyncOperation(
            operationSystemName: 'dummy-name',
            operationBody: {'dummy-key': 'dummy-value'}),
        throwsUnimplementedError,
      );
    });

    test(
        'Default implementation of executeSyncOperation() '
        'should throw unimplemented error', () {
      expect(
        () => maestraPlatform.executeSyncOperation(
          operationSystemName: 'dummy-name',
          operationBody: {'dummy-key': 'dummy-value'},
          onSuccess: (success) {},
          onError: (error) {},
        ),
        throwsUnimplementedError,
      );
    });
  });
}

class ExtendsMaestraPlatform extends MaestraPlatform {}
