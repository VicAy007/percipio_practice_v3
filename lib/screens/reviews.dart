import 'package:material_ui/material_ui.dart';

class MyReviews extends StatelessWidget {
  const MyReviews({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('My Reviews'),
      ),
      body: Padding(
        padding: EdgeInsets.fromLTRB(4, 24, 4, 24), 
        child: ListView(
          children: const <Widget>[
            ListTile(
              leading: CircleAvatar(
                backgroundImage: AssetImage('images/fashion_heels.jpg'),
              ),
            )
          ],
        ),
        )
    );
  }
}