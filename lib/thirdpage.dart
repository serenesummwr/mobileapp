import 'package:material_ui/material_ui.dart';

import 'secondpage.dart';

class ThirdPage extends StatefulWidget {
  const ThirdPage({
    super.key,
    required this.num,
    required this.text,
    required this.boolean,
  });
  final int num;
  final String text;
  final bool boolean;

  @override
  State<ThirdPage> createState() => _ThirdPageState();
}

class _ThirdPageState extends State<ThirdPage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Third Page')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          const Text('Third Page', textAlign: TextAlign.center),
          const SizedBox(height: 24),
          Center(
            child: Text(
              'num: ${widget.num}\ntext: ${widget.text}\nboolean: ${widget.boolean}',
            ),
          ),
          const SizedBox(height: 24),
          btnToMainPage(context),
          btnToSecondPage(context),
          btnBack(context),
        ],
      ),
    );
  }

  Widget btnToMainPage(BuildContext context) {
    return TextButton(
      onPressed: () => Navigator.popUntil(context, (route) => route.isFirst),
      child: const Text('Go to Main Page'),
    );
  }

  Widget btnToSecondPage(BuildContext context) {
    return TextButton(
      onPressed: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => const SecondPage(studentId: 672115011),
          ),
        );
      },
      child: const Text('Go to Second Page'),
    );
  }

  Widget btnBack(BuildContext context) {
    return TextButton(
      onPressed: () => Navigator.pop(context),
      child: const Text('Go Back'),
    );
  }
}
