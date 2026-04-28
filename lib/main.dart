import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  int navSelectedItem = 0;

  //sample of pages , you can put class of separate pages here instead
  final List<Widget> pages = [
    Text('Home Page', style: TextStyle(fontSize: 44)),
    Text('News Page', style: TextStyle(fontSize: 44)),
    Text('Settings Page', style: TextStyle(fontSize: 44)),
    Text('Profile Page', style: TextStyle(fontSize: 44)),
  ];

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        bottomNavigationBar: NavigationBar(
          backgroundColor: Colors.blue[400],
          indicatorColor: Colors.blue[50],
          overlayColor: WidgetStateColor.fromMap(
            <WidgetStatesConstraint, Color>{
              WidgetState.pressed: Color.lerp(
                Colors.blue[200],
                Colors.red[200],
                0.5,
              )!,
            },
          ),
          selectedIndex: navSelectedItem,
          //updates the value of selected Index and page
          onDestinationSelected: (value) {
            setState(() {
              navSelectedItem = value;
            });
          },
          animationDuration: Duration(seconds: 1),
          destinations: <Widget>[
            NavigationDestination(icon: Icon(Icons.home), label: 'Home'),
            NavigationDestination(icon: Icon(Icons.newspaper), label: 'News'),
            NavigationDestination(
              icon: Icon(Icons.settings),
              label: 'Settings',
            ),
            NavigationDestination(icon: Icon(Icons.person), label: 'Profile'),
          ],
        ),
        body: SafeArea(child: Center(child: pages[navSelectedItem])),
      ),
    );
  }
}
