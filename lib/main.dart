import 'package:flutter/material.dart';

// app starts from here
void main() {
  runApp(MyApp());
}

// main app widget
class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'BridgeConnect',
      theme: ThemeData(primarySwatch: Colors.teal),
      home: HomePage(),
    );
  }
}

// using StatefulWidget because UI changes when button is clicked
class HomePage extends StatefulWidget {
  @override
  _HomePageState createState() => _HomePageState();
}

// state class
class _HomePageState extends State<HomePage> {
  // message shown on screen
  String message = "Donate and make a difference 💙";

  // function to update message
  void updateMessage(String type) {
    setState(() {
      message = "You selected: $type donation";
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // top app bar
      appBar: AppBar(
        title: Text("BridgeConnect"),
        centerTitle: true,
        backgroundColor: Colors.teal,
      ),

      // drawer menu
      drawer: Drawer(
        child: ListView(
          children: [
            // drawer header
            DrawerHeader(
              decoration: BoxDecoration(color: Colors.teal),
              child: Text(
                "BridgeConnect Menu",
                style: TextStyle(color: Colors.white, fontSize: 22),
              ),
            ),

            // home option
            ListTile(
              leading: Icon(Icons.home),
              title: Text("Home"),
              onTap: () {
                Navigator.pop(context);
              },
            ),

            // about option
            ListTile(
              leading: Icon(Icons.info),
              title: Text("About"),
              onTap: () {
                Navigator.pop(context);
              },
            ),

            // new contact NGO option
            ListTile(
              leading: Icon(Icons.phone),
              title: Text("Contact NGO"),
              onTap: () {
                Navigator.pop(context);
              },
            ),
          ],
        ),
      ),

      // main UI
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: [Colors.teal.shade200, Colors.blue.shade100],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
        ),

        child: Center(
          child: Padding(
            padding: EdgeInsets.all(16),

            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                // app title
                Text(
                  "BridgeConnect",
                  style: TextStyle(
                    fontSize: 28,
                    fontWeight: FontWeight.bold,
                    color: Colors.teal.shade900,
                  ),
                ),

                SizedBox(height: 8),

                // tagline
                Text(
                  "Connecting surplus to those in need.",
                  style: TextStyle(
                    fontSize: 16,
                    fontStyle: FontStyle.italic,
                    color: Colors.black87,
                  ),
                  textAlign: TextAlign.center,
                ),

                SizedBox(height: 20),

                // dynamic message
                Text(
                  message,
                  style: TextStyle(fontSize: 18),
                  textAlign: TextAlign.center,
                ),

                SizedBox(height: 30),

                // buttons in horizontal row
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    // food button
                    ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.orange,
                        padding: EdgeInsets.all(15),
                      ),
                      onPressed: () => updateMessage("Food"),
                      child: Column(
                        children: [
                          Text(
                            "🍱",
                            style: TextStyle(fontSize: 20, color: Colors.black),
                          ),
                          Text("Food", style: TextStyle(color: Colors.black)),
                        ],
                      ),
                    ),

                    // clothes button
                    ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.green,
                        padding: EdgeInsets.all(15),
                      ),
                      onPressed: () => updateMessage("Clothes"),
                      child: Column(
                        children: [
                          Text(
                            "👕",
                            style: TextStyle(fontSize: 20, color: Colors.black),
                          ),
                          Text(
                            "Clothes",
                            style: TextStyle(color: Colors.black),
                          ),
                        ],
                      ),
                    ),

                    // books button
                    ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.purple,
                        padding: EdgeInsets.all(15),
                      ),
                      onPressed: () => updateMessage("Books"),
                      child: Column(
                        children: [
                          Text(
                            "📚",
                            style: TextStyle(fontSize: 20, color: Colors.black),
                          ),
                          Text("Books", style: TextStyle(color: Colors.black)),
                        ],
                      ),
                    ),
                  ],
                ),

                SizedBox(height: 30),

                // small description
                Text(
                  "Donate extra food, clothes, and books through NGOs.",
                  textAlign: TextAlign.center,
                  style: TextStyle(color: Colors.black87),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
