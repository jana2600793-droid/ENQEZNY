import 'package:flutter_test/flutter_test.dart';
import 'package:enqezny/data/content.dart';

void main() {
  test('search finds topics in English and Arabic', () {
    expect(searchTopics('burn').map((t) => t.id), contains('burns'));
    expect(searchTopics('حروق').map((t) => t.id), contains('burns'));
    expect(searchTopics('zzzzzz'), isEmpty);
  });
  test('every topic has steps and call-for-help info', () {
    for (final t in allTopics) {
      expect(t.steps, isNotEmpty);
      expect(t.call, isNotEmpty);
    }
  });
}
