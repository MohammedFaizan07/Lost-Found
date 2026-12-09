import 'package:material_ui/material_ui.dart';

import 'features/home/home_screen.dart';

void main() {
  runApp(const LostandFound());
}

class LostandFound extends StatelessWidget {
  const LostandFound({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Lost & Found',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        colorSchemeSeed: const Color(0xFFFFC229),
        scaffoldBackgroundColor: const Color(0xFFF8F8F7),
        fontFamily: null,
      ),
      home: const HomeScreen(),
    );
  }
}
