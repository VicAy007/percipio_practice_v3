import 'package:material_ui/material_ui.dart';
import 'package:percipio_practice_3/data/categories_products_util.dart';
import 'package:percipio_practice_3/screens/cart.dart';
import 'package:percipio_practice_3/screens/product_item.dart';

class ProductsPage extends StatefulWidget {
  final dynamic args;
  final List<String> cart;
  final ValueChanged<List<String>> cartItemChanged;

  const ProductsPage({
    super.key,
    required this.args,
    required this.cart,
    required this.cartItemChanged,
  });

  @override
  State<ProductsPage> createState() => _ProductsPageState();
}

class _ProductsPageState extends State<ProductsPage> {
  final List<String> _cartCopy = [];
  @override
  void initState() {
    super.initState();

    _cartCopy.clear();
    _cartCopy.addAll(widget.cart);
  }

  @override
  Widget build(BuildContext context) {
    var category = widget.args['category'] as String;
    var products = productsMap[category] ?? [];

    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 16.0, top: 8.0),
            child: GestureDetector(
              child: Stack(
                alignment: Alignment.topCenter,
                children: <Widget>[
                  const Icon(Icons.shopping_cart, size: 36.0),
                  if (_cartCopy.isNotEmpty)
                    Padding(
                      padding: const EdgeInsets.only(left: 2.0),
                      child: CircleAvatar(
                        radius: 8.0,
                        backgroundColor: const Color.fromARGB(255, 250, 23, 7),
                        foregroundColor: Colors.white,
                        child: Text(
                          _cartCopy.length.toString(),
                          style: const TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 12.0,
                          ),
                        ),
                      ),
                    ),
                ],
              ),
              onTap: () {
                if (_cartCopy.isNotEmpty) {
                  Navigator.of(context).push(
                    MaterialPageRoute(
                      builder: ((context) => CartPage(
                        cart: _cartCopy,
                        cartItemChanged: (List<String> cart) {
                          setState(() {
                            _cartCopy.clear();
                            _cartCopy.addAll(cart);

                            print('Products state is updated from cart');
                            widget.cartItemChanged(_cartCopy);
                          });
                        },
                      )),
                    ),
                  );
                }
              },
            ),
          ),
        ],
        title: const Text(
          'Insta Store',
          style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
        ),
      ),
      body: GridView.builder(
        padding: const EdgeInsets.all(4.0),
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
        ),
        itemCount: products.length,
        itemBuilder: (context, index) {
          var product = products[index];
          return ProductItem(
            product: product,
            isSelected: _cartCopy.contains(product.title),
            productItemSelectedStateChanged: (bool value) {
              setState(() {
                if (value) {
                  _cartCopy.add(products[index].title);
                } else {
                  _cartCopy.remove(products[index].title);
                }
                print('Products state is updated from product item');
                widget.cartItemChanged(_cartCopy);
              });
            },
          );
        },
      ),
    );
  }
}
