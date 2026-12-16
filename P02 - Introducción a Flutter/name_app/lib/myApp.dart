import 'package:name_app/myAppState.dart';
import 'package:name_app/myhomepage.dart';
import 'package:name_app/tema.dart';
import 'package:provider/provider.dart';
import 'package:material_ui/material_ui.dart';

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (context) => MyAppState(),
      child: MaterialApp(
        title: 'Namer App',
        theme: Tema(Colors.amber).getTema(),
        home: MyHomePage(),
      ),
    );
  }
}

