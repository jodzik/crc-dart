import 'dart:typed_data';

import 'package:crc/crc.dart';
import 'package:test/test.dart';

void main() {
  group('A group of tests', () {
    final List<int> zeroData = [];
    final int crcZeroDataDesired = 0;
    final List<int> oneData = [0];
    final int crcOneDataDesired = 0xB1F7404B;
    final List<int> data = [0, 1, 2, 3];
    final int crcDataDesired = 0x949236D5;

    setUp(() {
      // Additional setup goes here.
    });

    test('Zero Data Test', () {
      final crcCalc = crc32(
          ByteData.view(Uint8List.fromList(zeroData).buffer), zeroData.length);
      expect(crcCalc, crcZeroDataDesired);
    });

    test('One Data Test', () {
      final crcCalc = crc32(
          ByteData.view(Uint8List.fromList(oneData).buffer), oneData.length);
      expect(crcCalc, crcOneDataDesired);
    });

    test('Data Test', () {
      final crcCalc =
          crc32(ByteData.view(Uint8List.fromList(data).buffer), data.length);
      expect(crcCalc, crcDataDesired);
    });
  });
}
