import 'package:material_ui/material_ui.dart';

import 'thirdpage.dart';

class SecondPage extends StatefulWidget {
  const SecondPage({super.key, required this.studentId});
  final int studentId;

  @override
  State<SecondPage> createState() => _SecondPageState();
}

class _SecondPageState extends State<SecondPage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Second Page')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          const Text('Second Page', textAlign: TextAlign.center),
          const SizedBox(height: 24),
          Text('Student: ${widget.studentId}', textAlign: TextAlign.center),
          const SizedBox(height: 24),
          btnToMainPage(context),
          btnToThirdPage(context),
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

  Widget btnToThirdPage(BuildContext context) {
    return TextButton(
      onPressed: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => const ThirdPage(
              num: 0,
              text: 'from second page',
              boolean: true,
            ),
          ),
        );
      },
      child: const Text('Go to Third Page'),
    );
  }

  Widget btnBack(BuildContext context) {
    return TextButton(
      onPressed: () => Navigator.pop(context),
      child: const Text('Go Back'),
    );
  }
}
