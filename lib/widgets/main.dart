import 'package:flutter/material.dart';
import '../screen/signup/sign_in_page.dart';
import '../screen/home/home_page.dart';
import '../screen/advance_search/advance_search_page.dart';


void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'eChanneling',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        primarySwatch: Colors.blue,
      ),
      initialRoute: '/signin',
      routes: {
        '/signin': (context) => const SignInPage(),

        '/home': (context) {
          final args = ModalRoute.of(context)!.settings.arguments as Map;
          return HomePage(
            userName: args['userName'],
            isPremium: args['isPremium'],
          );
        },
        '/advance_search': (context) => const AdvanceSearchPage(),
      },
    );
  }
}