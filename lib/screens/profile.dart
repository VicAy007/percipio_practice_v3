import 'package:material_ui/material_ui.dart';

class Profile extends StatelessWidget {
  Profile({super.key});

  final Map<String, String> listInformation = {
    'My Orders': 'See your past orders',
    'Shopping Addresses': 'See you saved addresses',
    'My Reviews': 'See your reviews',
  };

  @override
  Widget build(BuildContext context) {
    return Drawer(
      child: Container(
        padding: EdgeInsets.symmetric(horizontal: 28, vertical: 20),
        child: Column(
          children: [
            const SizedBox(height: 50),
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  width: 100,
                  height: 100,
                  decoration: const BoxDecoration(
                    image: DecorationImage(
                      image: AssetImage('images/profile_pic.jpg'),
                      fit: BoxFit.cover,
                    ),
                    shape: BoxShape.circle,
                  ),
                ),
                const SizedBox(width: 20),
                Padding(
                  padding: const EdgeInsets.only(top: 30),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: const [
                      Text(
                        'Bob Baker',
                        style: TextStyle(fontWeight: FontWeight.bold),
                      ),
                      SizedBox(height: 5),
                      Text('aya@gmail.com'),
                    ],
                  ),
                ),
              ],
            ),
            Expanded(
              child: ListView.separated(
                itemCount: listInformation.length,
                separatorBuilder: (BuildContext context, int index) =>
                    const Divider(),
                itemBuilder: (BuildContext context, int index) {
                  var title = listInformation.keys.elementAt(index);
                  var subtitle = listInformation.values.elementAt(index);
                  return InkWell(
                    onTap: () {
                      switch (index) {
                        case 0:
                          Navigator.pushNamed(context, '/orders');
                          break;
                        case 1:
                          Navigator.pushNamed(context, '/address');
                          break;
                        case 2:
                          Navigator.pushNamed(context, '/reviews');
                          break;
                      }
                    },
                    child: ListTile(
                      contentPadding: const EdgeInsets.all(0.0),
                      title: Text(title),
                      subtitle: Text(subtitle),
                      trailing: IconButton(
                        onPressed: () {},
                        icon: const Icon(
                          Icons.arrow_forward_ios,
                          size: 18,
                          color: Colors.grey,
                        ),
                      ),
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
