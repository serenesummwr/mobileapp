import 'package:material_ui/material_ui.dart';
import 'package:flutter/services.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Natthapoom\'s Shop',
      theme: ThemeData(
        fontFamily: 'maa',
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color.fromARGB(255, 69, 241, 47),
        ),
      ),
      home: const MyHomePage(title: 'Natthapoom\'s Shop'),
      debugShowCheckedModeBanner: false,
    );
  }
}

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key, required this.title});

  final String title;

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  var price = TextEditingController();
  var amount = TextEditingController();
  var receiveMoney = TextEditingController();
  double _total = 0;
  double _change = 0;

  Widget priceTextField() {
    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: TextField(
        controller: price,
        decoration: InputDecoration(
          labelText: 'Price per item',
          // labelStyle: const TextStyle(fontFamily: 'maa'),
          border: OutlineInputBorder(),
        ),
        keyboardType: TextInputType.number,
        inputFormatters: [FilteringTextInputFormatter.digitsOnly],
      ),
    );
  }

  Widget amountTextField() {
    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: TextField(
        controller: amount,
        decoration: const InputDecoration(
          labelText: 'amount of items',
          border: OutlineInputBorder(),
        ),
        keyboardType: TextInputType.number,
        inputFormatters: [FilteringTextInputFormatter.digitsOnly],
      ),
    );
  }

  Widget calculateButton() {
    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: ElevatedButton(
        onPressed: () {
          if (price.text.isNotEmpty && amount.text.isNotEmpty) {
            setState(() {
              _total = double.parse(price.text) * double.parse(amount.text);
            });
          }
        },
        child: const Text('Calculate Total'),
      ),
    );
  }

  Widget showTotalText() {
    return Text(
      'Total : ${_total.toStringAsFixed(2)} Baht',
      style: Theme.of(context).textTheme.headlineSmall,
    );
  }

  Widget receiveMoneyTextField() {
    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: TextField(
        controller: receiveMoney,
        decoration: const InputDecoration(
          labelText: 'Get money',
          border: OutlineInputBorder(),
        ),
        keyboardType: TextInputType.number,
        inputFormatters: [FilteringTextInputFormatter.digitsOnly],
      ),
    );
  }

  Widget changeCalculateButton() {
    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: ElevatedButton(
        onPressed: () {
          if (receiveMoney.text.isEmpty) return;

          double money = double.parse(receiveMoney.text);
          if (money < _total) {
            ScaffoldMessenger.of(context)
                .showSnackBar(SnackBar(content: Text("money is not enough")));
            return;
          }

          setState(() {
            _change = money - _total;
          });
        },
        child: const Text('Calculate Change'),
      ),
    );
  }

  Widget showChangeText() {
    return Text(
      'Change : ${_change.toStringAsFixed(2)} Baht',
      style: Theme.of(context).textTheme.headlineSmall,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        title: Text(widget.title),
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            const SizedBox(height: 20),
            const Text(
              'Natthapoom\'s Shop',
              style: TextStyle(
                fontSize: 40,
                fontWeight: FontWeight.bold,
                fontStyle: FontStyle.italic,
                color: Colors.cyan,
              ),
            ),
            const SizedBox(height: 20),
            Image.asset('assets/logo.png', height: 150),
            const SizedBox(height: 20),
            priceTextField(),
            amountTextField(),
            calculateButton(),
            showTotalText(),
            receiveMoneyTextField(),
            changeCalculateButton(),
            showChangeText(),
          ],
        ),
      ),
    );
  }
}
