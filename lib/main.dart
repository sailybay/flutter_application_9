import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:flutter_application_9/task_page.dart';
import 'package:flutter_application_9/task_provider.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (_) => TaskProvider(),
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        title: 'Tasks Provider Demo',
        theme: ThemeData(primarySwatch: Colors.blue),
        home: const TaskPage(),
      ),
    );
  }
}
