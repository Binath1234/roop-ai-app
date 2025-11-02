import 'package:flutter/material.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'ROOP - AI Image Generator',
      theme: ThemeData(primarySwatch: Colors.blue),
      home: MainScreen(),
    );
  }
}

class MainScreen extends StatefulWidget {
  @override
  _MainScreenState createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  int _currentIndex = 2; // Start with Generate tab selected

  void _onItemTapped(int index) {
    setState(() {
      _currentIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // Show different screen based on selected tab
      body: _currentIndex == 2
          ? GenerateScreen()
          : PlaceholderScreen(_currentIndex),

      // Bottom Navigation Bar
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _currentIndex,
        onTap: _onItemTapped,
        type: BottomNavigationBarType.fixed,
        items: [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Home'),
          BottomNavigationBarItem(icon: Icon(Icons.search), label: 'Browse'),
          BottomNavigationBarItem(icon: Icon(Icons.create), label: 'Generate'),
          BottomNavigationBarItem(
            icon: Icon(Icons.photo_library),
            label: 'Gallery',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.settings),
            label: 'Settings',
          ),
        ],
      ),
    );
  }
}

// Simple screen for other tabs
class PlaceholderScreen extends StatelessWidget {
  final int index;

  PlaceholderScreen(this.index);

  final List<String> titles = [
    'Home Screen',
    'Browse Screen',
    'Generate Screen',
    'Gallery Screen',
    'Settings Screen',
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(titles[index])),
      body: Center(child: Text(titles[index], style: TextStyle(fontSize: 24))),
    );
  }
}

// Main Image Generation Screen - UPDATED WITH COLOR CHANGES
class GenerateScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          'ROOP',
          style: TextStyle(
            fontWeight: FontWeight.bold,
            color: Colors.black, // CHANGED: Black color for ROOP title
          ),
        ),
        backgroundColor: Colors.white,
        elevation: 0,
        centerTitle: true,
        actions: [
          // Settings button on upper right corner
          IconButton(
            icon: Icon(Icons.settings, color: Colors.blue),
            onPressed: () {
              print('Settings pressed');
            },
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(16.0),
        child: Column(
          children: [
            // Input field for prompt
            TextField(
              decoration: InputDecoration(
                hintText: 'Describe the image you want to generate...',
                border: OutlineInputBorder(),
                contentPadding: EdgeInsets.all(12),
              ),
              maxLines: 3,
            ),

            SizedBox(height: 20),

            // Generate button - Blue color with BLACK TEXT, centered
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Container(
                  width: 150, // Medium size
                  child: ElevatedButton(
                    onPressed: () {
                      print('Generate button pressed!');
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.blue,
                      foregroundColor:
                          Colors.black, // CHANGED: Black text color
                      padding: EdgeInsets.symmetric(vertical: 15),
                    ),
                    child: Text(
                      'Generate',
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ),
              ],
            ),

            SizedBox(height: 30),

            // Placeholder for generated image
            Container(
              height: 200,
              width: double.infinity,
              decoration: BoxDecoration(
                color: Colors.grey[200],
                border: Border.all(color: Colors.grey[400]!),
                borderRadius: BorderRadius.circular(8),
              ),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.image, size: 50, color: Colors.grey[500]),
                  SizedBox(height: 10),
                  Text(
                    'Generated image will appear here',
                    style: TextStyle(color: Colors.grey[600]),
                  ),
                ],
              ),
            ),

            SizedBox(height: 20),

            // Download button - White color with black text, centered
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Container(
                  width: 150, // Medium size
                  child: ElevatedButton(
                    onPressed: () {
                      print('Download button pressed!');
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.white, // White background
                      foregroundColor: Colors.black, // Black text
                      padding: EdgeInsets.symmetric(vertical: 15),
                      side: BorderSide(color: Colors.grey[400]!), // Border
                    ),
                    child: Text(
                      'Download',
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
