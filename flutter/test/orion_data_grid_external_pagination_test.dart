import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:orion_components/orion_components.dart';

void main() {
  testWidgets('external pagination controls the data grid page', (
    tester,
  ) async {
    final controller = OrionDataGridController(initialPageSize: 2);
    addTearDown(controller.dispose);

    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: Column(
            children: [
              Expanded(
                child: OrionDataGrid<String>(
                  columns: [
                    OrionDataColumn<String>(
                      header: 'Name',
                      field: 'name',
                      sortKey: (name) => name,
                      cellBuilder: (name) => Text(name),
                    ),
                  ],
                  data: const ['one', 'two', 'three'],
                  enablePagination: true,
                  showPagination: false,
                  controller: controller,
                  maxVisibleRows: 1,
                ),
              ),
              OrionPagination(
                currentPage: controller.currentPage,
                pageSize: controller.pageSize,
                totalItems: 3,
                pageSizeOptions: const [2],
                onPageChange: controller.goToPage,
                onPageSizeChange: controller.setPageSize,
              ),
            ],
          ),
        ),
      ),
    );

    expect(find.text('one'), findsOneWidget);
    expect(find.text('three'), findsNothing);
    expect(find.text('Rows'), findsOneWidget);
    final gridScrollViews = tester
        .widgetList<SingleChildScrollView>(
          find.descendant(
            of: find.byType(OrionDataGrid<String>),
            matching: find.byType(SingleChildScrollView),
          ),
        )
        .toList();
    expect(
      gridScrollViews
          .any((scrollView) => scrollView.scrollDirection == Axis.vertical),
      isTrue,
    );

    await tester.tap(find.widgetWithText(ElevatedButton, 'Next'));
    await tester.pumpAndSettle();

    expect(find.text('one'), findsNothing);
    expect(find.text('three'), findsOneWidget);
    expect(find.text('Rows'), findsOneWidget);
  });
}
