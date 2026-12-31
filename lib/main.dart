import 'package:material_ui/material_ui.dart';

import 'product.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      theme: ThemeData(
        // This is the theme of your application.
        //
        // TRY THIS: Try running your application with "flutter run". You'll see
        // the application has a purple toolbar. Then, without quitting the app,
        // try changing the seedColor in the colorScheme below to Colors.green
        // and then invoke "hot reload" (save your changes or press the "hot
        // reload" button in a Flutter-supported IDE, or press "r" if you used
        // the command line to start the app).
        //
        // Notice that the counter didn't reset back to zero; the application
        // state is not lost during the reload. To reset the state, use hot
        // restart instead.
        //
        // This works for code too, not just values: Most code changes can be
        // tested with just a hot reload.
        colorScheme: .fromSeed(
          seedColor: const Color.fromARGB(255, 0, 106, 255),
        ),
      ),
      home: const MyHomePage(title: 'Sample Store App 3'),
    );
  }
}

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key, required this.title});

  // This widget is the home page of your application. It is stateful, meaning
  // that it has a State object (defined below) that contains fields that affect
  // how it looks.

  // This class is the configuration for the state. It holds the values (in this
  // case the title) provided by the parent (in this case the App widget) and
  // used by the build method of the State. Fields in a Widget subclass are
  // always marked "final".

  final String title;

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  int _counter = 0;
  final List<Product> _products = const [
    Product(
      id: 1,
      title: 'Laptop',
      price: 700,
      rating: 4.5,
      thumbnail: 'laptop image',
    ),
    Product(
      id: 2,
      title: 'Lava Lamp',
      price: 70,
      rating: 4.7,
      thumbnail: 'lava lamp image',
    ),
    Product(
      id: 3,
      title: 'Tie',
      price: 45,
      rating: 4.6,
      thumbnail: 'tie image',
    ),
    Product(
      id: 4,
      title: 'Ball',
      price: 40,
      rating: 4.5,
      thumbnail: 'ball image',
    ),
    Product(
      id: 5,
      title: 'Mug',
      price: 20,
      rating: 4.2,
      thumbnail: 'mug image',
    ),
  ];
  final Map<int, int> _cart = {};

  int get _cartCount {
    int total = 0;
    for (final quantity in _cart.values) {
      total += quantity;
    }
    return total;
  }

  void _incrementCounter() {
    setState(() {
      // This call to setState tells the Flutter framework that something has
      // changed in this State, which causes it to rerun the build method below
      // so that the display can reflect the updated values. If we changed
      // _counter without calling setState(), then the build method would not be
      // called again, and so nothing would appear to happen.
      _counter++;
    });
  }

  void _decrementCounter() {
    setState(() {
      if (_counter > 0) {
        _counter--;
      }
    });
  }

  void _incrementItem(int itemID) {
    setState(() {
      _cart.update(itemID, (value) => value + 1, ifAbsent: () => 1);
    });
  }

  void _decrementItem(int itemID) {
    final quantity = _cart[itemID];
    if (quantity == null) {
      return;
    }

    setState(() {
      if (quantity <= 1) {
        _deleteItem(itemID);
      } else {
        _cart.update(itemID, (value) => value - 1);
      }
    });
  }

  void _deleteItem(int itemID) {
    final quantity = _cart[itemID];
    if (quantity == null) {
      return;
    }

    setState(() {
      _cart.update(itemID, (value) => 0);
      _cart.remove(itemID);
    });
  }

  @override
  Widget build(BuildContext context) {
    // This method is rerun every time setState is called, for instance as done
    // by the _incrementCounter method above.
    //
    // The Flutter framework has been optimized to make rerunning build methods
    // fast, so that you can just rebuild anything that needs updating rather
    // than having to individually change instances of widgets.
    return Scaffold(
      appBar: AppBar(
        // TRY THIS: Try changing the color here to a specific color (to
        // Colors.amber, perhaps?) and trigger a hot reload to see the AppBar
        // change color while the other colors stay the same.
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        // Here we take the value from the MyHomePage object that was created by
        // the App.build method, and use it to set our appbar title.
        title: Text(widget.title),

        actions: [
          IconButton(
            icon: Badge(
              label: Text(_cartCount.toString()),
              child: const Icon(Icons.shopping_cart),
            ),
            onPressed: () {},
          ),
        ],
      ),
      body: ListView.builder(
        itemCount: _products.length,
        itemBuilder: (context, index) {
          final product = _products[index];
          final quantity = _cart[product.id] ?? 0;

          return ListTile(
            title: Text(product.title),
            subtitle: Text('\$${product.price.toStringAsFixed(2)}'),
            trailing: Row(
              mainAxisSize: .min,
              children: [
                IconButton(
                  icon: const Icon(Icons.add_shopping_cart),
                  tooltip: 'Add item to cart',
                  onPressed: () => _incrementItem(product.id),
                ),

                SizedBox(width: 32, child: Center(child: Text('$quantity'))),

                IconButton(
                  icon: const Icon(Icons.remove_shopping_cart),
                  tooltip: 'Decrease item quantity from cart',
                  onPressed: quantity > 1
                      ? () => _decrementItem(product.id)
                      : null,
                ),

                const SizedBox(width: 12),

                IconButton(
                  icon: const Icon(Icons.delete),
                  tooltip: quantity > 1
                      ? 'Remove all of this item from cart'
                      : 'Remove item from cart',
                  onPressed: quantity > 0
                      ? () => _deleteItem(product.id)
                      : null,
                ),
              ],
            ),
          );
        },
      ),
      floatingActionButton: Row(
        mainAxisSize: .min,
        children: [
          FloatingActionButton(
            onPressed: _incrementCounter,
            tooltip: 'Add to Cart',
            heroTag: 'add',
            child: const Icon(Icons.add_shopping_cart),
          ),
          const SizedBox(width: 12),
          FloatingActionButton(
            onPressed: _decrementCounter,
            tooltip: 'Remove from Cart',
            heroTag: 'remove',
            child: const Icon(Icons.remove_shopping_cart),
          ),
        ],
      ),
    );
  }
}
