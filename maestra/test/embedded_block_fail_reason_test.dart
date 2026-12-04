import 'package:flutter_test/flutter_test.dart';
import 'package:maestra/maestra.dart';

void main() {
  group('MaestraEmbeddedBlockFailReason', () {
    test('The raw values are the ones every platform reports', () {
      expect(MaestraEmbeddedBlockFailReason.networkError.rawValue, 'networkError');
      expect(MaestraEmbeddedBlockFailReason.internalError.rawValue, 'internalError');
    });

    test('A reason is its raw value: equal by it, hashed by it, printed as it', () {
      const MaestraEmbeddedBlockFailReason reason = MaestraEmbeddedBlockFailReason('networkError');

      expect(reason, MaestraEmbeddedBlockFailReason.networkError);
      expect(reason.hashCode, MaestraEmbeddedBlockFailReason.networkError.hashCode);
      expect(reason.toString(), 'networkError');
      expect(reason, isNot(MaestraEmbeddedBlockFailReason.internalError));
    });

    test('A word this version does not know is still a reason', () {
      const MaestraEmbeddedBlockFailReason later = MaestraEmbeddedBlockFailReason('quotaExceeded');

      expect(later.rawValue, 'quotaExceeded');
      expect(later, isNot(MaestraEmbeddedBlockFailReason.networkError));
    });
  });
}
