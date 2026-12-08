import 'package:material_ui/material_ui.dart';
import 'package:firstapp/details.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Natthapoom\'s Shop',
      theme: ThemeData(
        fontFamily: 'maa',
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color.fromARGB(255, 69, 241, 47),
        ),
      ),
      home: const MyHomePage(title: 'Natthapoom\'s Shop'),
      debugShowCheckedModeBanner: false,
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
  List<String> mydata = ['apple', 'banana', 'papaya'];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        title: Text(widget.title),
      ),
      body: ListView.builder(
        itemCount: mydata.length,
        itemBuilder: (BuildContext context, int index) {
          return Card(
            child: ListTile(
              leading: const FlutterLogo(),
              title: Text(
                mydata[index],
                style: const TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                ),
              ),
              subtitle: const Text(
                'Tap to see details',
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.w500),
              ),
              trailing: const Icon(Icons.arrow_forward_ios),
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => DetailsPage(fruit: mydata[index]),
                  ),
                );
              },
            ),
          );
        },
      ),
    );
  }
}
