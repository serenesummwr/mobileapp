import 'package:material_ui/material_ui.dart';

import 'package:firstapp/nav_button.dart';
import 'package:firstapp/secondpage.dart';
import 'package:firstapp/thirdpage.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Routing Demo',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
      ),
      debugShowCheckedModeBanner: false,
      initialRoute: '/',
      routes: {
        '/': (context) => const MyHomePage(title: 'Routing Demo Home Page'),
        '/page2': (context) => const SecondPage(),
        '/page3': (context) => const ThirdPage(),
      },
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
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        title: Text(widget.title),
      ),
      body: const Center(
        child: Column(
          children: [
            Text('This is main Page'),
            NavButton(label: 'Go to Main Page', routeName: '/'),
            NavButton(
              label: 'Go to Second Page',
              routeName: '/page2',
              arguments: 'Hello World',
            ),
            NavButton(
              label: 'Go to Third Page',
              routeName: '/page3',
              arguments: {'name': 'Natthapoom', 'age': 21},
            ),
          ],
        ),
      ),
    );
  }
}
