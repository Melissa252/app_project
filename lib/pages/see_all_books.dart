import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:app_project/functions/riverpod/wishlist_provider.dart';
import 'package:app_project/pages/search_page.dart';

class SeeAllBooks extends ConsumerStatefulWidget {
  const SeeAllBooks({super.key});

  @override
  ConsumerState<SeeAllBooks> createState() => _SeeAllBooksState();
}

class _SeeAllBooksState extends ConsumerState<SeeAllBooks> {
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
      print("Error : $e");
      setState(() {
        isLoading = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final wishlist = ref.watch(wishlistProvider);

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
          icon: const Icon(Icons.search, color: Colors.black),
          onPressed: () {
            Navigator.push(
              context,
              MaterialPageRoute(builder: (context) => const SearchPage()),
            );
          },
          iconSize: 28,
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
                  'Recents',
                  style: TextStyle(
                      fontWeight: FontWeight.w700,
                      fontSize: 24,
                      color: const Color(0xFF54408C)),
                ),
                const SizedBox(height: 10),
                Expanded(
                  child: ListView.builder(
                    itemCount: books.length,
                    itemBuilder: (context, index) {
                      final book = books[index];
                      final isInWishlist = wishlist.contains(book["id"]);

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
                            book["title"] ?? "No title",
                            style: const TextStyle(
                                fontWeight: FontWeight.w600, fontSize: 16),
                          ),
                          subtitle: Text(
                            "\$${book["price"] ?? "0"}",
                            style: const TextStyle(
                                fontWeight: FontWeight.w600,
                                fontSize: 14,
                                color: const Color(0xFF54408C)),
                          ),
                          trailing: IconButton(
                            icon: Icon(
                              isInWishlist
                                  ? Icons.favorite
                                  : Icons.favorite_border,
                              color: isInWishlist
                                  ? const Color(0xFF54408C)
                                  : Colors.grey,
                            ),
                            onPressed: () {
                              final wishlistNotifier =
                                  ref.read(wishlistProvider.notifier);

                              if (isInWishlist) {
                                wishlistNotifier.state = {
                                  ...wishlist
                                }..remove(book["id"]);
                              } else {
                                wishlistNotifier.state = {
                                  ...wishlist,
                                  book["id"]
                            };
                         }
                       },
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
