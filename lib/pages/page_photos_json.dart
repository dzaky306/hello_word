import 'package:flutter/material.dart';

import '../models/model_photos.dart';
import '../services/api_service.dart';
import 'page_detail_photo.dart';

class PagePhotosJson extends StatefulWidget {
  const PagePhotosJson({super.key});

  @override
  State<PagePhotosJson> createState() => _PagePhotosJsonState();
}

class _PagePhotosJsonState extends State<PagePhotosJson> {
  late Future<List<ModelPhotos>> futurePhotos;

  List<ModelPhotos> allPhotos = [];
  List<ModelPhotos> filteredPhotos = [];
  TextEditingController searchController = TextEditingController();

  @override
  void initState() {
    super.initState();
    futurePhotos = ApiService.fetchDataPhotos();

    futurePhotos.then((data) {
      setState(() {
        allPhotos = data;
        filteredPhotos = data;
      });
    });
  }

  // fungsi search
  void searchPhotos(String keyword) {
    final results = allPhotos.where((photo) {
      final titleLower = photo.title.toLowerCase();
      final searchLower = keyword.toLowerCase();

      return titleLower.contains(searchLower);
    }).toList();

    setState(() {
      filteredPhotos = results;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Photos Json"),
        backgroundColor: Colors.greenAccent,
      ),
      body: Column(
        children: [
          // 🔍 SEARCH BAR
          Padding(
            padding: const EdgeInsets.all(10),
            child: TextField(
              controller: searchController,
              onChanged: searchPhotos,
              decoration: InputDecoration(
                hintText: "Cari ...",
                prefixIcon: const Icon(Icons.search),
                suffixIcon: searchController.text.isNotEmpty
                    ? IconButton(
                  icon: const Icon(Icons.clear),
                  onPressed: () {
                    searchController.clear();
                    searchPhotos('');
                  },
                )
                    : null,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
              ),
            ),
          ),

          // 📦 DATA GRID
          Expanded(
            child: FutureBuilder<List<ModelPhotos>>(
              future: futurePhotos,
              builder: (context, snapshot) {
                if (snapshot.connectionState == ConnectionState.waiting) {
                  return const Center(child: CircularProgressIndicator());
                } else if (snapshot.hasError) {
                  return const Center(child: Text("Terjadi Kesalahan"));
                }

                return GridView.builder(
                  padding: const EdgeInsets.all(12),
                  itemCount: filteredPhotos.length,
                  gridDelegate:
                  const SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 2,
                    crossAxisSpacing: 10,
                    mainAxisSpacing: 10,
                    childAspectRatio: 3 / 4,
                  ),
                  itemBuilder: (context, index) {
                    final photo = filteredPhotos[index];

                    return InkWell(
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) =>
                                PageDetailPhoto(photo: photo),
                          ),
                        );
                      },
                      child: Card(
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(15),
                        ),
                        elevation: 4,
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Expanded(
                              child: ClipRRect(
                                borderRadius: const BorderRadius.vertical(
                                  top: Radius.circular(15),
                                ),
                                child: Image.network(
                                  photo.randomImage,
                                  width: double.infinity,
                                  fit: BoxFit.cover,
                                ),
                              ),
                            ),
                            Padding(
                              padding: const EdgeInsets.all(10),
                              child: Text(
                                photo.title,
                                maxLines: 2,
                                overflow: TextOverflow.ellipsis,
                                style: const TextStyle(
                                  fontSize: 12,
                                  fontWeight: FontWeight.bold,
                                  color: Colors.lightBlue,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    );
                  },
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}