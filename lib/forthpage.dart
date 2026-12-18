import 'package:material_ui/material_ui.dart';

class ForthPage extends StatelessWidget {
  const ForthPage({super.key, required this.telephoneNumber});
  final int telephoneNumber;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Forth Page')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Text(
            'telephone_number: $telephoneNumber',
            textAlign: TextAlign.center,
          ),
          btnBack(context),
        ],
      ),
    );
  }

  Widget btnBack(BuildContext context) {
    return TextButton(
      onPressed: () => Navigator.pop(context),
      child: const Text('Go Back'),
    );
  }
}
