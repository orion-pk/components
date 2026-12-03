import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:orion_components/orion_components.dart';

void main() {
  testWidgets('OrionSearchBar keeps input borders hidden while focused', (
    tester,
  ) async {
    await tester.pumpWidget(
      const MaterialApp(
        home: Scaffold(
          body: OrionSearchBar(placeholder: 'Search'),
        ),
      ),
    );

    final searchField = tester.widget<TextField>(find.byType(TextField));
    expect(searchField.decoration?.border, InputBorder.none);
    expect(searchField.decoration?.enabledBorder, InputBorder.none);
    expect(searchField.decoration?.focusedBorder, InputBorder.none);
  });
}
