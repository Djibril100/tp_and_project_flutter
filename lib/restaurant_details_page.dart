import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class RestaurantDetailsPage extends StatefulWidget {
  final String name;
  final String address;

  const RestaurantDetailsPage(
      {super.key, required this.name, required this.address});

  @override
  _RestaurantDetailsPageState createState() => _RestaurantDetailsPageState();
}

class _RestaurantDetailsPageState extends State<RestaurantDetailsPage> {
  int likes = 156;
  bool isLiked = false;

  void toggleLike() {
    setState(() {
      isLiked = !isLiked;
      likes += isLiked ? 1 : -1;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.name),
        centerTitle: true,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () {
            context.go('/list');
          },
        ),
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            Image.asset('assets/restaurant.jpg'),
            Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(widget.name,
                              style: const TextStyle(
                                  fontSize: 24, fontWeight: FontWeight.bold)),
                          Text(widget.address),
                        ],
                      ),
                      Row(
                        children: [
                          IconButton(
                            icon: Icon(
                              isLiked ? Icons.star : Icons.star_border,
                              color: isLiked ? Colors.red : Colors.grey,
                            ),
                            onPressed: toggleLike,
                          ),
                          Text('$likes'),
                        ],
                      ),
                    ],
                  ),
                  const SizedBox(height: 10),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: [
                      Column(
                        children: const [
                          Icon(Icons.phone, color: Colors.blue),
                          Text('Appeler', style: TextStyle(color: Colors.blue)),
                        ],
                      ),
                      Column(
                        children: const [
                          Icon(Icons.map, color: Colors.blue),
                          Text('Itinéraire',
                              style: TextStyle(color: Colors.blue)),
                        ],
                      ),
                      Column(
                        children: const [
                          Icon(Icons.share, color: Colors.blue),
                          Text('Partager',
                              style: TextStyle(color: Colors.blue)),
                        ],
                      ),
                    ],
                  ),
                  const SizedBox(height: 20),
                  const Text(
                    "Dans le quartier de la plaine de Baud, direction Désordre pour profiter du bar du restaurant..."
                    " Ce lieu de vie offre diverses facettes selon l’heure ou le jour où l’on vient.",
                    style: TextStyle(fontSize: 16),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
