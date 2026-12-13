import 'package:material_ui/material_ui.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mini_katalog/main.dart';
import 'package:mini_katalog/models/product.dart';

void main() {
  test('Product.fromJson ve toJson donusumu dogru calisir', () {
    final sampleJson = {
      'id': 20,
      'name': 'HomePod Mini',
      'tagline': 'Color pop.',
      'description': 'Compact smart speaker with 360-degree audio.',
      'price': '\$99',
      'currency': 'USD',
      'image': 'https://wantapi.com/assets/images/homepod_mini.png',
      'specs': {
        'size': '3.3 inches',
        'audio': '360-degree',
        'colors': '5 colors',
      },
    };

    final product = Product.fromJson(sampleJson);
    expect(product.id, 20);
    expect(product.name, 'HomePod Mini');
    expect(product.assetPath, 'assets/images/homepod_mini.png');
    expect(product.numericPrice, 99.0);
    expect(product.specs['audio'], '360-degree');
    expect(product.toJson()['name'], 'HomePod Mini');
  });

  testWidgets('Mini Katalog ana sayfa, detay ve sepet akisi calisir',
      (WidgetTester tester) async {
    tester.view.physicalSize = const Size(412, 915);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.reset);

    await tester.pumpWidget(const MiniKatalogApp());
    await tester.pumpAndSettle();

    // Ana sayfa basligi ve yuklenen urunler gorunur
    expect(find.text('Discover'), findsOneWidget);
    expect(find.text('Ürün Listesi (20)'), findsOneWidget);

    // Arama filtresi calisir
    await tester.enterText(find.byType(TextField), 'HomePod Mini');
    await tester.pumpAndSettle();
    expect(find.text('Ürün Listesi (1)'), findsOneWidget);

    // Urun kartina tiklayinca detay sayfasina gider
    final productCardText = find.text('HomePod Mini').last;
    await tester.ensureVisible(productCardText);
    await tester.tap(productCardText);
    await tester.pumpAndSettle();
    expect(find.text('Description'), findsOneWidget);
    expect(find.text('Specifications'), findsOneWidget);
    expect(find.text('Add to Cart'), findsOneWidget);

    // Sepete ekle butonu sepet rozetini gunceller
    await tester.tap(find.text('Add to Cart'));
    await tester.pumpAndSettle();
    expect(find.text('1'), findsWidgets);

    // Sepet ikonuna tiklayinca sepet ekrani acilir
    await tester.tap(find.byIcon(Icons.shopping_bag_outlined).last);
    await tester.pumpAndSettle();
    expect(find.text('Checkout'), findsOneWidget);
    expect(find.text('\$99'), findsWidgets);
  });
}
