import 'package:material_ui/material_ui.dart';
import 'package:percipio_practice_3/screens/addresses.dart';
import 'package:percipio_practice_3/screens/categories.dart';
import 'package:percipio_practice_3/screens/home.dart';
import 'package:percipio_practice_3/screens/orders.dart';
import 'package:percipio_practice_3/screens/products.dart';
import 'package:percipio_practice_3/screens/reviews.dart';

class RouteGenerator {
  final List<String> _cart = [];
   Route<dynamic> generateRoute(RouteSettings settings) {
    final args = settings.arguments;

    switch (settings.name) {
      case '/':
      case '/home':
        return MaterialPageRoute(builder: (_) => const HomePage());
      case '/categories':
        return MaterialPageRoute(builder: (_) => const CategoriesPage());
       case '/products':
        return MaterialPageRoute(
          builder: (_) => ProductsPage(
            args: args,
            cart: _cart,
             cartItemChanged: (List<String> updatedCart) {
              _cart.clear();
              _cart.addAll(updatedCart);

              print('Cart state is updated in route generator');
            }, 
          ),
        ); 
      case '/orders':
        return MaterialPageRoute(builder: (_) => const MyOrders());
      case '/address':
        return MaterialPageRoute(builder: (_) => const MyAddresses());
      case '/reviews':
        return MaterialPageRoute(builder: (_) => const MyReviews());

      default:
        return _errorRoute();
    }
  }

  static Route<dynamic> _errorRoute() {
    return MaterialPageRoute(
      builder: (_) {
        return Scaffold(
          appBar: AppBar(
            backgroundColor: Colors.red,
            title: const Text('Error'),
          ),
          body: const Center(child: Column(
            children: [
              Text('Oops! Page not found'),
              Text('😵'),
            ],
          )),
        );
      },
    );
  }
}
