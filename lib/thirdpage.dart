import 'package:material_ui/material_ui.dart';

import 'package:firstapp/nav_button.dart';

class ThirdPage extends StatelessWidget {
  const ThirdPage({super.key});

  @override
  Widget build(BuildContext context) {
    // 2 arguments: passed together in a Map
    final args =
        ModalRoute.of(context)?.settings.arguments as Map<String, dynamic>?;
    final name = args?['name'] ?? 'ไม่ทราบชื่อ';
    final age = args?['age'] ?? 0;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Third Page'),
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
      ),
      body: Center(
        child: Column(
          children: [
            const Text('This is third Page'),
            Text('Happy Birthday $name, you are $age years old'),
            const NavButton(label: 'Go to Main Page', routeName: '/'),
            const NavButton(label: 'Go to Second Page', routeName: '/page2'),
            const NavButton(label: 'Go to Third Page', routeName: '/page3'),
          ],
        ),
      ),
    );
  }
}
