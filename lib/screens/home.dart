import 'package:carousel_slider/carousel_slider.dart';
import 'package:material_ui/material_ui.dart';
import 'package:percipio_practice_3/screens/profile.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    List<String> carouselImages = [
      'images/fruits.jpg',
      'images/veggies.jpg',
      'images/snacks.jpg',
      'images/beverages.jpg',
      'images/fashion.jpg',
      'images/gadgets.jpg',
      'images/shoes.jpg',
      'images/cosmetics.jpeg',
    ];

    return Scaffold(
      backgroundColor: Colors.blue[100],
      appBar: AppBar(
        centerTitle: true,
        title: const Text(
          'Insta Stores',
          style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
        ),
      ),
      body: Column(
        children: [
          CarouselSlider(
            options: CarouselOptions(
              height: 450,
              viewportFraction: 1.0,
              autoPlay: true,
              enlargeCenterPage: true,
            ),
            items: carouselImages
                .map((e) => Image.asset(e, fit: BoxFit.cover))
                .toList(),
          ),

          Expanded(
            flex: 1,
            child: Center(
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  elevation: 12,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(16),
                  ),
                ),
                child: const Padding(
                  padding: EdgeInsets.all(16.0),
                  child: Text(
                    'Shop Now !',
                    style: TextStyle(fontSize: 20, color: Colors.white),
                  ),
                ),
                onPressed: () {
                  Navigator.pushNamed(context, '/categories');
                },
              ),
            ),
          ),
        ],
      ),
      drawer: Profile(),
    );
  }
}
