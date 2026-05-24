import 'package:flutter_test/flutter_test.dart';
import 'package:nebosh_idip/data/content.dart';

void main() {
  test('AppContent contains exactly 4 units/modules', () {
    expect(AppContent.modules.length, equals(4));
    expect(AppContent.modules[0].id, equals('ia'));
    expect(AppContent.modules[1].id, equals('ib'));
    expect(AppContent.modules[2].id, equals('ic'));
    expect(AppContent.modules[3].id, equals('dnb'));
  });

  test('AppContent contains 4 quizzes matching modules', () {
    expect(AppContent.quizzes.length, equals(4));
    expect(AppContent.quizzes[0].moduleId, equals('ia'));
    expect(AppContent.quizzes[1].moduleId, equals('ib'));
    expect(AppContent.quizzes[2].moduleId, equals('ic'));
    expect(AppContent.quizzes[3].moduleId, equals('dnb'));
  });
}
