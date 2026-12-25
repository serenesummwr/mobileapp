import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';
import '../providers/counter_model.dart';

class CounterActions extends StatelessWidget {
  const CounterActions({super.key});

  void _increment(BuildContext context) {
    // Provider.of<CounterModel>(context, listen: false).increment();
    context.read<CounterModel>().increment();
  }

  void _reset(BuildContext context) {
    context.read<CounterModel>().reset();
  }

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.end,
      children: [
        FloatingActionButton(
          heroTag: 'reset_btn',
          onPressed: () => _reset(context),
          tooltip: 'Reset',
          child: const Icon(Icons.refresh),
        ),
        const SizedBox(width: 12),
        FloatingActionButton(
          heroTag: 'increment_btn',
          onPressed: () => _increment(context),
          tooltip: 'Increment',
          child: const Icon(Icons.add),
        ),
      ],
    );
  }
}
