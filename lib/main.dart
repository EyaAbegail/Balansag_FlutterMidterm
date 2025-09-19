import 'package:flutter/material.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        // mao ni ang appbar layout
        appBar: AppBar(
          title: const Text("Eya Abegail Balansag"),
          backgroundColor: const Color.fromARGB(255, 33, 243, 208),
          leading: IconButton(
            icon: const Icon(Icons.menu),
            tooltip: "Menu",
            onPressed: () {},
          ),
          actions: [
            IconButton(
              icon: const Icon(Icons.search),
              tooltip: "Search",
              onPressed: () {},
            ),
            IconButton(
              icon: const Icon(Icons.settings),
              tooltip: "Settings",
              onPressed: () {},
            ),
          ],
        ),

        //2
        body: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              // mao ni network image //3
              Image.network(
                "https://www.google.com/url?sa=i&url=https%3A%2F%2Freedhoffmann.com%2Fis-jpeg-really-that-bad%2F&psig=AOvVaw2eMk30p4axfWF4iFPf2C7c&ust=1758326431399000&source=images&cd=vfe&opi=89978449&ved=0CBUQjRxqFwoTCMCj2MbC448DFQAAAAAdAAAAABAE",
                height: 150,
                width: 150,
              ),
              const SizedBox(height: 16),

              Row(
                children: [
                  Expanded(
                    child: Container(
                      height: 60,
                      color: const Color.fromARGB(255, 203, 244, 54),
                      child: const Center(
                        child: Text(
                          "Expanded 1",
                          style: TextStyle(color: Colors.white),
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: Container(
                      height: 60,
                      color: const Color.fromARGB(255, 86, 76, 175),
                      child: const Center(
                        child: Text(
                          "Expanded 2",
                          style: TextStyle(color: Colors.white),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 16),

              Container(
                padding: const EdgeInsets.all(10),
                margin: const EdgeInsets.only(bottom: 8),
                color: const Color.fromARGB(255, 120, 218, 128),
                child: const Text("Container 1"),
              ),
              Container(
                margin: const EdgeInsets.only(bottom: 8),
                color: const Color.fromARGB(255, 201, 74, 74),
                height: 50,
                child: const Center(child: Text("Container 2")),
              ),

              Container(
                margin: const EdgeInsets.only(top: 12),
                padding: const EdgeInsets.all(8),
                color: const Color.fromARGB(255, 157, 255, 209),
                child: const Text(
                  "Styled Text with Padding & Margin",
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                ),
              ),
            ],
          ),
        ),

        //4
        bottomNavigationBar: BottomNavigationBar(
          items: const [
            BottomNavigationBarItem(icon: Icon(Icons.home), label: "Home"),
            BottomNavigationBarItem(
              icon: Icon(Icons.settings),
              label: "Settings",
            ),
          ],
        ),
      ),
    );
  }
}
