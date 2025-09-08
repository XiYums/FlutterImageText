import 'package:flutter/material.dart';

/*the purpose of this syntax is to import flutter material design library

import - Dart keyword to include external libraries

package: flutter/ - material package that comes with flutter

this is essential for building flutter apps w/ standard UI
 */

void main() {
  runApp(const MyApp()); // the runApp() func is to initialize the MyApp() that attached the root widget
 //hindi maba-bago ang const
}

class MyApp extends StatelessWidget {
  const MyApp({super.key}); //identifier ang super


  @override //
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Hello Flutter Title',
      theme: ThemeData(
      primarySwatch: Colors.blue,
      ),
      home: const MyHomePage(), //dito ilalagay yung laman ng homepage
    );
  }
}


class MyHomePage extends StatelessWidget {
  const MyHomePage({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("My Home Page"),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Image.asset('assets/potter.jpg',
            width: 600,
              height: 600,
            ),
            const Text (
              'Harry Potter and the Philosophers Stone',
              style: TextStyle(fontSize: 40),
            ),
            const Text (
              'Harry Potter and the Philosophers Stone, '
                  '\n(released in the United States as Harry Potter and the Sorcerers Stone) '
                  '\nis a 2001 American animated science fiction adventure film '
                  '\nabout a young boy with a great destiny, '
                  '\nrescued from the outrageous neglect of his aunt and uncle, '
                  '\nwho proves his worth while attending Hogwarts School of Witchcraft and Wizardry. ',
              textAlign: TextAlign.center,
              style: TextStyle(fontSize: 20),
            ),
          ],
        ),
      )
    );
  }
}