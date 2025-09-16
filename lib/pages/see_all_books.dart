import 'package:flutter/material.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

class SeeAllBooks extends StatefulWidget {
  const SeeAllBooks({super.key});

  @override
  State<SeeAllBooks> createState() => _SeeAllBooksState();
}

class _SeeAllBooksState extends State<SeeAllBooks> {
  final supabase = Supabase.instance.client;
  List<Map<String, dynamic>> books = [];
  bool isLoading = true;

  @override
  void initState() {
    super.initState();
    fetchBooks();
  }

  Future<void> fetchBooks() async {
    try {
      final response = await supabase.from('Books').select();
      setState(() {
        books = List<Map<String, dynamic>>.from(response);
        isLoading = false;
      });
    } catch (e) {
      print("Erreur récupération livres : $e");
      setState(() {
        isLoading = false;
      });
    }
  }

  void toggleLike(int index) async {
    final current = books[index]["isLiked"] ?? false;

    setState(() {
      books[index]["isLiked"] = !current;
    });

  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.black),
          onPressed: () => Navigator.pop(context),
          iconSize: 28,
        ),
        title: const Text(
          'Books',
          style: TextStyle(fontWeight: FontWeight.w700, fontSize: 22),
        ),
        centerTitle: true,
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 8.0),
            child: IconButton(
              icon: const Icon(
                Icons.search,
                color: Colors.black,
              ),
              iconSize: 28,
              onPressed: () {},
            ),
          ),
        ],
      ),
      body: isLoading
          ? const Center(child: CircularProgressIndicator())
          : Column(
              children: [
                const SizedBox(height: 10),
                const Text(
                  'Our Books',
                  style: TextStyle(
                      fontWeight: FontWeight.w400,
                      fontSize: 16,
                      color: Colors.grey),
                ),
                const Text(
                  'Books',
                  style: TextStyle(
                      fontWeight: FontWeight.w700,
                      fontSize: 24,
                      color: Color(0xFF54408C)),
                ),
                const SizedBox(height: 10),
                Expanded(
                  child: ListView.builder(
                    itemCount: books.length,
                    itemBuilder: (context, index) {
                      final book = books[index];
                      return Card(
                        elevation: 2,
                        margin: const EdgeInsets.symmetric(
                            vertical: 8, horizontal: 12),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: ListTile(
                          leading: book["cover_url"] != null
                              ? Image.network(
                                  book["cover_url"],
                                  width: 50,
                                  height: 70,
                                  fit: BoxFit.cover,
                                )
                              : const Icon(Icons.book, size: 40),
                          title: Text(
                            book["title"] ?? "Sans titre",
                            style: const TextStyle(
                                fontWeight: FontWeight.w600, fontSize: 16),
                          ),
                          subtitle: Text(
                            "\$${book["price"] ?? "0"}",
                            style: const TextStyle(
                                fontWeight: FontWeight.w500,
                                fontSize: 14,
                                color: Colors.grey),
                          ),
                          trailing: IconButton(
                            icon: Icon(
                              (book["isLiked"] ?? false)
                                  ? Icons.favorite
                                  : Icons.favorite_border,
                              color: (book["isLiked"] ?? false)
                                  ? Colors.red
                                  : Colors.grey,
                            ),
                            onPressed: () => toggleLike(index),
                          ),
                        ),
                      );
                    },
                  ),
                ),
              ],
            ),
    );
  }
}
