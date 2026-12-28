// This is a basic Flutter widget test.
//
// To perform an interaction with a widget in your test, use the WidgetTester
// utility in the flutter_test package. For example, you can send tap and scroll
// gestures. You can also use WidgetTester to find child widgets in the widget
// tree, read text, and verify that the values of widget properties are correct.

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:starbook/main.dart';

void main() {
  testWidgets('StarBook home renders and opens categories', (
    WidgetTester tester,
  ) async {
    tester.view.physicalSize = const Size(390, 844);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    await tester.pumpWidget(const StarbookApp());
    await tester.pumpAndSettle();

    expect(find.text('Talents locaux à réserver en direct'), findsOneWidget);
    expect(find.byType(NavigationBar), findsNothing);
    expect(find.text('Nom complet'), findsNothing);

    await tester.tap(find.text('Inscription'));
    await tester.pumpAndSettle();
    expect(find.text('Nom complet'), findsOneWidget);

    await tester.tap(find.text('Connexion').first);
    await tester.pumpAndSettle();
    expect(find.text('Nom complet'), findsNothing);

    await tester.tap(find.text('Explorer sans compte'));
    await tester.pumpAndSettle();

    expect(find.text('Des talents, tout près.'), findsOneWidget);
    expect(find.text('Lina & Le Trio Velvet'), findsOneWidget);

    await tester.tap(find.text('Catégories').last);
    await tester.pumpAndSettle();
    expect(find.text('Musique & Jazz'), findsOneWidget);
  });

  testWidgets('All mobile destinations render without layout errors', (
    WidgetTester tester,
  ) async {
    tester.view.physicalSize = const Size(390, 844);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    await tester.pumpWidget(const StarbookApp());
    await tester.pumpAndSettle();
    await tester.tap(find.text('Explorer sans compte'));
    await tester.pumpAndSettle();

    const destinations = [
      'Catégories',
      'Résultats jazz',
      'Détail artiste',
      'Devis IA',
      'Réservations',
      'Confirmation & messages',
      'Studio artiste',
      'Publication vidéo',
      'Profil & paramètres',
      'Connexion',
      'Abonnements',
      'Lives & battles',
      'Planificateur',
    ];

    for (final destination in destinations) {
      await tester.tap(find.byTooltip('Ouvrir le menu'));
      await tester.pumpAndSettle();
      final menuItem = find.descendant(
        of: find.byType(Drawer),
        matching: find.text(destination),
      );
      await tester.tap(menuItem.last);
      await tester.pumpAndSettle();
      expect(tester.takeException(), isNull, reason: destination);
      if (destination == 'Connexion') {
        expect(
          find.text('Talents locaux à réserver en direct'),
          findsOneWidget,
        );
        await tester.tap(find.text('Explorer sans compte'));
        await tester.pumpAndSettle();
      }
    }
  });

  testWidgets('Desktop layout opens artist details', (
    WidgetTester tester,
  ) async {
    tester.view.physicalSize = const Size(1280, 1024);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    await tester.pumpWidget(const StarbookApp());
    await tester.pumpAndSettle();
    await tester.tap(find.text('Explorer sans compte'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Détail artiste').first);
    await tester.pumpAndSettle();

    expect(
      find.text('Set Jazz Velours — Cocktails & Mariages'),
      findsOneWidget,
    );
    expect(tester.takeException(), isNull);
  });
}
