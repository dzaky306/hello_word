import 'package:flutter/material.dart';

class PageSearchListview extends StatefulWidget {
  const PageSearchListview({super.key});

  @override
  State<PageSearchListview> createState() => _PageSearchListviewState();
}

class _PageSearchListviewState extends State<PageSearchListview> {
  //data json static
  List<Map<String, dynamic>> books = [
    {"id": 1, "title": "Harry Potter", "author": "JK Rowling", "year": "1997"},
    {"id": 2, "title": "The Hobbit", "author": "J.R.R Tolkien", "year": "1937"},
    {
      "id": 3,
      "title": "clean code",
      "author": "Robert C Martin",
      "year": "2008",
    },
    {
      "id": 4,
      "title": "Atomic Habbits",
      "author": "James Clear",
      "year": "2018",
    },
    {"id": 5, "title": "Deep Work", "author": "Cal Newport", "year": "2016"},
  ];

  List<Map<String, dynamic>> filteredBooks = [];
  TextEditingController searchController = TextEditingController();

  bool isGrid = false; //untuk togle view

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
  }

  void searchBooks(String keyword) {
    final results = books.where((book) {
      final title = book['title'].toLowerCase();
      final author = book['author'].toLowerCase();
      final input = keyword.toLowerCase();

      return title.contains(input) || author.contains(input);
    }).toList();

    setState(() {
      filteredBooks = results;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Search Listview"),
        backgroundColor: Colors.green,
        actions: [
          //fitur search
          IconButton(
            icon: Icon(isGrid ? Icons.list : Icons.grid_view),
            onPressed: () {
              setState(() {
                isGrid = !isGrid;
              });
            },
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          children: [
            TextField(
              controller: searchController,
              onChanged: searchBooks, // langsung filter saat mengetik
              decoration: InputDecoration(
                hintText: "Search Books...",
                prefixIcon: const Icon(Icons.search),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
              ),
            ),
            const SizedBox(height: 12),
            Expanded(
              child: filteredBooks.isEmpty
                  ? const Center(child: Text("Book not found"))
                  : isGrid
                  ? buildGridView()
                  : buildListView(),
            ),
          ],
        ),
      ),
    );
  }

  Widget buildListView() {
    return ListView.builder(
      itemCount: filteredBooks.length,
      itemBuilder: (context, index) {
        final book = filteredBooks[index];
        return Card(
          margin: const EdgeInsets.symmetric(vertical: 6),
          child: ListTile(
            leading: const Icon(Icons.book, size: 32),
            title: Text(book['title']),
            subtitle: Text("${book['author']} • ${book['year']}"),
          ),
        );
      },
    );
  }

  Widget buildGridView() {
    return GridView.builder(
      itemCount: filteredBooks.length,
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        childAspectRatio: 3 / 4,
        crossAxisSpacing: 10,
        mainAxisSpacing: 10,
      ),
      itemBuilder: (context, index) {
        final book = filteredBooks[index];
        return Card(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(10),
          ),
          elevation: 4,
          child: Padding(
            padding: const EdgeInsets.all(12),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Center(
                  child: Icon(Icons.menu_book, size: 60, color: Colors.blue),
                ),
                const SizedBox(height: 10),
                Text(
                  book['title'],
                  style: const TextStyle(fontWeight: FontWeight.bold),
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                ),
                const SizedBox(height: 6),
                Text(
                  book['author'],
                  style: const TextStyle(color: Colors.green),
                ),
                const Spacer(),
                Text(book['year'], style: const TextStyle(fontSize: 12)),
              ],
            ),
          ),
        );
      },
    );
  }
}
