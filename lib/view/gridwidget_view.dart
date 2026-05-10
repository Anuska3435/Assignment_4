import 'package:flutter/material.dart';

class GridWidgetView extends StatelessWidget {
  const GridWidgetView({super.key});

  @override
  Widget build(BuildContext context) {
    List<Map<String, String>> items = [
      {
        "image": "https://thumbs.dreamstime.com/b/blue-butterfly-flying-beautiful-isolated-white-background-64140830.jpg",
        "name": "butterfly"
      },
      {
        "image": "https://archive.smashing.media/assets/344dbf88-fdf9-42bb-adb4-46f01eedd629/d0699f3a-3ce3-43c3-b129-9d1f3bdcc79c/photos-31.jpg",
  
        "name": "Trees"
      },
      {
        "image": "https://static.vecteezy.com/system/resources/thumbnails/041/880/991/small/ai-generated-pic-artistic-depiction-of-sunflowers-under-a-vast-cloudy-sky-photo.jpg",
        "name": "sunflower"
      },
      {
        "image": "https://cdn.pixabay.com/photo/2024/05/26/10/15/bird-8788491_1280.jpg",
        "name": "Bird"
      },
      {
        "image": "https://www.jeancoutu.com/globalassets/revamp/photo/conseils-photo/20151007-01-astuces-photos-nettes/photos-nettes-720.jpg",
        "name": "Phototgrapher"
      },
      {
        "image": "https://archive.smashing.media/assets/344dbf88-fdf9-42bb-adb4-46f01eedd629/bc7e12a0-6c2f-424e-84b4-034dc521317d/photos-81.jpg",
        "name": "Droplet"
      },
      {
        "image": "https://i.natgeofe.com/n/1a0ee559-2747-462f-9038-a9c273fee709/1399.jpg",
        "name": "Rainbow"
      },
      {
        "image": "https://cdn.mos.cms.futurecdn.net/5cQYNqHCd4Bau6ymxN7sjC.jpg",
        "name": "Duck"
      },
      {
        "image": "https://i.pinimg.com/236x/25/1c/4b/251c4b01548c50c8fd70fcce1b259949.jpg",
        "name": "Beautiful Road"
      },
    ];

    return Scaffold(
      appBar: AppBar(
        title: const Text("Grid View Gallery"),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(10),
        // Now 'GridView.builder' refers to the Flutter widget, not this class
        child: GridView.builder(
          itemCount: items.length,
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 3,
            crossAxisSpacing: 10,
            mainAxisSpacing: 10,
          ),
          itemBuilder: (context, index) {
            return Card(
              clipBehavior: Clip.antiAlias, // Ensures image stays inside card corners
              elevation: 4,
              child: Column(
                children: [
                  Expanded(
                    child: Image.network(
                      items[index]["image"]!,
                      width: double.infinity,
                      fit: BoxFit.cover,
                      errorBuilder: (c, e, s) =>
                          const Icon(Icons.broken_image),
                    ),
                  ),
                  const SizedBox(height: 5),
                  Text(
                    items[index]["name"]!,
                    style: const TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 12,
                    ),
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: 5),
                ],
              ),
            );
          },
        ),
      ),
    );
  }
}