import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:app_project/functions/riverpod/wishlist_provider.dart';
import 'package:app_project/functions/fetch_functions.dart';

class BooksList extends ConsumerWidget {
  const BooksList({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final wishlist = ref.watch(wishlistProvider);

    return SizedBox(
      height: 240,
      child: FutureBuilder<List<Map<String, dynamic>>>(
        future: fetchBooks(),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }
          if (snapshot.hasError) {
            return Center(child: Text('Error: ${snapshot.error}'));
          }

          final books = snapshot.data ?? [];

          return ListView.builder(
            scrollDirection: Axis.horizontal,
            itemCount: books.length,
            itemBuilder: (context, index) {
              final book = books[index];
              final isInWishlist = wishlist.contains(book["id"]);

              return Container(
                width: 136,
                margin: const EdgeInsets.only(right: 12),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Image.network(
                      book['cover_url'],
                      height: 155,
                      fit: BoxFit.cover,
                    ),
                    const SizedBox(height: 8),
                    Padding(
                      padding: const EdgeInsets.only(left: 8.0),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            book['title'],
                            style: const TextStyle(
                              fontWeight: FontWeight.w500,
                              fontSize: 14,
                            ),
                          ),
                          const SizedBox(height: 4),
                          Row(
                            children: [
                              Text(
                                "\$${book['price']}",
                                style: const TextStyle(
                                  fontWeight: FontWeight.w500,
                                  fontSize: 12,
                                  color: Color(0xFF54408C),
                                ),
                              ),
                              const SizedBox(width: 32),

                              
                              IconButton(
                                icon: Icon(
                                  isInWishlist
                                      ? Icons.favorite
                                      : Icons.favorite_border_rounded,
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
                            ],
                          ),
                        ],
                      ),
                    )
                  ],
                ),
              );
            },
          );
        },
      ),
    );
  }
}
