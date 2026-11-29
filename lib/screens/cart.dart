import 'package:material_ui/material_ui.dart';

class CartPage extends StatefulWidget {
  final List<String> cart;
  final ValueChanged<List<String>> cartItemChanged;
  const CartPage({
    super.key,
    required this.cart,
    required this.cartItemChanged,
  });

  @override
  State<CartPage> createState() => _CartPageState();
}

class _CartPageState extends State<CartPage> {
  final List<String> _cartCopy = [];

  @override
  void initState() {
    super.initState();

    _cartCopy.addAll(widget.cart);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Cart')),
      body: ListView.builder(
        itemCount: _cartCopy.length,
        itemBuilder: (context, index) {
          var item = _cartCopy[index];
          return Padding(
            padding: const EdgeInsets.symmetric(horizontal: 8.0, vertical: 2.0),
            child: Card(
              elevation: 4.0,
              child: ListTile(
                title: Text(item),
                trailing: GestureDetector(
                  child: const Icon(Icons.remove_circle, color: Colors.amber),
                  onTap: () {
                    setState(() {
                      _cartCopy.remove(item);
                      widget.cartItemChanged(_cartCopy);
                    });
                  },
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}
