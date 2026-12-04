import 'package:firebase_core/firebase_core.dart';
import 'package:material_ui/material_ui.dart';

import 'book_page.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Modul 13 - Perpustakaan',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xFF795548)),
        scaffoldBackgroundColor: const Color(0xFFFAF5EC),
        useMaterial3: true,
      ),
      home: const BookPage(),
    );
  }
}
