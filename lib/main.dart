import 'package:material_ui/material_ui.dart';

import 'secondpage.dart';
import 'thirdpage.dart';
import 'forthpage.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Page Connection',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
        appBarTheme: const AppBarTheme(backgroundColor: Color(0xFFD4C1FF)),
      ),
      debugShowCheckedModeBanner: false,
      home: const MainPage(),
    );
  }
}

class MainPage extends StatelessWidget {
  const MainPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Page Connection')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          const Text('Main Page', textAlign: TextAlign.center),
          TextButton(
            onPressed: () {
              Navigator.push<void>(
                context,
                MaterialPageRoute<void>(
                  builder: (context) {
                    return const SecondPage(studentId: 11111);
                  },
                ),
              ).then((_) {
                debugPrint('Back from Page 2 to Main Page');
              });
            },
            child: const Text('Go to Second Page'),
          ),
          TextButton(
            onPressed: () {
              Navigator.push<void>(
                context,
                MaterialPageRoute<void>(
                  builder: (context) {
                    return const ThirdPage(
                      num: 0,
                      text: 'from main page',
                      boolean: true,
                    );
                  },
                ),
              ).then((_) {
                debugPrint('Back from Page 3 to Main Page');
              });
            },
            child: const Text('Go to Third Page'),
          ),
          TextButton(
            onPressed: () {
              Navigator.push<void>(
                context,
                MaterialPageRoute<void>(
                  builder: (context) {
                    return const ForthPage(telephoneNumber: 444444);
                  },
                ),
              ).then((_) {
                debugPrint('Back from Page 4 to Main Page');
              });
            },
            child: const Text('Go to Forth Page'),
          ),
          const TextButton(onPressed: null, child: Text('Go Back')),
        ],
      ),
    );
  }
}
