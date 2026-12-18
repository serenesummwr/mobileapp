import 'package:material_ui/material_ui.dart';

import 'package:firstapp/nav_button.dart';

class SecondPage extends StatelessWidget {
  const SecondPage({super.key});

  @override
  Widget build(BuildContext context) {
    // 1 argument: a primitive String
    final message =
        ModalRoute.of(context)?.settings.arguments as String? ?? 'No data';

    return Scaffold(
      appBar: AppBar(
        title: const Text('Second Page'),
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
      ),
      body: Center(
        child: Column(
          children: [
            const Text('This is Second Page'),
            Text('The submitted data $message'),
            const NavButton(label: 'Go to Main Page', routeName: '/'),
            const NavButton(label: 'Go to Second Page', routeName: '/page2'),
            const NavButton(label: 'Go to Third Page', routeName: '/page3'),
          ],
        ),
      ),
    );
  }
}
