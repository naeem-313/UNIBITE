import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:unibite_app/main.dart';

void main() {
  testWidgets('UNIbite app boots on splash', (tester) async {
    await tester.pumpWidget(const UnibiteApp());
    await tester.pump();

    expect(find.byType(Image), findsWidgets);
  });
}
