import 'package:material_ui/material_ui.dart';

class DetailsPage extends StatefulWidget {
  const DetailsPage({super.key, required this.fruit});

  final String fruit;

  @override
  State<DetailsPage> createState() => _DetailsPageState();
}

class _DetailsPageState extends State<DetailsPage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        title: const Text('Details Page'),
      ),
      body: Center(
        child: Text(
          'You selected: ${widget.fruit}',
          style: Theme.of(context).textTheme.headlineSmall,
        ),
      ),
    );
  }
}
