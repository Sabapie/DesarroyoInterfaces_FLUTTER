import '../lib/cli.dart';

void main() {
  test('calculate', () {
    expect(calculate(), 42);
  });
}

void expect(int calculate, int i) {}

void test(String s, Null Function() param1) {}
