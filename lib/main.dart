import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/legacy.dart';
import 'package:practice_project/parser/products.dart';
import 'package:practice_project/provider/counterProvider.dart';

// 1. Provider
final counterProvider = NotifierProvider<Counterprovider,int>(
  Counterprovider.new,
);


void main() {
  runApp(const ProviderScope(child:MyApp()));
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      theme: ThemeData(
        // This is the theme of your application.
        //
        // TRY THIS: Try running your application with "flutter run". You'll see
        // the application has a purple toolbar. Then, without quitting the app,
        // try changing the seedColor in the colorScheme below to Colors.green
        // and then invoke "hot reload" (save your changes or press the "hot
        // reload" button in a Flutter-supported IDE, or press "r" if you used
        // the command line to start the app).
        //
        // Notice that the counter didn't reset back to zero; the application
        // state is not lost during the reload. To reset the state, use hot
        // restart instead.
        //
        // This works for code too, not just values: Most code changes can be
        // tested with just a hot reload.
        colorScheme: .fromSeed(seedColor: Colors.deepPurple),
      ),
      home:ProviderScope(child:CounterScreen()),
    );
  }
}
class CounterScreen extends ConsumerWidget {
  const CounterScreen({super.key});

  
  
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final count = ref.watch(counterProvider);
    return Scaffold(
      appBar: AppBar(title: const Text("Riverpod Counter")),
      body: Center(
        child: Text(
          "$count",
          style: const TextStyle(fontSize: 50),
        ),
      ),

      // 4. Update state
      floatingActionButton: FloatingActionButton(
        onPressed: () async{
          ref.read(counterProvider.notifier).increament();
          await getProducts();

        },
        child: const Icon(Icons.add),
      ),
    );
  }
  Future<void> getProducts() async {
    try {
      print('started......');
      final products = await loadProducts();
      print('ended......');
      print(products.length);
    } catch (e) {
      print(e);
    }
  }
}