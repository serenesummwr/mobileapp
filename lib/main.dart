import 'package:material_ui/material_ui.dart';

import 'forthpage.dart';
import 'homepage.dart';
import 'secondpage.dart';
import 'thirdpage.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'BottomNavigationBar Demo',
      theme: ThemeData(
        colorScheme: .fromSeed(
          seedColor: const Color.fromARGB(255, 185, 128, 90),
        ),
        scaffoldBackgroundColor: const Color.fromARGB(255, 250, 243, 234),
      ),
      home: const MyHomePage(title: 'BottomNavigationBar Demo Home Page'),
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
  int _currentIndex = 0;
  var pages = const <Widget>[
    Homepage(),
    Secondpage(),
    Thirdpage(),
    Forthpage(),
  ];

  List<BottomNavigationBarItem> btnNavItem() {
    var itemIcons = [Icons.home, Icons.abc, Icons.cabin, Icons.help];
    var itemLabels = ['Home', 'Second', 'Third', 'Forth'];
    var bgColors = [
      const Color.fromARGB(255, 243, 223, 200),
      const Color.fromARGB(255, 242, 211, 194),
      const Color.fromARGB(255, 230, 223, 195),
      const Color.fromARGB(255, 232, 213, 196),
    ];

    return List.generate(
      itemIcons.length,
      (index) => BottomNavigationBarItem(
        icon: Icon(itemIcons[index]),
        label: itemLabels[index],
        backgroundColor: bgColors[index],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,

        title: Text(widget.title),
      ),
      body: pages[_currentIndex],
      bottomNavigationBar: BottomNavigationBar(
        type: BottomNavigationBarType.shifting,
        currentIndex: _currentIndex,
        selectedItemColor: const Color.fromARGB(255, 154, 63, 29),
        unselectedItemColor: const Color.fromARGB(255, 117, 89, 77),
        items: btnNavItem(),
        onTap: (index) => setState(() {
          debugPrint('$index');
          _currentIndex = index;
        }),
      ),
    );
  }
}
