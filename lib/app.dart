import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:prueba/features/magic_number/presentation/GameScreen.dart';
import 'package:prueba/features/myhome/presentation/page/profile_page.dart';
import 'package:prueba/shared/theme/theme.dart';
import 'package:prueba/shared/theme/util.dart';

import 'package:prueba/features/magic_number/provider/MagicNumberProvider.dart';
//estados, enrutamiento, inyeccion de dependencias automatizado

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    TextTheme textTheme = createTextTheme(context, "Antic", "ABeeZee");
    MaterialTheme theme= MaterialTheme(textTheme);

    return ChangeNotifierProvider(
      create: (context) => MagicNumberProvider(),
      child: MaterialApp(
        title: 'Flutter Demo',
        theme: theme.light(),
        darkTheme: theme.dark(),
        themeMode: ThemeMode.system,
        home: const GameScreen(),
      ),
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
  int _counter = 0;

  void _incrementCounter() {
    setState(() {
      _counter++;
    });
  }

  @override
  Widget build(BuildContext context) {

    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        title: Text(widget.title),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: .center,
          children: [
            const Text('You have pushed the button this many times:'),
            Text(
              '$_counter',
              style: Theme.of(context).textTheme.headlineMedium,
            ),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: _incrementCounter,
        tooltip: 'Increment',
        child: const Icon(Icons.add),
      ),
    );
  }
}
