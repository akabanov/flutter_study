import 'dart:io';

import 'package:flutter_test/flutter_test.dart';

void main() {
  group('File tests', () {
    test('File can wrap a directory', () async {
      var tempDir = Directory.systemTemp.createTempSync('flutter-study');
      expect(tempDir.isAbsolute, isTrue);
      expect(tempDir.existsSync(), isTrue);

      var file = File(tempDir.path);
      file.deleteSync(recursive: true);
      // printToConsole()
      expect(tempDir.existsSync(), isFalse);
    });
  });
}
