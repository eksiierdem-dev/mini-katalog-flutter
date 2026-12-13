import 'package:material_ui/material_ui.dart';
import 'data/product_repository.dart';
import 'models/product.dart';
import 'screens/cart_screen.dart';
import 'screens/discover_screen.dart';
import 'screens/product_detail_screen.dart';

void main() {
  runApp(const MiniKatalogApp());
}

/// Uygulamanın kök widget'ı: Ürün verisini yükler, sepet durumunu yönetir
/// ve Named Routes üzerinden sayfalar arası geçişi kurar.
class MiniKatalogApp extends StatefulWidget {
  const MiniKatalogApp({super.key});

  @override
  State<MiniKatalogApp> createState() => _MiniKatalogAppState();
}

class _MiniKatalogAppState extends State<MiniKatalogApp> {
  final GlobalKey<ScaffoldMessengerState> _messengerKey =
      GlobalKey<ScaffoldMessengerState>();
  final ProductRepository _repository = ProductRepository();

  List<Product> _products = const [];
  final List<CartItem> _cartItems = [];
  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    _loadCatalog();
  }

  Future<void> _loadCatalog() async {
    final loaded = await _repository.loadProducts();
    if (!mounted) return;
    setState(() {
      _products = loaded;
      _isLoading = false;
    });
  }

  int get _totalCartCount =>
      _cartItems.fold(0, (sum, item) => sum + item.quantity);

  void _addToCart(Product product) {
    setState(() {
      final index = _cartItems.indexWhere((i) => i.product.id == product.id);
      if (index >= 0) {
        _cartItems[index].quantity += 1;
      } else {
        _cartItems.add(CartItem(product: product));
      }
    });
    _messengerKey.currentState
      ?..hideCurrentSnackBar()
      ..showSnackBar(
        SnackBar(
          content: Text('${product.name} sepete eklendi.'),
          duration: const Duration(seconds: 1),
          behavior: SnackBarBehavior.floating,
        ),
      );
  }

  void _decrementFromCart(Product product) {
    setState(() {
      final index = _cartItems.indexWhere((i) => i.product.id == product.id);
      if (index < 0) return;
      if (_cartItems[index].quantity > 1) {
        _cartItems[index].quantity -= 1;
      } else {
        _cartItems.removeAt(index);
      }
    });
  }

  void _removeFromCart(Product product) {
    setState(() {
      _cartItems.removeWhere((i) => i.product.id == product.id);
    });
  }

  void _clearCart() {
    setState(() {
      _cartItems.clear();
    });
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Mini Katalog - Erdem Ekşi',
      debugShowCheckedModeBanner: false,
      scaffoldMessengerKey: _messengerKey,
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF111827),
          surface: Colors.white,
        ),
        fontFamily: 'Roboto',
      ),
      initialRoute: DiscoverScreen.routeName,
      routes: {
        DiscoverScreen.routeName: (_) => DiscoverScreen(
              products: _products,
              isLoading: _isLoading,
              cartCount: _totalCartCount,
              onAddToCart: _addToCart,
            ),
        ProductDetailScreen.routeName: (_) => ProductDetailScreen(
              cartCount: _totalCartCount,
              onAddToCart: _addToCart,
            ),
        CartScreen.routeName: (_) => CartScreen(
              items: _cartItems,
              onIncrement: _addToCart,
              onDecrement: _decrementFromCart,
              onRemove: _removeFromCart,
              onCheckout: _clearCart,
            ),
      },
    );
  }
}
