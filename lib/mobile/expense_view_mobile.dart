import 'package:budget_app_v2/mobile/homescreen.dart';
import 'package:budget_app_v2/mobile/noti_service.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';

class ExpenseViewMobile extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(home: DragIconDemo());
  }
}

class DragIconDemo extends StatefulWidget {
  @override
  _DragIconDemoState createState() => _DragIconDemoState();
}

class _DragIconDemoState extends State<DragIconDemo> {
  List<IconData> icons = [
    Icons.home,
    Icons.search,
    Icons.favorite,
    Icons.settings,
    Icons.person,
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[200],
      body: Stack(
        children: [
          // 🔹 Top-left Logout Button
          Positioned(
            top: 40,
            left: 16,
            child: ElevatedButton.icon(
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.white,
                foregroundColor: Colors.black,
                elevation: 4,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(8),
                ),
              ),
              onPressed: () async {
                await FirebaseAuth.instance.signOut();
                Navigator.pushReplacementNamed(context, '/login');
              },
              icon: Icon(Icons.logout),
              label: Text('Logout'),
            ),
          ),

          Positioned(
            top: 100,
            left: 16,
            right: 16,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  height: 100,
                  padding: EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    border: Border.all(color: Colors.black, width: 1),
                    borderRadius: BorderRadius.circular(12),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black26,
                        blurRadius: 4,
                        offset: Offset(0, 2),
                      ),
                    ],
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text("User ID: 123456", style: TextStyle(fontSize: 18)),
                      SizedBox(height: 8),
                      Text("Name: Jane Doe", style: TextStyle(fontSize: 16)),
                    ],
                  ),
                ),

                SizedBox(height: 12), // space between container and button

                ElevatedButton(
          onPressed: () {
            NotiService().showNotification(
              title: "Hello!",
              body: "This is a notification.",
            );
          },
          child: Text("Send Notification"),
        ),
              ],
            ),
          ),

          // 🔹 Bottom Draggable Icon Bar
          Align(
            alignment: Alignment.bottomCenter,
            child: Padding(
              padding: const EdgeInsets.only(bottom: 20),
              child: Container(
                height: 100,
                padding: EdgeInsets.all(12),
                margin: EdgeInsets.symmetric(horizontal: 16),
                decoration: BoxDecoration(
                  color: Colors.transparent,
                  borderRadius: BorderRadius.circular(24),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.2),
                      blurRadius: 8.0,
                      offset: Offset(0, 3),
                    ),
                  ],
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: icons.asMap().entries.map((entry) {
                    int index = entry.key;
                    IconData iconData = entry.value;

                    return DragTarget<int>(
                      onWillAccept: (fromIndex) => fromIndex != index,
                      onAccept: (fromIndex) {
                        setState(() {
                          final movedIcon = icons.removeAt(fromIndex);
                          icons.insert(index, movedIcon);
                        });
                      },
                      builder: (context, candidateData, rejectedData) {
                        return Draggable<int>(
                          data: index,
                          feedback: Material(
                            color: Colors.transparent,
                            child: iconContainer(iconData, isDragging: true),
                          ),
                          childWhenDragging: Opacity(
                            opacity: 0.3,
                            child: iconContainer(iconData),
                          ),
                          child: iconContainer(
                            iconData,
                            onTap: () {
                              if (index == 0) {
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                      builder: (context) => HomeDetailScreen()),
                                );
                              } else if (index == 1) {
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                      builder: (context) => MapScreen()),
                                );
                              }
                              // Else do nothing or add more conditions later
                            },
                          ),
                        );
                      },
                    );
                  }).toList(),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget iconContainer(IconData icon,
      {bool isDragging = false, VoidCallback? onTap}) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        decoration: BoxDecoration(
          color: Colors.white,
          border: Border.all(style: BorderStyle.solid, width: 2.0),
          borderRadius: BorderRadius.circular(10.0),
        ),
        height: 50,
        width: 50,
        margin: EdgeInsets.symmetric(horizontal: 4),
        child: Center(
          child: Icon(
            icon,
            color: isDragging ? Colors.grey : Colors.black,
          ),
        ),
      ),
    );
  }
}
